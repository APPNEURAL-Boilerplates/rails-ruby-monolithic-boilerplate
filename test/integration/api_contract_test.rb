require "test_helper"

class ApiContractTest < ActionDispatch::IntegrationTest
  setup do
    Users::User.delete_all
  end

  test "root returns metadata" do
    get "/"

    assert_response :success
    body = JSON.parse(response.body)
    assert_equal true, body["ok"]
    assert_equal "rails-ruby-monolithic-boilerplate", body.dig("data", "name")
  end

  test "health returns healthy" do
    get "/health"

    assert_response :success
    body = JSON.parse(response.body)
    assert_equal true, body["ok"]
    assert_equal "healthy", body.dig("data", "status")
  end

  test "users can be listed" do
    Users::User.create!(name: "Ada Lovelace", email: "ada@example.com")

    get "/api/v1/users"

    assert_response :success
    body = JSON.parse(response.body)
    assert_equal true, body["ok"]
    assert_equal 1, body.dig("meta", "count")
  end

  test "user can be created" do
    post "/api/v1/users",
         params: { name: "Grace Hopper", email: "grace@example.com" }.to_json,
         headers: json_headers

    assert_response :created
    body = JSON.parse(response.body)
    assert_equal true, body["ok"]
    assert_equal "Grace Hopper", body.dig("data", "name")
  end

  test "validation errors return json" do
    post "/api/v1/users",
         params: { name: "", email: "not-email" }.to_json,
         headers: json_headers

    assert_response :unprocessable_entity
    body = JSON.parse(response.body)
    assert_equal false, body["ok"]
    assert_equal "VALIDATION_FAILED", body.dig("error", "code")
  end

  test "unknown route returns json 404" do
    get "/missing"

    assert_response :not_found
    body = JSON.parse(response.body)
    assert_equal false, body["ok"]
    assert_equal "NOT_FOUND", body.dig("error", "code")
  end

  test "unsupported method returns json 405" do
    delete "/health"

    assert_response :method_not_allowed
    body = JSON.parse(response.body)
    assert_equal false, body["ok"]
    assert_equal "METHOD_NOT_ALLOWED", body.dig("error", "code")
  end

  private

  def json_headers
    {
      "CONTENT_TYPE" => "application/json",
      "ACCEPT" => "application/json"
    }
  end
end
