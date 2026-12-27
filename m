Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365854;
	b=ouf9g9BdT3a+YEoCTSK38Vpf9GgF/be0EOkZVdUi2kYfavnWkD0WacVV34ldAF3AJFvJ
	 lNe5YMrGLfUuaP008XcqcQhc/zBaXS+dKRdCMphXb+43VSVIVlosRXJ6AGsI3fRuXxGZa
	 6uhyFkF78NFM0V36H0jDBbo+/pnbr3Uu9baKzTKCseKgVs5yEdgMQm8k5/G7BaRaXsroJ
	 NA9NWwCjwmxRTkG4os6PUoM60FA6Wz279exPUZ0eNaLK7LjvD/Z4j3MVGxr3qykOeFABl
	 gRmJ39oj1qWu8sztjagZphWD5ELcRMq0Mzic7/iM1hkGb+cVH+sLA2moJ7/tSiSzwrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bXM8imS9JOiU6cLAeCJy6HxQbKEu7JIC7CAlqDOw0TE=;
	b=CEXyE5Y9ZRz3pG5CSVy8gfdqKuOYHesuk+Rl2YAx0dUDuoo1YfrwDHJmJlQnI3kx3Krm
	 AahqPN+Rb+duSkDWPx+gvrgw2sq0RS4oFeT1eXbOSHrQDr2FxCClzUC5frCblpCEGP5vR
	 ByoXLpWCFrWSuE+NbKoW747UcS67jMimLTlB0/Q6G8YFjDqwxNXfLfHT5hTmYAywPbEj0
	 lDpsgxU3NUpXEz13gr2AsZ2tJd8zzR5f9pKnGW2UBCRngCg+Y/YfnlT3hFDP68K/Ely0J
	 mCL4oSJkR+t8DVeoB2et5lLCYHhvRlapuOvPrBzQqpyCe2Mu/oeTcWEumqD5DK4OYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfoOLN+V;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F87606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfoOLN+V
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so1974741a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798365854; x=1798970654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bXM8imS9JOiU6cLAeCJy6HxQbKEu7JIC7CAlqDOw0TE=;
        b=UfoOLN+V1U8/tpyBcR1+tDUmcPcD+abkk55bwvIUMGbwAA2VGrbVkOo8GaR3ILa9ds
         zY095JjoUtNf7Rf7hb+xMLFZBACZWG91pGgNjAPo+L15ORC8D8x+gSkbG8yBJ4CQlcId
         STjziZAJOCXSxvW06lAl5KZmJY5IHQ5SrHOwqUZ00kTg8/Y+iLT8AC7MygPRcER0e5SD
         Cz8xfWetcpQWaBPlDNCO5kgF7iS6jIuPSJNMetd9H0fgOy8B6leKl7gQzP2raA+LAhUt
         AdcBtF0VNVE3wIwzuQGbMe7x4oFj1vf4whIUttiDG3sM+kG8aXDXVHQJrOdR6y7xGnUg
         Z/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365854; x=1798970654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bXM8imS9JOiU6cLAeCJy6HxQbKEu7JIC7CAlqDOw0TE=;
        b=kcK9dxNF395qzkjftBoc0b9KIbSzEotwpwtDN/9ErEQtHgv2kq26kcXElVDvOZAkoZ
         1wK0Nq8PF3m7EGEHul7x3v91IP9lzxUWBBnW3gV3JFy440M7M729S0nhIxTpyRex8Py6
         VPlDj3NNqykZTYeHAEdf1jsjqvPZb1cKxrP63ZOGLsfa4w5+N1OXxuB7PCfRUTlgXxFq
         zH6IS8h+EzMmRJRbCQmJ025qfOh6VGVYRKHHd/sb2iR/GMsxq0pDzdlU+J5H5aQ8CRGX
         ibYli/PdgG3GEM7zD2/NvmX5w1M4CINjwJyntrN0/G4Z4/dQrE3rePqwxaEEp7PqpRPJ
         V34A==
X-Forwarded-Encrypted: i=1; AL+hErHKwRnICIOEC9FwtQD6jhmxXpXsS2Tk8oqCC2pMCg+DnwhAwFNJyZsWwoAwvK/Qt7rw5Y64BHh1fzuNBiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Aw4/5bWJJ4/I6IXBu3+mxUFuj99lk2ACcHc/ydTo9atJ6Drq
	Q/6+Lf6L13UxfP723aqIDdUmutJx6fepaO0Qt5vAPGNB6MFluXjdzCo=
X-Gm-Gg: AZFdTZdurLxFNqJT6idnpuIEJEtV/oaUWXAjIbFfyCAx4yUuvWFMlrLEGleN+4PCFEv
	h7y4ErsFKy9THTL4Rk958B9LIqTpawyMZM4Yl8oic82lk0Zy41v1Wg5XfFALiB1ykBSGrQEiHca
	pdTcEhWxPTHsjZJTnH7+08CkcLThFYOXQMBeYvTJckiEiHaW4/vdeKxSU1pNIqkttt5MDhJKGHT
	WEtBZb6XdYPdj2BOlf4MIbe3S+HoqUtYNY1Frh/1U+OlQyfq+D2YV7/7NOu1Cbr4pB1j9Kq+iB2
	rsisBewziRYghevb9kedn7riS4PyG6l81wDmmXVmZOtfFUmoYol8qipW64Y+jbyIwD7wXKZVLA5
	L5ZP9S6Vu7Xyep7SgySGg0XKyrl3vhuYbjmuM2WWQyruCb26nxOCseK9m1E9R3HslHV/+Pf1fLO
	fBxkMjT5eUjSKbJhDe4nJgOmg8ZwPi5dCeCv+K76HnBLXywIYBxeHxwJMuquZC5hvOYrrR45Law
	simY+smJE1qh8C3xJLE5VuLKCfxjLkCnK44NxK+5IKDT3ujK9Q1xuZ+QMkqzO2FR6LR2iaK0MTb
	AznfhnVZMtSnQQEy3/Ku01XX5rjsP+1TtyimovwfM7JuFSsNOFxAV87oznPOOkiI
X-Received: by 2002:a17:90a:ec87:b0:3bb:e710:32f9 with SMTP id 98e67ed59e1d1-3bbe710343dmr10704791a91.27.1798365853753;
        Sun, 27 Dec 2026 02:04:13 -0800 (PST)
Received: from CONGTHANH ([2405:4802:1bb5:ee70:3585:ca11:b56c:b621])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm40921304a91.16.2026.12.27.02.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:04:12 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	Frank.Li@nxp.com,
	tzimmermann@suse.de,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] accel: ethosu: Read the NPU ID before configuring AXI
Date: Sun, 27 Dec 2026 17:04:04 +0700
Message-ID: <20261227100404.9310-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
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

ethosu_reset() uses the NPU ID to tell a U65 from a U85. On probe,
ethosu_init() can read the ID only after ethosu_device_resume() has
enabled the clocks, and that call already runs ethosu_reset(). A U65 is
then set up as a U85: AXILIMIT0 and AXILIMIT2 get the values meant for
MEM_ATTR0 and MEM_ATTR2.

They stay wrong until the next reset, normally the first runtime resume.
On i.MX93, an inference that reads its weights from SRAM hangs at the
first convolution if it is submitted before that:

  NPU sched timed out: NPU running, cmdstream offset 0x14c: 0x2

By default only a job soon after probe hits this, as the autosuspend
delay is 50 ms. With power/control set to "on" before probe, the settings
stay wrong until something else resets the NPU.

Read the ID register in ethosu_reset() if npu_info does not have the ID
yet.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
Tested on i.MX93 (Ethos-U65-256, MYIR MYD-LMX9X) with the driver of
mainline 204d9a62039b. First inference after loading the module, output
compared byte for byte, number of correct runs:

                                    without the patch   with it
  NPU not suspended since probe     0 of 15             15 of 15
  NPU suspended once                10 of 10            10 of 10

Of the 15, 10 had power/control "on" before probe and 5 the default
settings. Every failure is the timeout above. The driver of linux-fslc
7.3.9 gives the same four numbers.

In 10 more runs of four jobs each, with the unpatched driver loaded once
per run, the first job timed out and the next three were correct (30 of
30).

With the patch, both registers read back the U65 values after the first
job, a small copy, in 3000 of 3000 module reloads; without it, in 0 of 30.
On a kernel with KASAN, UBSAN and lockdep, 1000 reloads and 108 inferences
with the patch gave no report. Not tested on U85 hardware, where the
branch taken does not change.

Patch 1 of the v4 fixes series [1], not part of v5, suspends the NPU at
the end of probe. On an emulated U65 with that patch, the registers were
still wrong when power/control was "on" before probe, and right in the
other four sequences tried.

[1] https://lore.kernel.org/dri-devel/20261029-ethosu-fixes-v4-1-4aa25e22578e@kernel.org/

Tools: Used Claude (Anthropic) to spot this ordering bug during code
review and assist with drafting the patch, test scripts and text. I
reproduced the hang on my i.MX93 board, verified the register behavior
and edge cases, reviewed every line, and take full responsibility for
the patch.

 drivers/accel/ethosu/ethosu_device.h | 7 ++++++-
 drivers/accel/ethosu/ethosu_drv.c    | 7 +++++--
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/ethosu_device.h
index 1eca8590e68d..81d36f829c9b 100644
--- a/drivers/accel/ethosu/ethosu_device.h
+++ b/drivers/accel/ethosu/ethosu_device.h
@@ -221,9 +221,14 @@ struct ethosu_device {
 #define to_ethosu_device(drm_dev) \
 	((struct ethosu_device *)container_of(drm_dev, struct ethosu_device, base))
 
+static inline bool ethosu_id_is_u65(u32 id)
+{
+	return FIELD_GET(ID_ARCH_MAJOR_MASK, id) == 1;
+}
+
 static inline bool ethosu_is_u65(const struct ethosu_device *ethosudev)
 {
-	return FIELD_GET(ID_ARCH_MAJOR_MASK, ethosudev->npu_info.id) == 1;
+	return ethosu_id_is_u65(ethosudev->npu_info.id);
 }
 
 #endif
diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 4a24bbd2bb61..924c53f86cce 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -219,7 +219,7 @@ static const struct drm_driver ethosu_drm_driver = {
 static int ethosu_reset(struct ethosu_device *ethosudev)
 {
 	int ret;
-	u32 reg;
+	u32 id, reg;
 
 	writel_relaxed(RESET_PENDING_CSL, ethosudev->regs + NPU_REG_RESET);
 	ret = readl_poll_timeout(ethosudev->regs + NPU_REG_STATUS, reg,
@@ -233,12 +233,15 @@ static int ethosu_reset(struct ethosu_device *ethosudev)
 			 readl_relaxed(ethosudev->regs + NPU_REG_PROT));
 	}
 
+	/* The first reset comes before ethosu_init() has filled in npu_info */
+	id = ethosudev->npu_info.id ?: readl_relaxed(ethosudev->regs + NPU_REG_ID);
+
 	/*
 	 * Assign region 2 (SRAM) to AXI M0 (AXILIMIT0),
 	 * everything else to AXI M1 (AXILIMIT2)
 	 */
 	writel_relaxed(0x0000aa8a, ethosudev->regs + NPU_REG_REGIONCFG);
-	if (ethosu_is_u65(ethosudev)) {
+	if (ethosu_id_is_u65(id)) {
 		writel_relaxed(U65_SRAM_AXI_LIMIT_CFG, ethosudev->regs + NPU_REG_AXILIMIT0);
 		writel_relaxed(U65_DRAM_AXI_LIMIT_CFG, ethosudev->regs + NPU_REG_AXILIMIT2);
 	} else {
