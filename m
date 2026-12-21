Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854231;
	b=DlKRoiraMyn2e/NJM/bPVpWEAK4CZM3itg84IXXERNazneNK/r9PyJL5XTWzpxH5v5fI
	 pQT+apo09qawGSb0Ej00hcUnIcJJGepSckRTCBtzZBO9E27GbnNDqHgDCCy3Gpwla8zfi
	 ZFjf5duiT5mr9EbuXeSUFs8hozKILhDkIpr5pso9UYOO9MygqhysIT+o3vNfdPi7x6atW
	 c+A6J/HN8dupskx0SixRRxDARLuvyKAqyLIim9XmdWe7AtRrx9DQJV5ltyy5FEJpJj7cQ
	 p4rAraxZd/JVkZRnwMIwVHEbR2lsiCrNewu36wyiIud6+gVxmv4yt9raEtQVmySJX4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
	b=kn/WGLzsCOCzt+Pw/AC+8rZLjyzziqV3qC6fKQoD1IuaBKI87Z4dbKPg30Oo5UK6HzOW
	 jYb11gW/PAc7Cbl94SA8zpX2NfNIozdsh2GNKT4zHsBiRWC7NVIK6xMlB03QlEvP2cWK/
	 z8IsNCInmM74J58CZk5EH/9nBZz893d78rWowteUlQFIEiazg4XJTpUKei3gZLNFBpYKf
	 Mn7OMWb35ZSF87qeYDSq3VFvV4DHWmHFryZ5IA70+ZKtPGCvqr51B5tUlpwKfxgS0O2eq
	 9VZnFrioCFbsE7f1LbqQpx15FsRbXrjJFKq28/ZUoonyT2qbVl1ubCjMQ5Oc7I7ofiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIRmjESE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B1960A2602
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B1960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIRmjESE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so31613525e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854229; x=1798459029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=hIRmjESE+a2QSyZ/Rmc958RsquO4O9o8UJa9ykeS7iPzuCeZFrihuimu8b2rTj7qp2
         xTICVsS5lcPZuQjhvqjE5mwP2SNsvXdJm2k7gdgyE0uxIKDU59SH/0ofox/xdFFjXlvg
         Oh+MqQWWkJDIVaKWnn8QapKOzZ/XjjW7qmeAmWO5hpSbAjSbPhfYZgCf5pJFLROiqQEh
         PywvQSEDzQvrWmOFt8L+cvVk6VfvmOB2RB7NGzvtGBp01gvTgGgR20ApGaxyXeZ9c5RE
         ooHYex7ZBT3lUzewyZfXGPdccPQhZW+ujObs3PafGI+Iu7vvICEDF8fEy3EKbRl6R8GA
         lpOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854229; x=1798459029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=Lz8cTiNkULWHYNJkPqBgM9MllHoOX3WLp1OUKhrQ1lNZDWcvpjGYTSB69FJF2IteRn
         Qux0NxTh8yHOsH4I4cmrFPur6dsxi0CP4/tvSnUeME7MIQ+mlvFGKsGnGNJFLte3V+5L
         UxjQ874ZWgZ137OE7lg5OBoqOAybu9dqlOf4HlY7JXg0H/ppZSQIj4xOBeQy0hin0KZd
         MeeiUgta7g2niOPtO9dr6rdg2J8lVHjK9THCPZMAzz5T3BCdgz6Y2qk5/WQ68HYoaTzl
         /QFpWVQihnYh4TGCIMwuvl/kMTkMFuuqOLeGHHkieatPGckiQDAfS4zuz3lwV5lA7onJ
         IRyg==
X-Gm-Message-State: AB4q+uE4vOHFDV1/NokPDORdGbu9jqbvfqty+0fPV++7kWiUwzE9el8Q
	GBh6iFwcS2iX3hmXkugsTvhN0yhXnOOsNqAz3ZopMJ31yCH4xfKKjMHbnadT/zHw
X-Gm-Gg: AZFdTZfOyE5KW3onJ7Ja4uNS5m/0bQeB8lOXpiUFqDP2cSJ46IC+yPzaBNAC2Nmw7ql
	Hs7BxOZ/HeChfuPxjadaGla0tvmllYz2GCIHdZWS00MTmNAD6MgbQgUl7qmCrfdlpMFrtp5Vzmu
	eUmTQzEnYoAPhW9RmF64cdsX6+aSJ/eWDak3wsk9VSeoX9ma8XNE77iu2kKHs3h06hO1ND9mzty
	UQcgTuxsN9LTLX6I+7PYpkqAvGbQiWEFvCKka0UbhasORULAt5gRcHZwjEOnFBR3IXKpv6F34FW
	hMkpp5KaCYGZrE/gp0QbtWdQWPjXtDleEP796FGE9PJQQHka5+8VDID0HptuViPS3tjWU3GoUEs
	IZo4JBfPE8Ydm5rsWhyu4/o12Ub6Y1BVnWGz43+emPXScMkBHr6N7B4rvul13+y9SF4BOuY06cF
	utOjpNk3hfdrzBc9Rs4iLaLdxKly+86FpV0YVSgEWjkpZj1vYCVwLmuQTbuZ8PSMT6QN2mN91kp
	/dAumROwQ27wyBe61RFO5/7KDa/RWnv7gFf6qT8d73AtHaPaxG72aLzH5bAbeazbRl4k3TisD0Q
	vYy9VKf4N7lJS7vOTZQDSswkzM2PQnzo0nSxdkoQVrFTSDDkcJX3O9BvHzp0Xh6K9Aooiqs9FRO
	dzIx1Uqj93GGRahcViyyGnolq8gkIkxABcE8Jl37Nqg==
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr110729575e9.30.1797854229094;
        Mon, 21 Dec 2026 03:57:09 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:08 -0800 (PST)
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
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 06/09] accel: rocket: Count the RK3568 command stream in single entries
Date: Mon, 21 Dec 2026 12:56:59 +0100
Message-Id: <20261221115702.99742-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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

