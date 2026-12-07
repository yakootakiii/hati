{{flutter_js}}
{{flutter_build_config}}

const buildVersion = {{flutter_service_worker_version}};

// Firebase may serve a previously cached entrypoint on an existing client.
// Use the same build version as Flutter's service worker to fetch fresh code.
for (const build of _flutter.buildConfig.builds) {
  if (build.mainJsPath) {
    const entrypoint = new URL(build.mainJsPath, document.baseURI);
    entrypoint.searchParams.set('v', buildVersion);
    build.mainJsPath = entrypoint.href;
  }
}

_flutter.loader.load({
  serviceWorkerSettings: { serviceWorkerVersion: buildVersion },
});
