Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745326;
	b=kjaGKTscbqQjb0eY2hZ4yTPdoJVP+wd289Kg8Ia+bl84JaAi8DgZWuN+e7TPIgqqcTno
	 EKOQs7gO/9OdwXZp1sYAH0mzc8PjpisE89cc0TX7nNYBVtDCa/DODCIkX36ACA7luqpwc
	 6gVfgpX4fFp46CD/QR11EwRmdA37VjP0idPPRh7mGtiCO3D/01siXWecnJJWV5MR/yt4O
	 LHYKCfJrKQe+v6/Nj1dDMY7btMhfDBqMHS35KmFUfpxh4hEpQ3ow9RHgCj1zN6ZfcxrWq
	 OhgVQnawyBLE0phkrExElVDg6yyfNUunF92Dp14WWxu1vYmUX4HlTG2H8F6PZH52yNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745326;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=8/0BdzaiMiMXJpNJ1woRgw/zLDtdeSppCfaOm7T2NEo=;
	b=VwbFAqyW1WBNCIR04KS7vIBlPWj1kjkMBcUf10j/KYeLM6yFIm5Kl7UNBPkqD9rwRkpq
	 N5pieOnIQllYzUAPdCR4N6YNHGvCrkijl6uR/wonv7HNwTgDiXIQNybZCqkymerEjMUy4
	 3Rcf/cTFzztespOi3fwbJ8UQAaNBPSXrZ25LEuWFy6RNYUaXAS7yfX4NsNa5RZOv1qu0Z
	 2DQJRZcf8zwjClt6AcfD2PpOgbZKxhrCfFD4qhv3TigGMWiVS6ENLg/eUpNiBs6rGYNE0
	 CD1zlmG/Go0PoTc/BJI0lMG7cgqLT8bJM4f4l6e1yLtD55mAHeLge2kIiW3h6BHofxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=2piLxcfQ;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD28606A330;
	Tue,  8 Dec 2026 15:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD28606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=2piLxcfQ
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddedce;
	Tue, 8 Dec 2026 23:55:21 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/3] wifi: ath11k: validate ext_hal_reg_caps count against num_phy
Date: Tue,  8 Dec 2026 23:55:17 +0800
Message-ID: <20261208155518.34544-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
References: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2565ddb3f03a1kunm1e5642b0775b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGEkYVh5NHk1PH0kfQkkYTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=2piLxcfQbxYVfhv/fLv4FUujINnaPcZBNhSDuJHZc3N1KMg3GHxXewn/pRvbS6+EFQSpzDL/IUaUxGHNXzy8YN1IsDCtgAdk5gnAyKK8TC+YRzyWH4dNfwnnk9DNsGl7OOD0/2Dqa4GSn41jJJOlUAOTyLpocyb2FMdCD3zOjAM=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=8/0BdzaiMiMXJpNJ1woRgw/zLDtdeSppCfaOm7T2NEo=;
	h=date:mime-version:subject:message-id:from;

ath11k_wmi_tlv_ext_hal_reg_caps_parse() rejects arrays containing more
than param.num_phy elements, but ath11k_wmi_tlv_ext_hal_reg_caps() never
verifies that at least param.num_phy elements were actually present in
the WMI_TAG_HAL_REG_CAPABILITIES_EXT array before iterating up to
param.num_phy and indexing wmi_ext_reg_cap[i].

A malformed WMI_SERVICE_READY_EXT_EVENTID event advertising a larger
num_phy than the number of TLV elements present causes an out-of-bounds
read past the skb buffer in ath11k_pull_reg_cap_svc_rdy_ext(). In
addition, WMI_TAG_HAL_REG_CAPABILITIES_EXT has no minimum length check,
and ath11k_pull_reg_cap_svc_rdy_ext() truncated the u32 loop index i to
u8 phy_idx.

Validate the element TLV length, reject mismatches between
n_ext_hal_reg_caps and param.num_phy, and widen phy_idx to u32.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 7259d81..6695b3f 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -495,7 +495,7 @@ static int
 ath11k_pull_reg_cap_svc_rdy_ext(struct ath11k_pdev_wmi *wmi_handle,
 				struct wmi_soc_hal_reg_capabilities *reg_caps,
 				struct wmi_hal_reg_capabilities_ext *wmi_ext_reg_cap,
-				u8 phy_idx,
+				u32 phy_idx,
 				struct ath11k_hal_reg_capabilities_ext *param)
 {
 	struct wmi_hal_reg_capabilities_ext *ext_reg_cap;
@@ -4840,6 +4840,9 @@ static int ath11k_wmi_tlv_ext_hal_reg_caps_parse(struct ath11k_base *soc,
 	if (tag != WMI_TAG_HAL_REG_CAPABILITIES_EXT)
 		return -EPROTO;
 
+	if (len < sizeof(struct wmi_hal_reg_capabilities_ext) - sizeof(u32))
+		return -EPROTO;
+
 	if (svc_rdy_ext->n_ext_hal_reg_caps >= svc_rdy_ext->param.num_phy)
 		return -ENOBUFS;
 
@@ -4866,6 +4869,13 @@ static int ath11k_wmi_tlv_ext_hal_reg_caps(struct ath11k_base *soc,
 		return ret;
 	}
 
+	if (svc_rdy_ext->n_ext_hal_reg_caps != svc_rdy_ext->param.num_phy) {
+		ath11k_warn(soc, "reg cap count mismatch: got %u, expected %u\n",
+			    svc_rdy_ext->n_ext_hal_reg_caps,
+			    svc_rdy_ext->param.num_phy);
+		return -EPROTO;
+	}
+
 	for (i = 0; i < svc_rdy_ext->param.num_phy; i++) {
 		ret = ath11k_pull_reg_cap_svc_rdy_ext(wmi_handle,
 						      svc_rdy_ext->soc_hal_reg_caps,
-- 
2.34.1

