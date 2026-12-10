Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935985;
	b=lmBmrpQJ2PobVOPBkQ7ztEgAHxhdUvnKXw7m4zTWH2NjX8Z8YtsdvaRNsJwzuWavSVtz
	 JEo91QmFxgAojXHOJp0srkk3h5wC4asFloXV8lQX41+P12GuLqMFYsFt7riTH/V6WnJnd
	 VQNbGfg3VSUbYuo/lBSm0eR2jcEDu5hNruu4tnXP2rF3+54bnfnp7shvForySAZhjbAzU
	 Z0IzXubNyTQjSDNILAvS8Pk06X87vGlVqb6SZC2Ii4hDpIMRjCfcFHRQH7zFB6md2B0RX
	 0N9uyYCxjIVjLdgYQcAh2pIIzwC9dt+ca+VEjoDSMmFGho8fD4pE3ypTLqiExFBTX1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935985;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ug7s/ndgTfk7Dlgj1Lt8+lFZQgnroV+sPAMJK01UWeQ=;
	b=OAGvFn2Wx50nBQ/p6oZ75JyMvSaOOUc8X9gE2+VbtxhhE8g1iiLThZRusJ63/ionKfbr
	 yIhO77clKQpA7xldBkeaCMr+RDiy0H7t/PCkb3uFzdyMquXqzd0sYdvF8z9p5U6kf8V1o
	 +TqtLLu71yS4s0ZwjKQ8V4xrK20c+p4xlNQ8IGSQROvXhiXaboWFhw1pbL+7TM/ZA9NZn
	 qHmymgjcjTGxpoyoagi/vJrNMNcuD1TiDv+f9Rbh2AMr+BwcmPUXK73HjWuysbBTl1BKY
	 s7Tj2yc725jf8xe05QXor6eY8ca8x9qR/EducR/0htxy2cm6Ir/wmT1Y/vxkGmOpjog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=WYNLngIQ;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98887606A325;
	Thu, 10 Dec 2026 20:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98887606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=WYNLngIQ
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 88F5F1D87BB2;
	Thu, 10 Dec 2026 21:53:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796935982; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=ug7s/ndgTfk7Dlgj1Lt8+lFZQgnroV+sPAMJK01UWeQ=;
	b=WYNLngIQjNSOAnwEhMWRkAWR6+1l4/g828P1zYUzVdOgjA8vLyVkHQakHNkw1g+4QXtHCw
	HYTTQQRMWwAau5GJzrSz7/4aDOJmgtlGrLYGQDJ1IKO+UBY2ufDxccOD2qABRQfQVuX3dj
	75U57YymIcxqsGtFPB3Z81+ijYttIYst9LkcSLZajN7MJN+35GwLRjOytwwqNyXIA/vxV9
	plLtD1Q6GQqEn5SDfP2SIafJ7NERZ48gsct5yQhiuVqwDvIOdhWj1pdbSKHz0Ho844HVwu
	kf9lH2+zorwbSOUsuvH4ctjppvgX8TiJlGChJG85ey3WnwTlLMOzlrWut8RsKg==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Shunsuke Nagashima <shunsuke@nagashi.ma>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH ath-next 1/2] wifi: ath10k: wmi-tlv: complete key installation on the WMI event
Date: Thu, 10 Dec 2026 21:52:50 +0100
Message-ID: <20261210205251.1753951-2-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210205251.1753951-1-mick@yoxcu.de>
References: <20261210205251.1753951-1-mick@yoxcu.de>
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

ath10k_install_key() waits up to 3 s for install_key_done. Only the HTT
security indication completes it. WCN3990 (WMI-TLV) firmware answers a
key removal with WMI_TLV_VDEV_INSTALL_KEY_COMPLETE_EVENTID but no HTT
security indication, so every station disconnect waits the full 3 s and
logs:

  ath10k_snoc: failed to install key for vdev 0 peer ...: -110
  wlan0: failed to remove key (0, ...) from hardware (-110)

although the firmware event arrived 1.6 ms after the command (seen with
debug_mask WMI on a OnePlus 6, firmware WLAN.HL.2.0). The event handler
only logged it.

Complete install_key_done from the WMI-TLV event as well. The HTT
indication still completes it for firmware that sends one. A second
complete() for the same key is harmless because ath10k_install_key()
reinitialises the completion before each command.

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1

Signed-off-by: Michael Auer <mick@yoxcu.de>
---
 drivers/net/wireless/ath/ath10k/wmi-tlv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath10k/wmi-tlv.c b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
index 01f2d1fa9d7d..36234299d116 100644
--- a/drivers/net/wireless/ath/ath10k/wmi-tlv.c
+++ b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
@@ -756,6 +756,7 @@ static void ath10k_wmi_tlv_op_rx(struct ath10k *ar, struct sk_buff *skb)
 		break;
 	case WMI_TLV_VDEV_INSTALL_KEY_COMPLETE_EVENTID:
 		ath10k_wmi_event_vdev_install_key_complete(ar, skb);
+		complete(&ar->install_key_done);
 		break;
 	case WMI_TLV_SERVICE_READY_EVENTID:
 		ath10k_wmi_event_service_ready(ar, skb);
-- 
2.43.0

