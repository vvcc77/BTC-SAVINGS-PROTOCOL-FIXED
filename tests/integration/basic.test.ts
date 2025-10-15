
import { describe, it, expect } from 'vitest';
import { z } from 'zod';

describe('dummy', () => {
  it('zod works', () => {
    const schema = z.object({ foo: z.string() });
    expect(schema.parse({ foo: 'bar' }).foo).toBe('bar');
  });
});
