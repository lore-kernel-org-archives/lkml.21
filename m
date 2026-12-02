Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207340;
	b=dWzAXEltRIEuj3bnGvZLfaxH1XgGbktbwbreuIRSwImNb3PX2PDH6nwaGmk6uORzG5l3
	 ce5ARlc0aU2myx9KoLT2uyeIo41/enG3iwRtjNSZ7h44tiYwOJPsYyn8erRFmhxPv6miw
	 peaDfy8D8anqkhI4Z5mmx2gpPoEkEUfJp6dlJ8ya4NywnJ3e/kIsZ2hjBAbZCrSVoheyI
	 Q/2oQhiO9/CIVHMbtCUPnfvQpxbiNWmE6dYxHc52y8AmVnT3BxDtO8Qf0inlFGuISnRQy
	 NEeEbcoUmdE9lyevm21LyriFrontYvc3C5h+P7T2L83Zbf0wDYkvm9O15023gbqnXPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rRdUrT2e5pCpF4ZyiOmokYnbICneEfFCD5WRW6S70oo=;
	b=pqtt6G6//pqZR9OWBO48sQQyMeDktYXiGpphDUofy8wkhv8fMPJxEruA+6LuLv+VvjjD
	 W2kAT9tJiytYIcL6buUSX8vidgQJHXAHWU3RwuEkRpBUdGk9rkTWmAHUDh0GeH39BhDoq
	 c9sRQ9vAFyf6ePassDKNORI0/hVG/SoqiHE5WkjHjWzyNGm8Mev2bMdjLtflF54gO53jh
	 8DNz26U8/ilIRsjKA0fJ9SdsG0SQYeCA1wCe2IlCrau0f9TvoQyi1T01JSY+g2EZC/8eN
	 mX2PajDVb+t+qnGPIn1hfXrZov0msjaGOidos2j3TCOG42SGEDrJIgaYiizCHdQV1nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm5lB79T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Da17ApJ+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E005D606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E005D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm5lB79T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Da17ApJ+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pTg84111442
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:28:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rRdUrT2e5pCpF4ZyiOmokYnbICneEfFCD5WRW6S70oo=; b=Xm5lB79Tvmz/K1ig
	EZiE6HuJdDij4+/hptIHTqQkwKT2ULk34goVcppBlr9ryoNb218NjNOJsBptlY2U
	R+ijyQl9pQLwjLpwPyBg07GljNI+TfEehyP3P08ElFANd/hW4vnCJUJFT1zgG+Cd
	7ch3SN0MaSwvI6R4/dWJE3sSAsgRXUF8MrAEj2NFyCSydWreC+8iC/uWXw3wFrNG
	6gfoXFosW9mlIw/Chzsc/68kvMcIUXg9fcBLok2y6qtz8jJ6hb1+1FyHXCXFTISn
	+t2OWRnFW6MPC1R//X8RmPvnOhfeBp5/z4np/cjFe+XjvaL802E6M9KWs7W0GBn3
	ADXGAw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vku5g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:28:58 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso7106789a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207338; x=1796812138; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rRdUrT2e5pCpF4ZyiOmokYnbICneEfFCD5WRW6S70oo=;
        b=Da17ApJ+b7AfTR7hek5xicajl8Z4AqF003KEye8blf51eGuvHYYHcrp43CSuUKa/T8
         ohas0zgrBTu3Tr1t/PGcW7QknAcgEFWyGfw/wGIMYqbLv7Czfd91GuMkA6nHU/qjkPxH
         T0s/sZNknqvfRMyMlJUs0GbOncbNzmeA9y7AxrwH+sfuxyyJY5nPhTiXZ3bDQCX5Knhd
         rZoS67uvQ8u4DBmfzGuBqNr0sD3iQff8F1rpXsxvIMPuDq3LCKGbVjapkAOXz/vcMvZ8
         i8zRV4tb0pRLWTss2NFYwoW4HqgalyDhM95QNphqyaLpcidpJnEdRqmXaoFjJlF7i/yi
         X99A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207338; x=1796812138;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rRdUrT2e5pCpF4ZyiOmokYnbICneEfFCD5WRW6S70oo=;
        b=jN0dv6UnMZSLt0AnPulX2aEja7oX8q/9352VGHZdaRjo8uU79O7/vwOooupx3X3BnD
         LlhvTK1SQfu9bDHO1lnAWA5goRUMwovRell84gWVT/iC4ey15oZB9uXky3D03d0WjRXa
         6egd8e/L22h9XbxJuniVoiaf0+bI2tlLJ8AGLOB4M0RuzSgVN1Ekns6vwKBbzTnqcE/V
         Fa3RHkmTdG/zahutfxOmQeQKOY+/advToPYZlZ4TJquavvDp5Up7NkO7eHKwBPeoj1yJ
         UXgpOXWnc8E/Kt+I1SLeRih2mKUnQw7a/jcD4C4xU7/juEQb4zY11EG/bnF/BThyWd5h
         TWlA==
X-Forwarded-Encrypted: i=1; AL+hErFhB/y4R87JvJWneBHVX9R+v4Ayi45o+CQ8AV1TH2rBNb7SCfNQr5meJ45sYuGOeMeDG6OJ5Qx71y4ofI8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2ewVMCMv1C5h7lT0/LtCumS0NOTuVfFUxmIsLuSZuf5ghaxV9
	77RCYbCQqX7zNH7uKDJn28PNixMWlmpfS2YX1zrby0ZiizgHy4Y+NGVrDOuEMlzxinDnuugRyK4
	RB5ggcS4mrGc/FnoSj3NBSuI8nORxV1BQIhhuS5KlHHEMSMsdLxLqeICUHxiK7LIMm8ET+Ujw/Q
	==
X-Gm-Gg: AZFdTZfNzkYkLojEurh8vLzgQFe6ANbhSLx3JcksfPZ6SG9BdTfJ9qmpbEKmd9cRo5y
	gHY+Ms5412Qwvzz9j42B5FMF0Mk72y5MQo18LurjxZlNss6ClVyn8zvbpoOQzpW90f7JplpfXH8
	AQMeecYVPIFu8Lj3ig1EPA/GDDlZoleeQb+mqyuIaleipAwpQcQptdOmzaen3ZzHUmC7GXfq3aG
	xcha7AItKCbtae2dUjTlXBNgLngoSUQ6s9ALu2JeNpepy0G0RqkQEMfm0AuzVO5pWg7WT9wPRSP
	uOpBiCpcvkUubbk6ai0FpbPTd810dE5oRWa7BIqM382okgQcSMpLpzB31VL2T/ERxG4zT7H81ak
	ppOKpQj5zkrfQxKoFAjQL0jITHyIUNf/0DKsk7GHjWIx/5dKrKWCAHHWLMUpL22rs2fSaTaujZb
	voGknClDMaRoUkq0CMWrBgX09uimjmWXQtF4erN8l18548QuyAYOjxFZ/E7Z9Fntiz8f870kc=
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr47639005637.36.1796207338161;
        Wed, 02 Dec 2026 02:28:58 -0800 (PST)
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr47638976637.36.1796207337670;
        Wed, 02 Dec 2026 02:28:57 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:57 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:06 +0530
Subject: [PATCH wireless-next v5 11/19] wifi: nl80211/cfg80211: define API
 to notify ST Drain completion
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-smd-v5-11-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX6M16Ycu6fjmw
 vrTxD79y4GlNoYjmkfJCw4v8VN6nddxf9Y0mq6L+2R6q7mS8XdMhUcabFinLo1c16gsdlAIlmHt
 Sg4SKMB72AErK7UElpqdSCiVyRgPq86649jBkChFElniZ+J71HgnK1gpnW/bXFdbU6K8n4Z+I8L
 vIsNKAnXSz34CdsseC0klfpA1SQIvU36xDNzCJbS7QBmGeJz85DDEINSmYwJeXKxWEi0di980Cv
 Qq22MuIvG3ULlBrsjWRIfOcd/n0L1kg8UIAG/WrODHYg25nHDIGU9jPzLPZeDM3ab44llLLu7r9
 Z7AQZ8iCJHn/HL7QO00sDDYcRQ+FcYWwufaa1em44n6IIc+6W10sU1YltTG9Bx+6NOMoBmjQy+D
 TM2aa8TP3DH0AwjP0Fnnfb6eF5Izbkm+IvAl1pKG9DYlJ2C7B36aQ1/oisHIQUy/VuXIdMSO2OC
 +jOk+791s7xtv4yzM5g==
X-Proofpoint-ORIG-GUID: vqk6M94layFsaeiN_xx6jcU2n5aCxCt7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX9UQFMbc4i5Jr
 KFSgSCSrMHlDtjOTVx1LCqqo6vumWCB1Vk7NikyWgxeCpziT9QughvPLQlt2HmvOQP4uLddbaKB
 bjKLD+VmRlN/BhG0iywX5qfMSxq+Mck=
X-Proofpoint-GUID: vqk6M94layFsaeiN_xx6jcU2n5aCxCt7
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0ff2ea cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Cpox9tfc_6GxUX4H5cEA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

The non-AP MLD that has started transitioning to the target AP MLD (ST
Execution) from the current AP MLD will be in downlink draining until
the Nominal Maximum DL Draining Period Duration field advertised in the
ST Execution Response frame.

But if the AP MLD has completed draining the packets before the draining
period completion, the draining can be terminated early. Add APIs for
the drivers to send this completion event to userspace to perform the
necessary clean-ups.

Suggested-by: Rohan Dutta <drohan@qti.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  9 +++++++++
 include/uapi/linux/nl80211.h | 11 +++++++++++
 net/wireless/nl80211.c       | 33 +++++++++++++++++++++++++++++++++
 3 files changed, 53 insertions(+)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index f07b7064dcb1..c77de0205af3 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -11542,4 +11542,13 @@ cfg80211_notify_get_st_ctx_done(struct wireless_dev *wdev,
 				const u8 *sta_addr,
 				struct cfg80211_smd_transition_info *st_info);
 
+/*
+ * cfg80211_notify_st_drain_completion - notify userspace about downlink drain
+ *	early termination.
+ * @wdev: wireless device corresponding to the AP MLD
+ * @sta_addr: non-AP MLD address for which DL draining is being terminated
+ */
+void cfg80211_notify_st_drain_completion(struct wireless_dev *wdev,
+					 const u8 *sta_addr);
+
 #endif /* __NET_CFG80211_H */
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 0e59769161dc..2f30a1e3cb04 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -442,6 +442,12 @@
  * AP MLD can request the context from the driver on the target's behalf using
  * %NL80211_CMD_GET_ST_CTX and the response can be reported back using
  * %NL80211_CMD_ST_CTX_EVENT.
+ *
+ * The current AP MLD, after successful execution of the non-AP MLD with the
+ * target AP MLD, can continue to drain the buffered packets if a non-zero
+ * Nominal Maximum DL Draining Period Duration has been sent in the ST Execution
+ * Response. Drivers, however, can terminate draining early using the
+ * %NL80211_CMD_ST_DRAIN_COMPLETION_EVENT event.
  */
 
 /**
@@ -1614,6 +1620,10 @@
  *	(requested via %NL80211_CMD_GET_ST_CTX) to userspace. It carries
  *	%NL80211_ATTR_MLD_ADDR, %NL80211_ATTR_ST_CTX_TYPE, and
  *	%NL80211_ATTR_ST_CTX.
+ * @NL80211_CMD_ST_DRAIN_COMPLETION_EVENT: Event indicating to userspace that
+ *	the Downlink Drain for the station, identified by
+ *	%NL80211_ATTR_MLD_ADDR, has been terminated early by the driver.
+ *	Userspace can remove the station upon this event.
  *
  * @NL80211_CMD_MAX: highest used command number
  * @__NL80211_CMD_AFTER_LAST: internal use
@@ -1905,6 +1915,7 @@ enum nl80211_commands {
 	NL80211_CMD_SET_ST_CTX,
 	NL80211_CMD_GET_ST_CTX,
 	NL80211_CMD_ST_CTX_EVENT,
+	NL80211_CMD_ST_DRAIN_COMPLETION_EVENT,
 
 	/* add new commands above here */
 
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index ae54b96bc573..d3dccf932b5d 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -25377,6 +25377,39 @@ cfg80211_notify_get_st_ctx_done(struct wireless_dev *wdev,
 }
 EXPORT_SYMBOL(cfg80211_notify_get_st_ctx_done);
 
+void cfg80211_notify_st_drain_completion(struct wireless_dev *wdev,
+					 const u8 *sta_addr)
+{
+	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wdev->wiphy);
+	struct net_device *dev = wdev->netdev;
+	struct sk_buff *msg;
+	void *hdr;
+
+	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_ATOMIC);
+	if (!msg)
+		return;
+
+	hdr = nl80211hdr_put(msg, 0, 0, 0,
+			     NL80211_CMD_ST_DRAIN_COMPLETION_EVENT);
+	if (!hdr)
+		goto nla_put_failure;
+
+	if (nla_put_u32(msg, NL80211_ATTR_WIPHY, rdev->wiphy_idx) ||
+	    nla_put_u32(msg, NL80211_ATTR_IFINDEX, dev->ifindex) ||
+	    nla_put(msg, NL80211_ATTR_MLD_ADDR, ETH_ALEN, sta_addr))
+		goto nla_put_failure;
+
+	genlmsg_end(msg, hdr);
+
+	genlmsg_multicast_netns(&nl80211_fam, wiphy_net(&rdev->wiphy), msg, 0,
+				NL80211_MCGRP_MLME, GFP_ATOMIC);
+	return;
+
+nla_put_failure:
+	nlmsg_free(msg);
+}
+EXPORT_SYMBOL(cfg80211_notify_st_drain_completion);
+
 /* initialisation/exit functions */
 
 int __init nl80211_init(void)

-- 
2.34.1

