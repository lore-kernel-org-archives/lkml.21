Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745329;
	b=BCBHFssbiWsqPgPSReOgxIsi8zrB0qC2fLAv+y3q3QBRqI1QUehwCGAP7L1f4FA+5BAI
	 /0yVZ02OmTx0IH4XtU8nsEBaTWsOHOGD4m6bmpIksyCROe+lxeYnnaDPpiUYCyfKyJ8Ax
	 wyF3hvLTlkrYDqOEX2Zfb/aNJqNqZ238qTsw5uXNNNPzg6QnQDUwC/m3ng+V3hk1QxpfJ
	 iN2QSwQMYvt29A4RGo63AK2+mrgJ+mkOYRnCwEJHGavIMWMtUTArPeg4FCN0ptLqGjRxA
	 uIsxafjIGJU2czhsoBDgyoc910qBUzbMKDISEYycjNYsHbBtnlDthrvxt0CNDi5RGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745329;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=0cYJfberiNbULASgSw+mfwC1HBIKTpib2tbym2730r0=;
	b=Uv5E+MkzQG3nlZ/W/tei78UaGgoT/jUF000fuoAZvjALuE34sIdMFz33Kn5rdiNVYjFb
	 0dclZg3fHy47iArvXPWKGJNLiTyRV1qpZjrvMLLMfhiKvG9ls9DI163P/ExgVrcF8r2mg
	 1xbI1Qso3hrw7V/Aem0xD5sL5v71+zJMGNMbiTNRxbXPDroxCB/VIjSg6pZPen983Xqis
	 wO38HHlqWkSdskdqtt9VWkgFrNKs2scMDi1sWncGpWHtDGMW9247jYZPdKnIN2TtCzJij
	 2Lzz9t+v80lPvN+B0voA9/ekL6iG3j2pQy6ESfhLgAsMBGTV3gFL2W3ICL2v1UNCjWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b="RV7btyR/";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BBA606A69C;
	Tue,  8 Dec 2026 15:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BBA606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=RV7btyR/
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddf04f;
	Tue, 8 Dec 2026 23:55:24 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/3] wifi: ath11k: check parse->ev before dereferencing in fw stats parser
Date: Tue,  8 Dec 2026 23:55:21 +0800
Message-ID: <20261208155523.34570-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
References: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2565de79c03a1kunma333471f7764
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHUJLVkIYQ0hPQ05MSBgYGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=RV7btyR/CFj0O0ofCK5XciEUSkG1JoGUScCD7fTlsZ1/XzjW1qKNtwFaH6Vo7m+w9pWFCSXq/8eGfGBxNHVi2ET2ZFsRaxVspUUDGeHfEAZAufQC/1AjyIhOdahqYLA6AzB16xkgsafZjLnEpJjcCB4ueKRqeed13MwnlQA+zq8=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=0cYJfberiNbULASgSw+mfwC1HBIKTpib2tbym2730r0=;
	h=date:mime-version:subject:message-id:from;

ath11k_wmi_tlv_fw_stats_parse() processes WMI_UPDATE_STATS_EVENTID TLVs
in arrival order and only assigns parse->ev when WMI_TAG_STATS_EVENT is
encountered. Unlike ath11k_wmi_tlv_fw_stats_data_parse(), the
WMI_TAG_PER_CHAIN_RSSI_STATS handler unconditionally dereferences
parse->ev->stats_id without checking parse->ev for NULL. If firmware
sends WMI_TAG_PER_CHAIN_RSSI_STATS before (or without)
WMI_TAG_STATS_EVENT, the driver hits a NULL pointer dereference in
softirq context.

In addition, WMI_TAG_RSSI_STATS has no minimum length policy in
wmi_tlv_policies[], so ath11k_wmi_tlv_rssi_chain_parse() should also
verify ev and len >= sizeof(*stats_rssi).

Return -EPROTO when parse->ev is NULL or when WMI_TAG_RSSI_STATS is
truncated.

Fixes: b488c766442f ("ath11k: report rssi of each chain to mac80211 for QCA6390/WCN6855")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 08fd679..431f0d9 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -6628,6 +6628,9 @@ static int ath11k_wmi_tlv_rssi_chain_parse(struct ath11k_base *ab,
 	if (tag != WMI_TAG_RSSI_STATS)
 		return -EPROTO;
 
+	if (!ev || len < sizeof(*stats_rssi))
+		return -EPROTO;
+
 	rcu_read_lock();
 
 	ar = ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id);
@@ -6814,6 +6817,9 @@ static int ath11k_wmi_tlv_fw_stats_parse(struct ath11k_base *ab,
 		ret = ath11k_wmi_tlv_fw_stats_data_parse(ab, parse, ptr, len);
 		break;
 	case WMI_TAG_PER_CHAIN_RSSI_STATS:
+		if (!parse->ev)
+			return -EPROTO;
+
 		parse->rssi = (struct wmi_per_chain_rssi_stats *)ptr;
 
 		if (parse->ev->stats_id & WMI_REQUEST_RSSI_PER_CHAIN_STAT)
-- 
2.34.1

