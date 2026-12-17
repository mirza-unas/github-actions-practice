"use client";

import { useState } from "react";

export default function Counter() {
  const [count, setCount] = useState(0);
  const broken: number = "hello"; // 💥 type error on purpose
  return (
    <>
      <h2>{count}</h2>
      <button type="button" onClick={() => setCount(count + 1)}>
        +
      </button>
    </>
  );
}
