Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404995;
	b=3bNrS26YAzComBhFujpqBHOi9REu447vFGtIvJYYs73KkhvjLRxV/nEI1MnXsewGnX/M
	 51eyHx2f2dWvxcgNfRFeUJDlubi1pWBfBTzI0BBr0saWkcP0eUyHWbdHoDiJgKkGM9oMp
	 DtbJNnpu7vYcmVSbUm9Y5iNXWsc6PLiA0JbEnig+oNAHTKOxEM8SaRUl75TQjcgiQmG2p
	 YW+vHD1FWyvsqFlQckWdobf1sp3M/COy/J7snz+GZ5EfSYlUfMuTArbZ3d2E8AsfWtihL
	 vY2W80MR8TplHoygAGVT0ldNhq3Jvk878KAwzC8I7mNcwt3tnDv6tZBJLL/1bZqQM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404995;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=alOto9GI9PhDhTXgWMtGIxCdhcUw7hmvu1kS71SPMdI=;
	b=VPbTsGzE68aT0+ldqsVJ7xVQ3hs6HrZtCS2hWptbZELoquoYEe0x96vCZOZFNDvuVsRx
	 DIiCwyE0m32wnnNBnngwbb+5F2ta76hVI9qVJYmzlGoABamdLDQEHBpJIpJDNM4aJXuhi
	 cjthY2N2B3BC6DvMZuKeznOLE0qI/knqOvUmujvYMcogxLKrWRQau/R50m52z+Q5AAayp
	 W3f8XrPnqG3gyF/4eUfgc7/OmEKHkhL9CLf19mXcQg1bjXqSNTkJVfzGFTKALbs4GdFLT
	 3AA2gLHsxa7YH6w4PXT1ON70yQuM2axP0R3JF0wyn9DM+vtQ4V/xVaDV3Yewxk5dLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rJ4UvSHQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="m/bOi2GY";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59518606A337;
	Fri,  4 Dec 2026 17:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59518606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rJ4UvSHQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=m/bOi2GY
Date: Fri, 04 Dec 2026 17:23:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796404992;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=alOto9GI9PhDhTXgWMtGIxCdhcUw7hmvu1kS71SPMdI=;
	b=rJ4UvSHQRtXV6xgRX35jrB4qfOr/+NiejGqCqSh6Ms2DUoTq12wdJAH65ahLnxUAjgSUIH
	f6KIwAWMTQwoMpucXmeDLT2FDhemntLxFz9QaKwHgHdGEqWpUknKmq2XSQvTFi9Q5hHRPX
	Ggq1jiAj25PYcAaYQKWQClKIGNeodqz8U/x73p4vxVo013FwcGH1BxyoRCc6GKslxaG4z1
	6r1OZqTZYvC+R41I8ps7KvByRq/HvJzZxfxsSLtFde0OG0jns3VPphaeWFFqWTcFCnwIEl
	X9oW28MHyFD2CwSKBAcwr1CMchW7cpb53ZwiCE9kxl3njjafCDoalv9Q+Oj5qw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796404992;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=alOto9GI9PhDhTXgWMtGIxCdhcUw7hmvu1kS71SPMdI=;
	b=m/bOi2GYBbcSQH3ekytZ3AU6gvWwwaLJuGcrcIZPOxH53xmHjAqRprQlQD2qet4RDjQrKz
	2It/sDetbCdlKPCQ==
From: "tip-bot2 for Dominik Maier" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/core: Check perf_allow_kernel() in
 PERF_EVENT_IOC_SET_FILTER
Cc: Steven Rostedt <rostedt@goodmis.org>, Dominik Maier <dmnk@google.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261124180611.75836-1-dmnk@google.com>
References: <20261124180611.75836-1-dmnk@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179640499090.2082270.5018264336743492352.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     93b6683eb12e466bdbf0593365de595757d01e37
Gitweb:        https://git.kernel.org/tip/93b6683eb12e466bdbf0593365de595757d=
01e37
Author:        Dominik Maier <dmnk@google.com>
AuthorDate:    Tue, 24 Nov 2026 18:06:11=20
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Fri, 04 Dec 2026 18:18:15 +01:00

perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER

Under perf_event_paranoid =3D 2, an unprivileged caller can open a
task-scoped counting trace event (including tracepoints and tracefs
uprobes) with attr.exclude_kernel =3D 1 and attach trace event filters via
PERF_EVENT_IOC_SET_FILTER without passing perf_allow_kernel(). Trace
event filter predicates are parsed by create_filter() and support kernel
symbol and address matching (such as the .function modifier), exposing
kernel address information to callers that are not allowed kernel
profiling.

Require perf_allow_kernel() before applying trace event filters in
perf_event_set_filter().

Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Dominik Maier <dmnk@google.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261124180611.75836-1-dmnk@google.com
---
 kernel/events/core.c | 36 +++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 366fca0..45c3de7 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12369,22 +12369,28 @@ static int perf_event_set_filter(struct perf_event =
*event, void __user *arg)
=20
 #ifdef CONFIG_EVENT_TRACING
 	if (perf_event_is_tracing(event)) {
-		struct perf_event_context *ctx =3D event->ctx;
+		ret =3D perf_allow_kernel();
+		if (!ret) {
+			struct perf_event_context *ctx =3D event->ctx;
=20
-		/*
-		 * Beware, here be dragons!!
-		 *
-		 * the tracepoint muck will deadlock against ctx->mutex, but
-		 * the tracepoint stuff does not actually need it. So
-		 * temporarily drop ctx->mutex. As per perf_event_ctx_lock() we
-		 * already have a reference on ctx.
-		 *
-		 * This can result in event getting moved to a different ctx,
-		 * but that does not affect the tracepoint state.
-		 */
-		mutex_unlock(&ctx->mutex);
-		ret =3D ftrace_profile_set_filter(event, event->attr.config, filter_str);
-		mutex_lock(&ctx->mutex);
+			/*
+			 * Beware, here be dragons!!
+			 *
+			 * the tracepoint muck will deadlock against ctx->mutex,
+			 * but the tracepoint stuff does not actually need it.
+			 * So temporarily drop ctx->mutex. As per
+			 * perf_event_ctx_lock() we already have a reference on
+			 * ctx.
+			 *
+			 * This can result in event getting moved to a different
+			 * ctx, but that does not affect the tracepoint state.
+			 */
+			mutex_unlock(&ctx->mutex);
+			ret =3D ftrace_profile_set_filter(event,
+							event->attr.config,
+							filter_str);
+			mutex_lock(&ctx->mutex);
+		}
 	} else
 #endif
 	if (has_addr_filter(event))
