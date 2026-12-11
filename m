Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009819;
	b=NN0o1zDvPfhobZFC7M17rFOKBk/rVxLj9jgRkKU38aaDpgmFw/ghLdXTIgOWhyQ+VBnm
	 3hmUJBv8WhWelMQGtSZwuVw2KpLb7c8ploxuvWrscAhFQ832h9OoKa6oiY0Md1NJovB1c
	 HYpahdqOxPWmAAFwgluLO2K+fkCILYX0+lON3/QekK3d/HSiSia+hqHOnrg7ZbiJsVh14
	 5husumFWgeh2Ou2vDS2R8xOn5KwVkxZNwQkVWyiSnKn7116ZYoKtU4cScG7E3GF26/sK5
	 DgDABSI7IebfLYKgMwmHvLcOBMc1JXrAAiCXJ9yfjtb5MUZNqrkjAfGfuSDBtQJBHqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Xbp49KonWWnq2lyCcMMeESY0U69maLXsqRn/b0xdcTQ=;
	b=Z1Zz91K2KbYBjgjoLCHb8mo7P7Y20yOM+LnncLKJxFjlucsy8uDLUHmMaEuur52BScof
	 9zX6Vwr8znptpsx1JIIyMYL6qUu/78pCItmI8SiVZNP/aEiaL5RLIS08nyBwzyOfAoYim
	 Ws+tAu3/5Dy0oCqJGMWrQQxkuXLO9G9/0A05M/sXvGZv3T6Mbbt0u9hRzligEZ7kCkM/v
	 JOj7Dp5gHdWfRBwDBzeNk1tlSHlKtuUVr1AEMYRcbC6ZlbQ7JeDwhw6kcOe6OkJk50F2R
	 v8Ld2yaftY/BgkRGC+++HLv6yepUWiXPE7NurOILMeaP30lKiAazk8Ndb3+n30tbPMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UCxexAWv;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2F5606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2F5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UCxexAWv
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd652c0385bso990075a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009818; x=1797614618; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xbp49KonWWnq2lyCcMMeESY0U69maLXsqRn/b0xdcTQ=;
        b=UCxexAWvKF8d4iIJT3H88nOuJ0JiQIrzuaS2eNaIxMv2HocRpNbxKJ3gNTOjkjlJlX
         FJ6p95QMQEBmVuB0KF5XLRZsDId9Ui8sMiMgn0JIGzcpYsxapuFXF3MrtksK9SIjoLEO
         F4311SMnaHNjL/Ny0qC2WxfmcF5B4aszE9ID+2fsN/hY8YfuqzULRaVedq26biZycvqg
         nI+lEOBKKMrEYPxj8tuheV6+HWdpbpZZkrS1W0p8ircWCnPX+87q/AUZf89lm3rtKt5e
         05tzHrIwR+TC6LjEbQfYXsEo+CJhUBaGwjpWKv4cCzXFRgcVPLoH/EFs7hhig5JG2Q2n
         sgmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009818; x=1797614618;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xbp49KonWWnq2lyCcMMeESY0U69maLXsqRn/b0xdcTQ=;
        b=xiDj8MBoufH1Qp54Gnh3UvOWu/q3v0OwAbzL+zSuvEqbGKYzu/2wlrwd7CRqKl+nuV
         43jhaJtAV9YwZGqm6ziX2912CZnTNB15sR20/ev/v9RGRRFLA252DcRMwq+BZBwrQ00D
         85Z/WGiQA4lr0yX5chAVb+OZ+tC8qORoDPOngT4na2Y62uwiKIJGEekx91YtehmrS2WK
         Lsf40GZhQZyVHmqlO6Gt5S/TnOdO0vV+HhPWTNkDR4xrxR9R0CfvSnuJZmP00sYdrLu8
         xSls16jo5Q4zeBF7F/uvC411zsFIszJIQg+41FGnGitK8376f3xqYYjYog67Zm51zq4y
         OJrg==
X-Forwarded-Encrypted: i=1; AL+hErFm0XnbL9gRF7x0CU3EE1YH4/SYR6t0l7lH86M8EP9g2cbeH7BAOd3Iz4wLK+MiHn6SvTX/Qp3vjtp/rzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sP3E+LV8zse1BtLMeWjtarAjoCYzCqwgAHOmHN+zwMATtuSoW
	dvbrs89VpKRK1qilAGGrK6pr7zQW26PNbRyOhGwGrl6cFWiWcjFWj2PMGrdzS5eNxMvZZXCDR8h
	09WWelEfjg9TygOrGE9CPjg==
X-Received: from pgcle5-n1.prod.google.com ([2002:a05:6a02:8b85:10b0:cd6:23e7:ad7a])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3282:b0:3eb:b31f:3558 with SMTP id adf61e73a8af0-41f316764b9mr3414147637.32.1797009818397;
 Fri, 11 Dec 2026 09:23:38 -0800 (PST)
Date: Fri, 11 Dec 2026 17:23:32 +0000
In-Reply-To: <20261211172333.888319-1-ericchancf@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211172333.888319-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211172333.888319-3-ericchancf@google.com>
Subject: [PATCH v3 2/3] coresight: catu: Add missing dev_pm_ops to AMBA driver
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When atclk support was added to the CATU driver, atclk was enabled in
__catu_probe() and managed in catu_runtime_suspend()/catu_runtime_resume().
While catu_platform_driver hooks up catu_dev_pm_ops, the AMBA catu_driver
does not set .pm.

Although the AMBA bus already manages apb_pclk during runtime PM
transitions, atclk is not managed by the AMBA bus and is therefore left
enabled when CATU devices are probed via the AMBA bus.

Move catu_driver below catu_platform_driver and set .pm = &catu_dev_pm_ops.

Fixes: 5483624effea ("coresight: catu: Support atclk")
Cc: stable@vger.kernel.org
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Eric Chan <ericchancf@google.com>
---
 drivers/hwtracing/coresight/coresight-catu.c | 21 ++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-catu.c b/drivers/hwtracing/coresight/coresight-catu.c
index d1f9c89dfeee..f420000f3280 100644
--- a/drivers/hwtracing/coresight/coresight-catu.c
+++ b/drivers/hwtracing/coresight/coresight-catu.c
@@ -612,16 +612,6 @@ static const struct amba_id catu_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, catu_ids);
 
-static struct amba_driver catu_driver = {
-	.drv = {
-		.name			= "coresight-catu",
-		.suppress_bind_attrs	= true,
-	},
-	.probe				= catu_probe,
-	.remove				= catu_remove,
-	.id_table			= catu_ids,
-};
-
 static int catu_platform_probe(struct platform_device *pdev)
 {
 	struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -702,6 +692,17 @@ static struct platform_driver catu_platform_driver = {
 	},
 };
 
+static struct amba_driver catu_driver = {
+	.drv = {
+		.name			= "coresight-catu",
+		.pm			= &catu_dev_pm_ops,
+		.suppress_bind_attrs	= true,
+	},
+	.probe				= catu_probe,
+	.remove				= catu_remove,
+	.id_table			= catu_ids,
+};
+
 static int __init catu_init(void)
 {
 	int ret;
-- 
2.56.1.987.g2ec0ab4260-goog

