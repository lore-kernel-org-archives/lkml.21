Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016395;
	b=Wp4GUW1Ji4ZyVyWf2M2vLHs32HGKFKXtPy8VRyDEPwMd4tfO3kXabewxZ99ykuR5JIk8
	 oCzvgbhzlhG8g5SZUa8dpH1HTtrKFyYiqo3fcyC1iydiQOnbzRzGI5PX6ZjAoMzWEq0Oe
	 l15a1XOoot3lWbqikoKccFPCjyuA157g0Ma5J3/ILdrlvEWMkT/zE+Wpgm5vnOCTdKT2S
	 /6VgQ551jD6IsWf2eXAmLb4QWegxRg50gV7i2cYeG84WuP+D4mWzSPntOtLpgxAEDonla
	 ZCiEl2oXIbs6h032StDHiLMpuUeDfKEOIkf9rty+uqaoeGSY3eyZWlM5CZjqUrxY+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=H4qw54s01vKShr6TgnES0a27mwkY9MVYEutYgP7n8F4=;
	b=y/sMr6oo0z+oBCeKgIa1deupm5uav7Bl8LxdG5XQjmnTfRYTiZA+5VbVqLnspFOakXsl
	 tSSBOV8oTHWeUy8wPMvG6N+G/Ona3ge5v3Qxh4UXqt1X8iOQrzHGUTQ6kxHKlAMouoIjs
	 +IL0EHLf6iBtO1vmd1d5mHIGliIPXjXiivdR4eQ7+J0jQB+cIQ6N7H9Mf6JB/Ai9GvTVy
	 FRvnXbbZdRN0SVQuAY2U1R0dfL1Xebd653qby4XeYw+rMEKn2busoFAg4PGqFEXY/7p0I
	 +YEnPgzig54/l9cVWZdrsBP+Bn7MX8Ni2L1AJqyOHtYfz194j5uhnKEcGcDA+INDqsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="N/xnTt+H";
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCCF606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCCF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N/xnTt+H
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so795514a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016394; x=1797621194; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H4qw54s01vKShr6TgnES0a27mwkY9MVYEutYgP7n8F4=;
        b=N/xnTt+HMiUp5bKDJWvrFYYNOwuAdEjmCdv2OFm1/M22lG+6d1skeZ52xxV2dINrjt
         nKNrNbNM4+tjwjlm9W3UBCHrFWh/yJVaVg2jvy+WtktQDFts4rHa42qPWwYrNMIYedBO
         ahEHuHBFifdXSMgRC4ugZ+iStm0Ez84g3VxcKM6xLtGVCBJC54JAHzAYPMj99wz/Ty+g
         /UMUxyKAQIxW3iGRqSKznjfiSchLjY9ntMn7zkGXLeOQVzZ9l7/Il22sG2f+PfUQlX/N
         VzgvZhPrtPabx2VDGp80IGi/KLo4iN3WonDuzGnvoFJj1DCXe6Cdlt2+AHmQTxghJU7i
         TPHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016394; x=1797621194;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4qw54s01vKShr6TgnES0a27mwkY9MVYEutYgP7n8F4=;
        b=lwxnE2tgMxBo76qa/cCuq6bPKJr60NvpTlv/zuC9uLpQ7LXqJqaMVN/tAMJoiM80Pm
         wxsrAXkm+c4WAu7P+vnQ/NkwEEkOzkKgEzlECeTKSPhpAXQdaQbsknVA/kByBtGA563E
         arSJFZFpskwygfcnx1TQveAd6cqU8UFswibbzDM2cNsgjfTBr2au01IBfvdMuFbqRuYp
         biv3sai1oTc4r6vYQSXQ9DQAKXOn7x+YxyoafpOTcw49Dxiq/z6h/GIkDdgF4bsCsR6X
         WEm1/PxSuz0M+BOGroPOinNlfKTO1gu9b8gc7gXue7z5iYpyvsOsiMxdBrhC/yvluLsX
         yvyQ==
X-Forwarded-Encrypted: i=1; AL+hErGMB2DP2vAn2bbP3vL6akCIJnSxeQ1dZGpN2TPLd/gFMhvB/i0Y7H50hP5fqaXP3/bPDYZE6gpwnj6SBbw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AZUXmXn8IuRnqzrrhwe2zrL4rVpe7oeBvYAV73CiRbQbVLwAq
	SgxaYDFl7gjGGEXaVrX6itXaIFTSh5BLwYpkmtXiOI4UTrhlLhzHEp4NAM0EhFlKR7HZfyOJBkP
	+MieRva7ZZRK7RduX714psA==
X-Received: from pgin29-n2.prod.google.com ([2002:a05:6a02:879d:20b0:ce1:5921:fc59])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:2589:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-41f339d139dmr3957445637.51.1797016394443;
 Fri, 11 Dec 2026 11:13:14 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:10 +0000
In-Reply-To: <20261211191311.1121886-1-ericchancf@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211191311.1121886-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191311.1121886-2-ericchancf@google.com>
Subject: [PATCH 1/2] coresight: tmc: Support stop_on_flush in ETF link mode
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Currently stop_on_flush is handled in circular buffer (ETB/ETF sink)
and ETR modes, but not in ETF hardware FIFO (link) mode. Because
__tmc_etf_enable_hw() does not set FOnFlIn or StopOnFl, an ETF link
ignores FLUSHIN even when stop_on_flush is enabled.

Set TMC_FFCR_FON_FLIN and TMC_FFCR_STOP_ON_FLUSH in
__tmc_etf_enable_hw() when drvdata->stop_on_flush is set, so a
CTI-driven flush (such as a downstream sink-full trigger) can stop
upstream link ETFs and preserve their fill level. The default FFCR
value when stop_on_flush is 0 is unchanged.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etf.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etf.c b/drivers/hwtracing/coresight/coresight-tmc-etf.c
index 8882b1c4cdc0..c9493a96d8aa 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etf.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etf.c
@@ -108,6 +108,7 @@ static void tmc_etb_disable_hw(struct tmc_drvdata *drvdata)
 static int __tmc_etf_enable_hw(struct tmc_drvdata *drvdata)
 {
 	int rc = 0;
+	u32 ffcr;
 
 	CS_UNLOCK(drvdata->base);
 
@@ -121,8 +122,18 @@ static int __tmc_etf_enable_hw(struct tmc_drvdata *drvdata)
 	}
 
 	writel_relaxed(TMC_MODE_HARDWARE_FIFO, drvdata->base + TMC_MODE);
-	writel_relaxed(TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI,
-		       drvdata->base + TMC_FFCR);
+
+	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI;
+	/*
+	 * In hardware FIFO mode the ETF ignores FLUSHIN by default. When
+	 * stop_on_flush is set, also flush on FLUSHIN so that a CTI-driven
+	 * flush (e.g. routed from a sink-full event) stops the formatter and
+	 * preserves the latched buffer fill level in LBUFLEVEL.
+	 */
+	if (drvdata->stop_on_flush)
+		ffcr |= TMC_FFCR_FON_FLIN | TMC_FFCR_STOP_ON_FLUSH;
+	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
+
 	writel_relaxed(0x0, drvdata->base + TMC_BUFWM);
 	tmc_enable_hw(drvdata);
 
-- 
2.56.1.987.g2ec0ab4260-goog

