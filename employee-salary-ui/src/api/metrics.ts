import { api } from "./client";
import type { CountryMetrics, JobTitleMetrics, TopJobTitlesResponse } from "../types/metrics";

export async function getCountryMetrics(country: string): Promise<CountryMetrics> {
  const response = await api.get<CountryMetrics>("/salary_metrics/by_country", { params: { country } });
  return response.data;
}

export async function getJobTitleMetrics(country: string, jobTitle: string): Promise<JobTitleMetrics> {
  const response = await api.get<JobTitleMetrics>("/salary_metrics/by_job_title", { params: { country, job_title: jobTitle } });
  return response.data;
}

export async function getTopJobTitles(country: string): Promise<TopJobTitlesResponse> {
  const response = await api.get<TopJobTitlesResponse>("/salary_metrics/top_job_titles", { params: { country, limit: 5 } });
  return response.data;
}
