{% macro create_udf_sentiment_score() %}

    create or replace function {{ target.schema }}.udf_sentiment_score(text string)
    returns float64
    language js
    as r"""
        // Simple keyword-based sentiment scoring.
        // In production, replace with a proper NLP model or BigQuery ML remote function.
        if (!text) return 0.0;

        const positive = ['great', 'good', 'excellent', 'happy', 'love', 'wonderful', 'fantastic', 'amazing'];
        const negative = ['bad', 'poor', 'terrible', 'hate', 'awful', 'horrible', 'worst', 'disappointed'];

        const words = text.toLowerCase().split(/\s+/);
        let score = 0;

        words.forEach(word => {
            if (positive.includes(word)) score += 1;
            if (negative.includes(word)) score -= 1;
        });

        // Normalize to [-1, 1] range
        const maxScore = Math.max(words.length, 1);
        return Math.max(-1, Math.min(1, score / Math.sqrt(maxScore)));
    """;

{% endmacro %}
