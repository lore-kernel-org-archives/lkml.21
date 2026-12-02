Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207321;
	b=ujL2TOu5AtUQGw+11Doe0gWGqwVmuSIFh3w7sUX8eNnmU1H+M7unVSAc7DxJGDMHNj/0
	 reiAYCEj3Dzsba1QFMxCzXzzWgKaW/B9/mSPM1YNQiUA9nqmE31FSNct86IG8igseq8Rk
	 /jcF844HaMdE4pcBCAA9r3txZdd0Uk/WJZAuuyW+qsoNNpJS6eh1Nl//R166n86Nsk5eO
	 MAnPP73AohgQQRlsAPFu+2dkc3OgijdUWgWl/7kGH7z2IJBecGTpbGgPoASGski4zqO6O
	 rYkkUMJt1clFcnGYm+fLadWXmmWtGEG2XBmEciIwjAb7ZXQP0yfljFrgSoYv6fTulsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QD7LE4CbP9qf79eowZWHmoyyuGVhpLi4TeN8OVSzXA0=;
	b=KH3pDDw2bzsoWySps8EHGcaK2EhA7xw8FX06hN0cKeHwpdT4ok0ZrXEteHSknesxXKu+
	 JokY8FAsuoeugG/8OIwPdD+V6g7N6bZIkRQUvhwR2Nua+zKQTBB/i9LZ6OWXP0cvP4Ah3
	 hEs5eNp2vP/9BtvifsGKYU7p65y39jpavdZZtyNRqHbu2BkGfPporn1iHYLKNSzfUP82Z
	 BTh593V21gzrvZOSEizlNEkSgKy0j95jDIYOu3z3YgxELCo5jkfF1AOoWtb0tENIh3EOL
	 NGJbWwKvBAvmd6sJX1tMPAtJN9wgt65mVaALwbQCss4/m/fcis/UwF4rEH7r8APXklA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A0WTT4EY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CX8F5cH7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE17D606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE17D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A0WTT4EY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CX8F5cH7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ABEqc3654111
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:28:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QD7LE4CbP9qf79eowZWHmoyyuGVhpLi4TeN8OVSzXA0=; b=A0WTT4EY/upRpfXJ
	o4wrWuWFrRg1u5qbaQqJmnWhllazAgxPY7Y9yb6bXgtA+mVROvUL7gZ3ChA9YqYl
	MJUVjWMLwwf4SLxbt1JmNWKa5byvsuv6WKkXbABlqf1y547iFfg0jTNHR9qVHe0j
	K5OlAP/TVCfijr4dPsPQnxgOp+1wPqW+8JI/mq2ENdtVZf8UR6bWbJKA2Wq6WRIF
	a0r54sEtLn4ztu2zGkjI0gyUGTDLdwugtnCQ8zP4zN8rnWHGhx6b/dFgC5fJO1F6
	wfX+dLk5cM1tZHN1TP/VyU8IJVmgVAqd9Pdk65biOAlWlrFSZgsj7Z3etSaddZe6
	2rs8ow==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx02d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:28:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a08903566dso9190429b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207319; x=1796812119; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QD7LE4CbP9qf79eowZWHmoyyuGVhpLi4TeN8OVSzXA0=;
        b=CX8F5cH7uTf/sKyVYtdsf5uiq8nAr8tXIZSVSgLgCOjo66QFPL4AWNuWJkL1lt5KDY
         OBexsuFfI3Rg9v4sFmNakssq+NN5pR3kCJuQvTaj4BJp04kDaI505jG8+VhXv5gUxKIZ
         cqaCX75/UefMWL9wE+6yLqJCee4z35y2XOFcB3RotieMu8BW0vO/8sKJhwF8P5zEeq/y
         ZKj+dC3lS5NmaWuByEN3X2482yXhChL7TiHMHIfk05O1o+o91m4XQwtGtykFZi79OThM
         gWIytugN2azcllL0HpSjdgg0/RlbWsozFgv5by1XBVB28VL2F0S1GgK8dc0M/vr+xKn6
         ki0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207319; x=1796812119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QD7LE4CbP9qf79eowZWHmoyyuGVhpLi4TeN8OVSzXA0=;
        b=cJxmNb5OlO2sfr4lccA3U+tJbqcgoYyP4ltwUTYRDpjHn13Gru9L6Lb3N90H8RCDCY
         FUClXJ7w9ckaRgpTbKY3CtuOlfhAytXMh8iZsLuCR+f0ObBzTS2mJCdog0VqqbH4wDip
         OmXtGk45A7G6RCLMLc0BzaU07vYQ6Y/tDdbVDSp+CEznfG4y+1LOFdv8Et0IKaPPGpeM
         x0bi8jAfpTTPwfJNkxpJgaUTNJVfv6PVs/lIxcmUsS7Eeuc68m9f4Z4QK7JuIeHbQkzG
         MLEU+qGeML6gvE5UyAWEE1seXqHI9CM/HMMmrEiCpgCQb8nGq533QFdQztDjsrfqnyvL
         nGYg==
X-Forwarded-Encrypted: i=1; AL+hErF+kilgXve708A3YNbBoETvTVLN3+qe97pv6he8o2Ug+fXaUm3O2dvM+AS+otPp6RqH1iNKAt2IobFIrAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/db8vPRx4b+J2gIdmrGUx8kTBzVDDjYbCa/xNqCfidrmWP0x16
	uQZhsAGppR9xt+rzBKsgoghKm0ciOkYIfJztcOIqOcgbRalcNZv8SBbQAUukvKDQtRINKT3hQZO
	va+BFhsqOzG/UstYTYHWgEjo3mpIaFS3GgVi3SMNUbOTb73ML0rV0QhCA4Q9PQhG7gwQvu4tprA
	==
X-Gm-Gg: AZFdTZfrXteBt+ymNVhq1DkB+6nt1ueI/YRjqZZ5CgIOeBSkvk5CmWTHgLY63e+a5t0
	Wxl16xIevy2EvDZZ0DDYSPgSbeJdK73gTqFVZFx1MFyeuNb8Ha14yCtJCLgReXcRTnvrm08ZUwW
	pn+tJnPwirPzrLP4lGxVJgdgctJsAWkZFLP9aYXumOYjmrodc4CcBbDNf4yHxw+YSK3kqbc+WWJ
	Fqg5NJHxFEhwWi88E6eKqZICltbCRCpW57wHCPRNqBOmSWgVzJOEZSkibY9osFbEGbw2Lomuoy+
	2rYg5u4wbXfDpQ9CEcJcapoYJSVy3cyG0rglTldc6fdCEa1m2X6uB/ixZT5hVb+BJ1Vg8sE1Zje
	DkKq5KGJk9l7BxKcu4Csq2yu109BmLi3d5A3cV/CjP+5gbVglcq3OjM7AILVt1RaQcpGUJmfmA0
	l02LEUEQNyK2o7DibVffwYQnzTfWdnzUYz3DrkZbM/gNrCMfy56j7tvdZJb7FgM9Z98S07X3g=
X-Received: by 2002:a05:6a20:7f8e:b0:3e2:81f5:a864 with SMTP id adf61e73a8af0-400aea11bf9mr33514899637.41.1796207319437;
        Wed, 02 Dec 2026 02:28:39 -0800 (PST)
X-Received: by 2002:a05:6a20:7f8e:b0:3e2:81f5:a864 with SMTP id adf61e73a8af0-400aea11bf9mr33514889637.41.1796207318964;
        Wed, 02 Dec 2026 02:28:38 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:38 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:57:58 +0530
Subject: [PATCH wireless-next v5 03/19] wifi: nl80211: add ST sub-state STA
 flags for non-AP MLD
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
Message-Id: <20261202-smd-v5-3-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b0ff2d8 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=2NxbBf98m0CuOkBAoqYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: ylUeqouNxX2WvVdM41WKB9VxSVKnrDyO
X-Proofpoint-ORIG-GUID: ylUeqouNxX2WvVdM41WKB9VxSVKnrDyO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfXwuIQdlvkYLOX
 DaxW2QB1jNGy0bWk8BJ9TX3+j8toiA1GmL+Fyxy4xxNiTja5MV0jNjYgngr/hJoN9h+8aY3U1AU
 CPOBK8nLJni0YL8Sb7uqQLWf7xMmFGE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX9HZ5fqmtnCx4
 LV/pTC0aDxSj3F0nvAufY/D8nz4rjtd8wzVxUq/tV0aHUK9wX5X9a0zm2TnRJwYgZue8PNLGT5x
 U+zt3TV3XQ8S9KN5R3Aj917CmEdhIh8qrGxxFXbUh+dm+H9jZgBhxgXj9E/tsgKtXYA6nykuR6j
 Kwex9Y1DDLnsJGsPUyW3+jWB7c1JeHKz4mXVqG3Sc+9iVKVvXFCH5zqq3o9aYkhuI1up8aHAu2m
 50d5BXAjYoG1sKnYtkM7ZyRA/Bcb6O9lgJW6auMUNJ/WFNjSn7LhL1SVzCZ4lq1k9HxeA113Xkx
 zTeWzSNkYJZRrkaWVNTjwBP0Ah15oxRXhEoVzdfA+0K7PUUkBiW9PSex55CkXo/TKPYRVPEQX1F
 jouwfX4Be+HP3IcsTgSaQ10laXZHVcnazkw0ZJXPNbh87PJTwjP3qiSkI/JEFkydQMAWjLjzMVB
 0STZ8NVkprVraIE6/9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

IEEE P802.11bn/D2.0, Aug 2026, subclause 11.3.1, defines three new MLD
state sub-states (4a, 4b, 4c) that apply when a non-AP MLD and its
associated SMD-ME are in state 4 and an ST is in progress.

Add the corresponding nl80211 STA flags to track the state changes:
 - NL80211_STA_FLAG_ST_PREPARED - State 4a: non-AP MLD is prepared
   with target AP MLD
 - NL80211_STA_FLAG_ST_EXECUTING - State 4b: ST execution active on
   current AP MLD
 - NL80211_STA_FLAG_ST_DL_DRAIN - State 4c: DL draining period

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/uapi/linux/nl80211.h | 19 +++++++++++++++++++
 net/wireless/nl80211.c       | 25 ++++++++++++++++++-------
 2 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index ed64aeb13ed2..5ef6f704be0f 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -418,6 +418,17 @@
  *
  * Userspace indicate that the non-AP MLD has negotiated SMD with the AP MLD
  * by setting %NL80211_ATTR_SMD in %NL80211_CMD_NEW_STATION.
+ *
+ * When a non-AP MLD undergoes ST, userspace can indicate the current state of
+ * ST at the current AP MLD and target AP MLD using the STA flags
+ * %NL80211_STA_FLAG_ST_PREPARED, %NL80211_STA_FLAG_ST_EXECUTING, and
+ * %NL80211_STA_FLAG_ST_DL_DRAIN.
+ *	%NL80211_STA_FLAG_ST_PREPARED can be set in %NL80211_CMD_NEW_STATION
+ *	on the target AP MLD while creating the station entry. Drivers must
+ *	keep these links in powersave at this point until successful
+ *	ST Execution.
+ *	%NL80211_STA_FLAG_ST_{EXECUTING,DL_DRAIN}, on the other hand, can be
+ *	set using %NL80211_CMD_SET_STATION on the current AP MLD.
  */
 
 /**
@@ -4121,6 +4132,11 @@ enum nl80211_iftype {
  *	previously added station into associated state
  * @NL80211_STA_FLAG_SPP_AMSDU: station supports SPP A-MSDUs
  * @NL80211_STA_FLAG_CIP: station has Control Integrity Protocol (CIP) enabled
+ * @NL80211_STA_FLAG_ST_PREPARED: station is prepared at target AP MLD
+ *	(State 4a).
+ * @NL80211_STA_FLAG_ST_EXECUTING: current AP MLD is executing ST (State 4b).
+ * @NL80211_STA_FLAG_ST_DL_DRAIN: current AP MLD is in DL draining period
+ *	(State 4c).
  * @NL80211_STA_FLAG_MAX: highest station flag number currently defined
  * @__NL80211_STA_FLAG_AFTER_LAST: internal use
  */
@@ -4135,6 +4151,9 @@ enum nl80211_sta_flags {
 	NL80211_STA_FLAG_ASSOCIATED,
 	NL80211_STA_FLAG_SPP_AMSDU,
 	NL80211_STA_FLAG_CIP,
+	NL80211_STA_FLAG_ST_PREPARED,
+	NL80211_STA_FLAG_ST_EXECUTING,
+	NL80211_STA_FLAG_ST_DL_DRAIN,
 
 	/* keep last */
 	__NL80211_STA_FLAG_AFTER_LAST,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 003e7dae87f9..f15ddf5a94a6 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -8020,6 +8020,9 @@ static const struct nla_policy sta_flags_policy[NL80211_STA_FLAG_MAX + 1] = {
 	[NL80211_STA_FLAG_MFP] = { .type = NLA_FLAG },
 	[NL80211_STA_FLAG_AUTHENTICATED] = { .type = NLA_FLAG },
 	[NL80211_STA_FLAG_TDLS_PEER] = { .type = NLA_FLAG },
+	[NL80211_STA_FLAG_ST_PREPARED] = { .type = NLA_FLAG },
+	[NL80211_STA_FLAG_ST_EXECUTING] = { .type = NLA_FLAG },
+	[NL80211_STA_FLAG_ST_DL_DRAIN] = { .type = NLA_FLAG },
 };
 
 static int parse_station_flags(struct genl_info *info,
@@ -8086,11 +8089,16 @@ static int parse_station_flags(struct genl_info *info,
 	switch (iftype) {
 	case NL80211_IFTYPE_AP:
 	case NL80211_IFTYPE_AP_VLAN:
+		params->sta_flags_mask =
+			BIT(NL80211_STA_FLAG_ST_PREPARED) |
+			BIT(NL80211_STA_FLAG_ST_EXECUTING) |
+			BIT(NL80211_STA_FLAG_ST_DL_DRAIN);
+		fallthrough;
 	case NL80211_IFTYPE_P2P_GO:
-		params->sta_flags_mask = BIT(NL80211_STA_FLAG_AUTHORIZED) |
-					 BIT(NL80211_STA_FLAG_SHORT_PREAMBLE) |
-					 BIT(NL80211_STA_FLAG_WME) |
-					 BIT(NL80211_STA_FLAG_MFP);
+		params->sta_flags_mask |= BIT(NL80211_STA_FLAG_AUTHORIZED) |
+					  BIT(NL80211_STA_FLAG_SHORT_PREAMBLE) |
+					  BIT(NL80211_STA_FLAG_WME) |
+					  BIT(NL80211_STA_FLAG_MFP);
 		break;
 	case NL80211_IFTYPE_P2P_CLIENT:
 	case NL80211_IFTYPE_STATION:
@@ -9298,7 +9306,7 @@ int cfg80211_check_station_change(struct wiphy *wiphy,
 		return -EINVAL;
 
 	/* When you run into this, adjust the code below for the new flag */
-	BUILD_BUG_ON(NL80211_STA_FLAG_MAX != 9);
+	BUILD_BUG_ON(NL80211_STA_FLAG_MAX != 12);
 
 	switch (statype) {
 	case CFG80211_STA_MESH_PEER_KERNEL:
@@ -9393,7 +9401,10 @@ int cfg80211_check_station_change(struct wiphy *wiphy,
 				  BIT(NL80211_STA_FLAG_WME) |
 				  BIT(NL80211_STA_FLAG_MFP) |
 				  BIT(NL80211_STA_FLAG_SPP_AMSDU) |
-				  BIT(NL80211_STA_FLAG_CIP)))
+				  BIT(NL80211_STA_FLAG_CIP) |
+				  BIT(NL80211_STA_FLAG_ST_PREPARED) |
+				  BIT(NL80211_STA_FLAG_ST_EXECUTING) |
+				  BIT(NL80211_STA_FLAG_ST_DL_DRAIN)))
 			return -EINVAL;
 
 		/* but authenticated/associated only if driver handles it */
@@ -10096,7 +10107,7 @@ static int nl80211_new_station(struct sk_buff *skb, struct genl_info *info)
 		return -EINVAL;
 
 	/* When you run into this, adjust the code below for the new flag */
-	BUILD_BUG_ON(NL80211_STA_FLAG_MAX != 9);
+	BUILD_BUG_ON(NL80211_STA_FLAG_MAX != 12);
 
 	switch (wdev->iftype) {
 	case NL80211_IFTYPE_AP:

-- 
2.34.1

