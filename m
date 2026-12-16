Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408715;
	b=QdTwt6PsCREZlKRb+I8UkuyPdyjUrpLR2ceYlgfwQ1bdMqaM5uBZWmPbXtuss5U4nr1P
	 0BlNnkK5yF3Octhac/QbSiOUnwcYh3koPzcJTeFBlWxLbGM0gJuApEP+y+++lH4/4KEKa
	 ivX0slTWUpf/D5d7slVzUD/+AMFR4wubQXR2nuDlZM0YvhCPlrLUm5w6hyeRRsdcj5bVj
	 AJYGlqB0CujM+KmY6CetXRKQ+zXHs1Ng+ixTcDrKiV/er8m2Kcqm/WbjjImY1KIZA4wnV
	 569k5hjObdaruiBEY2vqR0T2OPuxOnhzeQ08uV+8pDUkqTsEoKjIUQcSRjsuMRX7yJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4UQUkU2oDQLTifJoufQG9ya43Wyh2RMsqtS8eJUQvWk=;
	b=3eDwfGZit+Ypg6Tk2aDEsHgedrm3GYDkvlsqmG1Tnto4V5CJNCLV0KXXeBEAtULhpu1h
	 3xuuP4wIkfhC2RLtSrSYKqdRDOvNVGPwg2YHmpvTfv4wb3vpT2ms0nUe6tREdcyDYd2KS
	 kk2z0PF0lom6TwVuA+yS9iIuq9icr/GT9U3R+NtW0gIHH/33Tic0fTrMCcWYhId4zJivD
	 EdcUP5Vnf9e9f1MKizQ2V3lfSTt0TB1wTJqxiBaEQiFoQG2zDq01DWmNNabee3iw68Ytn
	 BdUDrpUCeIbd82qTcC7jUytCqedqXijTH7I/Jj/gcyeLJ+KDpRUVaN7HTsJTPoIVI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/8CMNMn";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF5060A381A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF5060A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/8CMNMn
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso1286996f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408714; x=1798013514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UQUkU2oDQLTifJoufQG9ya43Wyh2RMsqtS8eJUQvWk=;
        b=R/8CMNMnoxxT+/Ch4geyOW++JvPFEi64G+IuXm2sE5hHuQtDnGIBQ5CzANwJZrAAwA
         fop+GxFID2kB9umw7Gd2SsN3uP/X5Ad/qBlsAUGSwY3zEkyUUiw0OKSydG69fPZ4GtUM
         TujvB5oEeRNKNs5jKDXLVsICzl1ryoujXb1hp88Yeh6/aNyy65iOPXAxTeuEOkcnP81R
         fttU5V8IT07Y8uWY0onD02IOqXPIIb4MF35y0P9iCUD/mLMGpbzCIKBSbadMJVp377D7
         cIcw/Q3ofmYStXsSmm3dEBQ9MhP97IzZoYIY0KSBan65j5qnNOp6Df1wkUfrMIVpy7E9
         NCBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408714; x=1798013514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4UQUkU2oDQLTifJoufQG9ya43Wyh2RMsqtS8eJUQvWk=;
        b=GfJgqeAfeus8m932hxgo8aXyUWN/rcVllovp9Um73OnC4cUhvos0JvR4X6Pk32N+NF
         +JhdBNg6NkU7u/wLUcrkmpHqIzPX2n9DKTcg9cRRLWRRxnkMRO2e2QtqK8j8pbMNfA6u
         ttDkNAqEzaE65vPXOpoEx41qyC+NOt3yd0oF61cbJ5RC3EQORKh40kNSuNRyddVB9xtD
         7GY1PmrJzXR7BHxle02kDOIqkp5V7zisDGfYTBLUSOJO6l0AzxtwLfSb76vOaydg5cs2
         Q7Q5aO8OismDa+5X+eClumUYQCtNr5nycTaRtpKkmNKz6+qdsp7l+zonzK+LFCH+/Nbn
         7MeQ==
X-Gm-Message-State: AB4q+uFtq6RnadobVgDL7dNkGgHju1t3guy5UZOO8NqXDl59vC2T+iLa
	LHSnHUya2ABZ8+e2hfLL1S2LboPE2KxumAd2jAwMYV4zxmliuWM4nbDbbXLdyu4X
X-Gm-Gg: AZFdTZdNZHaR+HBH0ki5Kd3QBpPFCGkFk7ucp7xPGHpHRzcCo4C5vLd1RxZMACVXiod
	KY6mtQVzvmTN5p4yUwQ+10mK+bmdJqxeQ3hrbqoUArtE9jIuXVgqsoawRo07Ag9tvjgsDHIF5F4
	IfFCKH4UQxTHHrictpo6qgXIW51bCdDq9TpUtvcLTfCHFjyhTTxEo2agytk6M49cJLiH8gpc3YI
	FQ2UbdjL57ETXFS5Ja8eFaRkxJgy2oFilWqvCZYLrI41Bdb25fRVRbe7OJrbb4DRRoER8ZcJBIN
	52+lIigBgWoyigbsXag4wwo/UkBiMb0Gb50+L/u1axehTjpzB36FX4RfTtB8BL9yUK/wXEtrAHV
	wv+vkKZcLfh8ZMyH0rlFa4goywnm6Tjs/kgxwNyELtt/XHJaeAhKR946DUboApquD1v0puQ18Is
	bhz6qZetKh8b8R9OmLPPPWBqjk1xKQv957iYfir7CrZoeBoZXeV0eSI/QswZZlmK34YDmEs3hBN
	haUFkdTUAatvtDXY6+kuHU4xz1AtHcWsRYoPpFu3D/1IGcMPYQTg0t7JEbKd7c35YYF2c5gZ8Xl
	jWRIaTiuvTuvvQDVHYW79u7QxOL0hCQoIuYm0C2WLOw8niSJszrI4YZZxz92mgdENlKj5tJ/z5E
	xvbmztRrqZhZkB6srMGCr
X-Received: by 2002:a05:6000:2886:b0:4b7:66fb:b098 with SMTP id ffacd0b85a97d-4ea7e41f07fmr2410425f8f.20.1797408713653;
        Wed, 16 Dec 2026 00:11:53 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:53 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Wed, 16 Dec 2026 09:11:40 +0100
Message-Id: <20261216081143.2332759-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged, and use it for the regcmd_count
sanity check as well: the PC_DATA_AMOUNT field holds
(regcmd_count + scale - 1) / scale - 1, so on RK3568 (scale 1) the
count is limited to 16 bits rather than 17.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  |  2 ++
 drivers/accel/rocket/rocket_job.c  | 22 +++++++++++++++-------
 3 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f950af2e6..88b6b0ee4 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_vm;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @pc_data_amount_scale: Number of 64-bit register commands per PC_DATA_AMOUNT
+ *                       unit: 2 on RK3588/RK3576, 1 on RK3568.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	unsigned int pc_data_amount_scale;
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index ac38dcde7..d07bc9c37 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -256,11 +256,13 @@ static void rocket_remove(struct platform_device *pdev)
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
 };
 
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 41c4065c4..464c5768f 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -24,10 +24,13 @@
 #define JOB_TIMEOUT_MS 500
 
 /*
- * The PC unit fetches two 64-bit register commands per pc_data_amount unit,
- * and the field holds (regcmd_count + 1) / 2 - 1.
+ * The PC unit fetches pc_data_amount_scale 64-bit register commands per
+ * PC_DATA_AMOUNT unit, and the field holds
+ * (regcmd_count + scale - 1) / scale - 1, so regcmd_count may be at most
+ * (PC_DATA_AMOUNT field size) * scale.
  */
-#define ROCKET_MAX_REGCMDS	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * 2U)
+#define ROCKET_MAX_REGCMDS(scale) \
+	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * (scale))
 
 /* Bits 3:0 of PC_BASE_ADDRESS hold the mode selection bit and reserved bits */
 #define ROCKET_REGCMD_ALIGN	16
@@ -73,6 +76,8 @@ rocket_copy_tasks(struct drm_device *dev,
 		  struct drm_rocket_job *job,
 		  struct rocket_job *rjob)
 {
+	const struct rocket_soc_data *soc_data = to_rocket_device(dev)->soc_data;
+	unsigned int max_regcmds;
 	int ret = 0;
 
 	if (job->task_struct_size < sizeof(struct drm_rocket_task))
@@ -106,9 +111,10 @@ rocket_copy_tasks(struct drm_device *dev,
 			goto fail;
 		}
 
-		if (task.regcmd_count > ROCKET_MAX_REGCMDS) {
+		max_regcmds = ROCKET_MAX_REGCMDS(soc_data->pc_data_amount_scale);
+		if (task.regcmd_count > max_regcmds) {
 			drm_dbg(dev, "regcmd_count field in drm_rocket_task should be <= %u.\n",
-				ROCKET_MAX_REGCMDS);
+				max_regcmds);
 			ret = -EINVAL;
 			goto fail;
 		}
@@ -135,7 +141,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -161,8 +167,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
 					    extra_bit);
 
 	rocket_pc_writel(core, BASE_ADDRESS, task->regcmd);
+	scale = core->soc_data->pc_data_amount_scale;
 	rocket_pc_writel(core, REGISTER_AMOUNTS,
-			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + 1) / 2 - 1));
+			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + scale - 1) /
+							    scale - 1));
 
 	rocket_pc_writel(core, INTERRUPT_MASK, PC_INTERRUPT_MASK_DPU_0 | PC_INTERRUPT_MASK_DPU_1);
 	rocket_pc_writel(core, INTERRUPT_CLEAR, PC_INTERRUPT_CLEAR_DPU_0 | PC_INTERRUPT_CLEAR_DPU_1);
-- 
2.39.5

