Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207320;
	b=zap/oirGsV0YZwDSKuznoHKtrzBM8cVSIblRkR1jgzUGo+L/pnRGm+RZWvLpFSdTWNd1
	 J8XZ3YGh2knlw8AXF+8BHyL/VMsiHomNLhLoDLpp0fD81A4v678jwGVa/UU8D3ZD7o9Sn
	 +pZNFacozr9l3ED0GFaiEsvX2k4XEwLerufT6YV6t/LtqWYbHJ4QR8V9gwLzrzxgvw9YY
	 URc9X9DWhq5OWwtS1gKvOw1jL7LP+bjTPQQjP8rcIBEATzyJT248HVHCU1ZdQxYTBbFFd
	 1SPyKCfkyH7yO4egQ48s0mVaKo2h+igPFFWruegT1F08AASwxWxigojYEC7FyiZL5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O8E411PAP4AiOnkJ2GQnx4GpQS2tO6N2VdSX9hyVAMU=;
	b=aZHVKzsIM4BVNgYhr7FcFaoaKgaQ6L6m6HjlwEQkvcunHF3fi7kjHHTiCP+x94Yt3FqD
	 Q62qRBtAG9C62Z3uhVAwYV3NeUt9POpu6nH5UrmO1kHr8mHs/+WiWa1h9UTEQD6p58/+W
	 LIjLi/vPH1H6cPlbZfHOB1+1WP5GFSqwv8lPWxwcCe64UiNmGv2FleaZ1TbyaCV1pj6M4
	 d3ph5AWE3arTzkanf7ZRVtekNkK1b3QyUjoPZq18Hs0E7PoBmSLdzzevkFE9fdg0Vk9fV
	 WIqIAA8iuVu5KQwaudrc1rNyFGVYIfTkvSwUILv3Zr2T4kB2soar45K+gNnaVGdV4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AaTuxaw+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RVYBNliu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC58606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC58606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AaTuxaw+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RVYBNliu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8O73684751
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8E411PAP4AiOnkJ2GQnx4GpQS2tO6N2VdSX9hyVAMU=; b=AaTuxaw+l0sLdN14
	QbNj+y5Y8L726g7Bse/Kp4+Ct1V/NAt2tI1NhIN5wsmIikhV8mLE6hcPAe5uexLo
	ZvVaiZpsEqapZoszcYkLJPt/R/Ndar4lDAdxPMMxuCoAFLPYXxlGci7I3NHNvy1l
	JAsmxkWiztjUUE4WEbZZTvrnTPtsq4ecGKMlxcMW+Ak7WmDatP/+TY61LmOoNelI
	YoV78KIfV0wKCMdzPn1hC/livgaZa1vJ0DBuxaxuv6ksRZ/Er1f+dfQpMDuNNZsX
	ky7GGHMV5UMdVjZiwoh2++bRsXSo+DspGzX9SZ5d0rH0wBQMQjhtq4B9XiNu9epf
	rePLjQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b42q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:28:38 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso7403758a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207317; x=1796812117; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8E411PAP4AiOnkJ2GQnx4GpQS2tO6N2VdSX9hyVAMU=;
        b=RVYBNliuU5mRtygRZxdf4V+DuQpdgCS8nLshBUBtK9xA+aUH2gkYX/Uo4rxZIO0DPh
         50LIB/s6I6KXsBoLDF7gUzHisLRMEIx8Qj/tA9nDWJqdoJOvJujyhKDsjUmDqDYpiH5/
         lYVx84L0hRXcquMQ4fVO2Zp+4Hs/EI1CceX3Mqn6hplYpnEnOjgrlf9lX46YWpWD2Lpv
         tFAODF66oSMspe7grTrxe7aPG1LQ/u6TfZnukjshQkTlP2fv0Gmd4AHrtPUjyyh5kmXu
         WBnvAhnb2raXTE7vl/lz7nDwEQGpiy7heREGVbaDlziiMk7nYmJZ7wbHX5OP8JIQQ+iG
         7Z0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207317; x=1796812117;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8E411PAP4AiOnkJ2GQnx4GpQS2tO6N2VdSX9hyVAMU=;
        b=hzfFTExmb0/00XqjbTj4Qvh2jaUw29GIyKDsB/a8JKFsg0xyLUsAJS/cpVmE8075Sg
         Odprk6uBGdWCnvgRa2oPkm34tZrKHy12nrPh9t8AQdcD6Vx+X4mq35htLozyBzHWAauc
         sqcV1sTlB8UigaGUNyurSdsn/bMxKK5sWCi+SVnO8a0baECWtSFjY9j8ptuBZ8+93yX9
         Dl/2d/o6xeEao7g3MrmufcFAoLV4stZ/X9Wl+9rGVIPKHtgO0jPlWV5AklWTeaBka0SE
         Do3yzaOF2ArQXBL/dnGKd4tcejsxA7JZfCr95JmWla7Oxo2IASay4mI/eLwMsThm49l/
         6MRA==
X-Forwarded-Encrypted: i=1; AL+hErEpP5plK3gXKrOoZPppr+j0qJtD47cVVGATiiYejIUhZ4DDQcw1rjWGOZk+gajpYy7JWTXp5sgclp43nm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/B9SS2nzkZhNloGJNgfr/AiiegKX+AlBiq3zZnJs5obe+dBZlq
	N7WofPDh3RxxEpZOQNEVX03x1/rGi9oUnJvzn9cmTQYGoFRTOsD6SgQ2gViNJtOPwu8QcxGLRno
	qzyU/TM9C8B4jkj0YwfKoS/Qa+inUcBRAYCX3UUBnKO60osqRWx1DnUDz3BP4M1WCwRmOz/2eFw
	==
X-Gm-Gg: AZFdTZePn18ZZA98ABi9BjL59txR9HA2r/VpQ5cutJQDoTzfhZ6K1cGcrJSOPUzNjER
	rLqHkzP7du+PwslVnmtSuPLlWuPmaiVJ87BDe8wjsp/z5T1dq5RsvjtYRKQ7XHfeMuITkdJDkod
	NXH5AaB55t5gwH/n0kQ+o3BBGBAZo7pdiHJ/dIwSqsLGpej47XoCZsn6P4I+7haTGOR3DKREnKD
	hCbm+PZGEjJ+M0Z5p3OLAQ4PrhghpQrxNb2eQD2XIjJKZ0pCA0ugjvgwGkvKv4Ep3CLAWN6f5Jo
	8jgF7vwGGVOTxqqWQiPCEvvQtLkRIPoRh6NEKMgnlWdHD/tbKOQKEeIDZK+GdIhxHhyOHPT3thQ
	K2nGKBpPsehoWvWsl43FBcr4ThY5fs+bFIjVMC9vG6lXZH24vL6WWQO4ChumcuQxwAU92F0J/5Z
	YJdHdxFudoQmDQf7rlBYZFIbe/W4VDYyGjo0X4BcX367f3UcMT406THl9u1EJUcDh+s3z8bp4=
X-Received: by 2002:a17:90b:4ec5:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b41c96180amr37683852a91.60.1796207317263;
        Wed, 02 Dec 2026 02:28:37 -0800 (PST)
X-Received: by 2002:a17:90b:4ec5:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b41c96180amr37683834a91.60.1796207316738;
        Wed, 02 Dec 2026 02:28:36 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:36 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:57:57 +0530
Subject: [PATCH wireless-next v5 02/19] wifi: nl80211/cfg80211: define
 interfaces for SMD STA indications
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
Message-Id: <20261202-smd-v5-2-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: cDhRMhiipK0qQ03vhX-B2W7IaHX1tbMT
X-Proofpoint-ORIG-GUID: cDhRMhiipK0qQ03vhX-B2W7IaHX1tbMT
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0ff2d6 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=fLKjzGFq_KEoVuhZRGwA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX84lstk1HtUhZ
 /ytjZesR+sdIcuWcxwfo/WRzvsAq9Az1MviNjqsd1S1G3jwXrq2FfIk7omvI8mdF9bSRNj6pLDe
 3PcOTJL4NP3jP9jAN+m5P3kLL9GTpxXD/LZzIlL0grFEpNsWD4S5Y2hBYTGRxZHNcvh+qqdY/k4
 FJWVc8cy4MnfJIcJSFR2NQZBIzpMBgTwBKbVuHdshBVa3dYMwNLMcPr/xDE0RfNEl2HJ9jw7ddg
 piw9QRi349EaC9m4u9/2ZPid7qNohq1ON4qWamgCJEwMpkmvLfV5+bDZ8S4wwAVls8ABzuW4qON
 f6bIHsCeL67zZbB33SePyGeg1sv/qDgERh9fiO7DaNZoRaYDTkit0jOm54Sny/HBXHw/X4NbzHi
 BFEhINLoF/a9ncMk5cDchUzxHqu1MlSRhSaC6O5rGNdNfXjFXGjhPFIrmIdHST/UoHv9QRikFbZ
 fyqhqWwhtf0QmB6Lhpw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX87waXZNNuZ7w
 Q/ETS3yntK1g1HMZTf4aW/FtnD1gy5RRPW2jeYD1DXXK8ws8RdQIkYPrZ/MbFBdKhyeKQS9A3Lt
 uNn7AYaofa5/jqdlgeA3zBmaWMqF4eI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

From: Rohan Dutta <drohan@qti.qualcomm.com>

Define nl80211 and cfg80211 interfaces to support non-AP STA MLD
creation upon SMD negotiation. This helps the drivers to instantiate
workflows to support ST of the STA.

Signed-off-by: Rohan Dutta <drohan@qti.qualcomm.com>
Signed-off-by: Sidhanta Sahu <sidhanta.sahu@oss.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 2 ++
 include/uapi/linux/nl80211.h | 8 ++++++++
 net/wireless/nl80211.c       | 7 +++++++
 3 files changed, 17 insertions(+)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index c166f97dcf81..c17b6e128394 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -1920,6 +1920,7 @@ struct cfg80211_ttlm_params {
  * @link_sta_params: link related params.
  * @epp_peer: EPP peer indication
  * @nmi_mac: MAC address of the NMI station of the NAN peer
+ * @smd_sta: station has negotiated SMD
  */
 struct station_parameters {
 	struct net_device *vlan;
@@ -1948,6 +1949,7 @@ struct station_parameters {
 	struct link_station_parameters link_sta_params;
 	bool epp_peer;
 	const u8 *nmi_mac;
+	bool smd_sta;
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 2e4b08c41587..ed64aeb13ed2 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -415,6 +415,9 @@
  *
  * Drivers can indicate userspace about the support for SMD (and ST) by setting
  * %NL80211_EXT_FEATURE_SMD_SUPPORT.
+ *
+ * Userspace indicate that the non-AP MLD has negotiated SMD with the AP MLD
+ * by setting %NL80211_ATTR_SMD in %NL80211_CMD_NEW_STATION.
  */
 
 /**
@@ -3355,6 +3358,9 @@ enum nl80211_commands {
  * @NL80211_ATTR_ASSOC_PROTECTED_TWT: Enable protected TWT for the association,
  *	requires protected TWT support (flag attribute)
  *
+ * @NL80211_ATTR_SMD: Flag attribute to indicate that the station has negotiated
+ *	SMD.
+ *
  * @NUM_NL80211_ATTR: total number of nl80211_attrs available
  * @NL80211_ATTR_MAX: highest attribute number currently defined
  * @__NL80211_ATTR_AFTER_LAST: internal use
@@ -3962,6 +3968,8 @@ enum nl80211_attrs {
 
 	NL80211_ATTR_ASSOC_PROTECTED_TWT,
 
+	NL80211_ATTR_SMD,
+
 	/* add attributes here, update the policy in nl80211.c */
 
 	__NL80211_ATTR_AFTER_LAST,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 8a5c9dd9d0db..003e7dae87f9 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -1220,6 +1220,7 @@ static const struct nla_policy nl80211_policy[NUM_NL80211_ATTR] = {
 	[NL80211_ATTR_ASSOC_CIP] = { .type = NLA_FLAG },
 	[NL80211_ATTR_CIP_CAPABILITIES] = { .type = NLA_U8 },
 	[NL80211_ATTR_ASSOC_PROTECTED_TWT] = { .type = NLA_FLAG },
+	[NL80211_ATTR_SMD] = { .type = NLA_FLAG },
 };
 
 /* policy for the key attributes */
@@ -10216,6 +10217,12 @@ static int nl80211_new_station(struct sk_buff *skb, struct genl_info *info)
 	params.epp_peer =
 		nla_get_flag(info->attrs[NL80211_ATTR_EPP_PEER]);
 
+	params.smd_sta = nla_get_flag(info->attrs[NL80211_ATTR_SMD]);
+	if (!wiphy_ext_feature_isset(&rdev->wiphy,
+				     NL80211_EXT_FEATURE_SMD_SUPPORT) &&
+	    params.smd_sta)
+		return -EINVAL;
+
 	err = rdev_add_station(rdev, wdev, mac_addr, &params);
 	dev_put(params.vlan);
 	return err;

-- 
2.34.1

