Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142036;
	b=Um1xAkyIocH6UlJuhHpYbC4cOq/PwtIo9PBAz6G80X3lI99cWBu5SCjguQikDnkkCcEW
	 2AjmNPFJKPnWmaTd5FgLLipQ4iDMouZwi86C323MU1g1XByatbCf0isHQcM4Uvv0PWAvt
	 mBSJ/nQ8JfOVQrKAWGFzf87buTTiOnv0MiFPmTkljVwywC93BjZRNH6RWfX2XvTUe3WAy
	 BIRV5Xafb9hw8dNayijaSqkQvG5riNBO3S3tk9Il0qci46DSkRhLKSxFFNpJFh1sC4oCJ
	 LCIZqZeZhYvTrLiIPMQp/V/PFgT/Y9MCBnPkyLT3bzqMQ0gut4Z28lAvxxNVE3FT+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v/2FXzQans2aBmyp+WY1CGmqNHUS26rhZmTJHWLfIhE=;
	b=MSatslMUKjzGBa3peS/M2dFNpnxKc5m9ypO2bK4GZLcjJx09OUocVugETByCLfyJ7Zwf
	 SLSyRefQ6kOcCc5ezLbaXhEJXqKBkdyA2LWsUW1F2b1Cy+/Bel4ilnX/RrEvTADFqKJsM
	 RtPPWiTLJuxDEAHUgPb45/SyIpM4IvwD7VeShrHsffEP0eIHphtgrqj7ldDdf+aGHW2VN
	 go0uqmXcHw1RXOJYbYcS3tuqpJ6HP8i1SbyU7xE7rxhjXdGt4sInFpLKqoPtIsiFVxCs6
	 33fiNLzceEWMsDqQq0MKzkdwuASuQmoqpoib33TTM7KcPt0Cf4JyRrf0s1MEUfn/new==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdWe79bc;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0F2606A6A8
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0F2606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdWe79bc
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso12013045eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142036; x=1796746836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/2FXzQans2aBmyp+WY1CGmqNHUS26rhZmTJHWLfIhE=;
        b=VdWe79bcyqaQRdSjmEy07mj0jNGPV1vNwE1qfT43nSdj9bFZzLHkF/Cef5c8VLx5CD
         O121rmKff9J5m7dT92yDosKpzjkCW1+0Mfv9CT9UggHAfeLP6JnFuBTcDwSCQCXFnlCu
         plJ0WL9Dij8MaTms7iA21dKTKyKt4cuV8CiP2kLH+OkLS0ZgYEaxWk6EaxUeqwc3MlwI
         7tDSTeZyMxspdfAeymJ0tWoJ8w9iJNj/pEjwXWu9s21BqNLGvZjpjJe9ausAWxaHCuRA
         8BYbJV79d91SGAHSSd5ppekl6Gk+I7kTGhBVFZvXVFTQ9eCGP4AF9TA87CJwW5bcBPXM
         v0Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142036; x=1796746836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v/2FXzQans2aBmyp+WY1CGmqNHUS26rhZmTJHWLfIhE=;
        b=cwi0zUqCsCqwQ1bvC7nmHKH+5yXHyI5r1mar2l6FoUVjxYfgii5tugS4NJFq4T2nA5
         as0cb56WsHYOPKK5+XLOJaGWveaXGHolCD1Vj/UVggjbu1FYiqcY17vCvi9JMPQNVqUF
         B6evvp+QRPYzrSlxRuNwEl+0J4aepYz0ggN6i17I58F/6/MLE/kUtnrVx1/imeAbVXBK
         W+umfhiyBj2dcN0i3NKFX7YXaUAXgl3GRCBSchVrxAvDa/Vfo4kLv0M4As8ru86gl2fS
         ksj4eBnIZc3+aTo+RYaK2yfzgd1hXuS8WqBSwdK3LprsFxFjnCPEnsuKtEl/AEZVBjlJ
         3Mhw==
X-Forwarded-Encrypted: i=1; AL+hErHaE5nxzpp36MvP11D1bOYQ0n26M/2HuwZ3KxyJS71wXY5K6Q5jTKsi3VdkY5bs6zoLabgAwb6aBaq7y6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NIdFpPStPUuUAlam1HsauXjQi4tFVs6XfzHguZ3VbkoZvCOEV
	jaOBHCR6UTmBosCutT23B10WGM8drDY1Refc2nS0dfGbFDZybUO5eSvh
X-Gm-Gg: AZFdTZf8WTvZHuf7cVlzhs0hM3e7q1dBsDFuUljUbYaQ3nWCuxnaYt2cFK7txqMEPgl
	rtwn5vqLBxqBNGtfO7zXB+iT7G2cvn//36Q2VfjVgpOljKklfl5qY3HNSmVb4mjayquOkNwgrjy
	B3KcnN9XKqVxWuOE02eGbbX8plcq2aeM534uRLIHFcH9VqX3gS/t5tRe5pOQTBYnE22PNNag9LL
	TsV+KxqIAnfcMBRiOY0pTn12lVZmNocleAiZE2dYtFtdCF5ouCMluaBR6cZiA/0HPmnAfuBvt4t
	3/debDLjBSQc6xpxinoAqszh7tOF6SFvbgY7UnxFdNDIAHmGHX6oq9wqgnBxjSlSUBeJr+iqO8f
	3XZVtuN+qMbsBskNU+c6mRK/GJpcZo8Qc9fn/S8/Jtub46QXJBMAN8ENR9vzw27y4rCHkV6Liaj
	YUvS99jCbmetxzdV7N83esW3Umfoqr/y812nr6sk4kLW4iBgFW7xEBNOUkJQZ2JZTl8dpeUNbog
	GhxpElZ4fEMciYQFIDkaTwNN8v7MdRt4dUYMzfN71GplbcJ+oD9s5ze0PglLO6xPjIWYHeYgT1Y
	qhYDHF7AgkfuWf0jj8BPoZ5088EY7x6f7ZZnBQx5kegD7xzeswRWTNOGPCMjcXPyaSgemfQGvY0
	Al1Q/+DPvkL0nCnNZCt32pbbgVqbb
X-Received: by 2002:a05:693c:69dc:b0:386:aff0:6109 with SMTP id 5a478bee46e88-386aff061f8mr28209086eec.2.1796142035146;
        Tue, 01 Dec 2026 08:20:35 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:34 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 17/17] rcutorture: Document directed SRCU NMI tests
Date: Wed,  2 Dec 2026 00:18:15 +0800
Message-ID: <20261201161815.1637481-18-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Describe the idle and loaded workloads and reader-flavor matrix.
Explain how to read ver and wgps in a burst. Note that irqsave
readers require task context and are not exercised from NMI.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 Documentation/RCU/torture.rst | 49 +++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index d6fcc900ccab..791774698440 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -349,6 +349,55 @@ console log for close-call analysis.
 Observe fastpath hits separately.  To check autonomous callback
 progress, observe completion before the cleanup barrier.
 
+For a synchronous expedited update, ``rcutorture.gp_exp_burst=N`` is
+the per-iteration limit of waits when the writer selects the
+synchronous expedited operation.  ``ver`` counts completed update
+iterations and ``wgps`` counts completed synchronous waits.  Choose a
+statistics interval that accommodates stutter and slow readers.
+
+An idle-biased NMI reader run can add the following boot arguments to the
+ordinary expedited example::
+
+    rcutorture.gp_exp_burst=64 rcutorture.nreaders=0
+    rcutorture.nfakewriters=0 rcutorture.n_up_down=0
+    rcutorture.read_exit_burst=0 rcutorture.fwd_progress=0
+    rcutorture.irqreader=0 rcutorture.stutter=0 rcutorture.n_barrier_cbs=0
+
+Keep a loaded run with task readers and callbacks enabled.  Test reader
+flavors separately.  The atomic cases exercise a separate updater.
+
+.. list-table:: Directed SRCU NMI coverage
+   :header-rows: 1
+
+   * - Case
+     - Configuration and workload
+     - NMI checker mode
+   * - Ordinary expedited
+     - Flavor 0x2; SMALL and BIG; NEED_SRCU_NMI_SAFE disabled and enabled
+     - both
+   * - FAST fallback
+     - Flavor 0x4; PROVE_RCU disabled; synchronous expedited updates
+     - both
+   * - FAST_UPDOWN fallback
+     - Flavor 0x8; PROVE_RCU disabled; NMI readers unsupported
+     - calls
+   * - Atomic regression
+     - Flavor 0x10; atomic_irqsave=0 and 1; both counter implementations
+     - readers
+   * - Tiny atomic regression
+     - SRCU-T; flavor 0x10; atomic_irqsave=1; PREEMPTION enabled
+     - readers
+
+Keep task readers enabled to exercise the irqsave variant.  NMI
+readers always use the plain atomic API.  A ``readers`` PASS with
+no task readers validates only the NMI atomic reader, not the
+irqsave variant.
+
+On x86, toggle ``CONFIG_FORCE_NEED_SRCU_NMI_SAFE`` to exercise
+``this_cpu_inc()`` and atomic increments.  Verify ``CONFIG_NEED_SRCU_NMI_SAFE``
+in the built configuration.  FAST readers have a different ordering
+contract and fall back to the worker.
+
 For the PMU-off control, rerun kvm.sh with ``-cpu host,pmu=off`` and a
 fresh ``--datestamp``.  If torture reports SUCCESS, expect a zero-count
 summary and SKIP from the coverage checker.
-- 
2.43.0

