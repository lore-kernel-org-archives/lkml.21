Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844545;
	b=u3hFy8K5nx8cRiAYUnjTyfHuMsnsF0uEDmgm8pl/J/XzxDk388d1jelGX+3Z1FgEOlu7
	 5W97WyAHGvcQEL4Ex85RceAmffJpVN5CpUvslQ3XoXupxOaXvnZW1DfV1emHeb8vY5ByX
	 Kh5q9+iDKERJHZ8STj6nKP4pwNDOK3xOyhNgp3b0CdSTw0LRM030oJafVd725O0fB4LsI
	 5H+2uFSALMXDZYV8dKqyHJ/7MvGNQRmaHZtdSE6wumXU8tKdyhGwsCxROigjHewlJxOyg
	 hsz4mWKSavyCV+yyimjeO6xZYFy/SOIsatX/bWUZtDwPVupTrSkn5oYGzdlyJNL0wEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
	b=ElddhqjhYtJxT82W+yas2IRW8zoFuqs6IYkcHsOGbIPLzWMSRot916p4VrDc1cr4K0ap
	 BxjmyR9YzYVtlfYXU0XXGWbakW4cLxkgPNOOHFsdD2gYS5vVDS0yDwNYPKbJxVOI+0ODK
	 f2KmyDTyl4Xda0YNe3WAvxswaLdnedRKMBgqxZSqUfzjOepHrK0MDIJAUa0StGaAnVTgC
	 EDZHQ6RHiJ386DMny0jqfuBX/e9YTbRHfVoD7sWPo/h0KQ0K7X0fYymJ1GVFU+A4usRmY
	 IFdu0zqX8AneVHQiuasFFbgNjOGWB0Jhn+RyQ6m6YLLlP06w4EMh16Gek3Nl3U6uFSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd7eR6eJ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B66A606A6BC
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B66A606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd7eR6eJ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so735506f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844544; x=1798449344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=Rd7eR6eJlaRz3c5tF72cp6IPnzPjCw0oC7bWXZpTL+d6N9vnjEXtDTkWbjnKvwbC9V
         UBf3xyI2+Ybh1N3XEN6WaEMCu8vFBL6vfvJAiE7mc1S/hZEeBpRHxiOaA4xoQzd+qf/v
         ZIHZ2oeiKsgg69rrBdiGTwd0z67hk1chs0Johus8V3nWxBuQzBz6weqEHZTMo+DuxVUn
         2fehVQP2nAJ7ulgN1t5rqvE+VUil0uJlfGZir9WoR2Rcvv49JSeR7Wo4sv7nBecAmQI/
         BmAR9xeN/3GnCaU4TWF++KVLLPQkWmsin1C7kFhRz78SbPQzPgWdnUjo9P0CMpDv1vPS
         Pr+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844544; x=1798449344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=FytKjJ8xrwdf4PumW4d9hwWfWtaW2t9XH6dvCJx3uiw5QXFKHj941dZ8oE16Y5VSlU
         4EQA0X3oI5MoW84tdn13l55qeGIKrfDWZB7VXjevGlsCKit4Vv6UErAQJBzCac5V19bz
         qddCn0nTq73roMJxPSQyYZ/hYh7rL395sv3ZY38JzTuDJ5fp3ITlOFrkF3x+llLSAG33
         uZAPIZAs1JBgmAgDrfi3SKnG4WgIDNU1zSpHuGjqO6/tkfcv56VsPihztmNs0mBe8yNb
         PEW7CpIxWQluxQIiyijPsmBHswa4hv1AnZYjpSg08lvuldKrWc+0htRdd08WyG3qdmax
         5ozw==
X-Gm-Message-State: AB4q+uFII7MGoOneLWFvHGR7i5mtXscz0LmYJe9QEY5J/ACP4R/UydQ3
	LptPYD5HWemmhJNDFoRSSMK1kZ/KYR4/ezlYP1zUdnqV3q03Bxg7G6DPdbH/zEuv
X-Gm-Gg: AZFdTZcYuosoWWIOs+3uWNN8vx3hUURVCa8gCoJS2gUealOdlDMpWbm/tWRGNIO2O3Q
	BCZhvEN9MeeNawyPxnQY0cZfQ371LPxS1DVCwcW+SwVLukCd022wXlcF6DtlfA0JogQXWQySKlm
	VZ9Lpxzq6JsjEjOGk1GTHq6bemOgXiKvg+qzQ2PwAtvi+MWclAgtBvY/ByhJXqpZ+C0Gh/sjyDP
	MyaJR68lteyHCuCSMgKVKJhCTNzBldOkK6ScI3wPSRAb341PZqlNRagaEVqC0dgqU3Z9BIrkti8
	JlZurZksexdXz97YIjDspM4ETKKvPGCOg66AQFNpkud1bpQAp3WAIdPwWAlk1NZSxx9hS/vMpqO
	BEwGez+9n5Ug4Uq+iv91gwA2V5UPkzaLE9qGaGHVgv0o5XIQcUdA+rlsFtmhWTr6N5RboYMjLDk
	kuurg5zCemVujdDA4VdM6qM8aR+4g9LfoM4OtKm3ht9N1/xdAjmT6/ZScbwRr3WCf0L8Q44XzXa
	wFuUi7G3ItCCmRKAHZ78B2ZKb6vJpzyi2jJZWrzsQt4oj/5kkAsBwgYMsAHNDvF0NIOBOO2gYqj
	VQ4VuFzl01jMCzqiWE6n5lA5Cox9pPLTaAONE1odu849NysExPagApTqPPxCw9xnnngBYmcHosU
	3Nqna18PgxuT7/iKwCd7BwSTe+v8ajMXI8vSkLI8m6g==
X-Received: by 2002:a05:6000:2005:b0:4ef:a36f:ce5b with SMTP id ffacd0b85a97d-4efa36fd4edmr7165815f8f.15.1797844543830;
        Mon, 21 Dec 2026 01:15:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:43 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 06/09] accel: rocket: Count the RK3568 command stream in single entries
Date: Mon, 21 Dec 2026 10:15:35 +0100
Message-Id: <20261221091538.17135-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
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
index 6ab62b08d..c0ac7afc6 100644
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
index 39c5f43d8..64efd74a5 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -287,11 +287,13 @@ static void rocket_remove(struct platform_device *pdev)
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
index 83b74aff2..851166af4 100644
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

