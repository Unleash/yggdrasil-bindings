import { expect, test } from 'vitest';
import { buildFeatureRule, type ClientFeature } from '../../lib/unleash-engine';

test('smoke test for buildFeatureRule', () => {
  const feature: ClientFeature = {
    name: 'test-feature',
    enabled: true,
    dependencies: undefined,
    strategies: [
      {
        name: 'default',
        parameters: {},
        variants: [],
        constraints: [
          {
            contextName: 'userId',
            operator: 'NUM_EQ',
            caseInsensitive: false,
            inverted: false,
            value: '123',
          },
          {
            contextName: 'sessionId',
            operator: 'IN',
            caseInsensitive: false,
            inverted: false,
            values: ['42'],
          },
        ],
      },
      {
        name: 'flexibleRollout',
        parameters: {
          rollout: '50',
          stickiness: 'default',
        },
        variants: [],
      },
    ],
  };

  const rule = buildFeatureRule(feature);

  expect(rule).equal(
    '(true and (user_id == 123 and session_id in ["42"])) or 50% sticky on user_id | session_id | random[10000]',
  );
});
