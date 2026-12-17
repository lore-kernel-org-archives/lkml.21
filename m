Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466669;
	b=mz+5hkt79Z29do11OU/KIl/YHTDHe+7m0GoTywyccfNqnHjl2I1/pGY+oIBjKO2gO7go
	 +yFSnI4KG14ULAE7PX/Rdv7LRE5QRtFtleW8Nx2GBMWVqdr7gOIvkSSOddOKzQBLOxAdZ
	 UjIImin0C8Ebrdhqjn3KBPt8vHizT1XumdTGNrv4S9mL2kzH2tkctxvwHOTaI/49T3J/+
	 b1WKkTMvibmZakARyRNqzZ7dz8VCTKdqgRLpPj2jVVwoPn5I5MMR8GZ6JFg4XiHAXnw/i
	 6c/r4BQzDTdu/ushlhRmJwvhoy7UQNA/ge6mSqPuUtousLgaf5l/GPPwuczt/EMY4OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1SkUQe+qalNyRxO3/ytmhZELs83uyA2Z6283AwrGrsA=;
	b=1y8mtBx0Bhn+3k8p+Iyz/BAYBmCcKhWQrFxXawPXNVI2gmNNb2cXP82kCId/cEiquD8Z
	 H+e6H80u/q1kc7+6hgU1CPLwFYYTiF9pOZ+zpmVzWOGiFTiZ+xH0UcBm4lZ0ILkx66DqV
	 sQ1gqRcomEBcwYicsvzmDEkTvG3EdzzWfmVFca7nk0N6oDy1Q1liIrywJdB6HyDWW1/yC
	 WthfOpy8SmtwGmuHYDdZm2V6BPvYEBOTqZ8eD1fQfFHNezD8qZp+D7BiA1SeFgAKSH3H2
	 jM88iCVzsVOASIhtqynK7qmiJM322mdYX2uHx3ffLspW4S6DWHwgU+sFiwTYtTdZuMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0ZlVO4w;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED7D60A2624
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED7D60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0ZlVO4w
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so107887f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466667; x=1798071467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1SkUQe+qalNyRxO3/ytmhZELs83uyA2Z6283AwrGrsA=;
        b=k0ZlVO4w2kGUNAtjiWYxnZgrU4aGM0iDRx7F9aZcsv7MeiY9D7s7M5PL39Fkc0rAjz
         7ZsHs+Q99C68IsrEcr28F3f7CU9u5wyPwH3BzgT5qMhlrBUrIFJ8l62/ALPUZqQ6uJxX
         rz1nJ/KtLLfkpfwQ7FoOQG4Vh5IXOT12zMVQ8MVJd5ifmO789PfybJSWKuGnye2DNKcU
         6ysovP38pW90bAVH1GiYBGzj3cL99a85IRN+0h4d7dehwDfNn7rOFpaja+ejIldH8PFy
         GtzartqBaKoUDrez4jkjW0N3nUWcnyMW2l1eOkJj2CyeXutot2v/if+O7EmnuWyMdAGS
         E2LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466667; x=1798071467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1SkUQe+qalNyRxO3/ytmhZELs83uyA2Z6283AwrGrsA=;
        b=Oq8PFRhPFpCLxnUmMO5inI8YYtTjMRKCbZRdflZWyz8Kyt6VTiw5sVilaA5udKisKY
         CSxFzxAtvJ1eThQpnkeuj7prtRn1v9FQixzs3CRS4VLy6i71gvYfjGBi/rTzO65x1GT9
         WCRtBcnGl+j5/nmEiE6QxTuPqlVeQCR+bKOuDJxK5PiSVDB2zELm8vsB5kbdSBZgSz1l
         S50d1M7phKqkzIPws7qnNkKa0JUZWJG6kTpBbH8akKoknuAljTTvhzZlKEupFyYWsyYw
         B6IzCiC2i8lTFgJ/E5iOeBGEAayYVEIXcC3SQMYeNQYPHDOtzZE6hvAtrS1MIzHNYMYS
         H4XQ==
X-Gm-Message-State: AB4q+uHiuKwFXhI6SJzZTgajP5RW++f595onRyqh71oMSS4FWebCXmPu
	rmlvdtLhNdKgVO2KQbHt/Ir8Bt/lxYmCz0l5bGQR64JWzLhaG8ZjukDaXxe47EuG
X-Gm-Gg: AZFdTZcazQFzFnhodc4vqPkD4XXhxAP3zsGMhXEFXx4eGxlx0tzgH5Q4JWzfXLXVL46
	5+eu4lO6xRvbv63zogeC+q42lIOgC5nLqbObQGOK8dhc9d5GTcOD4Bjs+tJRQCbePM0Pg/MYqAa
	AdwvqH0MTY2urkCIM+A5PY4XGz66xeXyrtYEM3gjEmXokgOTiKQpB14bw1wniYBOP1L+EE2FHwA
	tAvcmY1rYfTVTiHNMXXgyfcxqpQOezLe5qsc9J7Yz+F4mVeRvgGOIv8i/mI7xccRPDbTw0nrliA
	iPMSaIwMvz4wfUgaydkCmyR1ETAjqf+z/VBr0RUojcJn5H9SN5uVs04DKgIXQKrsE0MSHcb4moP
	5zs4wd0dEoj6M1H/8IH/kDmXD0KIXou9qFPStGOZxgf6wAaZ7FiMmXDjAi6rcUGVQx0TQMI8Q9J
	kAop1WtuerXrxyW/laHIr6cUOrtPN1LmBUtQZPdGKT7CR9OAkhH5h6zywi/3oAdT2FqvR9ESFMA
	7UvGD0ZzOpMApfaIFVrk3hkUsJ3G4R75MLQTaazVHNATP4vhpHz83jfTbCDVaLHzeq9CnNKhKR3
	r4PpI4j6BKBA1J7uRQv6QZWQr6RONvn98g/ZGGoAsMcKzn0ASiP6sRk8Ip+dfNTW6v6YMRf1ATg
	RSUpXpKPENe+fNZjKWeocrGLNFQ==
X-Received: by 2002:a5d:5946:0:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4ec1f58441dmr126170f8f.14.1797466667338;
        Wed, 16 Dec 2026 16:17:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:46 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Thu, 17 Dec 2026 01:17:32 +0100
Message-Id: <20261217001735.3242899-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
index a90342fec..5a20b166c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -279,11 +279,13 @@ static void rocket_remove(struct platform_device *pdev)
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
index 6a4cc1f58..570e536f8 100644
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

