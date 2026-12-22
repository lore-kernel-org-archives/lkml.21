Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947079;
	b=FF+YDemOPPX0WkGligFHyDk/KmdnwSWyifzPsYrnnTDtJE48klcvazjCw9cQ4wWpyCRo
	 iIs7tXBtF3tJjBIi5XlOic531z+ngNNc8Qvic57Ol+RaEOXAKUXS2M+ZQ2Sj2LD/lST+D
	 cE8r3mmpIDzncqVRCVB8jJyYZni8SoGTcdx/Bh8bETfeohczOIMBicCKxGEqAhre906Xb
	 kLL12mYFiX1xWFqGpOHvY/XHirslOO/K5XzEgEfx6CUNL8gBv+3f2d4gqe3lCGpdkTc4K
	 WM7MCwpmaj2XajtX07xT0z6jpl0ENvQH35TvStDvvGdyNTbFiv7iBb1GvkPxtYrZKBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KlPgxNLkAFASx6rqOAsrwcMgmY2ejChZ8J3yCeFF/lE=;
	b=NH1bTZZ1vtb9DGJWTb2TxMWnw7xtv66fpRacRjbIvLLJ5rmd92wfCgtOKmb4XzkM9gNG
	 fNzsXYwJH9pWxTMmLITyJVvSxUJRbCp8IcvLy8Qj+tRxpJNyhXiANSqijROEf+t6lo1IW
	 0IgQH8ySnML23PzCnqP3ub8d+tMz83zxRz/O9pQUlSUSxP8UVrnkE5faCyRDTVVcxh6mv
	 ActpPixN7UfZLhY9lHbuSZBu1NX+IDZ2XA36dy8YTonK5JkeTMrvtxLwrMiV7NSYYTGwg
	 luvy5E3WJK0dJHT4PNXkXs8/ieaIJkxbI3hhMSHd78xJBOicyoZ0VEZeIoFi218MPPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KSQA7/D/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC147606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC147606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSQA7/D/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so416230f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947077; x=1798551877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KlPgxNLkAFASx6rqOAsrwcMgmY2ejChZ8J3yCeFF/lE=;
        b=KSQA7/D/+pbrZWj5WnDrPMLFdSKtlSgIvXsOIYkP4o2LmUHu57jgnqv0UP4c8aDWdh
         wMW4fZa2sGDWzY8H2rJ1M/ukocatBwrimyBq2Ciyl6BTfq/Xn6s8SFdneXCj+jO6dCiu
         EYjrg1u5iTHO11GBLrzAgpwDSuVCvto2BcKAo2i9YtvFTI0pNwRMd6QSRvSzCLG/o67U
         U3HzRvn3CjV8aa+wALwOkjN/NkbVyTYu4Z1ViXZhPQB8i2YC+6z+LUZAkdcyKjPA+/1L
         IiFR1SLxIaOTrb8mJTo8GRqWNyJyIwdTlwMEZ1EtrsFlxyt+9SNcUf3xZeNpNXu5T6Zf
         4iow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947077; x=1798551877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KlPgxNLkAFASx6rqOAsrwcMgmY2ejChZ8J3yCeFF/lE=;
        b=XKuLD0RU8A4DGIxsS0ZOr0LPRErCAkGDN4sJzY2NSnEg9wxMfWWkzhUqj7xSaOu+Wm
         Z5VX3no3urxrsuNWnZ7PVEltbA8c/PsTRKGb5dlVlwr8+WUBTHDFLlGX0E6B3jqbl3ef
         WnoDmyCyJteKbtI5lSTlcgefe9EmhvqRwcwGedJgao7MYUqY3ffqOQzjKZCocoWiAzLK
         4A04uMAt8Zqn3aKOQQmTwBLu4w2ZaRA47j9KPoB9CS2MzdDBnenuVB1FnN53/PrJuQD6
         tq5iJiEZBHy38H3S7tQL3AnOiKJX0f9MLReEpNDj2gjokw9wImQdWR1KW6wuTkyo8iCH
         Ln2Q==
X-Gm-Message-State: AB4q+uE5FF/P/e3ta5+ZhNI17TWCTtf5vIM72aapmLLq8M3IwTKs1IiW
	LPQJURPunk2EUk8EPHQ1Q8ex/+4gbux/mRatSuiptj9KK+FmnIidaOTZhbY4sq7C
X-Gm-Gg: AZFdTZff512tp1un6XQvbPKEQHDJ0L7i3RtzFEYjeMlfwaCN220KquS2z4caC92SswN
	2Y+gWECVPN+4RJZi/vd49qJs4ttkW7cSZZUpMtLDHTLSiFa/BWdnWU+7YyXhvkLAUxy9ZnHk4oh
	O6X8JgezqxY8bc/2UU+EX61pg72tKpi5reOKlYVMq0am26Q1tcyI2xw9UuMKpXYEcaQWK/iT5kv
	ulrGJ5TYvSiOEQupho3YIU8KnBmQX+S7JKrDfd1B9dMZOYVKZthPLv2AeGbUSIq1pA59ytLdiY0
	e/2QwUEr1Ko2+4X4mM/AJcre+oLc0IWrrE42jQnFpPUXdJLypyXfgvNkh8MyGSk9pOj2vCGqUF3
	2kkwovoehSCwFMYsASX2tPSOt5DZlAhCJ5ETKuN3RHPqSWjXXEPYoCKCmEkmGAnDXksFtCgYtkf
	Ufi+bmtee1cUoK3LlgYQorIl7Gx9oEaCxHcbBjc5Mz0EcZJsBYtf1jHdj9rGvHze20t9tyRnVEJ
	C9mfl3BfPdKylysscaLwAGDFChMr99wobAhFsGeIg1Dq8uG2vsp6pkaXMNszTwou/1wM/W7Cml/
	HO0QgIkLLJm9on385g1tM+L5wKZo2ggEFjAjA4MEfIpFSOr5cxReaoimBoxqxIPCNgrT9AWBx+G
	5Zswwu1nncLzRJ588Xu9u
X-Received: by 2002:a5d:5d0b:0:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4effe8b8e27mr3880001f8f.41.1797947077031;
        Tue, 22 Dec 2026 05:44:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:36 -0800 (PST)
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
Subject: [PATCH v13 03/08] accel: rocket: Add RK3568 SoC support
Date: Tue, 22 Dec 2026 14:44:28 +0100
Message-Id: <20261222134433.120031-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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

pc_data_amount_scale is introduced here together with the
ROCKET_MAX_REGCMDS(scale) formula, so both SoC data entries get their
scale in this commit (2 on RK3588/RK3576, 1 on RK3568); leaving the
RK3588 value at 0 would reject every RK3588 task with -EINVAL at this
intermediate commit and break bisect.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI.  platform_probe() runs of_clk_set_defaults() before the
PM domain is attached, so assigned-clocks cannot set it safely while
PD_NPU may still be off; the driver therefore programs 200 MHz in its
runtime resume callback (genpd has powered the domain on by then) via
the new npu_clk_hz soc_data field, and the device tree only assigns the
CRU clock.  The NPU works correctly at 200 MHz, with the power domain
doing the power-up and NoC de-idle, so no driver-side PMU poking is
needed.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h | 20 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 65 +++++++++++++++++++++++++++---
 drivers/accel/rocket/rocket_job.c  | 22 ++++++----
 3 files changed, 95 insertions(+), 12 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..fbfe7c267 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,14 +12,24 @@
 
 #include "rocket_registers.h"
 
+struct rocket_vm;
+
 /**
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @pc_data_amount_scale: Number of 64-bit register commands per PC_DATA_AMOUNT
+ *                       unit: 2 on RK3588/RK3576, 1 on RK3568.
+ * @npu_clk_hz: Compute clock rate to program when the core is powered on,
+ *              or 0 to leave the clock to the device tree (assigned-clocks).
+ *              Needed on RK3568, where the PVTPLL is SCMI/TF-A managed and
+ *              must only be touched while PD_NPU is powered on.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	unsigned int pc_data_amount_scale;
+	unsigned int npu_clk_hz;
 };
 
 #define rocket_pc_readl(core, reg) \
@@ -63,10 +73,19 @@ struct rocket_core {
 	struct reset_control_bulk_data resets[2];
 
 	struct iommu_group *iommu_group;
+	/*
+	 * VM whose IOMMU domain is currently attached to this core.  A
+	 * reference on the VM is held for as long as its domain is attached,
+	 * so the domain cannot be freed under us when a client closes its fd.
+	 */
+	struct rocket_vm *attached_vm;
 
 	struct mutex job_lock;
 	struct rocket_job *in_flight_job;
 
+	/* Serializes accesses to @attached_vm. */
+	struct mutex vm_lock;
+
 	spinlock_t fence_lock;
 
 	struct {
@@ -83,5 +102,6 @@ struct rocket_core {
 int rocket_core_init(struct rocket_core *core);
 void rocket_core_fini(struct rocket_core *core);
 void rocket_core_reset(struct rocket_core *core);
+void rocket_core_detach_vm(struct rocket_core *core);
 
 #endif
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..60801c3e1 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -121,8 +121,39 @@ static void
 rocket_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct rocket_file_priv *rocket_priv = file->driver_priv;
+	struct rocket_device *rdev = to_rocket_device(dev);
+	unsigned int i;
 
 	rocket_job_close(rocket_priv);
+
+	/*
+	 * Detach the closing fd's VM from any core still holding it, so the
+	 * domain's page tables are not pinned until the next job on that
+	 * core.  Skip cores with an in-flight job: detaching mid-DMA would
+	 * fault the walker; the next job or reset switches VMs anyway.
+	 * Take the reset lock around the detach so it cannot race a core
+	 * reset, and loop over max_cores so a partially unbound multi-core
+	 * device cannot skip live cores.  (No continue inside the scoped
+	 * guards: it would bind to the guard's own loop and reach
+	 * to the detach.)
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			struct rocket_core *core = &rdev->cores[i];
+			bool detach = false;
+
+			scoped_guard(mutex, &core->vm_lock) {
+				if (core->attached_vm == rocket_priv->vm) {
+					scoped_guard(mutex, &core->job_lock) {
+						detach = !core->in_flight_job;
+					}
+					if (detach)
+						rocket_core_detach_vm(core);
+				}
+			}
+		}
+	}
+
 	rocket_vm_put(rocket_priv->vm);
 	kfree(rocket_priv);
 	module_put(THIS_MODULE);
@@ -216,20 +247,24 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].index = index;
 	rdev->cores[core].soc_data = soc_data;
 
-	rdev->num_cores++;
-
+	/*
+	 * Publish num_cores only once the core (and its locks) is fully
+	 * initialized, so the create_bo/postclose loops never see a
+	 * half-initialized core.
+	 */
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 			devres_release_group(&drm_dev->dev, rdev_group);
 		}
+		return ret;
 	}
 
-	return ret;
+	rdev->num_cores++;
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
@@ -253,12 +288,21 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
+	.npu_clk_hz = 200000000,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
@@ -291,6 +335,17 @@ static int rocket_device_runtime_resume(struct device *dev)
 		return err;
 	}
 
+	/*
+	 * The compute clock is SCMI/TF-A managed on RK3568 and must only be
+	 * programmed while PD_NPU is powered on, which genpd guarantees here
+	 * (the domain is resumed before this callback).  of_clk_set_defaults()
+	 * runs before the PM domain is attached at probe, so the device tree
+	 * cannot set this rate safely.
+	 */
+	if (rdev->cores[core].soc_data->npu_clk_hz)
+		clk_set_rate(rdev->cores[core].clks[ROCKET_CLK_NPU].clk,
+			     rdev->cores[core].soc_data->npu_clk_hz);
+
 	return 0;
 }
 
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

