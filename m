Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207339;
	b=Ojv9/ue5nnXRzd9nIdltTBel2ITi2oS7tWYvuOOnFoClIng1O6GQEyTaG8tLtD1kClBk
	 VE58vvNRskjEcLrABPoaQx4V7orv40EETK7/h4qOndk5RVL2eaKwuDYSs9faXBQfY8vjc
	 r4EssYAb9RW3FrJ/IkRO2jCYNNM3q//E8xo7xLPXUYuiG7suQHF2rnm0G/VC80ytVHcXR
	 Ng5knUgvlohlBDi369yU0b49OsYp1JuWkTSPzP/CnNkX65p+03T9uQPuA8LlOjb8+HHzY
	 cRHLCJJo6ZRMV0ra5cvu9BlfPjWhEhCY6kmA4oVlqXjn454QS4T5+EPA1Dy/t0s9+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khzoLkjzkFjbVbzuke00vr38sk1fWoGcYcDCuE25GRA=;
	b=xfO5HkpSPBx9w337Cj4hBvGM41X0Qytzw3Kp5qgn7m6JZPsKWIBYJWL2/lXS30MyQ81W
	 ulQGsWgoBymGNxmqyKl7vPHPDKhA44MrZcX8lVBtz/kGoz5Fu7+zR5ExxkNS6wQylF7Vb
	 Y0lgd/Kv+X4KsEXwQ/G043Pvz9ubfYOvMGWo1sQs1ImqsPFkry4boTGogyDEDi8U++9Qm
	 EtZy66ap3sLLeptWIKDwVxijCKkVNrCIBR5uB09PxM4oMUKctYW3LcnRG47aEtFwsjaD2
	 5/8sXJzLvMTUjWS76hIWbAd+ZbHnYMI4vq39IDMusNvjYNVSWAHnSS3tazkhRgOB1Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8AxPnUO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=By3oie+3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B86F606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B86F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8AxPnUO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=By3oie+3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGvH3829943
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:28:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khzoLkjzkFjbVbzuke00vr38sk1fWoGcYcDCuE25GRA=; b=U8AxPnUOvc1h1ihH
	HC1h51z6ZSaqIS4gmPrQ1KsTISmEQMC7R1rqXa8UhVrVsy62T4Z178UNhyo5sxp0
	zySivciW7+AwmsgVH0hHSfYwtu7lW7scbhmQa1gVPnJkOEAf9qPTxQawEh3KYZYo
	Ss/uHh9PMWXfF1So+OVuL/7ppLk9KcyfcX+ARDj4SKlc4Y5NBQvQsBBJiG7f8yKq
	lIlrAkglGjvtL3jJ5AAbu/cvkubVlHIxULy2qi+6OxA4mkIme8NqeletEvi3KbBt
	Ml5llx+P51K62cBxOvFIcuVz6C1YgwreIYqYM2dds/drtYmIvZVcPnxnc0wtMbMZ
	Dy1JAw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k2e3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:28:56 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so12683563a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207336; x=1796812136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khzoLkjzkFjbVbzuke00vr38sk1fWoGcYcDCuE25GRA=;
        b=By3oie+3Ibb0DpJR8Bh6PeeJSoABrK6J/fxJMJOgnljrKTSy5VEZ/YVvZzEnVbjlgd
         QHOqBdLhdLWIwAXeanFq9SBImnk5kpv3PbjzQNsl9ZwMOHTzazcK9x/ScHlrlbCaHnHV
         nRdxjaBQb/oH0+9JDLD1d2yabxBilL1jpOHs/cDMrqUjSlY/yOQRPqcPt+RJHyU0m4Xn
         9yxDK2hgLkjVz0hpulkyDuASwgd+mA+MVxTP6UkkYZwwLyLc8I/80mPwTe89OZ5zPDX9
         OTe72BpmmhnnaohcKncur2Hdet5/lb9I/OiwQOKKqMoeVLfeVZ2vPV+sWqiVC94YV6AR
         QC4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207336; x=1796812136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khzoLkjzkFjbVbzuke00vr38sk1fWoGcYcDCuE25GRA=;
        b=k/VZptDs1kUcW6OB5Eq9C0SLr4uams/TOQnyNsO3IFTZh9LPHbmO9R9KFvLQ5f9WmG
         2nk7uOKXjqpt7XSmqyTUbIVUn7NtQMZQSAcjnwCK39Ua5QqbVfQEv6MCu4jdcqcTX68C
         oDmZ4Rdjt1KhoaLwqdL2vonr4PieM5VMTL8FUooVTqNFRQ5PqgDA4UR78ZXhD8kcv2lU
         BKPRwW+qvIZEjjP46LDMZBJghBnJeORRijchdnH5NfipT98idrY+/KOOP2tmiD0qKfy8
         RpoL7zE/u3uBpj8Y15eZX626LyNpygLbvawAHV27eL9xsrAZOfl/+0S3QXbaIBzK6jJO
         Dv5Q==
X-Forwarded-Encrypted: i=1; AL+hErGoq58BtCX16WD9WjqYUC9tKwkyK1Q31pXK+G1CGBCWKNKNrcvdumPykfe0Nn2xkbWi7tU+EahWNWKGpSE=@vger.kernel.org
X-Gm-Message-State: APuU4Z892MUg6mzi3rcOvii+qwUJG6zooFE3czB6bSlXs1lqREW0qUdB
	8ExmCUaDp2rco7bzNdRePGJGZyeyEk4pV8kQM+jrpI7L+6SPfSGve8C28mZ73LN9jLY5qimH4BD
	QOQovHAc5SlLYCYFbOfcdW7z9jVAG2KQKi/2B3i1mf/ZnckXkReCOrIiqTMb4XeKn/prW1QrWhg
	==
X-Gm-Gg: AZFdTZdb+Wo3o/u22y0+vRXBFkGc42/V8pjCLqN2IOFRYs2Rlgoy9k+JCF0z2kUaptT
	T7vRj9vxgY/hTq/k4S1LBuK30a39ZjNpevmDyOMknC67IwzQIUJUr5Di+80NIjTNoQRBxqVSYpe
	ORXudQ4261BYrgixvh+Pk3+YNYRj3K/abyE2Rm4G1dMlla4nVmXBlkOJ34xgsIeu75bbMLv10Q7
	8vxVwEvzhL0PAvT59A8zhXBFQf7xGuQEBWT+/59Mxnxf14fzEOTnODbneb0nP9O6ZUDWuDgddBY
	PixjVNsb7PoV5sJ5+rA0HJ/39aT1CJ9eHbjVujU5HnltD0W7Kp9J4MVltdbhziibJ1vnN0WkGwP
	/5SbKir9DrVVxeMisMnKrKj8vdLZTQK2e9UZrSvzDarnGlguO740zLvdgqOjBhlgk6bL8JGAx8P
	0gaXOd3qvLnsjm4yRj66+wo7kU+7gRLSJrMmNgv5zcAtRHLDGa/oDFjcB8Sb6j24sj7Bvx9wE=
X-Received: by 2002:a05:6a21:1b81:b0:40a:4b8e:b986 with SMTP id adf61e73a8af0-40a4b8ec937mr25021563637.5.1796207335799;
        Wed, 02 Dec 2026 02:28:55 -0800 (PST)
X-Received: by 2002:a05:6a21:1b81:b0:40a:4b8e:b986 with SMTP id adf61e73a8af0-40a4b8ec937mr25021538637.5.1796207335301;
        Wed, 02 Dec 2026 02:28:55 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:54 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:05 +0530
Subject: [PATCH wireless-next v5 10/19] wifi: nl80211/cfg80211: add support
 for querying ST context for target AP MLD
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
Message-Id: <20261202-smd-v5-10-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: A7qWAia_flHF2Zys2ixOQICtqCnB5nNS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfXxbmRiEVAVE6p
 egPeIMOSdH5/mNty0LEGdknjW9XI5HJKaoFdYI8UdoYGVNcvFY2S88KSt9L87jysNKkUa+nO+PX
 u0vnEo9v4bSO6GRA48wpvv2IXY/ws54=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0ff2e9 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qMtX5CwnT_YAnxR0yXwA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: A7qWAia_flHF2Zys2ixOQICtqCnB5nNS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX/T9DPidlb36F
 hRX5UbeZ/vtQAvXhiALAA19nwo5vOYuvwsHbAb7H78IMqo2tgD4ATpD0nsQFz1WlHpQf7CuvhtJ
 T8RWpvoMedqBEZPw4AbxZ8YdPkg3F5ekQnyBvonMlf91eDhhG8KUK+IfhZPe0Eh36NYTSDfpUNu
 75JmRnkEZsA01/dKHZ/K3Vv/sxRsVgM9H9hk32wtkPG6slw/Xs6uWQZJNkGOtBnRfVF+07yrnUR
 HQgueQMmffIEphKK2yugk0EwjjRvdUpYfJhF7ZSpqJQF0Gg/8HLc3To2geRCocwE0CU6xMeJd0m
 vKZwcemUsCO8kMOTcnB/lYl8ZJJU9dnL1R8M2qLub1U/5yrcaErThjbsbf8gC0uvI3tLrcKK/nU
 Rq3wlawo4Ib03Tl09OXUC6DeFBEAPkSBxYXv4J6dEKu2tCItiWAAHUFhxwiLr2xELPpZCRFseE2
 bQk8ra7lVU/rl9zxETg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

During ST, the non-AP MLD that has been prepared with a target AP MLD
may send the ST Execution frame directly to the target AP MLD. In such
scenarios, the target AP MLD should pull the context from the current
AP MLD to program TX and RX queues.

Add nl80211 support to handle NL80211_CMD_GET_ST_CTX, which is sent by
userspace of the current AP MLD on behalf of the target AP MLD. This
command carries the context type to indicate to the drivers which context
needs to be collected. Once the collection is complete, the context is
sent back to userspace as an asynchronous multicast event using
NL80211_CMD_ST_CTX_EVENT with full context data carried in
NL80211_ATTR_ST_CTX.

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/cfg80211.h  | 20 +++++++++++++
 net/wireless/nl80211.c  | 77 +++++++++++++++++++++++++++++++++++++++++++++++--
 net/wireless/nl80211.h  |  3 ++
 net/wireless/rdev-ops.h | 14 +++++++++
 net/wireless/trace.h    | 26 +++++++++++++++++
 5 files changed, 138 insertions(+), 2 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 5269719c8d15..f07b7064dcb1 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -5411,6 +5411,7 @@ struct cfg80211_smd_transition_info {
  * @set_st_ctx: Set ST context data for the non-AP MLD. @st_info->ctx is freed
  *	immediately after this call returns; drivers must copy @st_info->ctx
  *	if asynchronous processing is required.
+ * @get_st_ctx: Get ST context data for the non-AP MLD.
  */
 struct cfg80211_ops {
 	int	(*suspend)(struct wiphy *wiphy, struct cfg80211_wowlan *wow);
@@ -5818,6 +5819,8 @@ struct cfg80211_ops {
 	int	(*set_st_ctx)(struct wiphy *wiphy, struct wireless_dev *wdev,
 			      const u8 *addr,
 			      struct cfg80211_smd_transition_info *st_info);
+	int	(*get_st_ctx)(struct wiphy *wiphy, struct wireless_dev *wdev,
+			      const u8 *addr, enum nl80211_st_ctx_type type);
 };
 
 /*
@@ -11522,4 +11525,21 @@ struct ieee80211_st_ctx {
 	} ul;
 };
 
+/**
+ * cfg80211_notify_get_st_ctx_done - deliver async GET_ST_CTX result to
+ *	userspace
+ * @wdev: wireless device that handled the request
+ * @sta_addr: non-AP MLD address the context was collected for
+ * @st_info: SMD Transition Info (set @st_info->ctx to NULL to indicate
+ *	failure)
+ *
+ * Sends a multicast %NL80211_CMD_ST_CTX_EVENT reply to userspace (MLME group).
+ *
+ * Return: None
+ */
+void
+cfg80211_notify_get_st_ctx_done(struct wireless_dev *wdev,
+				const u8 *sta_addr,
+				struct cfg80211_smd_transition_info *st_info);
+
 #endif /* __NET_CFG80211_H */
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index f76198cc0e84..ae54b96bc573 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -20282,8 +20282,8 @@ nl80211_put_st_ctx_ba_params(struct sk_buff *msg, unsigned long tid_bmap,
 	return -ENOBUFS;
 }
 
-static int nl80211_put_st_ctx(struct sk_buff *msg,
-			      struct cfg80211_smd_transition_info *st_info)
+int nl80211_put_st_ctx(struct sk_buff *msg,
+		       struct cfg80211_smd_transition_info *st_info)
 {
 	unsigned long dl_tid_bmap, ul_tid_bmap;
 	const struct ieee80211_st_ctx *ctx;
@@ -21166,6 +21166,36 @@ static int nl80211_set_st_ctx(struct sk_buff *skb, struct genl_info *info)
 	return err;
 }
 
+static int nl80211_get_st_ctx(struct sk_buff *skb, struct genl_info *info)
+{
+	struct cfg80211_registered_device *rdev = info->user_ptr[0];
+	struct net_device *dev = info->user_ptr[1];
+	struct wireless_dev *wdev = dev->ieee80211_ptr;
+	enum nl80211_st_ctx_type type;
+	const u8 *addr = NULL;
+	int err;
+
+	if (!rdev->ops->get_st_ctx)
+		return -EOPNOTSUPP;
+
+	if (wdev->iftype != NL80211_IFTYPE_AP &&
+	    wdev->iftype != NL80211_IFTYPE_AP_VLAN)
+		return -EINVAL;
+
+	if (!info->attrs[NL80211_ATTR_MLD_ADDR] ||
+	    !info->attrs[NL80211_ATTR_ST_CTX_TYPE]) {
+		GENL_SET_ERR_MSG(info, "required attributes are missing");
+		return -EINVAL;
+	}
+
+	addr = nla_data(info->attrs[NL80211_ATTR_MLD_ADDR]);
+	type = nla_get_u8(info->attrs[NL80211_ATTR_ST_CTX_TYPE]);
+
+	err = rdev_get_st_ctx(rdev, wdev, addr, type);
+
+	return err;
+}
+
 #define SELECTOR(__sel, name, value) \
 	((__sel) == (value)) ? NL80211_IFL_SEL_##name :
 int __missing_selector(void);
@@ -22108,6 +22138,12 @@ static const struct genl_small_ops nl80211_small_ops[] = {
 		.internal_flags = IFLAGS(NL80211_FLAG_NEED_NETDEV_UP |
 					 NL80211_FLAG_CLEAR_SKB),
 	},
+	{
+		.cmd = NL80211_CMD_GET_ST_CTX,
+		.doit = nl80211_get_st_ctx,
+		.flags = GENL_UNS_ADMIN_PERM,
+		.internal_flags = IFLAGS(NL80211_FLAG_NEED_NETDEV_UP),
+	},
 };
 
 static struct genl_family nl80211_fam __ro_after_init = {
@@ -25304,6 +25340,43 @@ void cfg80211_nan_channel_evac(struct wireless_dev *wdev,
 }
 EXPORT_SYMBOL(cfg80211_nan_channel_evac);
 
+void
+cfg80211_notify_get_st_ctx_done(struct wireless_dev *wdev,
+				const u8 *sta_addr,
+				struct cfg80211_smd_transition_info *st_info)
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
+	hdr = nl80211hdr_put(msg, 0, 0, 0, NL80211_CMD_ST_CTX_EVENT);
+	if (!hdr)
+		goto nla_put_failure;
+
+	if (nla_put_u32(msg, NL80211_ATTR_WIPHY, rdev->wiphy_idx) ||
+	    nla_put_u32(msg, NL80211_ATTR_IFINDEX, dev->ifindex) ||
+	    nla_put(msg, NL80211_ATTR_MLD_ADDR, ETH_ALEN, sta_addr))
+		goto nla_put_failure;
+
+	if (st_info->ctx && nl80211_put_st_ctx(msg, st_info))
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
+EXPORT_SYMBOL(cfg80211_notify_get_st_ctx_done);
+
 /* initialisation/exit functions */
 
 int __init nl80211_init(void)
diff --git a/net/wireless/nl80211.h b/net/wireless/nl80211.h
index 1e75b38ad88d..075988f03d51 100644
--- a/net/wireless/nl80211.h
+++ b/net/wireless/nl80211.h
@@ -140,4 +140,7 @@ void nl80211_st_execution_response(struct cfg80211_registered_device *rdev,
 void nl80211_st_done(struct cfg80211_registered_device *rdev,
 		     struct net_device *dev);
 
+int nl80211_put_st_ctx(struct sk_buff *msg,
+		       struct cfg80211_smd_transition_info *st_info);
+
 #endif /* __NET_WIRELESS_NL80211_H */
diff --git a/net/wireless/rdev-ops.h b/net/wireless/rdev-ops.h
index 824b606479db..eb555e0c0d6a 100644
--- a/net/wireless/rdev-ops.h
+++ b/net/wireless/rdev-ops.h
@@ -1769,4 +1769,18 @@ static inline int rdev_set_st_ctx(struct cfg80211_registered_device *rdev,
 	return ret;
 }
 
+static inline int rdev_get_st_ctx(struct cfg80211_registered_device *rdev,
+				  struct wireless_dev *wdev, const u8 *addr,
+				  enum nl80211_st_ctx_type type)
+{
+	int ret = -EOPNOTSUPP;
+
+	trace_rdev_get_st_ctx(&rdev->wiphy, wdev, addr, type);
+	if (rdev->ops->get_st_ctx)
+		ret = rdev->ops->get_st_ctx(&rdev->wiphy, wdev, addr, type);
+	trace_rdev_return_int(&rdev->wiphy, ret);
+
+	return ret;
+}
+
 #endif /* __CFG80211_RDEV_OPS */
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 7806a2edb26f..fbd8068edb93 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -4736,6 +4736,32 @@ TRACE_EVENT(rdev_set_st_ctx,
 		  __entry->dl_tid_bitmap, __entry->ul_tid_bitmap
 	)
 );
+
+TRACE_EVENT(rdev_get_st_ctx,
+	TP_PROTO(struct wiphy *wiphy, struct wireless_dev *wdev, const u8 *addr,
+		 enum nl80211_st_ctx_type type),
+
+	TP_ARGS(wiphy, wdev, addr, type),
+
+	TP_STRUCT__entry(
+		WIPHY_ENTRY
+		WDEV_ENTRY
+		MAC_ENTRY(sta_addr)
+		__field(u8, st_type)
+	),
+
+	TP_fast_assign(
+		WIPHY_ASSIGN;
+		WDEV_ASSIGN;
+		MAC_ASSIGN(sta_addr, addr);
+		__entry->st_type = type;
+	),
+
+	TP_printk(WIPHY_PR_FMT  ", " WDEV_PR_FMT
+		  ", sta=%pM, ST type=%u",
+		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->sta_addr,
+		  __entry->st_type)
+);
 #endif /* !__RDEV_OPS_TRACE || TRACE_HEADER_MULTI_READ */
 
 #undef TRACE_INCLUDE_PATH

-- 
2.34.1

