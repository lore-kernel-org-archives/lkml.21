Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942834;
	b=ftWGAd3okYDDiffhMm7FG77tomD/ST9Wlk6a4mIyh7dwQBS8FAQlOyA6qhDE7yCNtZ+U
	 eC6cEn9+vW/VhTabS/NtUM8Me3CAWuXIdrWAWSx5MGd3EuUDzhyfmw+uYLcgtIiHZlyGg
	 7sG0cMw04wSp7rv1logx2XeF1RGxuOVIoQicPL3vEz6QRcf3yDGLbP25P1T6DGUpnNKXL
	 DD5ZH7x57CKJ+5kRYTSRXisQHqzJ7vXWii+MqutwHMV4ppznUZPK0UqEfbeIoP5R20WXX
	 on5d2eGp4l3BL+b70ijWiJqqEP7ZBvWIF9hl1uc1t4cinlS4I0/tR8vXG/1YGptdggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
	b=4JSioUW69YDuoRk5xkrON5Q1vHWREhPg0LRLdotBMqqG7HtSzSDMnfO78BQHRzBKexdt
	 y2qApI9pE5PGzATogAO9CiTXOlq3h9qg3lDbVscLsI2WvcgUuOzG5TQys3l/ExMRYmW99
	 8/EroAAXhHoL+Jc2fUdoM5cFoSFhpQpo1vr2UsvIe4ulFmjEUx+weQQhifqR5l47oa14c
	 ErvFQMW58AO+QFtYFCz7hLbfrveU/1q+35l1qfD4MsWrPlaW26r/hpWm3ol3QEJdeMu0o
	 l2+Pg+ZDtZgQdoHI0QjTlRlkBNaDQJN8L5NgRjFE/bUbUCuwi5NCFwJFuBltr9kQ06A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijv2+j2z;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D9F606A6A0
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D9F606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijv2+j2z
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso660380f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942832; x=1798547632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=ijv2+j2zHt8hyhh8acoCdoBTmtU6S2YTPJQSj6rw4USMYEhsVzqowLKJwUAaFUfGEu
         jhaOx4lg/AOcqq9ohe8JOmJ6oUKvHt76H7xxcH7hgTlKPp22d87S8I9L9Svz2vnt8XQr
         0vIYzIHiQN0L2ge+qTrOJ6th2OBLqnhcJS93otwufwfnBwsJ5cRrW25eTra+phhKIL2V
         OG3Y/dLmD/e8+SsBFPFKI5cNUKif6l332cs3sIWVGstsMmLT43TVDzqCurXvBiRBs6cQ
         DHSh0qtXQ5ThEqlnW3VwxJwXK6HYEVvTR+y+eSME+6DjYpKtuFFjV48udDhbJGHmt22k
         ZSpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942832; x=1798547632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=g5cwREV0RbyBjO8agRsHbakN+IyOIAnKf9WPADUtQje1JEFIFUnm/S+4aRcal8ShgY
         optvOjgtMJO1ShpbRjIu8MQjVUMZxk2dKimG7CLjW/5oUnWoKJC7EiOPmevjZCsRXd3C
         joN1yvm3obeZQjW36MrIqntY90tsugfkAd/5B61g44RYxaI6AIbiPMuPhTmS7a1ZoNy9
         LaQDBYR9jGSiezNrMuI84xqHEde9Tdjthc/cUxA18z9C/Ab7E+FQkuoU/IIbAp7XKAMf
         XBNqJp8gv8I06nRAlM12Jp459cMc9/OAHTNcvJPLTFTAx9sJXOoCvxmJVlWTJUjqyAb5
         pW/w==
X-Gm-Message-State: AB4q+uFCGeM7fHxmSRXrExgIFtbOCWqVe3+nAAA4nZXWhsqzdmQecIbm
	n5Ug3gjZ2xVy0YypFhDAvd09kRbL2mZFyIULrU7FEedC8EW8rTndMgnCDR/CUyXf
X-Gm-Gg: AZFdTZfOSFq7dslY15evf1kLYF7RlUYOOyDpSumZjnocajr5pPKvWus6q1DyQ9gQoKz
	5FwanSJDnWjI0ClUlJo6MrHOa13oS/3uKg2sGO48qJaA31wm5Fh1apkH52Fiqz8i7K368qLmjGZ
	J6+ip8jS0ph3lLqEswSV998JnChALSIMrFAoizA2E9iNotELv/TtiAUwOggcYhx25xZP2pcBHDV
	DWfveBswCcriWX1HZQxrj2x97GS+UoBd5/XHceWIn8csdharEnbkH3E4Jz6eWgVo8xukOGBxzt1
	JdH6V39HerUcM17xNMEVy3DHuQhsOQ1SrY8agd4CnmEWUnFkPThMwEzdDlHFOk08/xh2wn9413p
	MqK6nukfLPVJiLGw0eebiPy5m7ErkqTGZmzCGTiA9cuBm5BLXv37mrOlrSkwpsosboQ3ZsOM7dt
	q3y9NxGu7lmraxOvBK7Jcu2leL0icWloS/YSA0YVp2JDBxwpNUu2mEkPoDwb29n64BrH7e/6n7M
	rMmwEhvC/CBlSmZLGJJA6oqCZj/wJW2f0sKF6MYJh1GfM7crFx3PXUolHhSEFPhkXf6cr9Ipj/l
	5bYkH0gwKRAW9RQbfB6/Kk/hDQWH2nmAF+bztc0kjh2Xf9piH8NC35PnzJtlTYcCfjlsF/bNPL7
	C0jSm103LSVwhocx5xCdIye9GLehfGDHkihNS/wNBqQ==
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id ffacd0b85a97d-4f1384de2a7mr1402947f8f.18.1797942831835;
        Tue, 22 Dec 2026 04:33:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:51 -0800 (PST)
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
Subject: [PATCH v12 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Tue, 22 Dec 2026 13:33:41 +0100
Message-Id: <20261222123341.89205-10-midgy971@gmail.com>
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

