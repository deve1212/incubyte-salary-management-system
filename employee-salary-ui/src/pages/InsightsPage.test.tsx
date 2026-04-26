import { render, screen } from "@testing-library/react";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { InsightsPage } from "./InsightsPage";

vi.mock("../api/metrics", () => ({
  getCountryMetrics: () => Promise.resolve({ country: "India", employee_count: 10, min: "10.00", max: "20.00", average: "15.00", median: "15.00" }),
  getJobTitleMetrics: () => Promise.resolve({ job_title: "Software Engineer", country: "India", employee_count: 3, average: "18.00", min: "16.00", max: "20.00" }),
  getTopJobTitles: () => Promise.resolve({ country: "India", top_job_titles: [{ job_title: "Software Engineer", employee_count: 3, average: "18.00" }] })
}));

describe("InsightsPage", () => {
  it("renders heading", async () => {
    const queryClient = new QueryClient();
    render(
      <QueryClientProvider client={queryClient}>
        <InsightsPage />
      </QueryClientProvider>
    );

    expect(screen.getByText("Salary Insights")).toBeInTheDocument();
  });
});
