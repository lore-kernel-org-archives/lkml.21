Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854234;
	b=nLhCCp1D4WJCM7Fh2VSfdIK0t9EEb/IHBdIlEKaMu01qAAfg57hsvFCxIekSy2gnI2xp
	 PuZk+ShZqBTQv4xSfRbA2C2IgzrhUrH4SsjiMKsasbyL37Dzb/+dNUjFxwMKAbyNmGQGL
	 YW5it/9VNngB0BgUqPoheexpURD2f/bBBr0LZ2XwZanVOGYDbZcMQzEphmXGMaQ3is+FE
	 AqmxmnluyiFaX31pEp/Qe6RgGu+1+hlirgxjcwCC8MEe/V6u8B+chx0z1O80OVyu4ro4A
	 6W0sWHScei3h8GtczaP51toNIRGNQOzxRWwqF2OFUMllpMTepj8FpoSP/hevAwr6e4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
	b=Se52Y/G7U05ZVYvFdb7hEzDBSt9c3B5zWrbbU2SL/TLUB2WtZmvk5S0Go+nIcbkCT7a4
	 YF8wS4+ShbSAPtBYcmOfp6tkhkt1rKha9110XqJRDEgG24P0TSayXNSa2OX93YzpiVw3b
	 UhW2g7BayssY9+SFlNkRIQW6/vWRSGvhpOWJB/8bQN8ZvdfjV6qWbCbtPu2DNq9QAEPq2
	 4xWpshlVOy0VCZnWXyuFcj0TnczS/StFkK4yJH+0Xcv+wq8PmbR51DECe4vYkVvuBs+Q3
	 hni9UKVzl0L8U1a/aDn6Zrbc79U+TTu4BBZ0xLSYfRfPRjH0nDIQsNYComu1Bi+KW7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpnsfuuB;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E3060A2610
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E3060A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpnsfuuB
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so32941515e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854232; x=1798459032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=dpnsfuuBFMxelbitbxztcB7vkMY+w6+An90C1aIPjc0b8sXNj41E93xqVh9h6CqFRM
         sxtcLgUvSbSsiabn5Sc/HHOY2fW+J/LRy8kj55WaqKoDy5eWql0VJ1bPiPdjbwmZ7Om4
         +nXdO3LAg5SYZ+66eeRyWA61wc7xBAu4N7tKC++HT74RcyvEVfa+0bGHjE9Aae4jVffW
         GBDCzbBUJXvHazi0LTMXHCt0pfORua06WO0t5MWeC35x8kwYsfc+/dsYG6ymueGSgQEQ
         tF8P5gNP/a3HIv3SjZzHdqQMPZ28sICx9jkwL1aMBeE4qARZVwC9LBf3T33G3UkoH7K7
         SzsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854232; x=1798459032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=jckFVVC2V218T0V7CJG/HPtwVZQSFndYQ17RZg8Q3HpC8dVMiy9vkNBG18y2T9tZna
         Sd8X/PtxPpuN/ZUZZjYwHi1MD7G/9mchgp7u6T1HqWM5EsZY6JKhMG2ofOYoXxJ7HwSe
         B3cXnhAJvvNiEVBDSOReFfXyr8aSGwF9IgzJ8PtFdYlU2fas682HpdzC+cJXS20bK+dc
         /8g08ccBlTPZCdQwqwZPK+q7XXYLMnBWITEO8jT8zbC5QFzWNp0n9sXTzfy5w9jTXeQa
         2yFrFv0SC6TOeZ6Rj5jXxV7WvifkVKxXpL5gTLjsOvJrE27ZFijStCkiu6whCldHLpga
         FkIg==
X-Gm-Message-State: AB4q+uE1LABYmXDfI7UOBDXTgT5OnSLhaUxnHfOETzeGexO2KWJvBzs3
	JacyrrSm4yyqaEtLLM/V0RpkTJmLCPLFruHR5g5o2aFtRtBLw/wMZtY5IPad83NL
X-Gm-Gg: AZFdTZf6nSRDPYgcVJYBcmSeNvVNgIsNHlJakuBMGUb76mwXXfPtdzP3Y5goBIBvhDn
	J4ty6VATKfSxcHE08mbEuQagpyy0lqWSvdy+g48DiwnTNtAo06odNpbzgOyL12u/joMucXj9+5c
	9FyAL0IABCaXhDTRVivuWcBrZxDMb16zRgZhbrxg93isKMT2fEMxeznfngmcUbDmZjFc6ym/VUD
	u4MK24D0uj9hIbYzkAA1q/gj3WuwoQMVEhisHtrSXiAXmIOwkm1a0p5f9IutWPBTA6p+yidfZRz
	CUBBgXXfoEnhcK9wNbChVhT9ZFOc0lh7BnBG2WO4IzshDoU+2/VGSoZJyLiZ13vBczlSUqX/Sn6
	TcH6uQ++YFfE+aTyO3n0fbjAi+dJd0drK/jd4QjW64A5FOK6NhiEYVmhJpMeOS3xDx2jwGO5VQk
	i9RiVuaYvbfxAhBVTN5/WfcP2el0H3wcWPOq08YnWm8FW3gbuJtv8f65cM/wpUnY7bs/Ueya7Kf
	C/4yHs2DS79SaTzjkstx6Tm9gAkd9kXLMiss4IZCLiyQvcVNOVSRh/l05u89O4N5+gdsTOqTJ1D
	TopqXPCJFBJor54OWeJWMXx6WdgRXekJE9VDfv/l/cVAWqveVOK5ocCNOs/Suoxk0vnkjb/1wEb
	cJ88B3AQBPvbwG6a7t0n9
X-Received: by 2002:a05:600c:3ba8:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdb253d6c3mr106783895e9.5.1797854231919;
        Mon, 21 Dec 2026 03:57:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:11 -0800 (PST)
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
Subject: [PATCH v11 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 12:57:02 +0100
Message-Id: <20261221115702.99742-10-midgy971@gmail.com>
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

