import { test, expect } from "vitest";
import { setupApp } from "ember-vitest";
import Service from "@ember/service";
import { tracked } from "@glimmer/tracking";

class Foo extends Service {
  @tracked count = 0;
}

import Application from "ember-strict-application-resolver";

class App extends Application {
  modules = {
    "./services/foo": Foo,
  };
}

test("Container", () => {
  const context = setupApp(App);
  let foo = context.owner.lookup("service:foo");

  expect(foo.count).toBe(0);
  foo.count++;
  expect(foo.count).toBe(1);

  // I assume, here it needs a teardown of the app?
  // inside `setupApp()` it can track the app
  // and a teardown function can be registered with vitest setup files
  // not sure if it works and how ergonomic it is
});
