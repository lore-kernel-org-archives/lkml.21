Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808400;
	b=exUzI8hzmyZqwjeAbTjtWEuJBzUgUn1AFsM/2m1dZDyUOkUrOkbiVEp73LTVKxBnUpJL
	 Jhv0EtuffZPSxinqwUTw0FE7CeAZJQT+h0Nq2GNkfeWrXTj/krXt4SUD7JtL5EWTIRYAo
	 fwx9ukHb0S/GqVvToNzLjrlXhPwVEz8/7aNyf3Gdkrs9tmfk7oUktoziVU2OC0TAcNM6Y
	 OX92nesj7FJTr1uXEHJQ03jou5k52c11pjQBdlveJF0fw0GUp6T3E43Qsjc5etibEiKjv
	 aZN/k49XHsqzSHfauwwL9btlh8GWRpx0F8O8GnX7KcjGn/ZbfDbGxfhHFp4Dir8dEkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
	b=YWftygoYneFmvi/SkczBe4KSOTrXgKqCcLqEx2xOcOb+FwRJHJwNgZjvLW9P7FQo8wPT
	 RXEsNQKADgoCPXld5O0tBAFcDvnoW5gbQNsfctwFW+hikWufKLunP+1zzjOWhDaqqAGHc
	 1aSZrJQwkx9dRJRo3OUnwfBPh01Do6IpqsuSxq2iIkvGC3mjGyWzYqsVgwjNG712BMlBo
	 NRwZDXsByQttPrHmVJlr/O3WY5oPoGknB9MjDiLr/QNqw/tgGGwwUDc8nzMuL808bZl+4
	 qA0iYuBbnNz/LhiXN1c/Rd2igQwDrEDY7/6LP9V6P7xMGmEsUY+1RXg1jImja3BuunA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTQgMutP;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A7260A262B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A7260A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTQgMutP
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1567219f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808398; x=1798413198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=sTQgMutPAn2IT6SrsNYP7lrUkrOZpLdLdMGyBcLakYaExP5bkvWYtUMeTMcB1tvF67
         z9msBBQDfXX+mgE1g2dQVWuNxdbNg1HDgkglnOjz0i0/HwEEcgLHJn9xap20UpnhFbzQ
         kpTizJ6PKnaw0qcO1EvP8Ev48JJpY/+EpOn9j0z2JkyuZJ7wfH62RdY54lme09fWe2nm
         g1/TzlezmVOhlzN7kJ1gEptGFg1g+kICaVygWnYusvkL9O6t1uOHGlkFo5NLWKm9jNqa
         TZmNJVqzL6D0XESvbZ8s7aDi4/O/8vvSkRQKgT9mBEoERdFUhb4r7JlMuFFiL8a03PZh
         22ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808398; x=1798413198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=Nc8EhK0bVfwMtXpo5t06L3jyBR52GJvYv7+HrqOozNgQzBgRDUKdjthFUKrBJJADqt
         v3s9EurAwi3hg7HN0TJwsXqu9lkZ5ulPyWRvBlViMcU0JDHTd/QMoSPWPlAqlXyzy5vA
         f2uXQDMMFl9qy71RxW8S84soGoCwap47d3/4pzvK1Ez/LJPkBcHmbCTFmIO3XJ35PrUj
         10rWG0TMwRqdll82xoBhgIk1vTYmGVTmLC8v0AyoKBiCJDy+h9jxjMHKPY8bXFpJDjgg
         jziHDuqB8jnUhCS5MmPMOw9SnB+RiTP6Y4IfPn4q8JUQk6MmHjdj822wL1/NvGo4Aaai
         E65g==
X-Gm-Message-State: AB4q+uHuYrNJfh6Tsbt8NuqwtQShMdlcd8/lnYCIjnpN62jn1eOOb8tk
	3Fikj6B9eRL8iiW/TAJudyd3qjXtxrp/LXVYgHSKV/ofbbZOG7jHqrHnt6Td6Uvh
X-Gm-Gg: AZFdTZf+EjlzpYK47tiQvCQTGgndtVGZhAxkSFHWW9MnVsyUw0g1Hrt6UIGVtoASFHV
	S1oOKTHjB5FLf58mqRV//aY9VRzzhuimU2XmYFz+rW9CEnA9EmHB1ave+mg6SSnaPntiXHo60uP
	/Xc0bX04VTtoX1y4q1eJAbd8y5YVUj3pD9aBi+gbIePaeA8Q9bbBgywhnNRpzNRKIViWvHsBnQO
	3d825J3N/sQuFCfYy/ub+BmAqgMOOQPcticx538YYhcps5h7S0CTs5zlLR7RP4bqvUzu+w5RB3U
	BINtLDEvg7XoFyEqVeaFTzjGWoQ5y5cKiLgGL5ryVp6Y5w6UypuNDv1duxX3CSTQa7BeFakt1qH
	Y2LBkXTnbrmqZ8My3KEyQfrFkdk/KYruuohgkKQMZNQEIGXr6l/JAil56eDCHBTXXwGbzrGiHk1
	DLpUHkqoJ7EcMUMiyMAx+iLod36El6pGP1LJr0HGBF2KdTRBKU/FPeJlqmEE1YhzyMcUJ+2zDcl
	Dz33p4K9oJEBUNp4b2eElAB0KcyRslnPnapDwD4eV3HdUtmGtciU4ND2vj8wtBlr2dDR2NRohp1
	UCTLptCUueQggtoZZPhQH7XONQAq8piy+TOT/YvllWrKAjAyIjowO/unxHkEFd7BmlQi3qcqfsA
	J5GGduqMr5fEs1sgocPZL6jVq
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr8586834f8f.22.1797808398544;
        Sun, 20 Dec 2026 15:13:18 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:18 -0800 (PST)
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
Subject: [PATCH v9 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Mon, 21 Dec 2026 00:13:05 +0100
Message-Id: <20261220231308.40951-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

