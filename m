Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207329;
	b=2K+6YhrSYm6/weWi1Tvngvd3eE+6fj0rq9QJsz04k7k77h4le7h9te+S2uZun5nWwMYO
	 0ssxC3takHpffXmDQeTrh0p4OkGgZLRDFDC9RelXX0Qq3OSviA4Q/Gw0i0YbLxAJ/CbcU
	 gy5geSSb/CUDy6Nn6JZ5qbaDCPfNPTF8bphwQL/u2Em/sJ784FuqMQ6yIdkQJ/SRBgEQJ
	 OTQhXtzfdP6M9E8UCIyOsio1PTcjzqgYIS+OG1RAPI6Hj9gemhdUEVRcFy6eSARKMC0g2
	 yqt8uVbEKAcxuEo8408cGSzZ6yz8KXrLCf9hdoceqMfU+WxxwOSDm8deSjWpQ+5XsRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N3JzM6MqMyGhGPV8TBeiFc8EwrLF3WTBQLXsZUvVWUI=;
	b=PxY4y7yb6WI4BIHwZag4D9VfG7JTc2BjsFVMNtzmPHFjo9UTAQ/o+XUJfBf+18Grt4D8
	 xuogQMXkZFCHHxCH+vciCYqFhfoZk8SXbrdASnpQZpS7vK1J5wDfo2FEWmz37/degQAPY
	 gmzBJhlE3GzSYNmpDPGiOFyVni8RV01oKQuHOPRfFKj6Vyh7u5KRJwrK1OQZT7IWBNBv4
	 QmNbrhFi5loQ9e0kErrADdhBdv6CWEKKS2TlB5z2iQGD8q9XfekSIHYFQERzlfQCy+S+M
	 eddeGaEoAT8nmDLVowqRv+en2Tpjg+cJYlaitH8Fyacm42xxq1z3JgArGGUbYo+YfGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SADGmv5r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JiexLG9F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81046606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81046606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SADGmv5r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JiexLG9F
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qBRi1566356
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:28:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N3JzM6MqMyGhGPV8TBeiFc8EwrLF3WTBQLXsZUvVWUI=; b=SADGmv5rnq3Z/27O
	BUtYnXzvrgOpE0JMf9y9IWDbBKC8xR6wI7LZik1PF4q/N8g8AppuoH3LcAHU8ZcV
	TvR+3ll+ErgEZwN9Ukd12BDJwDUrFyO2kvOJpwXljnkK/SF+DlsgHlXHlCe21uCr
	cTq8KT3CGMQeZvabsSw5SIShIJYe3pE/qJskuc2tqYxAIzvn/E36s241aGZ4mNaD
	bZrWgrnJf+ndbgeBMM2bbLG6+KGZDS3xxhr27SbHT0P+BjNVBFca6Phra92gsn0l
	EOQz0oU2bVUBPc5XkC8Z8CwIICkEETE1blAbBXogcSqxiCSeguVWV372xht4Uwvc
	TSg4HQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8b2d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:28:47 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde00369ef5so7936923a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207326; x=1796812126; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3JzM6MqMyGhGPV8TBeiFc8EwrLF3WTBQLXsZUvVWUI=;
        b=JiexLG9FhSoFbvDO+mX/tg6moLdD4wI/AkE8bHliKV4lWsnYH5q/NG1hqbCt4CUjOI
         iZSA/HrSA58YMsKU/KVNg1dG4IAV8pto0wEKEEQ756SIgcVTf0FUi8OK/ipreeAVquvp
         ZaB8RAbWJ0D+vvYnGnz14bwmXipqf6T9e6OhAOHUd9WnC3VGvOZe22ez9pLTdWyhu5AB
         UU8AZ071eXIrninpP5UGTP1iag4rSc7reLVPcB5ZdtTWoNzXOuFZHvPm96ibPHT8gU15
         FENTBO3A5hSqDU5CFzbeW2LAwjCEw/gtEPrjHfTFHgvVtbQIsIRwUBkEsKXE9M68PDUZ
         bLBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207326; x=1796812126;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3JzM6MqMyGhGPV8TBeiFc8EwrLF3WTBQLXsZUvVWUI=;
        b=d/F8mtQr9ryuMbtzWq8qcxWdkVxJssmqHsYdC2BrLm7dkeQOplrC1WxqTsL6GPgKMT
         eWMoTTt3tl1dBb0u1XrCWvlcJoBaEU3C9bPCGrHafVi8TZVIcDJc1RLyYn3VsXoXnAO4
         jMvf/1ahLikuZvsY1hOzMfxTdZha04uuiva9qNcYlG/4cKB3NTQU0lOnJmJwobBax+f/
         D8GjRhzo8LmVoxoK6KWy0a9FTCvlw3Hq6nJShlj+a5YyoLJhOYh8ae3DPkvXQujDnYst
         RujHQVkiWglgkafQ5kA8jg9RFbMI7H0guYVq78Zv0aj16oreYJP3hhx3/MOSyKkVkItk
         JXjA==
X-Forwarded-Encrypted: i=1; AL+hErGwNFZ+2jOi1YGpdC1254X5f3fP3QCxWOsqW26/aDt0CRSJYj6zULk4Z+yztk7GZ9R2qWeBtItvGWcZ21E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Js0LMkbtKJ0UGgFbrffqNF68GSzpVfbLcWYC2NiKvvdd3xL9A
	b6CQLl/YKWlnlF6LBM50Fni8F2ArzDUe3vcSJGGPk9EdKVB5ePaXj3rXa6eF6hpdwjLP5P1gwyZ
	zFNRoAd1Igf1nyXGbYyG2NFueSxyEtUD4YNk1MxDXLI0tat6EPjIVow4yRKZVTWOW/nMqqi4A7A
	==
X-Gm-Gg: AZFdTZdre2qgaTgXtjE1I93Tn4tbCWMqkr8gprkwYf2nx2nUhH9PuQmBh6tkqd8jpjs
	GUndtWKI5JZQM2kP2AW3t6hPLuv4WzU2u2V/3QgvE1h3/B/loi4ZRKrqfRCL4pldOsSJAiRK4no
	2mcnfEIt7c8FMI+NznytmKCm+0yC/edIGGax940CJqfzjWHwFDSZM4Vp0+ImNkt/ptIv5+V0nL2
	I12/LE9XF2COHcyvNp8KfNDWldEf1i18zAML/SEqnDLNzuTIRzbdekT5rj+7JqqN7RO2FTv88cD
	DSVzBuvPlwrpxvEYZz+rEz4Gm/lJRmC2aISaZg0MvNvSK2C/jqmpOMIdOKS0GmTabZeIECOGMfS
	Nqq69qC9ZEnEpMVNTq5HWuHaWTc8yEdNJNRgpsOiutEHUBODXBaWfv2j8oACOv+TMwi64+sYALC
	XquVZihG7Xg4TNwAH7hibu+9/pvr8DorNbtdY8yYlm3Lx9qbhjKB/QKIYPxKry5tB7vgVW4No=
X-Received: by 2002:a05:6300:218b:b0:3fb:5fb2:a4f7 with SMTP id adf61e73a8af0-4014db580a4mr43789602637.34.1796207326361;
        Wed, 02 Dec 2026 02:28:46 -0800 (PST)
X-Received: by 2002:a05:6300:218b:b0:3fb:5fb2:a4f7 with SMTP id adf61e73a8af0-4014db580a4mr43789579637.34.1796207325912;
        Wed, 02 Dec 2026 02:28:45 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:45 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:01 +0530
Subject: [PATCH wireless-next v5 06/19] wifi: ieee80211: define APIs for
 UHR Link Reconfiguration frame checks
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
Message-Id: <20261202-smd-v5-6-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfXy9I5lmZ/xQoH
 b05KcPm5fIFupn0OnGNYR5rKU5z/f8eesrT7f3HmkVJZohLvzTqjfGNFyuIbzub050EW/Km8fnO
 wKCGSbj+m+cN3aH7V268X+FVABhJbfk=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0ff2df cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=oDYSrMgdSjg_aXkkWaUA:9 a=bFRUnEHUPHmmGGYb:21
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: PSgfcDtwygURbmbBxSSHZ43vLXcPQJnl
X-Proofpoint-GUID: PSgfcDtwygURbmbBxSSHZ43vLXcPQJnl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfXwLTdulPqsINP
 XCjgQAElIjSKEXaMBli7LApPVVKE9bbt6pfc2pZVDzqjzm1mi/qzPdjjkFEZJ2JaBAZRgZf+tws
 Gh73Gnd35ziyGBM6P5zexOsvDY9blYIh1Z1Ksb11X3HUkTDu4+6Uaqmd24pEIxQQFyiuMj5iVia
 mxgBL3414Waq+79JPBrWElDDl8c2JbesJXbQurITrShwEKXO6kvC4JQpYIFRsItvzF0D9rvnytS
 lsDKLx+NYpybbdxPkg1JYb7o/Ocj0pDFTJLBzCh1c2lrzHPTbbER7tKv+Pd5ZC+W2Cjx2vV5Sow
 qYAKQFUD4B9KwPZHyKM9ZUu3WPCmJpNs7LXfKRiZNuSeidQs/JCYUNcYCQ3qpnrrTWW3/bbTDH/
 CbecTGYB3YSUC0zqPGq/DrOQGD7QgqGpRdgitafNS3IQyykUB9CmJtgf8y9laAoXBxRUtfN5Sdn
 mckx4htYH8AZnQTMnCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020041

Add APIs necessary to check whether the frame is a UHR Link
Reconfiguration Request/Response/Notify frame and subtypes to invoke
necessary SMD Transition handling on the AP MLD.

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/linux/ieee80211-uhr.h | 125 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 125 insertions(+)

diff --git a/include/linux/ieee80211-uhr.h b/include/linux/ieee80211-uhr.h
index b9e592e7b8bf..aefb5444c5f9 100644
--- a/include/linux/ieee80211-uhr.h
+++ b/include/linux/ieee80211-uhr.h
@@ -690,6 +690,131 @@ ieee80211_uhr_mode_change_tuple_next(const struct ieee80211_uhr_mode_change_tupl
 	return (const void *)((const u8 *)tuple + needed);
 }
 
+/**
+ * ieee80211_is_uhr_link_reconf_req - check if frame is UHR Link Reconf Request
+ * @skb: the SKB to check
+ * Return: whether or not the frame is a UHR Link Reconf Request frame
+ */
+static inline bool ieee80211_is_uhr_link_reconf_req(struct sk_buff *skb)
+{
+	struct ieee80211_mgmt *mgmt = (void *)skb->data;
+	u8 category, action;
+
+	if (!ieee80211_is_action(mgmt->frame_control))
+		return false;
+
+	if (skb->len < IEEE80211_MIN_ACTION_SIZE(uhr_link_reconf_req))
+		return false;
+
+	category = mgmt->u.action.category;
+	action = mgmt->u.action.action_code;
+
+	return category == WLAN_CATEGORY_PROTECTED_UHR &&
+	       action == IEEE80211_PROTECTED_UHR_ACTION_LINK_RECONFIG_REQUEST;
+}
+
+/**
+ * ieee80211_is_uhr_link_reconf_resp - check if frame is UHR Link Reconf
+ *	Response
+ * @skb: the SKB to check
+ * Return: whether or not the frame is a UHR Link Reconf Response frame
+ */
+static inline bool ieee80211_is_uhr_link_reconf_resp(struct sk_buff *skb)
+{
+	struct ieee80211_mgmt *mgmt = (void *)skb->data;
+	u8 category, action;
+
+	if (!ieee80211_is_action(mgmt->frame_control))
+		return false;
+
+	if (skb->len < IEEE80211_MIN_ACTION_SIZE(uhr_link_reconf_resp))
+		return false;
+
+	category = mgmt->u.action.category;
+	action = mgmt->u.action.action_code;
+
+	return category == WLAN_CATEGORY_PROTECTED_UHR &&
+	       action == IEEE80211_PROTECTED_UHR_ACTION_LINK_RECONFIG_RESPONSE;
+}
+
+/**
+ * ieee80211_is_st_prep_req - check if frame is ST Preparation Request
+ * @skb: the SKB to check
+ * Return: whether or not the frame is an ST Prep request frame
+ */
+static inline bool ieee80211_is_st_prep_req(struct sk_buff *skb)
+{
+	struct ieee80211_mgmt *mgmt = (void *)skb->data;
+	u8 type;
+
+	if (!ieee80211_is_uhr_link_reconf_req(skb))
+		return false;
+
+	type = mgmt->u.action.uhr_link_reconf_req.type;
+
+	return type == IEEE80211_UHR_LINK_RECONFIG_REQUEST_ST_PREP;
+}
+
+/**
+ * ieee80211_is_st_exec_req - check if frame is ST Execution Request
+ * @skb: the SKB to check
+ * Return: whether or not the frame is an ST Exec request frame
+ */
+static inline bool ieee80211_is_st_exec_req(struct sk_buff *skb)
+{
+	struct ieee80211_mgmt *mgmt = (void *)skb->data;
+	u8 type;
+
+	if (!ieee80211_is_uhr_link_reconf_req(skb))
+		return false;
+
+	type = mgmt->u.action.uhr_link_reconf_req.type;
+
+	return type == IEEE80211_UHR_LINK_RECONFIG_REQUEST_ST_EXEC;
+}
+
+/**
+ * ieee80211_is_st_exec_resp - check if frame is ST Execution Response
+ * @skb: the SKB to check
+ * Return: whether or not the frame is an ST Exec response frame
+ */
+static inline bool ieee80211_is_st_exec_resp(struct sk_buff *skb)
+{
+	struct ieee80211_mgmt *mgmt = (void *)skb->data;
+	u8 type;
+
+	if (!ieee80211_is_uhr_link_reconf_resp(skb))
+		return false;
+
+	type = mgmt->u.action.uhr_link_reconf_resp.type;
+
+	return type == IEEE80211_UHR_LINK_RECONFIG_REQUEST_ST_EXEC;
+}
+
+/**
+ * ieee80211_is_uhr_link_reconf_notify - check if frame is UHR Link Reconf
+ *	Notify
+ * @skb: the SKB to check
+ * Return: whether or not the frame is a UHR Link Reconf Notify frame
+ */
+static inline bool ieee80211_is_uhr_link_reconf_notify(struct sk_buff *skb)
+{
+	struct ieee80211_mgmt *mgmt = (void *)skb->data;
+	u8 category, action;
+
+	if (!ieee80211_is_action(mgmt->frame_control))
+		return false;
+
+	if (skb->len < IEEE80211_MIN_ACTION_SIZE(uhr_link_reconf_notif))
+		return false;
+
+	category = mgmt->u.action.category;
+	action = mgmt->u.action.action_code;
+
+	return category == WLAN_CATEGORY_PROTECTED_UHR &&
+	       action == IEEE80211_PROTECTED_UHR_ACTION_LINK_RECONFIG_NOTIFY;
+}
+
 #define for_each_uhr_mode_change_tuple(data, len, tuple)		\
 	for (tuple = (const void *)(data);				\
 	     ieee80211_uhr_mode_change_tuple_next(			\

-- 
2.34.1

