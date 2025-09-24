import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { test, expect } from "vitest";
import { render } from "ember-vitest";
import { page, userEvent } from "@vitest/browser/context";

class Counter extends Component {
  @tracked count = 0;
  increment = () => this.count++;

  <template>
    <output data-testid="out">{{this.count}}</output>
    <button onclick={{this.increment}}>++</button>
  </template>
}

test("Minimal test", async () => {
  await render(<template><Counter /></template>);

  await expect.element(page.getByTestId("out")).toHaveTextContent("0");

  await userEvent.click(page.getByRole("button"));

  await expect.element(page.getByTestId("out")).toHaveTextContent("1");
});
