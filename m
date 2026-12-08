Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745326;
	b=iWG2u7P5z/UxQzymtfCTL4eZa2mF1b1LJtFZaGN80n92rcu4GlTC0GYzc8G9LTe+1bss
	 OyF4YJvO1rbWXntzdBxA+z8tk+t2LqFFRnZFkDZb2n3bk6C0b2dGNjd+g2FWQpB2a1xfa
	 hCpRK4x7O4pClFSDfRmrUOO0DWFWXrzozy631yfylnykGHkM4xV9qkZWNmVuBSr4YF0AL
	 wPB7s8xgp0KjQatdpr/Cf1+XUVkpDy+mLb5+/Wu1Il0ZCI4BtDw8PcD68mgFdj3wNH1Rz
	 e7oFJabu7ZRtFD0wHLksvc82wtba4oussU8NpxiSt50W5J8OyrB7xOIEwU2d5rpnBwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745326;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=iexIZycL8QWQTunHTawgGzZzw50MmE9npPghdC1QyLQ=;
	b=l6/tqtEsxdnBZoFOpVR0RgCxHY4RY1PQW+Up2+EzSJ6jeJ8IgnALbAAAjNjxhD+cfF5U
	 FSoMG9f4hzB2GKS0qzgPyxPHTMgRa/jxMUEKsScudyNuzkntQjdVh6getaqI9/z7umfjL
	 TYvxm0FH6uxQbz1LdBUD4neSJEGFQr2onOyYXRxrt1sIrFpt6619Pjd8o0lbYKKXVdylZ
	 UKL2xeSvPLgLu1NL9T7Fy0kKSBBhRmG47Zrh/kkz4VHwKmu4Xeb72u1cZxeEfHHtDyaaX
	 k1wQwTB1HdrNlW92/Yy13YDtRELct0BFVAAmfxhwmc2VvUj7aLnRUjVxMisYF8KfcoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=EMRfDOM9;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E6D606A32D;
	Tue,  8 Dec 2026 15:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=EMRfDOM9
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddc712;
	Tue, 8 Dec 2026 23:55:20 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/3] wifi: ath11k: validate hw_mode_id in ath11k_wmi_tlv_hw_mode_caps()
Date: Tue,  8 Dec 2026 23:55:16 +0800
Message-ID: <20261208155518.34544-2-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2565dd77e03a1kunm1e5642b07759
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQx9IVkxMSEkYSh0eGEpJSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=EMRfDOM9z7m++by1aJmv3VMex+yZ3U3MCq7zDp0B/WOAkfYdC4n92Pxjf67aWlm7lyc7CJCpihCJC0iAtYB+gXVadiYq6O1So4aPHO7kLaGWlrCEF5htMti1weCPdfROucJrSK8sd9SVF5bNj65xWGG1hKs3Uua1DCvi/QfXc+w=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=iexIZycL8QWQTunHTawgGzZzw50MmE9npPghdC1QyLQ=;
	h=date:mime-version:subject:message-id:from;

In ath11k_wmi_tlv_hw_mode_caps(), the firmware-supplied u32 hw_mode_id
from WMI_TAG_HW_MODE_CAPABILITIES is used directly to index the static
ath11k_hw_mode_pri_map[] array (which has WMI_HOST_HW_MODE_MAX + 1
entries) without bounds validation. A malformed or malicious
WMI_SERVICE_READY_EXT_EVENTID event with hw_mode_id >=
WMI_HOST_HW_MODE_MAX triggers an out-of-bounds read in softirq context
and can panic the kernel. In addition, WMI_TAG_HW_MODE_CAPABILITIES has
no minimum length policy, so a truncated TLV can cause an out-of-bounds
read via container_of().

Validate the TLV payload length in ath11k_wmi_tlv_hw_mode_caps_parse()
and skip entries with hw_mode_id >= WMI_HOST_HW_MODE_MAX in
ath11k_wmi_tlv_hw_mode_caps() so unsupported future hardware modes do
not break valid ones while out-of-bounds indexing is prevented.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 08fd679..7259d81 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -4740,6 +4740,9 @@ static int ath11k_wmi_tlv_hw_mode_caps_parse(struct ath11k_base *soc,
 	if (tag != WMI_TAG_HW_MODE_CAPABILITIES)
 		return -EPROTO;
 
+	if (len < sizeof(*hw_mode_cap) - sizeof(hw_mode_cap->tlv_header))
+		return -EPROTO;
+
 	if (svc_rdy_ext->n_hw_mode_caps >= svc_rdy_ext->param.num_hw_modes)
 		return -ENOBUFS;
 
@@ -4776,9 +4779,14 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		return ret;
 	}
 
-	i = 0;
-	while (i < svc_rdy_ext->n_hw_mode_caps) {
+	for (i = 0; i < svc_rdy_ext->n_hw_mode_caps; i++) {
 		hw_mode_caps = &svc_rdy_ext->hw_mode_caps[i];
+		if (hw_mode_caps->hw_mode_id >= WMI_HOST_HW_MODE_MAX) {
+			ath11k_dbg(soc, ATH11K_DBG_WMI,
+				   "skipping unsupported hw_mode_id %u\n",
+				   hw_mode_caps->hw_mode_id);
+			continue;
+		}
 		mode = hw_mode_caps->hw_mode_id;
 		pref = soc->wmi_ab.preferred_hw_mode;
 
@@ -4786,7 +4794,6 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 			svc_rdy_ext->pref_hw_mode_caps = *hw_mode_caps;
 			soc->wmi_ab.preferred_hw_mode = mode;
 		}
-		i++;
 	}
 
 	ath11k_dbg(soc, ATH11K_DBG_WMI, "preferred_hw_mode:%d\n",
-- 
2.34.1

