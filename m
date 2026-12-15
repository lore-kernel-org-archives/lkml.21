Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350404;
	b=PLCbfGYZ81hGVBcLW9ETsKOMKigWll2nEpEV0CEn8U8FzTiKdUx/HFH/f5vFSBHahlNI
	 xUk4Of8KmYcHOx5x/jh3RsElIGxTdFsNF9gGSTz5Cs4gk/4jwF6yvq9W4o35EZyOR5c0r
	 XIhvSIkCdYT4TUN8Uv8v5/4S5F9KT1DN9ZX75L/Oj3MWISiS0RnqsBRWhLWlRhT/d92DC
	 84UvZ3Q04yVkPZr+G+B41RS5Q1ar98/J/LvFNPTBt0L8pWGuFEEi7SBv8jigf7X77Zicv
	 aMzmFn7+cZ+f6LjzgRLp8O2JS1MKk+gQjdoB6A2m5UeVIt8ki2eGON3MA/GB6Y+fJNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350404;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=8EfmkbIsl5QXETsFmKxHCCWBH9q0vXFHePw3JyJevfs=;
	b=ZwZ4ZYJ2fb0h0uAfAHTiizHtCns04TMqGLnTTxGhJO36b4dPPfQ4MK9075ODJOJkAujM
	 md1ks93GjYE7pxLnCygJMiIXACWKoA+L/xBVe2STTaEwK3GBn1YklwH1w7ub/7AnLEKEe
	 qb+JI396hCz6x/18VYkw3E0JXO0Rvsx/VWW6T9nWfi1jyksMVMY+fNTWt82GgPiVcNyvG
	 bZ4AskNf8PhTFj8ToVU7l1GaYIV/UJeR9ZzkI+7+xeQDPEEe6s/en+vDtiy/qpIeO+vtF
	 nyn5ECR6EIKOyj7g7h8wyuq71QIAeJPCceA/Oe4AWQL/OZmDRApxInrPVqDNPmBjDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=yeowPS3u;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE70606A332;
	Tue, 15 Dec 2026 16:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE70606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=yeowPS3u
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e873;
	Tue, 15 Dec 2026 23:59:52 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/4] wifi: ath12k: clamp HE and EHT PPE threshold numss_m1 from firmware
Date: Tue, 15 Dec 2026 23:59:47 +0800
Message-ID: <20261215155950.95803-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
References: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa27a6e80cd03a1kunm27c7045d1f28e9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0lCVkpIGEgZTU5MTR0ZGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=yeowPS3ut44FdZ1Lit9DsDxs90YEQU0NduRW1kiJLtqd/H6Zug+0g1c4ggrr1ON5XrFOMPDxux1MGM4ONahGMg/3w6OWWwq3D6l3kgzSdSIO7nNdRoInG3ZySJia/zpGO8a/o0l3Ug9NppQ/+VFpIi+uYhMWtqtElxeNb4Rkcgo=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=8EfmkbIsl5QXETsFmKxHCCWBH9q0vXFHePw3JyJevfs=;
	h=date:mime-version:subject:message-id:from;

In ath12k_wmi_eht_caps_parse() and ath12k_wmi_mac_phy_caps_parse(),
the firmware-supplied numss_m1 field is copied directly into
cap_band->eht_ppet.numss_m1 and cap_band->he_ppet.numss_m1 without
bounds checking.

Later during MAC band setup, ath12k_mac_copy_eht_ppe_thresh() and
ath12k_gen_ppe_thresh() iterate from nss = 0 through fw_ppet->numss_m1,
indexing fw_ppet->ppet16_ppet8_ru3_ru0[nss] (size WMI_MAX_NUM_SS, 8)
and writing into cap->eht_ppe_thres[bit / 8] (32 bytes) or
he_ppet[bit / 8] (25 bytes). A malformed or malicious firmware message
with numss_m1 >= WMI_MAX_NUM_SS triggers both out-of-bounds slab reads
on ppet16_ppet8_ru3_ru0[] and out-of-bounds writes past the PPE
threshold arrays.

Clamp both he_ppet.numss_m1 and eht_ppet.numss_m1 to WMI_MAX_NUM_SS - 1
when parsing WMI capabilities from firmware.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 75b259990..7d41c09ee 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -561,7 +561,9 @@ ath12k_pull_mac_phy_cap_svc_ready_ext(struct ath12k_wmi_pdev *wmi_handle,
 			cap_band->he_cap_phy_info[i] =
 				le32_to_cpu(mac_caps->he_cap_phy_info_2g[i]);
 
-		cap_band->he_ppet.numss_m1 = le32_to_cpu(mac_caps->he_ppet2g.numss_m1);
+		cap_band->he_ppet.numss_m1 =
+			min_t(u32, le32_to_cpu(mac_caps->he_ppet2g.numss_m1),
+			      WMI_MAX_NUM_SS - 1);
 		cap_band->he_ppet.ru_bit_mask = le32_to_cpu(mac_caps->he_ppet2g.ru_info);
 
 		for (i = 0; i < WMI_MAX_NUM_SS; i++)
@@ -582,7 +584,9 @@ ath12k_pull_mac_phy_cap_svc_ready_ext(struct ath12k_wmi_pdev *wmi_handle,
 			cap_band->he_cap_phy_info[i] =
 				le32_to_cpu(mac_caps->he_cap_phy_info_5g[i]);
 
-		cap_band->he_ppet.numss_m1 = le32_to_cpu(mac_caps->he_ppet5g.numss_m1);
+		cap_band->he_ppet.numss_m1 =
+			min_t(u32, le32_to_cpu(mac_caps->he_ppet5g.numss_m1),
+			      WMI_MAX_NUM_SS - 1);
 		cap_band->he_ppet.ru_bit_mask = le32_to_cpu(mac_caps->he_ppet5g.ru_info);
 
 		for (i = 0; i < WMI_MAX_NUM_SS; i++)
@@ -600,7 +604,9 @@ ath12k_pull_mac_phy_cap_svc_ready_ext(struct ath12k_wmi_pdev *wmi_handle,
 			cap_band->he_cap_phy_info[i] =
 				le32_to_cpu(mac_caps->he_cap_phy_info_5g[i]);
 
-		cap_band->he_ppet.numss_m1 = le32_to_cpu(mac_caps->he_ppet5g.numss_m1);
+		cap_band->he_ppet.numss_m1 =
+			min_t(u32, le32_to_cpu(mac_caps->he_ppet5g.numss_m1),
+			      WMI_MAX_NUM_SS - 1);
 		cap_band->he_ppet.ru_bit_mask = le32_to_cpu(mac_caps->he_ppet5g.ru_info);
 
 		for (i = 0; i < WMI_MAX_NUM_SS; i++)
@@ -5234,7 +5240,8 @@ static void ath12k_wmi_eht_caps_parse(struct ath12k_pdev *pdev, u32 band,
 		cap_band->eht_mcs_320 = le32_to_cpu(supp_mcs[3]);
 	}
 
-	cap_band->eht_ppet.numss_m1 = le32_to_cpu(ppet->numss_m1);
+	cap_band->eht_ppet.numss_m1 = min_t(u32, le32_to_cpu(ppet->numss_m1),
+					    WMI_MAX_NUM_SS - 1);
 	cap_band->eht_ppet.ru_bit_mask = le32_to_cpu(ppet->ru_info);
 	for (i = 0; i < WMI_MAX_NUM_SS; i++)
 		cap_band->eht_ppet.ppet16_ppet8_ru3_ru0[i] =
-- 
2.34.1

