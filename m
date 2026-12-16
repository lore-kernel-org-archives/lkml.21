Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414538;
	b=vCopeN/hrRY/q3lYhBlEhZYGvlGxulugoKXJJzR5SN5hnryKw1hChak4pwprOBpGbHqL
	 LN9JFvAj+YwNWdh2eTDkhGuyi7f/e0KbwhulzcDioGJILnXKXIjygujTfgkQqNQdX5lbq
	 SMSfCk8NRQBmpsRtScW/qc8Ud2Q6VjbAd8PxMAwJaHBBG4n3Ysu9CPU3ITxhDU0CkkQOa
	 CNd4pDXRdz58QlBP6Vu82TgFWzMZGqzpJL/EUhmrHGMFagNZ6Lg+YIb1ITR8LdRasWy/b
	 vg76exlyf8IyjECHISd+3cXZOhnQDRhR3fE4IK7HtBu5DWBa5nxvyj5Nz2F/eNwYKbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
	b=kF3p7YsVxEiRquXq3HUxNYrWFiN6PZ2jDR/bHdNilHrRqcem1k20znyUPQU+Dc2zTNPw
	 8FVkOhaYzeDjmb2kNyOiXWevdYfA8I2hEXZeZNdooYacmeavcy1Ka0eW/1Rqobfnz0+Kc
	 yqQJqcSY6xDFV8euWh+aEjphqT3P/6+LduBPQqAg5AGBCm+7CqjzQMIRJH+awAlF5ocfx
	 v2jyspp5z6kBeKFYqeVBF4ArPHsbqoB/rzeaiNOcSUeDp/s8q7KRngz/kTka/Ao03yfIs
	 iTD4wSFnRSPcDBlvkPL5zeG9n5nFEKsKOUdrMSIzpXWAPftKxhLglQg6lz1lJvqrmMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJvdxgXK;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000C1606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 000C1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJvdxgXK
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso965922a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414537; x=1798019337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
        b=CJvdxgXKzAxn/Ps66nkOzAsSXlX/LnoP89DyrI6f3ECSRIwlL7cpaXNE1hhzIbpKRI
         WHm1PeyPfn+dF/zu9DZVCsWAE3nM3oplArWXc+LUCFlLkZPHWKFkgRtO9AzH4hiafJMZ
         URegl74iwjPoZQitfbRLTgB9bW7rEBGucdJ9fnhKlJTgAFa2i/p+4q9B975k82ycFjEr
         Knpgs6GARy4LkzHXlxtgcA7cdNYYpRkcpclUmRm8ZjRNhRrypkN6PsHYaaxfzO4fkpJM
         CGaKJGgshsJRj/njYSqaYBhK1bXeLByQ/yYc9mwUIGjHJzimRkb9/VTljOLmKzRB1aUv
         vqXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414537; x=1798019337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
        b=mm+Af8WLjVBD8f3/fFsn80xwJgkKysb9er7T1I0XBvQRwwRVVg4DpW1JdG+AjbT27o
         o72Al5c47CLEZ0FPVUoxBX7/b5iJ4+fiuiCnD9189zGcA7JRkpYm6z00UM9oUmZ6m+Ej
         2fNodoSNOXC5ebyWBVBi/VIeDYpCcUPCDxqJUnLO6tld3CUDOc9c6Scm1EPXeHSPUkkI
         bwDYfwmDj7UnWIhYGoaLewoIG14ROGSGiEkBfUCmy7nYGPu98SI1U+ZWj4XCkABjZq/N
         zgS6k8L1utEphJvY8HDbGW4q4xhLR8Knq1dRxXCCe60uTv955qt8/FI9rm6a6DYjbkCP
         3NSw==
X-Forwarded-Encrypted: i=1; AL+hErEEjbgbAM/OzhWOtcK0s0grkMUoGFoTsqX8Djfe3S7R+BbNsdjKSkixxdziOlEamwJZJZud4Br8IwQQggU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDvDlxsup8W0AQL8IBDFJ/yemAmu/hmYxQo6OB+27N5SI4YBsJ
	BSzT5XJoxDvLEqcRUGEnwwEg8on/QKRSLopdHjKTLoGT91dZmnq+Esd8
X-Gm-Gg: AZFdTZfO37y/7Uwpl3i5620t7Kc+/TxwAkupFcfKQAPpMJz9rfRHrgqMHhTLqTYFoHQ
	16Zo4cz68Etbas8V6XF03/wEl2bsrZ2mTEwtTg7u8bZegadUYEKZr10CfPG1ePkuc7NCG+/fsb5
	sKuvFvOEk2JHH3RRskerG+KFqEmIG01kyzyvxQMbl/3oNQaQzsi12HtXD0XjiQMtrlyXHkR/55F
	i+Yuh7v1aXsL6vSRHRyeae5hvzMF2fzsjIfsDB1FAO8zagwdNLQcL47AIpnf9EwAG0boyx+xVkj
	TPQfBXsWoKC3cOkl10NRYTi6luYjIM2JO5Og/WPCaWapL6AXMohgksczwSvMG302pFHTU7hJWH0
	9frChC0nF9lwI//yzJm+KNH5U2RJdy6rAqrHytWdjO0nOvIBgXuf/aNTNZcAdHDpJPtMkKc1XwL
	Nvzy/64koXr6oS6WKMQEKEkKvGDhg312KsWTZV0RKWabIomuMuCX/kRiVW87iV6+AvocpurEKt5
	bEP8vnYELdHRCe4hGaAFuXv67DJVH8ByBplmZnVTBYoplzEiAv+BLb4qp9fnBZrvl77X3dp4QSd
	anDFTeJMIehfDjq2ULwmXndBzk55bl6mdmQXK4LGIooZLiX4VqY8RqlUeBP79v0=
X-Received: by 2002:a17:90b:580b:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b94ca43d6bmr1359909a91.58.1797414537379;
        Wed, 16 Dec 2026 01:48:57 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38b2sm43059105ad.10.2026.12.16.01.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:48:56 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Xin Yin <yinxin_1989@aliyun.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Wed, 16 Dec 2026 17:48:40 +0800
Message-ID: <20261216094840.149097-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

meson_mx_sdhc_irq() is registered as the primary IRQ handler and reads
ICTL and ISTA through the regmap before waking the threaded handler.
On PREEMPT_RT a threaded IRQ handler runs in a kworker with sleeping
allowed, but the primary handler runs in hardirq context, where the
regmap access takes the regmap spinlock_t, which is a sleeping lock on
PREEMPT_RT and causes an invalid wait context.

The handler only checks status bits and wakes the IRQ thread, so it can
run entirely in the threaded handler.  Register the IRQ with a NULL
primary handler so all IRQ handling, including the regmap accesses,
runs in the threaded handler where sleeping is allowed.

Drop the raw-spinlock regmap configuration introduced earlier: with all
regmap accesses in the threaded handler the generic sleeping regmap
lock is safe, as requested by Martin Blumenstingl.

This was found by static analysis; no runtime trace is available and no
Meson SDHC hardware was available for runtime testing.  The
meson-mx-sdhc-mmc object was built with COMPILE_TEST=y and
CONFIG_PREEMPT_RT=y under W=1 without warnings, and checkpatch.pl
--strict is clean.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Merge the primary IRQ handler into the threaded handler and request
  the IRQ with a NULL primary handler (Sebastian Andrzej Siewior).

Changes in v3:
- Drop .use_raw_spinlock from the regmap config: with a NULL primary
  handler all regmap accesses run in the threaded handler, so the
  generic sleeping regmap lock is safe (Martin Blumenstingl).

Link: https://lore.kernel.org/all/20261210070207.367475-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com/

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 31 ++++++++++------------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..aef00aec1d16 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -534,11 +534,11 @@ static u32 meson_mx_sdhc_read_response(struct meson_mx_sdhc_host *host, u8 idx)
 	return val;
 }
 
-static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
+static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 {
-	struct meson_mx_sdhc_host *host = data;
-	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	struct meson_mx_sdhc_host *host = irq_data;
+	struct mmc_command *cmd;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +546,10 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	cmd = host->cmd;
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +569,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 		dev_dbg(mmc_dev(host->mmc), "CMD%d error, ISTA: 0x%08x\n",
 			cmd->opcode, ista);
 
-	return IRQ_WAKE_THREAD;
-}
-
-static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
-{
-	struct meson_mx_sdhc_host *host = irq_data;
-	struct mmc_command *cmd;
-	u32 val;
-
-	cmd = host->cmd;
-	if (WARN_ON(!cmd))
-		return IRQ_HANDLED;
-
 	if (cmd->data && !cmd->data->error) {
 		if (!host->platform->hardware_flush_all_cmds &&
 		    cmd->data->flags & MMC_DATA_READ) {
@@ -833,9 +824,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL,
+					meson_mx_sdhc_irq_thread,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 
-- 
2.43.0

