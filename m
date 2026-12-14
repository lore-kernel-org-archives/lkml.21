Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265917;
	b=0BBn9ulVkn3aMxpH3RqdzH0N5uWqQLAtAthSoQxiHZblBcUH+eZJrLc0QolvC6KIq8ZQ
	 DUriD6kaXLhTsJPlZasEAQmPovav/vwMYhKbWlev8FREDJZ+NlH7KsxGnZpsStyAxwibb
	 8Llx3cZC2JuQlG5NITSj8vP4WkjU+D9V/OpnW99WasLvSMyghMWc2dUT2Iaw4e+2/Rf0E
	 fpE3o6Xo8sV86yAliiJIQ4XvaclED09dcO01Axa+wDojSSDeRCiAk1Ba75ZvGEvzqtmnE
	 7ywzVPNRuIXrsnNLYdiuRdrpCRyeeE4q0KVmiVgpudod/P//1M3JFFUZ00RklQa+VuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265917;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OLXa0UjqkFnDOlWQM8UtXzvQJOJZMfLOkKulmy/mv3Y=;
	b=b/wqxuDhRhfNym/B3p0GL763sKcsQKIiuCkWS2x7zGXwfBSlSDfxCTwfCfe3XeXGtfmS
	 LLIo5YQKrP5ZGcqw19phpACeTXMCwB/Xl+/qYYFQAQb8O7Et6U+xtVeozfxVBn/N32H/E
	 PFudcvbQPoJK/FmnkQUlpTT1agnEi4Bw8eBKiFwp72XOwT0ov41KAtSgOvy4WXwryTcPJ
	 q4k1sJOYOqt4j7zPeDzJgvmYlmFzDc/DPvIsCL98PeUDku2byWSL0185hCLS9XPZNa9pn
	 49kz6HrQh5p9B41bwjyhszgWIBfh+Io+lVJnOXBdnuQsGY48lIna7WOHyN+OfqVeqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qz3RD9e6;
	arc=none smtp.remote-ip=95.215.58.81
Received: from mta1.migadu.com (out-81.mta1.migadu.com [95.215.58.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BCA606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04BCA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qz3RD9e6
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QI4U2kZpDyyDd++5NTO8JRYh74hUr3sMD72RdAF0ltM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265915; v=1; x=1797870715;
 b=Qz3RD9e6kXq7kux2Hjvq/XXIndG3qmXgn0t5lbFHpNLUpSNmsa2J/bVBAgAeltygeKgUzWT2
 fEJ5UmJkUF9dEsnOw4VbfUHPDxwAkda8W+tnnz3QFn/S9fTM/k94rmMJxI07BzPVQtdNx8ChW3f
 a3gNldIPqLl/hs/l4DSdkVTg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id af666d86e021cc2b;
	Mon, 14 Dec 2026 16:31:54 +0000
X-Mizu-Trace-ID: af666d86e021cc2b
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 11/15] rv: Add tlob model DOT file
Date: Tue, 15 Dec 2026 00:30:07 +0800
Message-Id: <1e2f69e125a03edfd43e5a3c7e360fa396e9ac5d.1797263673.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Wen Yang <wen.yang@linux.dev>

Add the Graphviz DOT specification of the tlob hybrid automaton to
tools/verification/models/.

The model has four states (stopped, running, waiting, sleeping) and six
events (start, stop, sleep, preempt, wakeup, switch_in).  A single clock
invariant, clk_elapsed <= BUDGET_NS(), holds in running, waiting and
sleeping; stopped has no invariant, hence no timer.

wakeup is a self-loop on running and waiting: a task that is already
queued can still be the target of a traced wakeup, either by waking
itself or through ttwu_runnable() while preempted, and neither case ends
the budget window.  stopped takes every scheduler event as a self-loop,
so a task keeps going through the scheduler between windows.

Suggested-by: Gabriele Monaco <gmonaco@redhat.com>
Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 tools/verification/models/tlob.dot | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 tools/verification/models/tlob.dot

diff --git a/tools/verification/models/tlob.dot b/tools/verification/models/tlob.dot
new file mode 100644
index 000000000000..41ab12b46be9
--- /dev/null
+++ b/tools/verification/models/tlob.dot
@@ -0,0 +1,27 @@
+digraph state_automaton {
+	center = true;
+	size = "7,11";
+	{node [shape = plaintext, style=invis, label=""] "__init_stopped"};
+	{node [shape = plaintext] "running"};
+	{node [shape = plaintext] "waiting"};
+	{node [shape = plaintext] "sleeping"};
+	{node [shape = ellipse] "stopped"};
+	"__init_stopped" -> "stopped";
+	"running"  [label = "running\nclk_elapsed <= BUDGET_NS()"];
+	"waiting"  [label = "waiting\nclk_elapsed <= BUDGET_NS()"];
+	"sleeping" [label = "sleeping\nclk_elapsed <= BUDGET_NS()"];
+	"stopped"  [label = "stopped", color = green3];
+	"running"  -> "sleeping" [ label = "sleep" ];
+	"running"  -> "waiting"  [ label = "preempt" ];
+	"running"  -> "running"  [ label = "wakeup" ];
+	"waiting"  -> "running"  [ label = "switch_in" ];
+	"waiting"  -> "waiting"  [ label = "wakeup" ];
+	"sleeping" -> "waiting"  [ label = "wakeup" ];
+	"running"  -> "stopped"  [ label = "stop" ];
+	"stopped"  -> "running"  [ label = "start;reset(clk_elapsed)" ];
+	"stopped"  -> "stopped"  [ label = "preempt\nsleep\nstop\nswitch_in\nwakeup" ];
+	{ rank = min ;
+		"__init_stopped";
+		"stopped";
+	}
+}
-- 
2.25.1

