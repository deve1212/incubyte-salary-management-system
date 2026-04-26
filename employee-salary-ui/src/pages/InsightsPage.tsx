import { useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Card, CardContent, Grid, MenuItem, Stack, TextField, Typography } from "@mui/material";
import { getCountryMetrics, getJobTitleMetrics, getTopJobTitles } from "../api/metrics";

const countries = ["India", "United States", "Canada", "Germany", "United Kingdom", "Singapore", "Australia"];

export function InsightsPage() {
  const [country, setCountry] = useState("India");
  const [jobTitle, setJobTitle] = useState("Software Engineer");

  const countryMetricsQuery = useQuery({
    queryKey: ["country-metrics", country],
    queryFn: () => getCountryMetrics(country)
  });

  const jobTitleMetricsQuery = useQuery({
    queryKey: ["job-title-metrics", country, jobTitle],
    queryFn: () => getJobTitleMetrics(country, jobTitle)
  });

  const topJobTitlesQuery = useQuery({
    queryKey: ["top-job-titles", country],
    queryFn: () => getTopJobTitles(country)
  });

  return (
    <Stack spacing={3}>
      <Typography variant="h4">Salary Insights</Typography>
      <Grid container spacing={2}>
        <Grid item xs={12} md={4}>
          <TextField select fullWidth label="Country" value={country} onChange={(e) => setCountry(e.target.value)}>
            {countries.map((item) => <MenuItem key={item} value={item}>{item}</MenuItem>)}
          </TextField>
        </Grid>
        <Grid item xs={12} md={8}>
          <TextField fullWidth label="Job Title" value={jobTitle} onChange={(e) => setJobTitle(e.target.value)} />
        </Grid>
      </Grid>

      <Grid container spacing={2}>
        <Grid item xs={12} md={4}><MetricCard title="Employee Count" value={countryMetricsQuery.data?.employee_count?.toString() ?? "-"} /></Grid>
        <Grid item xs={12} md={4}><MetricCard title="Country Min Salary" value={countryMetricsQuery.data?.min ?? "-"} /></Grid>
        <Grid item xs={12} md={4}><MetricCard title="Country Max Salary" value={countryMetricsQuery.data?.max ?? "-"} /></Grid>
        <Grid item xs={12} md={6}><MetricCard title="Country Average Salary" value={countryMetricsQuery.data?.average ?? "-"} /></Grid>
        <Grid item xs={12} md={6}><MetricCard title="Country Median Salary" value={countryMetricsQuery.data?.median ?? "-"} /></Grid>
        <Grid item xs={12} md={4}><MetricCard title="Job Title Average Salary" value={jobTitleMetricsQuery.data?.average ?? "-"} /></Grid>
        <Grid item xs={12} md={4}><MetricCard title="Job Title Min Salary" value={jobTitleMetricsQuery.data?.min ?? "-"} /></Grid>
        <Grid item xs={12} md={4}><MetricCard title="Job Title Max Salary" value={jobTitleMetricsQuery.data?.max ?? "-"} /></Grid>
      </Grid>

      <Card>
        <CardContent>
          <Typography variant="h6" gutterBottom>Top Paying Job Titles ({country})</Typography>
          <Stack spacing={1}>
            {topJobTitlesQuery.data?.top_job_titles?.map((item) => (
              <Typography key={item.job_title}>
                {item.job_title} - Avg: {item.average} - Employees: {item.employee_count}
              </Typography>
            ))}
          </Stack>
        </CardContent>
      </Card>
    </Stack>
  );
}

function MetricCard({ title, value }: { title: string; value: string }) {
  return (
    <Card>
      <CardContent>
        <Typography variant="subtitle2" color="text.secondary">{title}</Typography>
        <Typography variant="h5">{value}</Typography>
      </CardContent>
    </Card>
  );
}
