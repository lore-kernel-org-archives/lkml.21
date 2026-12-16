Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414834;
	b=2KKvTDUbu/OIlAN2ijEm7AU3pczkehkjHxvsdUhtIri/XaR7hFHHx7W+xB27PIRhJQWE
	 L0b5ghxghOs3srfFGLU5lv41ZeV2Fo/go0Mc5iAEEMxPdjOhvv6CETW833rj0lisRzyGo
	 /LxTMiK0JnwlcT2KWbqFkxbQyXLjtuKyn0L0pM7iPVLTPPhRbMv7TvX58oAdg+99JqDga
	 T4MrzwQ4h/FWiHYgHY7vwl6rUGUP/raz6zlhvTHYO69whcprWh+GWyKgB/ZijhU/41Iue
	 4mC8Fpe0RuZFRkEWYO9YgJ2hVGOcVCAebxF4DYTpQxoaNCx/kDyTMO61NOX9c0hVa5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
	b=ioAQlh9o1hc8GKxaivFnTc0F0qL1BZnmSEQuVmy3OY6rOdf6dxEuVeMYgEBgHWvv6reP
	 pxxHKOvFhRXqLYRTsf9xzlB7WxSIQPhg3XvkLcF+lTG5RdTix6w2m8bVqMa6uLGc8ODEB
	 BW1jAzD3RY9MjeiNi+Q5j+cy8oTKoVyUwt+JbZVlP+EQw04stamEylpM5luzEcn1M3BVT
	 3Wz0KGrjBronNpAWzSUzdBVvgC5MZU+uR4DSGCE5tZEmWno+B20vQtZrHSqQ/FX9JfXF9
	 rXSC7BACOaJHJnnN4ZvHIUl9vPaRoXzv2CoHN2bXUw9xx0ZU5RfWetmB7Afnz7yRV+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhNjVOYl;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B3260A3813
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B3260A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhNjVOYl
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so16523485e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414833; x=1798019633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
        b=GhNjVOYldIAjmU8Tk8+cxHl0P4JrA8Q8ZnMu9a5ZdHO/B6eVB/EQB5PNpOKtIX6D4m
         rRLc7wmBAhkQUOEvvvU9QA3TR82Sx0u9UDmtYmbY6Cl7hIiqxdLWHfM6IpJloDjOyjZv
         LKWrHgbSLRczZgHRuxxpuGiv7e3AhlFADfGvsGBQlU69LAXQTyF7WXR6bD/asFLUMayj
         E6UH7h69cx52HaLPOlrVyLXCrtKE+U8UdyBMp33jwHupi5rD/9iu4PcQeOv+WkCLhOco
         5bLqnIh0fZ7vdPFdZAoSWkBzWauuv9SfEmZt4gQsk4DmcLmC/aLuOHE1pFQ4wmyWYisD
         7ZzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414833; x=1798019633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
        b=StlujX4pqIlhra2Q2wNBLjs8F83z59DYvjTc84AN4WHXDQpyLsjEOCMjk1prXkqIg7
         G2BoSD6/nElvSFecYVdZ4BoKelJvOLfbecCBHlZ39Ous7HMF7Dc48B9vWRJPB8XG+jO+
         0cu6GZkLcDK04KNAPoJw+uywiF97y1WEnaxM2gvij+RJJumhTa3OR1ZCM57zFBQc836m
         O8hnyLDLR4XPle0LoN+WifO8VWEa4zrqxiWdx5ESbp7OKh1oX2tKJmjclB/K6JNwL4nb
         AalyOUQT/YC0cb7beKQgE1IdHKKA2dsLSuhWnnlb5iacIGPY/LSf1V24VmN17zLXenF3
         PRjw==
X-Gm-Message-State: AB4q+uGMTcy3pDhYIDN4EmAHxp9U6e5HNiOj3b6AKpxq0JtnYlaF2yXc
	SUE6dqxShxYC0x5wURG+vMdKG2oDo8EJhY7HwqQe03iFnR3UtfKGbd+ljk6JSpuF
X-Gm-Gg: AZFdTZcMt6bvAMAaHiXZANSyp0KMePWfJ7Ks/9XXPE0mBMs5or0HONJowzJblBRD1Wn
	0o3TVYfE6GGmwmsXWXMG0GigSOVi1CenIPKhTGENdsuYQmvpL/DBcp/xlR9nvEeJ4Cokr/Lco6J
	trd8AHuT1ESiw061umgqpT5b4YrK9wVaoxeyif3L8PCWdCZ8u6gYXdwUvFbJsyTUmkR9HAdNei1
	vcoB3Q2mBSY/2vWn3X2awhtWcY9xtEzWJy/WpujQSoE5tDQr2yzjjKIZdrCXJqjNsoyva1YOz70
	p16A04l6x2Q0qPzd+7mp6fcY2bwNkZxB9jFNXIIqw/H8MOrIUW9oAgB/m5a742X+q/0UU/dbS9m
	KjohyxX/enf8oPn6EtsT6xq9sM5F9dbQX9eS8Rg/B+FKo4EPAKIMLTUIHmhIpx9vf3moQkeoxgq
	MZL7CpFQlPW/QHrt6lhQ/Mb+FUzo/an0qaMIoyFMgHRT4py3e3hFlVgt3paQNTn+/A7D/xSvgaN
	kKscIMfxfsvZkeRZusb34sbMN921u8OiOvljony2c+T0xOfPIT2s80m7dLXjqUppjnKthmEIiAF
	4QYw0OoDMXilluQmOzNsHojNiisqmpIkei7FYeKs2OXxgSJGh5TQCZ9Ik7pdHK7sl3vo0W4U5V/
	cR2T55TGJJC49NMif9+yb
X-Received: by 2002:a05:600d:8402:b0:4bd:9417:dc50 with SMTP id 5b1f17b1804b1-4bd9417dd9amr19977255e9.15.1797414832655;
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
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
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Wed, 16 Dec 2026 10:53:43 +0100
Message-Id: <20261216095343.2504526-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
allocation and the DMA mask need constraining.

Select the ops through the match table instead of overriding them in
probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs to the RK3568 ops as well. List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) ahead of "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask); of_match_device() picks the first table entry
matching any compatible, so each SoC gets the right ops. Matching on
the IOMMU node's own compatible also covers RK3566 boards, which share
the rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..020efe642 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1214,6 +1214,9 @@ static const struct iommu_ops rk_iommu_ops = {
 	}
 };
 
+static struct rk_iommu_ops iommu_data_ops_v2;
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
+
 static int rk_iommu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1233,6 +1236,7 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,13 +1374,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
+ * mask is kept at 32 bits for the same reason.  The PTEs themselves can
+ * still carry a 40-bit PA (see rk_mk_pte_v2).
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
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
-	{	.compatible = "rockchip,rk3568-iommu",
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible, and of_match_device() picks the first table entry
+	 * matching any compatible, so list them explicitly to keep them on
+	 * the plain v2 ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3568-iommu",
+		.data = &iommu_data_ops_v2_rk3568,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5

