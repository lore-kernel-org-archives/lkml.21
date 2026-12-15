Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340959;
	b=p0dsS/Pho74owzGP66FIVpQiUdakdiM2QaUfYmzm4AO3As4fcDmLtSUn8CLcl8ZQZ4hg
	 HGUUW+L50ifv5TTCdmkEy8GFjgDKCNOCktGm7a594ehMD8koEhXD6cz5fVqN+9t/ZNkBc
	 B3Q5LY0K+E803vsWsTef2NAvAjTtXZLY2HQej6AYndhPsvMC1bGS081ynQNoI4D/0XGJn
	 Z4MloK25udB+oUVje9lEqGoQ0CqHgOZfH2gSm72ZqHAMbW9atam3ELPbm5gUZoFL9nrod
	 eTZSt5qKAmSJDCjwXOp4vcCcABFad06b0izC2rroCRcWaiXxNdx1juN5xKMo3HH0TWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YZvmUllYQDwZALkdVQeuyxHPQkzEVkjQDztnm1GVbdw=;
	b=QVB8Om9tniQSOIuV1ykHpOlFeBY4iHIX6w2XQYOSpN/iK83VCf0WezbXhlCUJOS8qJme
	 ZbCA7U6Ap5Lo/RWO/kX7gfbL6F1ab7PLoG7KwAXlsv4Qf5vGqSnBBSQWBfkF9XrAdUvNq
	 cI6372tpybs7ONrQjbYlJl8cbwIG82oPJkbdgQQKMTVYxypDcPw9GHNVyTzjOOU0VgiT4
	 ZHr4ZbCvheKhqCMAuLRqENw5Dk6mzU9vr4InOwlvusFsM+dvjaF5lTG0xEf5q7UbHmcEn
	 n4f7z7Q8uAEVb/soTtmnFWZv4lGyW6dLGhhI5CW3KIkd4V2L8uafgLj1KhtQQdPDNBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Kr6V/q2S";
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10449606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10449606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kr6V/q2S
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so882070a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340958; x=1797945758; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZvmUllYQDwZALkdVQeuyxHPQkzEVkjQDztnm1GVbdw=;
        b=Kr6V/q2SBzgmJBxktyQhDeqH6tAvJto487vIcpu7uy7uyzaQev6RBQav6V5uHzeDp8
         0K970MEytLD+0WrUJ+lAnZbzu9xM7pYTpFZb3lN1dv3c9oZE5HIqmzesc5TvhHcPKX2B
         lEKTxF39KpU+q2Wi2sA86CglG5/KK+UpaMvzCc8/gb/lD6dil9wkqIz6f/HmxG9z6DWi
         EYN9EpZH3EwFSoho7Nn+Li5x612rAMUAyyEOy2BVmvEpThnPXKhW7TZPDYpnXbYXePWD
         9G8G5vCNySVYbaC28N5CRX89SXjCkcLKNWubB0eS8G/FqBDxd1zLTu6wpTWluPsKuNIX
         mkgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340958; x=1797945758;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZvmUllYQDwZALkdVQeuyxHPQkzEVkjQDztnm1GVbdw=;
        b=MZQxDqMozwsH/enKGCtU2O9hr4NuCl5NUiptHklWuxHi1UalMQJu1NuciQIFlWm4J0
         NUlcfhUvWvKx8q+dnAoedEscQBCOUcyNKig3+Wdjbi5681PESYZU6mhTDneDA8+isX3L
         xZDB5YKZYpBLwt7rttU9tjsRyouOYy+FZqi7O7UkJ8o3DzgTti/vT2uDsKe7Krl7cU3R
         jX1S9N5yEBMUOQXWDMY7pIfEKczy3qnPoyYVP62sFaYIF8tW1UcCjt7UpxHHdt8MRPmj
         RJ1eqqFXwFilhMYiKnGZHAM4rJUH2LNkS8FkRw4Ma/gxQcMwn7txnnl+sPnSM1ld6BWf
         +9xQ==
X-Forwarded-Encrypted: i=1; AL+hErFqZDXNaNtBREZIeunab3WahWCYuFtgGDLCFgniVSnyLvdZDTRDeItNNuz4WYlGsjvGhcGw0ZC+Wu2+wsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG70qUkd+jjTbU3z49Arh+eVyHNLadiiU0e6cohyK6rsi1mnqtO
	CVBJBN+2qYwc5U/o0LnaI71OUPkFbKyOWyjcMnmcDexLxrnQhEANkNUN68BPqLVn6+gPsi8aofA
	X8LH6Pojy+WRRO8omvr2n1Q==
X-Received: from pgum13.prod.google.com ([2002:a65:6a0d:0:b0:ce1:ca72:f24c])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5583:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b8e9fdd183mr7775867a91.19.1797340958274;
 Tue, 15 Dec 2026 05:22:38 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:32 +0000
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-3-ericchancf@google.com>
Subject: [PATCH v2 2/3] coresight: tmc: Extract common sink enable helper
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Both __tmc_etb_enable_hw() and __tmc_etr_enable_hw() end with the same
sequence configuring TMC_FFCR (including optional stop_on_flush),
programming TMC_TRG, and calling tmc_enable_hw().

Extract this sequence into tmc_enable_hw_sink() in coresight-tmc-core.c
so existing sink enable paths and the upcoming ETS sink can share it.

No functional change.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 14 ++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc-etf.c  | 10 +---------
 drivers/hwtracing/coresight/coresight-tmc-etr.c  | 11 ++---------
 drivers/hwtracing/coresight/coresight-tmc.h      |  1 +
 4 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 2e67e4a6d963..585a0aaffa9a 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -71,6 +71,20 @@ void tmc_enable_hw(struct tmc_drvdata *drvdata)
 	writel_relaxed(TMC_CTL_CAPT_EN, drvdata->base + TMC_CTL);
 }
 
+void tmc_enable_hw_sink(struct tmc_drvdata *drvdata)
+{
+	u32 ffcr;
+
+	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
+	       TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
+	if (drvdata->stop_on_flush)
+		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
+	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
+
+	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
+	tmc_enable_hw(drvdata);
+}
+
 void tmc_disable_hw(struct tmc_drvdata *drvdata)
 {
 	writel_relaxed(0x0, drvdata->base + TMC_CTL);
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etf.c b/drivers/hwtracing/coresight/coresight-tmc-etf.c
index 8882b1c4cdc0..932f26fa7838 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etf.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etf.c
@@ -19,7 +19,6 @@ static int tmc_set_etf_buffer(struct coresight_device *csdev,
 static int __tmc_etb_enable_hw(struct tmc_drvdata *drvdata)
 {
 	int rc = 0;
-	u32 ffcr;
 
 	CS_UNLOCK(drvdata->base);
 
@@ -34,14 +33,7 @@ static int __tmc_etb_enable_hw(struct tmc_drvdata *drvdata)
 
 	writel_relaxed(TMC_MODE_CIRCULAR_BUFFER, drvdata->base + TMC_MODE);
 
-	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
-		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
-	if (drvdata->stop_on_flush)
-		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
-	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
-
-	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
-	tmc_enable_hw(drvdata);
+	tmc_enable_hw_sink(drvdata);
 
 	CS_LOCK(drvdata->base);
 	return rc;
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..9a2206ae5c1f 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1056,7 +1056,7 @@ static void tmc_sync_etr_buf(struct tmc_drvdata *drvdata)
 
 static int __tmc_etr_enable_hw(struct tmc_drvdata *drvdata)
 {
-	u32 axictl, sts, ffcr;
+	u32 axictl, sts;
 	struct etr_buf *etr_buf = drvdata->etr_buf;
 	int rc = 0;
 
@@ -1102,14 +1102,7 @@ static int __tmc_etr_enable_hw(struct tmc_drvdata *drvdata)
 		writel_relaxed(sts, drvdata->base + TMC_STS);
 	}
 
-	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
-		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
-	if (drvdata->stop_on_flush)
-		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
-	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
-
-	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
-	tmc_enable_hw(drvdata);
+	tmc_enable_hw_sink(drvdata);
 
 	CS_LOCK(drvdata->base);
 	return rc;
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 319a354ede9f..1dfed64c92a6 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -323,6 +323,7 @@ int tmc_wait_for_tmcready(struct tmc_drvdata *drvdata);
 void tmc_flush_and_stop(struct tmc_drvdata *drvdata);
 void tmc_enable_hw(struct tmc_drvdata *drvdata);
 void tmc_disable_hw(struct tmc_drvdata *drvdata);
+void tmc_enable_hw_sink(struct tmc_drvdata *drvdata);
 u32 tmc_get_memwidth_mask(struct tmc_drvdata *drvdata);
 int tmc_read_prepare_crashdata(struct tmc_drvdata *drvdata);
 
-- 
2.56.1.987.g2ec0ab4260-goog

