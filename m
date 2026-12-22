Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942828;
	b=qHYDWCa61e+Fy5Nh4017WV4l5wvmElmFn7HBd+zgaFYoQhR+ygvbK3WesIiyCsRazqZ9
	 iz/+VeWZHJOUxZgQTDi1xOTthUt8iPtPhNdgPax93/A1XRjGq+krCgC+8579dN/uGWr2y
	 Ln4cpaR6tCt02oBYsd7MLTGLDU5jBq7RY3iho7UHD7M00RPpEYOfBodWFDJJc6n0RIrQK
	 YfDKHUqYI6ARiIQ8iinSJLq1u2TckDKF56XX53s40E4PAvEmywDK/DMGNky7cPyNEt7sl
	 aNa1d/S0a2vVcJhS1iDNp7gBA1K0ayTo48hiFDSfDUG5YL0yGTvWrvU38J7oy0P+ZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m3yHSX9aS+51ARYtxKLbsHetlhWTmIYN/S2Cdv0EQMc=;
	b=qo+MHB1Yld5z+fHO9pPX3tFU+8iVOETS4kCSIf4L/ZAGZMhA9xaPvGvgghaaOrA9PeaS
	 1DHf9LfoAJFkMiEJynxkvNHFmUfP1lFl4zLWPrCpicffRC7NwTtZooLN0+Dgyrw2rtQfS
	 rt2PHemZlvPBjG1jRT/a0fCKB7OLjguRHeF01EItWX62b2jN/3H8nwanNj07p3Y6lBO+3
	 rIZLdHOaxn7mm7aiSfvS4wRFBEmx5e8zQ0Rae/62lPC9sA59EC/UwZjp6Tp38JBU1wTW8
	 +y1jy+DEi1Ttk6qj9GpB/ptvs5VYnXzGHF0CFOHbpsn7Q2W14BYuHA0b/Oelm4Xi2Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqRZ3emx;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B84606A69A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B84606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqRZ3emx
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso5097165e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942826; x=1798547626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m3yHSX9aS+51ARYtxKLbsHetlhWTmIYN/S2Cdv0EQMc=;
        b=ZqRZ3emx7+2Co0Mhl1KZhYtgFx3NfZN3W84LzJzLkEMvgIdd3AjRsrQhJ5+NJra8sz
         rAQm7SlhhJ5aveUrHOGXlALvLJepilc1W9vQWB3PgQKz2FwVlZD11DLh/1CIT6yulbYI
         r6apkt80S0Gt4X51EJ5cWagC3DCJZw4s70zhED96I3u0U+CZmfzf9yauuNH2CqPaKlMu
         40qoW9IHFqHHOmqEQmrfVj6/NRzmN3PtYO+kQMNJafn4x5HPj+KCas63Ycs1vrzmh1Dy
         IxTQYuTIBF+zbDAbPgLfzo3ZVxsGIpDHaPIcMbRdHtyBEWuaf6cd5XfGMo+TABCAIh9L
         QZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942826; x=1798547626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m3yHSX9aS+51ARYtxKLbsHetlhWTmIYN/S2Cdv0EQMc=;
        b=i6yObp2+XAMQMHTyEjsbAD1fABmMTFS2afrqlW20pJ9jEkcptgxMhFoBT1sU9TSvQp
         koJ2ncw09bn5PBvueat8ffBt5J8xqcMGxGDYdcJxFcfGuWtZmRr/kVc/ju2Hv1aUPGJ/
         MMCW2CwESXyMXxQTc98mXBCwQ6N8mlpIBgUX+hlyybmjqJ2hRusMAmkVeeeu8bIoww2j
         wLRqgoXR8r7w32zrm/pIAM32u1SXjd0b8LetDPIl1YBR7dWfiGtfKmQH/3HMGKop9GIM
         kkHs1wN/2Y1TISWyx/IdxUzXQEITIvtI939zNC7B1ZwjYCv8OEgmtJyYcaPTZchcSYuJ
         AdmQ==
X-Gm-Message-State: AB4q+uEqgsmvMYTqry5fusjlPdjHnqy3XkZQia3Jzl0MOkPphfKVYaU1
	N2krT/TcEIuJ1tkby9/Hi4D3FcVIi+S7XtqRDc7ab9xicW7ITuY+Xd3lXkw7UF+/
X-Gm-Gg: AZFdTZfNbdzLDMpwph9Ox3Hy815pP3SJQoMIJGp10EHfliNX1GCJARDxTVbiES7awEz
	N1HjeW7hO+N7I8E9r6TQyOu7OfsM0QLcvtDcPosNtPyOf8Ts11BYyOZydlVP4ZsdnbqvOVt5EKD
	7DKU7J3h3mSCiqGqdI1S5ZAtUoaR8ZB8/E6jKP1lp7GUKfffjJqYb7gGTIIjZC9iA2zvYuf+riJ
	UfE3j5dngqjr6g4+IC0C/OxS8HaCexGHjzqPKmHITD920V0Xv0hY3OBojGauf87RcLe7KUVPBSV
	F3PJQIyZb2xL5AnVPfpUa+eLFIRA/RxZvZ/4JuG0dfy0554IJcU2OG2AgBBqPufQDL4BgpRCu8G
	XA+EYhqiC0chsnmWxY9K1l1grSAPTbL4AJY1TJT8Na7Cypp1atXPYGMjZHYFjQcA6eU2pFA/WI2
	TJq3WuAv16KTVS6slz6iaSQUzFHysEXbJcXhN7JsPK/6eRcb22mymK/F6FH4rD/JBCbv6Zq3bBI
	mUP1LVNfzYn04LeuaCDrNU1I19j+upYe9aqjM8oKTqy0IlTeTtWW9lxM/6F+E+KLC/Q3g+iZwhl
	OB0tyyNSPQipSu3luEP2FD4qmFVEU5Ya0Jefuo5dWqCpqUQesTHPIJPM0N0YW5gxkh4o3PaDXc8
	EdhfjXDWpr4VVhUcEpBFisNeK7yo=
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr31983125e9.33.1797942825774;
        Tue, 22 Dec 2026 04:33:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:45 -0800 (PST)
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
Subject: [PATCH v12 03/09] accel: rocket: Add RK3568 SoC support
Date: Tue, 22 Dec 2026 13:33:35 +0100
Message-Id: <20261222123341.89205-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  |  7 +++++++
 drivers/accel/rocket/rocket_job.c  | 22 +++++++++++++++-------
 3 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..be83e6774 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -16,10 +16,13 @@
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
index c2de13f6f..9915e6db8 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,19 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..f77b484a4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -23,10 +23,13 @@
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
@@ -72,6 +75,8 @@ rocket_copy_tasks(struct drm_device *dev,
 		  struct drm_rocket_job *job,
 		  struct rocket_job *rjob)
 {
+	const struct rocket_soc_data *soc_data = to_rocket_device(dev)->soc_data;
+	unsigned int max_regcmds;
 	int ret = 0;
 
 	if (job->task_struct_size < sizeof(struct drm_rocket_task))
@@ -105,9 +110,10 @@ rocket_copy_tasks(struct drm_device *dev,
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
@@ -134,7 +140,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -160,8 +166,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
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

