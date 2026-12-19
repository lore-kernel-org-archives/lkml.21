Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681950;
	b=gcipanoZsO77HIrN+zJ0UhmuSOPmdIQppfkKJZYv0cy8n4pC0sV1YMF4BGeBpxWPI37W
	 Ok5jq3JFztUxGHWjKmD4DkabkSZV7h7VqQqM8+3zo3WMAUxDuhUnZaSoxMr+zLtzsxJ7j
	 Ta9DMbPQ6Qhd4WnhCNXWtqpj2VDousxG/2KOykxA2JulcYBeWzvAWM+cr4AkkQCLI1eRv
	 27sOkaeffgzWK1S4jKEQgLLUzP77XmLUqCLOAhqmG6DcNPOjzXX7C8fFYmIiRIAY3gvUW
	 uNT7M8GLDizNEkmtKyYLJYxYlRLG80E51BevgEeoNjkW+Hwu834bcz89zbB93cDsAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681950;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=G6kBKlhWAt3nAWEqjF2UCs094hOdbEfLgtAdlaRcHns=;
	b=2ziyI/577lHgo+02VBXblrOpT24Lf5HT0m4G4r4UiAXxhtLfQ27NhOilVHBm2NZAWy0j
	 pdA5EEY1LDDLoFXwXtcftni5GZWGhKAD/h9PIRoVbSStR4TXKDvvXzhUchIFjsab0s321
	 jgOCnsErQltvv624I6NK2LK7oFwIGvy4DeI2eKdqN1a7sYZ+wujvDhvrsQppLQKnE0M9W
	 yjb1HVE+kK/ZHa41tX1bU7WvROxJ5v6VGjr2yH3GmhcvDp0ncgHhoDdtIQLRR1da491eZ
	 sneq02NBaf4wSmLA9eTw3Hx7JvwXSPSTV04jj6NwW3EZ7Jok6RuhOWSN+5mxk65rx6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2dcunCh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588DC606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2dcunCh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3366F1F000DA;
	Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681950;
	bh=G6kBKlhWAt3nAWEqjF2UCs094hOdbEfLgtAdlaRcHns=;
	h=Date:From:To:Cc:Subject:References;
	b=g2dcunChZcnwx5wQECETJ3OhkFth85ffP/CgKAk9N/BL3RZXgxgsHu4Wns7ALQM0o
	 IOmrQXiYFTqsLr4ATmXK8FYW/xKWYuQnH0AfqKw+X2qVO29/QTuuAcNvPL/Nl8ZP/Q
	 +kKQ04za68oIp4X6dgYz1EbayXc8AKRH7eEX0eKAR+4JMQsrQesAfghebH4uIh+geS
	 SOoZhBfwgt8QysC9W3iB1J+Pn51fVPLmFNP7qAjvDvTwCM0eCDLSfhD7JhrbtvZnqw
	 1rJnFtorUnNbbDOr0cVtgpjZMiE1KctAOmshzE4VG2hkU3qOuQ/TsLNRLNn/RfBx+G
	 OR+fvM2kIfWdA==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetC9-00000006Miy-1jDA;
	Sat, 19 Dec 2026 07:05:49 -0500
Message-ID: <20261219120549.224957236@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:27 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Song Liu <song@kernel.org>
Subject: [for-next][PATCH 03/16] tracing: Make the tracing_gen_ctx helpers __always_inline
References: <20261219120524.122461600@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Song Liu <song@kernel.org>

tracing_gen_ctx() and tracing_gen_ctx_flags() are called by ftrace
callbacks before they take any recursion protection, for example
function_test_events_call() in kernel/trace/trace_events.c, which is
built with ftrace flags when CONFIG_FUNCTION_SELF_TRACING=y. They are
plain inline functions, so an out-of-line copy is untraced only because
inline implies notrace.

Make them __always_inline, which implies notrace. tracing_gen_ctx_dec()
is not called that early, but make it __always_inline too, for
consistency. No functional change.

Link: https://patch.msgid.link/20261208212023.2149318-18-song@kernel.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 include/linux/trace_events.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 793fc1d7030a..78965b78e5ef 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -204,13 +204,13 @@ enum trace_flag_type {
 	TRACE_FLAG_BH_OFF		= 0x80,
 };
 
-static inline unsigned int tracing_gen_ctx_flags(unsigned long irqflags)
+static __always_inline unsigned int tracing_gen_ctx_flags(unsigned long irqflags)
 {
 	unsigned int irq_status = irqs_disabled_flags(irqflags) ?
 		TRACE_FLAG_IRQS_OFF : 0;
 	return tracing_gen_ctx_irq_test(irq_status);
 }
-static inline unsigned int tracing_gen_ctx(void)
+static __always_inline unsigned int tracing_gen_ctx(void)
 {
 	unsigned long irqflags;
 
@@ -218,7 +218,7 @@ static inline unsigned int tracing_gen_ctx(void)
 	return tracing_gen_ctx_flags(irqflags);
 }
 
-static inline unsigned int tracing_gen_ctx_dec(void)
+static __always_inline unsigned int tracing_gen_ctx_dec(void)
 {
 	unsigned int trace_ctx;
 
-- 
2.53.0
