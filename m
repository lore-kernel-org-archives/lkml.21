Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844548;
	b=rN/Z5iTVp5NcAAbMPsTrN6IHp2q1GutHXsL8DrBlANxuMOkBR9Ckc0j1AUvZXyQYzanM
	 gEocwxYn6G/Q3GYiQc1Qrl6js5LEZaQgc3RB4zyThBwh9DmMWY220ulVxNnUQu5qJQYoo
	 ca3F7wXzF1UhghNoE4s/Ct9aik9jynYfIaPe0E0Z7oZHtsn2F3wkVNdIk/x/tqgEFgKpk
	 KFVNSV/48khnQ1g1oGul2S71kbUGFwbbLQqFO7VrJ+za6sMiben1yt44aNxpvmOo9hXtA
	 GmBed9pIl97KrOf07t/F8fdyjZXmftHPolzbj0V5PtmkHBzW0r5+GEC1sU1VneW2NIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
	b=hMtECnbUHhrUHjf/6zRMy9L+PdY/GRF6tlWMdXL2wSKPyNFu9cpj16uAf4IHQD/KUyEJ
	 4hTBZ3RPJ/mQfqM7Z9QnCDyf9vqWdMoFsZ1JdMjKckqn5P+0ULyhfqxZ0uJGcV6hJqDZF
	 KnvTOJqv0G/2D51eoMz7qKYoVZlnCfOZ4u5BXOq+5sFa8ajftEJT5wNehLbFuyitnfqGi
	 rOqmnuAp4fIAB5tVXFo/m0qjZBsfEEO6RdQ4lQjVPNl7fRep8z3jmQ00mTtfc8OT4pTbq
	 0+R26dUgqoD80I89yA3PhpjMOBuOih97US7YNttxLBzwq6TO7/fKFUnWb38btM3AWVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R7f/q8wb";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC97606A685
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC97606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7f/q8wb
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so35200055e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844547; x=1798449347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=R7f/q8wbz/ffcm86fnVvmyPzIVqNmlro/jfq0HE2jWoD/3x0HSpznc0/Pa+yQ7ckos
         9C0xG6LgYQAP1gJSJqG7kQL9X8D4DlrgF/4ToJG0r8yFc4cYfu8AMwqzbth99A1XyqrT
         Je4RnvjJ5sEStuHqz+VYWHLvXAQ+tdALinyWg6Pj+jZJbnT78OReNLpMTRpXDqSvXBeC
         yE7X9FT+VqsbStESW5HBN/T2RU4WR350cBy+cEFcP+hbaw4JdY3sfi+r7840LFgqiokG
         tzpGxCiLD5rl0PqCJG/cHYvD5+TGVM6Q4Slmp5hWDfBBW4cF9mO6LDylW6sGir6O3eX/
         JPVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844547; x=1798449347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=ppk3qoaBzlvHFo+F9OU1PdN63jKi8VjwVcdMPp49nPABiS96SyuMI1uRaQZIad4jef
         86jijKIV2Xv0mf1HpNbAPQHqLATzbjfKCRc8fEWRwq1PisOKGQ3LzZIGJHLGfhDbCy/0
         CILISXBMMbqSPF+PnuBnld09zHw6mKYme4O2zJpMIs2i1FlS1Dxfb8AugPCCDLK9QKZo
         JqJMk+RLzQrKa6kzo+FjmlyZn19fRL/nIZLxBGS7dVUeM5Zwxj9oVkRFOzLLN2xrOS66
         u0mf6c+4+jlWMDMIRDAo7GEbhVJJw3AnuCI2OXMyuX/oXk3WDq1ihMSjxEzEpHkMw/sz
         pGxQ==
X-Gm-Message-State: AB4q+uFZZuGACJ/rhlkZQOmUSrAYqUGvPlt/Hh5xJcYmlP27nUcJPTLi
	MKaDtigO2Xi6EvFD7puJy7JP8kbx1/Q2UGvyVpX06k3Q7leOZ3FikbTlG8vByVWY
X-Gm-Gg: AZFdTZeogjJtZXW9U6fbwty6ULTn5pkGIcfyIn3cSkcBJRy9Go6fYVSifnd9r3fHalR
	JgTMV2/cwzsVB45WWJAwhcxFGxpyL5llo8v4ridEO2mEThydqdFLQjgJUUNP36AUga2ashS5z0h
	iLYFHOvAEHx6e8rMsz3ePC2xZf5Oc/B6bsNIQIZc8xXRbQcwSaQfu2+EJ8mij57ycpjojsDpZe1
	tpet04ncjIQhIlmw3uIS0Kr2C1vkoFcF53NvrmhkClgBpy6TG2Wl3sV4fkXenDdeo5hM9aZP2ek
	52FK/iqimv+9a8r9N5sblyWzEWAD7EtiXA390po9THKxOuaWB94MGXKF19DIPh7ZG77RLPe5dRH
	J6Qr7kZWPjY4Yk3J3zFza9nNsT+5Jbgwsu+Oz59xgA/2PzoafSTsKLdJ5yT5s+7OTpAVveY7a2A
	+08Of1F907RxskuuQWVjIT2CC8ZxJGdi0J1HpaWAd7kiddGw1WtgJTz0z8iolPnjoN9usHQnwAx
	zB4lOoRWDJNUtSz39hnll87WUioZ9t2cztNyEaIZFY5iUUkd6Q5//MCdDKbW8s+PuLGj0OuWNVP
	AoH+D1X3l/7Hksyk0hEOfOUjKLv+pquOn4GY+MThTGYNLGblTEFPIwJGpw7s9e6RfhkUwzZbU9Z
	DIfG1NtuvpU76YKX6AH5l
X-Received: by 2002:a05:600d:818d:b0:4bd:c53b:cd06 with SMTP id 5b1f17b1804b1-4bdc53bd040mr24244215e9.29.1797844546717;
        Mon, 21 Dec 2026 01:15:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:45 -0800 (PST)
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
Subject: [PATCH v10 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 10:15:38 +0100
Message-Id: <20261221091538.17135-10-midgy971@gmail.com>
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

On RK3568 only the NPU and ISP MMUs (an earlier v1.0 revision, DT
compatible rockchip,rk3568-npu-iommu) have page walkers that fetch the
DTE/PT through a 32-bit bus, so their page tables must live below
4 GiB; with the generic v2 ops (no GFP_DMA32) they are allocated above
4 GiB on boards with more than 4 GiB of RAM and the first translation
faults (BUS_ERROR).  The PTEs can still carry a 40-bit PA, so only the
table allocation and the DMA mask need constraining.

The v2 MMUs behind rockchip,rk3568-iommu (VOP, VPU, ...) support 40-bit
DTE/PT addresses and keep working above 4 GiB (verified with Fluster
video decode on an 8 GiB RK3568, per Jonas Karlman; confirmed by Chaoyi
Chen @ Rockchip), so rockchip,rk3568-iommu stays on the plain v2 ops.

Select the ops through the match table instead of overriding them in
probe: the RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs too.  List "rockchip,rk3576-iommu",
"rockchip,rk3588-iommu" and "rockchip,rk3568-iommu" explicitly (plain
v2 ops) alongside the new "rockchip,rk3568-npu-iommu" (GFP_DMA32 and a
32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each IOMMU revision gets the right ops.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..0f982923d 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,47 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 NPU/ISP MMU (v1.0 revision): the page walkers fetch the DTE/PT
+ * through a 32-bit bus, so the page tables must live below 4 GiB
+ * (GFP_DMA32) and the DMA mask is kept at 32 bits for the same reason.
+ * The PTEs themselves can still carry a 40-bit PA (see rk_mk_pte_v2).
+ * The v2 MMUs (rockchip,rk3568-iommu, e.g. VOP/VPU) support 40-bit
+ * DTE/PT and stay on the plain v2 ops.
+ */
+static const struct rk_iommu_ops iommu_data_ops_v2_rk3568_npu = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(32),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
 	},
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them (and rockchip,rk3568-iommu itself, the v2 revision used by
+	 * VOP/VPU/...) on the plain v2 ops.  Only the NPU/ISP MMUs
+	 * (rockchip,rk3568-npu-iommu, v1.0 revision) have the 32-bit
+	 * DTE/PT fetch limit and get the constrained ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
 	{	.compatible = "rockchip,rk3568-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3568-npu-iommu",
+		.data = &iommu_data_ops_v2_rk3568_npu,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5

