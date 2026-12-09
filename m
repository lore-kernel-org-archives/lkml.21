Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823312;
	b=sgLraoiCwf/LS3DaJm5AsnII3z4V+PCtS8eQXlqpS0ciwdC/MiZdZbaMoeSqOq7+CJ2R
	 Sz415czizAyMvDwUvNpTN2DKSw7o5Bsa73sb7wj4JELBot23WOrNWIJmwpO462CoCbwpR
	 fT68hRM/PeNxBwiktuQN1BTQY4gNB1B83lWMeOMpsbSh50lkdj//90X7jSw7MHbl2s+4G
	 0BSIgy5B8g1T5+Cx+y70dMtHT3ilqZgN1jrLBi/bTuxZ/u0qvoo/25lDLqn2YKGPQV3kv
	 sjad9TG2X1TH39TM6sgtpSoxvXp1GxyuM7NjBUy5pAV/aqykbA6700QvyRvB6d+/GGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823312;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=tmuC6lNoUdPtipPQ0mHqb66UuWNj2S9VRuy7gQQAHeg=;
	b=CQe2KwiFPqeAAQhQTOaobfaHfeY7a7rW3lB8FFUKqeGgfEvO2KYjEa9mZbEbkTZbOMmu
	 E/b2cDNO5xsyJ06CmAm9vkpEPaWt9DEvg2XQl2Ckfp7nFx4Se8zEjoQd6sbU8/3FHgj10
	 NwDRRRGPgDvZa37iKb7A2UTZHUgpf3Qvnjc+pHbWnOBmpqhq/dhy+H2tzKbpnQWFF9gh+
	 WSAeJHrLbfmnEwzLPjwS2afD0AcVQ6t/UT8WTqdJ71c4dqDCAkQ9R2scVIUclVo5xCgIe
	 IhdgmGCjXmrAk5GwYq9HmEfVQ1Pa4AKvbtHtWelZa8tNdHKCqr/CrYDTMP9ggtT/f8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=ffU7DP06;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F8A606A697;
	Wed,  9 Dec 2026 13:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F8A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=ffU7DP06
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 618EA1D87AF4;
	Wed, 09 Dec 2026 14:35:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796823304; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=tmuC6lNoUdPtipPQ0mHqb66UuWNj2S9VRuy7gQQAHeg=;
	b=ffU7DP06W9cDMH0z9KX5Yy9giFHk4YmTXPfYgPGFKdOKV3afEWh431MmGmDiP8LyLAvVqd
	d82rKFOktslEe52THlOCi9DhYfXxHwMUwutyDEQCaT1Uss8qasGuputySp24fC7WVIqssA
	keoVpHRmP3WbAVZWTcrctx59Czhtq3R8WGAeH1p01t49/uYDzXKNbqOnadbPFtUO8Z6vXd
	rpxOtgA8Mi5J8wTadej+ZXgSbguO2vleSdEmwtpYgYxll2qUGxxfQ+Y6+uP8wYG6MAFyEp
	zs1IFCHik+w3/vJkzuBGSsPBSS2gyVN8ZEzurew9ybOOXTZWY19GVMpIk7LhEQ==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH v3 1/3] wifi: ath10k: add WoW wake reasons 28 to 38
Date: Wed,  9 Dec 2026 14:34:46 +0100
Message-ID: <20261209133448.1144601-2-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209133448.1144601-1-mick@yoxcu.de>
References: <20261209133448.1144601-1-mick@yoxcu.de>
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
X-Last-TLS-Session-Version: TLSv1.3

ath10k's WoW wake reason enum stops at 27,
WOW_REASON_CLIENT_KICKOUT_EVENT. WCN3990 firmware also reports higher
reasons, for example 38 (WOW_REASON_ACTION_FRAME_RECV in Qualcomm's
fw-api), and the debug log then shows "wow wakeup host reason (null)".

Add reasons 28 to 38 with their fw-api names, and also print the
reason number, so a reason without a name is still visible.

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1

Signed-off-by: Michael Auer <mick@yoxcu.de>
---
 drivers/net/wireless/ath/ath10k/wmi.c |  4 ++--
 drivers/net/wireless/ath/ath10k/wmi.h | 22 ++++++++++++++++++++++
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index e57588c19c80..eca6bb189577 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -4673,8 +4673,8 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath10k *ar, struct sk_buff *skb)
 		return;
 	}
 
-	ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %s\n",
-		   wow_reason(ev.wake_reason));
+	ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
+		   ev.wake_reason, wow_reason(ev.wake_reason));
 }
 
 void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff *skb)
diff --git a/drivers/net/wireless/ath/ath10k/wmi.h b/drivers/net/wireless/ath/ath10k/wmi.h
index 7f50a1de6b97..b59ec3728f13 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.h
+++ b/drivers/net/wireless/ath/ath10k/wmi.h
@@ -7060,6 +7060,17 @@ enum wmi_wow_wake_reason {
 	WOW_REASON_DFS_PHYERR_RADADR_EVENT,
 	WOW_REASON_BEACON_RECV,
 	WOW_REASON_CLIENT_KICKOUT_EVENT,
+	WOW_REASON_NAN_EVENT,
+	WOW_REASON_EXTSCAN,
+	WOW_REASON_RSSI_BREACH_EVENT,
+	WOW_REASON_IOAC_REV_KA_FAIL_EVENT,
+	WOW_REASON_IOAC_SOCK_EVENT,
+	WOW_REASON_NLO_SCAN_COMPLETE,
+	WOW_REASON_PACKET_FILTER_MATCH,
+	WOW_REASON_ASSOC_RES_RECV,
+	WOW_REASON_REASSOC_REQ_RECV,
+	WOW_REASON_REASSOC_RES_RECV,
+	WOW_REASON_ACTION_FRAME_RECV,
 	WOW_REASON_DEBUG_TEST = 0xFF,
 };
 
@@ -7095,6 +7106,17 @@ static inline const char *wow_reason(enum wmi_wow_wake_reason reason)
 	C2S(WOW_REASON_DFS_PHYERR_RADADR_EVENT);
 	C2S(WOW_REASON_BEACON_RECV);
 	C2S(WOW_REASON_CLIENT_KICKOUT_EVENT);
+	C2S(WOW_REASON_NAN_EVENT);
+	C2S(WOW_REASON_EXTSCAN);
+	C2S(WOW_REASON_RSSI_BREACH_EVENT);
+	C2S(WOW_REASON_IOAC_REV_KA_FAIL_EVENT);
+	C2S(WOW_REASON_IOAC_SOCK_EVENT);
+	C2S(WOW_REASON_NLO_SCAN_COMPLETE);
+	C2S(WOW_REASON_PACKET_FILTER_MATCH);
+	C2S(WOW_REASON_ASSOC_RES_RECV);
+	C2S(WOW_REASON_REASSOC_REQ_RECV);
+	C2S(WOW_REASON_REASSOC_RES_RECV);
+	C2S(WOW_REASON_ACTION_FRAME_RECV);
 	C2S(WOW_REASON_DEBUG_TEST);
 	default:
 		return NULL;
-- 
2.43.0

