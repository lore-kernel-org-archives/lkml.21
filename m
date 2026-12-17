Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466672;
	b=gE+v7Ba41aqBGwe2gKvlAlZ7PqGd4oxcVF4aiiBK+1zwLfz9J4nN75/Cl3woVVguqAfG
	 HXqY/3Yk32UZHtXRweINLGtuKBBv5geaRlhWVI3l0P5NzFtHElJUpexoixcOcMJrt2xeM
	 CIYf5ufrgx0aJcsTsuHkAwRkNKSGOUToLVkBoesMvqGNMi008lL8OGMWge4sOCre0BLNN
	 8veTJpmvXCfqK2rN/dn8Q7m376gebZaDhBwTVbjSp1q0eFMgV8AWOcj/SoQJkzB2J3xUZ
	 xXJnk92Zx7hceFCxGQ9UlHDwvGZdD6vkiYvlAlJkApOroBKtJO57CuvEMYZ6e6q2LZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
	b=FCITFAPbpwWWigy7sT6H3xsitmEtG4SvUGhV4NJLjxvEqLUC8nkeMsRf3UEJiLiSZnlj
	 shh3xMU2vg1xBpDZ5tG1kQZ580EQexllBbBmVEjYLKwwR64pLaKTkqNyT9SDgYjh1XMNb
	 DFfcnXNKmTn8gcbMN+u5wH7rNDXnghUaPjb1z64GxLfRLiIeK0lma9OaDfEx7lFg9LdCQ
	 eVdDf8iUPyUkRLoAf2DHsLKEakEE4ce0t0Gd6Fzqvm6H7M2S82b4fvZBDwYNwq+b7qEcz
	 CcDjqPb5HP2SFPPk2K9W+81VFwEB6XP8xcf3NPSUHgVkOR2BGu/2IpZnSKgLk0BirgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRuhp1y8;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C0C60A3811
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C0C60A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRuhp1y8
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3edaso78581f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466671; x=1798071471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
        b=DRuhp1y86sJqBcJgrNJKFRGpGfWR3plc5vz6E3hOY+iIsVF1BKLkkThiz+YS6uaE5r
         OC8Dw/eMqIeIQf7015yZChBqezn5Cvd3Qc3FlVWoWOW+G4H9G6UGT6hFuzBM4glHCg/7
         jPL29CahjqmniEUQmN93yHAZKpwtDZJI2vSXKYnm//GzLiZJYjeLN8W+1t74c8JLk1SO
         5knaFLuRTzgtrZG3ClueZfL7JwYZyuHcQAxWUZHQRMxLyEwk/x3q2PWlDPEXx0wzRqXM
         9WdtHoHndtWvcrpTEA1qh+xud6FSFn5JHCx/ShX7/4kQ/u257Nex53hb16uq7FizPmjf
         2HoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466671; x=1798071471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
        b=R0QJuw4Tfk6QtVb3Bkdlv5pE/zIKC7ChgR7Zag99ds8GS/rNMhjbTN9coBZFsFZ8Mi
         Qly7IIJV3HJ8n9KUzwssBqQf/tercUzlyAb5EfTAwntbz0YSpLdUocGDCsyhUa3ZgliH
         u2myyl82EAzqoYMCVlfgUnjP2fNSK/XkQMcygcTpZ+qVy2h24RANbCBN0d9PDwk1DbZN
         x7IiGWC7DYRIkEFdJg4LKGFssfY2ZkeTL287MeyYUnb/Wpc8sISTxAi/+B3TX4hhTU4P
         /gBTZcxv+M16wqtZPa2raFHehHAHPnUWkUeGWr6lidow64RfkS/XRwX7KQeSgs0L8yQB
         7Qcg==
X-Gm-Message-State: AB4q+uFGd/hWvnTCOmnqDnFjV6fXU99+2lWZSWkRz26sREZ4AdGzW08S
	3Nm7QH1PC04PWnzf951YaW1FOB1LWpuk61eyxiLB618S9RMT0ngCGliQZrFJk3r9
X-Gm-Gg: AZFdTZcEbqXXbjwxZUZ30Yv6S0Q0OMSv/fL7Ttv047gIcC/Y/8BySdTJfTcVoVO4sUB
	X6M6109ixEaBInBrr4D3lXZq7piOglEXMkvQxCNcRkavy4ngS2PaGMsyd3Be8dW/R7Op7Fyqd4p
	vW+KK5xNfoSdujmFOQ1wr97mq5bdNjdRTE0qjxAZoQbHQ7aLD4kZj/feriXE9D5RkOMXOfryc16
	Rx6sc+G93RlVqGDAOK4sSY2DjQRHHE8O+dX/Th+hWzypr8ID9qNxnh5BaUHKIqGtzIIPpiKOWVM
	p0Ltl6elF+jEnbqQXKzcJoNHb1P2Y1apcggE/PTf5dmr39fMhh/RMNdz8m8dTMLdQhSdrUq8F50
	U3pcUbr/wWKcKEXsKktKqtRJxxpIYQWyVUe0fyVJL3HEJhGp11huyHzfhgkQqLyYB260e1pn4H8
	PVbgX/m749Qz06sYCVFkovagUrEyGB53EpA2zWJkgBIniyXSW0cEXQCO5RxjBiqBy/saXqqnh9W
	+i65A+y3X1K0WL+IscApbhRx+cWCXAn5/YSkSJmKn1JDp+I08C2McmjCFRt3hDMy0/vjyDjF58f
	Oq8FewoxoiaTaowz2z9mLXMkYEwwEovrpvFStnXUF6JZWIL/KcO56/WoTf2HRK0o3InCoaSazze
	k/4xz9fQiSOQY5Gw9qyMLFBmM
X-Received: by 2002:adf:ff88:0:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4ec1af38b6cmr251335f8f.2.1797466670533;
        Wed, 16 Dec 2026 16:17:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:50 -0800 (PST)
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
Subject: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Thu, 17 Dec 2026 01:17:35 +0100
Message-Id: <20261217001735.3242899-14-midgy971@gmail.com>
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

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
allocation and the DMA mask need constraining.

Select the ops through the match table instead of overriding them in
probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs to the RK3568 ops as well.  List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each SoC gets the right ops.  Matching on the IOMMU
node's own compatible also covers RK3566 boards, which share the
rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..53f74fbec 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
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
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them on the plain v2 ops.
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

