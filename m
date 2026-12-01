Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090037;
	b=L4xHPPDMWHpkDl96IZT2aLw8RcTrVZIpm3lwNKqDVQlRHVllOPs281W4pIzGeQ3+B6Gl
	 2yekNKdwTEsVsgwsbXX1XJEu3GpVj2vtKQOsOxgjQQSTl6HU2bIuiOw/Ax30CqIR6ef2h
	 1dg0OcSKDPdXC+P5fRJkf/nTOPIm24FvW4e8kt7zbj7oy4nGd49BLIVILWo0Y8qtHYkQQ
	 rBAQ0Z02UvzxZFy6K+37n9nUCDlej7SHMUz1gxxCV5ovyceh2bsBsw3s27H5/8NK7TNqC
	 gkh9Ruidw4bCVwLyESYZe5WzJcE2VvbkjYDUfx1DgrQW2VZbK+jNgkws3bPwv0Fjt9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=;
	b=HsXlWiKj/lHxr+NQMU8TitCyUWYwWfhF5decGKzVHx1gwifLaan6xRr5niQqNhrM0Qw9
	 9BmEYt4uS0UTk6Hqesm6K7f0OPzQoeTyyA6qXjrkdgicvYgMA43fQH7xBKaBe6tzGoiwH
	 PuAl7RpqI/7BzFPAmkP9i+l+Hc+pSbOHlNM36thGND5wRHuDM3635R3b6UoS3P+ip2QRI
	 EZppvjkyWUVOLlbs0ZmsVDu9sm19LBdGpNjvioAQhUkz7+ZJMNM7vUq9jMFL/AaoHmg1q
	 lDMV9JPN2E3/+CaYkRqXg9y60JV8Cs4rYtQ5oO9lE7HYIrbpKeMg736h7ztVW7etC9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve0Ip6c6;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D36F606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D36F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve0Ip6c6
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so101948035e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090035; x=1796694835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=;
        b=ve0Ip6c6PuXmLXAgnm5kOT7IL6ePfhNpyzEJX7lDYHywUTBGFUi1Y/IQhbuFdxyEQC
         Y66NzSqnJ477zD6cbPfIcnEQCVrr5+XjzPvZSePYoS1dXTzQQk/+S6awYNF8PrPuFNSu
         aS7BuuAZfMezG7hjRM6gNWwPbZrMasd7Li5wWT4G/1CXrEFHriy4CWXUlcoMXgNByaBW
         5MyxcYUtw/KfVgBiBLw5lkZqXyxvtdj9WxCOC3ZajcRGVegRcudCEHwp2mDMrgT71PSn
         rqHiIt3DAOyK/E9xIlS85dA3RP+ifBaYX0n26GxI8naym4XyezDUe6I+61aazg3nNbMK
         3dGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090035; x=1796694835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=;
        b=aqKahaly6+tSFDwLSfr9UikSRPHxwNcHSqgnSENgyw95QMkAdLeq+0g4KMPzyE4dW5
         OMH+8zYUwKiIcKyNi38KX6rgbR1t8IJbyNoFRSiZsu7l1KOVc2O4ierPU44lU8rnC2HS
         cv7QNf3JbiDihhLo/41rO/c34lbuiPUzxQDfIyhNXDi8JPf8qbnvQhOXhLoiouaozxzW
         jdF4tAoqr74ijIHWCSkLEF5nYdNczylQ8cZKpmxOkJC9pdDD5mjb0pwNQID/rBZY/RL9
         GA9QpHvXO7a+iK/P2FX9tCcyWpzH1bxAYz+yKNqayGrqz5AZA8yWgu6x84WiPXD0CdL9
         Ow5A==
X-Forwarded-Encrypted: i=1; AL+hErH5Vbo2Q0GnO1xXNVCjAfbkIHftHZ9BfH43jvl8Cu1gxdVT2dz7YZiV0+S8dG0pnZ8xeT75QGe/xtYckPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WrhfiFnmkRDtAu09V3kROuR0fcivEaDoH0+jmBbQFvB5lDlkl
	hn4o3cKITO72xw89HCfmiWkMXPto/UXh3HDBMlcIVXqpWR7eiPy63s8T
X-Gm-Gg: AZFdTZfgCXufnf7KOVQlM7fGzIRHpHovbD0zLViiI2nLiRZ72gDEA100svIfHdXQbCB
	wU3fVKc8iPoIsOQDH8p3h8QCELAYBNrmLJAdsOswAFYMGptJ3OsV2P2KYqoMPRGhmNXtl5kGGIM
	HXKghHnkZAc/LwcRsJT3BRYwqWgPA85vvv2cxh1kmlyvk5JfDcFDg+gC9lwWwf5ttny/A9ulHLR
	4gUovoWYgC4AbFc4z0rly7ZTAN4A/Fz8UiH34pmJ3nzQ1rlkB2Gj92UPL9M3HD/0PtfKNn/YAyN
	7sHAKToSvjx2a0lpU8+giawRuON0WH5nirYmE/iT71sKrduAAsJRggnFEWCYkPHlBm46oejyrNI
	0Lw03eIdNfQ9F6gdTfBFIbMAqVeT3qw9Yy1ZkdUCrrkneyO1OoTbTJFhpZx6WojOYe3hJrO39H4
	aeFyc8n2GH73uWtLTVQu3MME2aWuP5jtfPKAvPv5ADY7+46EIvjTQDUDx/bNREFEtp3al3IT73j
	0ZY0eqv/Qmhy99Vlw9gckmYno3l2nxryv8sCS4iwIvyaUv+rgpGKFvrGX/8kmj60hFPKGdqAXb+
	prV4dvTZcraQpSkwmoqeQLH+HlzPKqEqpoDtxQ==
X-Received: by 2002:a05:600c:1384:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bb88816c44mr709797675e9.15.1796090035518;
        Mon, 30 Nov 2026 17:53:55 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:55 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [RFC PATCH v2 42/43] tracing: Use PAGE_SIZE_MIN/MAX in the uprobe check and undefsyms page
Date: Tue,  1 Dec 2026 01:52:14 +0000
Message-ID: <20261201015240.1017259-43-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in BUILD_BUG_ON() or as an array size or
alignment.

In trace_uprobe.c, MAX_UCB_BUFFER_SIZE is PAGE_SIZE, so the build check
against MAX_PROBE_EVENT_SIZE now uses PAGE_SIZE_MIN directly. In
undefsyms_base.c, size and align the static page[] with PAGE_SIZE_MAX;
the memset() keeps using the run-time PAGE_SIZE.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit f68b4569af533a62d3da83ffb3141256868d1c70)
---
 kernel/trace/trace_uprobe.c   | 2 +-
 kernel/trace/undefsyms_base.c | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_uprobe.c b/kernel/trace/trace_uprobe.c
index fb7991543db7..d7ae99294bd0 100644
--- a/kernel/trace/trace_uprobe.c
+++ b/kernel/trace/trace_uprobe.c
@@ -1019,7 +1019,7 @@ static struct uprobe_cpu_buffer *prepare_uprobe_buffer(struct trace_uprobe *tu,
 	ucb = uprobe_buffer_get();
 	ucb->dsize = tu->tp.size + dsize;
 
-	BUILD_BUG_ON(MAX_UCB_BUFFER_SIZE < MAX_PROBE_EVENT_SIZE);
+	BUILD_BUG_ON(PAGE_SIZE_MIN < MAX_PROBE_EVENT_SIZE);
 	if (WARN_ON_ONCE(ucb->dsize > MAX_UCB_BUFFER_SIZE)) {
 		ucb->dsize = MAX_UCB_BUFFER_SIZE;
 		dsize = MAX_UCB_BUFFER_SIZE - tu->tp.size;
diff --git a/kernel/trace/undefsyms_base.c b/kernel/trace/undefsyms_base.c
index 37310baf706b..01b4f1913d61 100644
--- a/kernel/trace/undefsyms_base.c
+++ b/kernel/trace/undefsyms_base.c
@@ -14,13 +14,14 @@
 
 void undefsyms_base(void *p, int n);
 
-static char page[PAGE_SIZE] __aligned(PAGE_SIZE);
+static char page[PAGE_SIZE_MAX] __aligned(PAGE_SIZE_MAX);
 
 void undefsyms_base(void *p, int n)
 {
 	char buffer[256] = { 0 };
 	u32 u = 0;
 
+	/* PAGE_SIZE may be a variable, which the hypervisor provides */
 	memset((char * volatile)page, 8, PAGE_SIZE);
 	memset((char * volatile)buffer, 8, sizeof(buffer));
 	memcpy((void * volatile)p, buffer, sizeof(buffer));
