Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777593;
	b=L1dNBP44P59pYLyXjqvnXJ6VkiVg9O47Ok+Rsx1R6ShhpBCXEtG/ryC4iBU6ZhSuesAp
	 A8yF3YXI0p1U0ZjaW/pPY8s8fQe4mOUacleSMeUKHw4wQHyLIzd9/j/3FrYUMCsuJpoS4
	 aTHbodTBc7H1qeKGA1jPFJ1bkfSbfRuzM0mIs+vsNKWN7fWyvqJsyorCP5oz6aD8nIVLP
	 PSlpWlGfAx706E2xc8K+Sq5P1TQb4X/hAxRovl5yKdEi9qxxV0cn0H8zPYAcSgi/fWa4W
	 O6O9KOUz9KAC5GI+BIQG/ghaJ8L+HYpatXTK4AvLYucwzkllD4UaHwDoWEbc1FZw/Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=og98moQFpQEUJs5+RzZ3YsxC9h3rY3koUf4GjW8GymQ=;
	b=xKjtuLseHT41zSD3/WeSkcMdL/OjtmNBtiVlvlgErwhHjBqxTVX0uKaaLu9z3YXZXj2n
	 Zd/9W654Dinjb6+RfpIBdXPmIT0Qf6We0OOLiAugD28fwxUvIpvaz+0+CWitnuiZIoui/
	 AqYNpT3GLtsd5R/2FDZsV9HtDPrflOEXXDrb3WIOLZElCv1/lZw2kBadfj/F56ECL97rj
	 SUOaWzabze7IJelQGe03D3ty2tZog/vLF+r3Yz16EfXK9eTztsJVCZcLawJkLSKRI7uhr
	 aQRmIoyyAO5BoKGKsX2ErowDuNdNU0xCV36vkNRKyxGUuAPqpISnvIXNZ+QsIrBwP1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvNwaWaF;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2516C606A339
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2516C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvNwaWaF
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f1ce55e584so1611490e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777592; x=1798382392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=og98moQFpQEUJs5+RzZ3YsxC9h3rY3koUf4GjW8GymQ=;
        b=qvNwaWaFGutV9OKFSiRYwXDf5XB/0gQ7GL5eqHM1Qmbb3IX2GRgE8ktP0HrLO70R1E
         HRvdj2nb33RbJfzkPvs4N4Prj7O5vqtrCbfckPISmTAPVgRlzwGJbW261qxrAgJcqYxH
         clg1C12ju6vn7lbr4XWYvAuTZ/WiiEx/eu6nPwRAsH8FtZBvwAY9umSzqTKZFpE4MHxK
         92H6jsUjvx6CvBEPtbfj8oBY+ORs3CuLOoTHT9FQfVPtrHTi/9NPFJ91xCfCC+xg0NDC
         VHW8uDMCXG3CMF+mbuzXSpUn27uZtObUrt2tA6lvqpD6DqbwRAzcSgZ7VggMcC6LnTzd
         eIog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777592; x=1798382392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=og98moQFpQEUJs5+RzZ3YsxC9h3rY3koUf4GjW8GymQ=;
        b=ybTXQrnosJect6vYW68D5Lj6/I29BeNCuqhpEdY18GOJATcm2o2yUoInaa0/Wjpy+D
         yGes7IGzEeek5oMsbpHU/WC8O8MAMceliQDPq2vISgR+GRPgXOe6NoLb085Pu3qh/KeG
         TQaFmYJfGy8zqtiXhuOb8vUOUQCqZ4CExNpNLd0GnvVfDMvKxOW06kFlG/KPfGhKm6ag
         +0HkggCN9QrhLy0VHq5REGsNAe7MKDk+5P0mfHnEm9z6FsSi51nTklyyVX6I3mwYXDVL
         UuT6NJTSDWA/PI9n1gp6bwZ2JbYwVpVicJ6a0H6Ds4v49CDGae/UcSbGPqC7C1mdiI3/
         vruQ==
X-Forwarded-Encrypted: i=1; AL+hErFzTAzjNz6lJq2vEQo8im57Nn5Kv35RgtPVamjyYouOR2mn5CUmus9qJfvfVAyPQ98T+/Ao9yPIcv33jmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAUFLmTXyABq152ln3TWmTX291PTZ7WeS6M6+ea1iJ56dftT/D
	zFeyUt+C2sdowGJOyYbMynAOKkQ7ba+sr+d0+ZHqHu5CksUAbz8MBZ+Z
X-Gm-Gg: AZFdTZf1qixQpWYO6jyERe9JRgGSqw0FlqmYEPq2CZzi5//5l5SSoq55V2gmeoH2tSs
	DQewYcvU+hKfDIOhiHn+Df29iQOBP994sPo2wYwDSk2vexXKP4MR0IY437xTZb8efBRiDRvKgS0
	3wnFf++31hbOB368SR6clx+x+wJ7/uI2ejcag4TjJvGtkTAii7XR9ujFlP467Q3b0kK5wglSdIf
	10fCkYaOCQPqo8rqk7v4wuhoSyFILmpxX6KbP5HuHP1hsAjwZkLyFfuTbWM5EDHOdGM4rVZt19w
	lppcBqSst0nr2nDUOz7hSRQPkbT/icAe7G6CuIJu+6VKctWeGZ3jwCbJbu5GUr3SBuGWmU2Gfq7
	uGjIy1Nmz3+f8zNf/ANwfBarZmTnNmpNrgrIKZMPFqeYo+ol4wBbel7rC1qknomJVq2/jipAn36
	gab9IVJiZXsePCYVAvmSp5ij98tYkzXmnk2yesjF79QKCllY3hxwPSxL7i/R4qTrgTf3xnlx+3C
	OAFKzGkOKdBvx8eHW4Fq6sg3zlVW3ftptZBT3XeHQT6SkzGIWTY2Jq879bS1qfCi4sLUmaX4Ka9
	PX+4aO/GEb1M4Y+Bi/6YSTrDaW8/CrUWmV1V90Fgyikr5bA6okSbH0aqmKjVn/AF0v61DW1RIcO
	vVWDPjOFCENvEPcezUJ5M2PvlY5jeL8RTmNxc+xaX9ttTTNRlgvKBUlVKAOKdQbxDwipSKG+230
	wVmGnafxfi7RF1wuGHMezAEB/4Hq3iG7Mnuu4A2gTM+EKD
X-Received: by 2002:a05:6122:4f9c:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1d9f49dd2mr1357163e0c.18.1797777591731;
        Sun, 20 Dec 2026 06:39:51 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:51 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 2/6] ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
Date: Sun, 20 Dec 2026 14:39:22 +0000
Message-ID: <20261220143926.15706-3-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

In imx5_pm_common_init(), if any of the ioremap() calls for ccm_base,
cortex_base, or gpc_base fails, WARN_ON() only logs a warning and
execution continues into mx5_cpu_lp_set(), which immediately dereferences
all three pointers via imx_readl(). In addition, arm_pm_idle was already
assigned and gpc_dvfs_clk was left enabled.

Return -ENOMEM if any mapping fails after unmapping any successful
mappings and disabling/putting gpc_dvfs_clk, and defer assigning
arm_pm_idle until after the mappings succeed. Also call clk_put() if
clk_prepare_enable() fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/pm-imx5.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm/mach-imx/pm-imx5.c b/arch/arm/mach-imx/pm-imx5.c
index 6f0de45b7..8f4dd82b9 100644
--- a/arch/arm/mach-imx/pm-imx5.c
+++ b/arch/arm/mach-imx/pm-imx5.c
@@ -381,15 +381,27 @@ static int __init imx5_pm_common_init(const struct imx5_pm_data *data)
 		return PTR_ERR(gpc_dvfs_clk);
 
 	ret = clk_prepare_enable(gpc_dvfs_clk);
-	if (ret)
+	if (ret) {
+		clk_put(gpc_dvfs_clk);
 		return ret;
-
-	arm_pm_idle = imx5_pm_idle;
+	}
 
 	ccm_base = ioremap(data->ccm_addr, SZ_16K);
 	cortex_base = ioremap(data->cortex_addr, SZ_16K);
 	gpc_base = ioremap(data->gpc_addr, SZ_16K);
-	WARN_ON(!ccm_base || !cortex_base || !gpc_base);
+	if (WARN_ON(!ccm_base || !cortex_base || !gpc_base)) {
+		iounmap(gpc_base);
+		iounmap(cortex_base);
+		iounmap(ccm_base);
+		gpc_base = NULL;
+		cortex_base = NULL;
+		ccm_base = NULL;
+		clk_disable_unprepare(gpc_dvfs_clk);
+		clk_put(gpc_dvfs_clk);
+		return -ENOMEM;
+	}
+
+	arm_pm_idle = imx5_pm_idle;
 
 	/* Set the registers to the default cpu idle state. */
 	mx5_cpu_lp_set(IMX5_DEFAULT_CPU_IDLE_STATE);
-- 
2.43.0

