Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997420;
	b=U3l6QXj9i63VwCw5uR0LwUf4GwGC1NTXE55wtFkVV+c6r9Ah8zbXtLA9KwWmcV7/ChqK
	 rS5qdy/ujn+H7UhuHOD8Eicijzmu/RgE6Inoef5GOSP1so6MnGuR4FSWyFWrehCNowMqL
	 iGDIPYJTyARG2ndpRMg+CpF3dYVBz7I96EwwQo7H87VhwjGCTYHbQc7uqJUkpyZPefTpJ
	 imEaHreFNQE4MyUcS3YLrp5Vyj7d0IsUUm3O22+/23oS1H1wgBiVg5zvQ8Ye4x1b28YHj
	 wuDiIYC9fOiKKhXJbPegl5d4xL5KfMxDvqY6QJ7fACyAw6CHKXUePI6+cYYA3u6FEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xKg7+z4ITw2ZZLGiDBaUxbwxfRRlDFOhlKvuivypz30=;
	b=jhEwj7r9l8ntCyMPWCn/SyJ8AGICM/p1WKv2TBwE+qLfCnCHXnwl3EaTHsJBTHK92XJ0
	 CYw5EazvcWeZRecziwrY+MxTVw8vIl/UFh2P176zD/NmtccxltYf0qgKfoGl/8BFR0Sm3
	 gAKkmYmChup8NBoLRx+yEF0QvtrGDTxMzVrkLHM3dghx2EG3+flF3CUlq3Ty0FTapFnKe
	 LgCTOzCUvwtNw7Okv3cq5crTE3GKrtkI/ahnbVmZn9129cGSfNWLJLPvNcDIaBKgoZO4I
	 FA4ZlBnezIDW1CR34hqaH5J/p9/nJf+CxDwAyhS4bxZ9pnDONOs1lq4dg+A7jqufMqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reXN7COF;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1FB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reXN7COF
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so1369350eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997419; x=1797602219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKg7+z4ITw2ZZLGiDBaUxbwxfRRlDFOhlKvuivypz30=;
        b=reXN7COFimWQRo3yEaQ4ML8mg29nWSPD4DoHpsfcgIDzOGIdnZ7kJvjyml6/65M4gk
         wcVX0Zulxdvj/SJYM6Qv27u7b560zJbQ883H2dxdl4FdcHNFaibDtvBBUmTkjkRjsM/g
         e2wCtEXSP6p+BW8ANLdsEY3oTJD+HEvklBcRIo4e+c1UgNsWp/DDjDY1LhDU5BxQj2Zh
         Wdvk9ebo/oAzZTtlixfndue5+3kc6RihI5FFUo5/Vu0xLC+dRzFu11GTlG+A1p07+rxx
         BqFCuHnhodK6pK//KxzoeUoyXZ9b6W2974PITPkCQW66vPey02cgPcewIsMcj7ltI+DI
         AnVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997419; x=1797602219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKg7+z4ITw2ZZLGiDBaUxbwxfRRlDFOhlKvuivypz30=;
        b=sxOk5JJTQcZFmBSbBp5gHL79O7TwwPgIDNnJnwrCO9KfZbppY9CZW/0EjJ2zJe1fPR
         VQ7Pmm0sh9j88jm9rsvpq64KQ5KJsJSiSf4ENhyKXJORCzgdeId7+pAS8E07j1f35lQ8
         oZgSZMVF6idVcPFlsQx/+NRgReGyPfBTlTMxPZS8PDfKIW9uIxqt3dLZ9LF/pcm3FHlN
         +Owbh11wmaJMGabLXnrk4vzDYA1Xl2yiP1A63zqpRE/6ivBU+nVbDBZIzGwa6i1J4RLl
         Ke4H2pxQlbQOWBqZ27GMzq5/0dVIm3jS6TicuVdMQLxX7/CxogOZO6YTt41W/sDcfyRi
         gWRw==
X-Forwarded-Encrypted: i=1; AL+hErEv4RnSEKXOfjkhzYvGLJlZSvXvKSkjTR/DZGdF12wet6LLIU08Ck3Vt3+rQn50RO6QFkv+wuNKyPigVw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/aaYDWFSx4tMrD/mHKbGmN13ISTluZPBe3cDOZdfm7u9WRUTU
	Ey2FesVbZPiWSJDETBFB76ZIQ931KfENEt0mVkVZDlC17P3p7XJf0fQH
X-Gm-Gg: AZFdTZc/3P2NjDkq42iwL5TSHjtDoGYHGTg5sq94piiVtCgvn9wfYalnuZJQzT2b6Kw
	fGGn7BWF5OxBoRwW9QJkwWnFxXVJCT5yzvglEz+oC1ee+nt15xGAg0ZQK1JbIH2IffrdOKZvoTW
	XtCsH7YYJw6FAAUiBMI+xyzeCV1lzM6BlOjVFmXseRq0+ugfB/mEpRd3MbDqA8obdTSnBRxmCmf
	yzGfNF37D3wElN9Kwdnroq2vPA5tk647ZgvxhApPequSauTaxZRPeSmZzNy7E1NVjNhsPQbFzMa
	KKTLSDrg8nBGWEVFsrVgj+KZqwfgEzzT6pWPdN/ZTJHD8R9mGndG9TdO2VoAbuqOMZsegVOhb3R
	MXJCvlqWPE78Eo36uWgJ8eGgQYE5v9E0iqSBH0NXJZfhKbiH5PytITAwqvgH+BcPpLi61eje1gy
	M2Y3ACUcbHPu8W3WzCERtuWev6m+Xx0pHJOLZ0MWbedLPfmXGxggmSMHL4NUS+PXAf8pf3GU0Yv
	rmLLmafFx5IzQa/ggb3gg59oqLi4H13KNXiYX/a06gg6RhNTxAv/rVpi6Wn0Y7P3J9PL9UOft+C
	g2z18XwWKrXD4gfH+MX4lQAjWBxKsuS5ZkEfIN7SrhP5ZMI4J7PZQh/ISyiREPuabmpkK5dd1MB
	uyDCtCwYhBIEOHtRSYo2xf1ElF0bi84ZqO4APJE1OOcY=
X-Received: by 2002:a05:7300:6d22:b0:389:aca0:ed41 with SMTP id 5a478bee46e88-389e3612174mr2804543eec.27.1796997419208;
        Fri, 11 Dec 2026 05:56:59 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:58 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 02/17] srcu: Let GP completion take a size-state snapshot
Date: Fri, 11 Dec 2026 21:56:15 +0800
Message-ID: <20261211135630.1294602-3-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

Allow callers holding both mutexes to pass a SMALL or BIG size state.
The existing wrapper requests a size-state load during completion.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
---
 kernel/rcu/srcutree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 1ab5a1cdc1635..16b1a6b677e13 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -974,6 +974,9 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 			srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, cpu), delay);
 }
 
+/* GP-end sentinel, outside the size-state range. */
+#define SRCU_GP_END_CURRENT_SIZE (-1)
+
 /*
  * Note the end of an SRCU grace period.  Initiates callback invocation
  * and starts a new grace period if needed.
@@ -982,8 +985,11 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * instead prevents more than one grace period from starting while we
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
+ *
+ * SRCU_GP_END_CURRENT_SIZE reads the current size here. The fastpath
+ * samples SMALL or BIG under both mutexes to avoid allocation.
  */
-static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -996,7 +1002,6 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	struct srcu_data *sdp;
 	unsigned long sgsne;
 	struct srcu_node *snp;
-	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!is_atomic) {
@@ -1022,7 +1027,8 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* A new grace period can start at this point.  But only one. */
 
 	/* Initiate callback invocation as needed. */
-	ss_state = smp_load_acquire(&sup->srcu_size_state);
+	if (ss_state < 0)
+		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
 		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
 					cbdelay);
@@ -1095,7 +1101,7 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* Prevent more than one additional grace period. */
 	if (!is_atomic)
 		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
-	__srcu_gp_end(ssp, is_atomic);
+	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
 }
 
 /*
-- 
2.43.0

