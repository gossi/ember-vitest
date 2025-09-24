import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { test, expect } from "vitest";
import { render } from "ember-vitest";

class Counter extends Service {
  @tracked count = 0;
}

import Application from "ember-strict-application-resolver";

class App extends Application {
  modules = {
    "./services/counter": Counter,
  };
}

class Counter extends Component {
  @service counter;

  increment = () => this.cournter.count++;

  <template>
    <output data-testid="out">{{this.counter.count}}</output>
    <button onclick={{this.increment}}>++</button>
  </template>
}

test("Container test", async () => {
  const context = await render(<template><Counter /></template>, {app: App});

  // access the service through
  const counter = context.lookup('service:counter');
});
