Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207333;
	b=kUUZ1EGm2f3HXD5bUmD70t1S8A8QI+pqqv7Uq6lB1EqyMJu0Q+Ba3fHNvs1AAqQBODxJ
	 aff+HMVXVlt2Jro47m15xso4T/vkR6f9Fvn2+4hYUp7vjQJP8Xs9qz3YDEY2Txn9Al3K+
	 PLHZoyTJ3U36amvXWz493JgnI0/wvfjC5FxJoO/LtihZivO3TPr2QF9PanzdF1V0YxOtm
	 i8LdVs+JU1j+2vU0D6LfBYgHGn+blG2JuREnEsNsyRLGm/dYyKoC4sq7L/MisVCCciZrK
	 tczai3MdcKT1dl7E5h0JTwS9pmdibrYLnxHcg3TgTBxT+zWFfvGlwgOtn3EarOm1rlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VnYh72yARC7XQQYoR5/UE/5vJH3NClhcWH3nqizIU3A=;
	b=L7WfhHmNxxttyuxU4gl7qx2d1gKL0sJkpv8STgTLU23MQbPLDYCZReKRgJ8ZEMhTlhPp
	 42nRSCSZ9KfbY0dIVkZTf5grFzZNLqMQvmeQoAjLZ+M5qMAGhlrNPurvGW901MoQoKsjj
	 JtofnVKdYAlmTvX/oLL0ROp4bU/MNXv/4s+q1NuvHtjZxWX669hWztYdFLRI2w+VmrZgl
	 3APUvHmksN9zzVpwJo1hvPqZA1l8x4Nx6LgLBYoAsdw1qFtcfozCJlJmnWN7Jz68GYmZp
	 J7aWPS3u5E+Pf7UifwfnSYgDs4UqBUJ0IHcLwibfXM3vMnBGyWZ/owXMnqNezPkrnLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NwNcxlil;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsYtw1qz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964EA606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964EA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NwNcxlil;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsYtw1qz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRqx4111171
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VnYh72yARC7XQQYoR5/UE/5vJH3NClhcWH3nqizIU3A=; b=NwNcxlil7Tolc9FI
	QO6JhQQzPmhDuMbvG7CtTRA8Pwexkao2UPiHtSpv4wjIoHw43aMkTaJlvJgHsuOk
	FM9xAdAqF0gSGcAvdjq4u0SR4ko+Ja7Nos80Im4jwGQdm+f8QRKRMMUcBdSSLy2i
	hgwqoZB5o0sGYpdW9+PdAyZLIotjNdmNK/hvVOdUAC5DicWj2DlxNJilMgbe4pdt
	pxLp6wTVxdmn83UtpBgxTwxs22pJ7UZrGuDU3OdiywanNAl7rkwK2w6STcM6Gqjv
	3ilYdYhPRAlbX2mH9XvFLdG2LNqqfrKmG7MDejPnPSWSEZXDnSFxMjDxyP/clHyk
	Os/pNg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vku51-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:28:51 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b203b0c139so9027017b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207331; x=1796812131; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VnYh72yARC7XQQYoR5/UE/5vJH3NClhcWH3nqizIU3A=;
        b=dsYtw1qzVtWDR/k9ElnBaSXSOh8i/npHYgqQG/xtRCMa4NcfDsxBtvB4ZkZDPtIWjM
         w0j08CcRITPF40j6GmDk9gHrMZ57kikGLpzVjUI6Yio/2SXzbh8EfI6adXVLIaWqvE6y
         nxjtnhdp6/nLHmy7Oibh2yumBZ7REjjzPAxSyeaOgAVoM3KzJEF/y0cvz4OnrcE+HZcW
         sIDKZ4m9GzkaL4zFrQEXXQ51nDBy+ziSQtF+y118sWVUkOoMgIuWe9SrnbRQ+xZrZ/nU
         VMMFsTcajDdYFdDv0Gpx9eC5UJxBLamRwynN6zeL3RG9xH6Q26/CfMpmSpwo5Um/B8H9
         1hug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207331; x=1796812131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VnYh72yARC7XQQYoR5/UE/5vJH3NClhcWH3nqizIU3A=;
        b=cQyMQwL1+ueowNAGrpin4yjINzcikhylFGkzmOSWU1N3OQTbvy21ExaICPr8cgoSDv
         giiRWujevk6OMHzkOhbVyG2hMTGZxbEM/Dwrsmt3pRT44pfv0JjSC4r9NutmsIK+vSNA
         V4dY1z4ym5BI22VNizzq5ZpNRLkCgiv6CKAfRdk+BdMGMW2oKNQwSBLMxVdNEYQi1APM
         7RhuepMgGW9+TuAwNhDKAe7bBYgx9UWesJywjxrwSnenhXe6MSwKCNAZ/4o/RE3/oKNs
         gUkiBvnf05QtEouojOuXyiTgQ8N18XeeZmUuSxHAM/5br+lsNaEdxzRhtKLW52zyMcMU
         sN/w==
X-Forwarded-Encrypted: i=1; AL+hErGRNOWxvLwNCqQQokbrzbp0tWmkHDlmhibGb+S11Gq/eWJWLSLajiHaJWfD7Rfp8OJcSpaQP0/8pSAsvg8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hetmQ13FvuBDevbqbTGv75km1bbuqmsh4MoCGjh1asP+QgT0g
	ffwEfZYq6k7no4JBhur5vRq1PLHNk5Q6cna9sRc6X4RQ0pez2MzqrC7FRPOHkOOen8fxFftfwFY
	JWKTIIVMHz7OUHGl2voeAuH3THFsv3sOVlnBuJsChRUTgDpjL5zAD1E8Q5Ncx4Fr0JPDVqIa8ZA
	==
X-Gm-Gg: AZFdTZeewUoacnGuPTOs6WXcMohcgZVjgCJEDK3XV1LwYiw7blHiC0RcnJ1qANmx4Z9
	I0t86TusPMW5BA9/Y2QCClMiLEtHyQmlsezL9qYsWYX6iPGsDswZD5NLUUexFKQoAbCjptCuixl
	o0OWjdmSDyR68A5n0/loTX8ScM9TLqww0s6gYgw5fcxJWNy5ALQTj69aWDJvOITglc/zZDkwP3D
	U/FsUDq9gsaYDikPQXKpdG/7lPujnpcXjSLCl+oElHxJRCCMp5/UDhpOhK54tNTYutXxsHmg8MO
	jvWiBCD7VFfxbtuMhoC60Oz4bQo9HPSqR6SzcSKZp93K1r9Zq8frBMZ7gRBD2jL1sU2JD3e2cDt
	C3WI0BzfSI6AUjXxYPoOPD84YBPMnT+2NyIMDrcqCZ6/J8IMI5wxWB+tivEAiksfsGS4zE1GljS
	0YaT1IYxj1ctTlnleCAyWGC0CdjVlrU+SZRgwCxt+mzfmpMR84k8lOOFVXD+eUlIk5UCuSLX0=
X-Received: by 2002:a05:6a20:4324:b0:3e2:3392:53e7 with SMTP id adf61e73a8af0-40146120271mr48901823637.0.1796207331063;
        Wed, 02 Dec 2026 02:28:51 -0800 (PST)
X-Received: by 2002:a05:6a20:4324:b0:3e2:3392:53e7 with SMTP id adf61e73a8af0-40146120271mr48901804637.0.1796207330598;
        Wed, 02 Dec 2026 02:28:50 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:50 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:03 +0530
Subject: [PATCH wireless-next v5 08/19] wifi: nl80211/cfg80211: pack ST
 dynamic context along with frame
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
Message-Id: <20261202-smd-v5-8-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX4Nwb8Fbs+eBD
 a5JZOJKfwjuqx2ZI9Zq0Ro7xxZ/oCKpL5CPIiAXtAyjDMIfcoYLPARwHGYy2dOBGiNvcnOznSmv
 hHhHPoFeoUsygF+DJL3vcA39FbyBNwxJryi7ORGUGbtxd4a9LEmdMTRwGFKA0Hmma+eEoautMV/
 H0CDhtlT9XxXRX1fpP1HUE72tUiADTVEnvQU3Wara/V1sGpYDUZ6v3V4dnJPf3PNRj/pSCurz7D
 5NvltPYSAJtjORxHoLorWBgv3UwfU8WN/9TzhnpHYbbbBGrVeiIUURkkt1e5dS94dOGksJ/Jhjx
 0O04/ERBbXTz+ihX5wMP/Dz5AwIFuHj2RYFg/20hZM88nNdLtUBaT5CWe/lFn3u0Km7JnlNeIvZ
 owyD/TRNMy2osFu/KqxzSC1V9L5PfQakHWdlv2u2Wvrw52BLhhjhGlivHnicaISfP7qe6OD+50J
 HOx6a4z4mt5/kF/tF8Q==
X-Proofpoint-ORIG-GUID: js1hYUumPROtCV57hcqtWR4dzsgytzzY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX8Uwi1fPB1wsN
 vvvSsapVMQ+KHVfe/vPz8vcmNpG7BDjyZGBLXqXva2Kj6ARUV7HDUa/BGw/osHAPDgad5QexJTt
 RTp7cdgNQHBwC5+aRuSmQg9rLlvKr9U=
X-Proofpoint-GUID: js1hYUumPROtCV57hcqtWR4dzsgytzzY
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0ff2e3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=vjvB7QJ96f-jR8mT8NUA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

While packing the received management frame in nl80211_send_mgmt() to
send to userspace, nest the ST dynamic context along with the frame
message. This shall be used by userspace to transport the context to the
target AP MLD for programming the dynamic state of the STA session for
seamless roaming as part of ST.

Suggested-by: Jouni Malinen <jouni.malinen@oss.qualcomm.com>
Co-developed-by: Aditya Sathish <asathish@qti.qualcomm.com>
Signed-off-by: Aditya Sathish <asathish@qti.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/cfg80211.h |  13 ++++
 net/wireless/nl80211.c | 191 ++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 203 insertions(+), 1 deletion(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 8df01cc53274..ade029268548 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4926,6 +4926,17 @@ struct mgmt_frame_regs {
 	u32 global_mcast_stypes, interface_mcast_stypes;
 };
 
+/**
+ * struct cfg80211_smd_transition_info - SMD Transition info
+ *
+ * @ctx: Dynamic context to be transferred as part of ST
+ * @type: Type of ST indication
+ */
+struct cfg80211_smd_transition_info {
+	struct ieee80211_st_ctx *ctx;
+	enum nl80211_st_ctx_type type;
+};
+
 /**
  * struct cfg80211_ops - backend description for wireless configuration
  *
@@ -9740,6 +9751,7 @@ void cfg80211_conn_failed(struct net_device *dev, const u8 *mac_addr,
  * @rx_tstamp: Hardware timestamp of frame RX in nanoseconds
  * @ack_tstamp: Hardware timestamp of ack TX in nanoseconds
  * @no_sta: set if no station is known for the frame (relevant for MLD)
+ * @st_info: SMD Transition data
  */
 struct cfg80211_rx_info {
 	int freq;
@@ -9752,6 +9764,7 @@ struct cfg80211_rx_info {
 	u64 rx_tstamp;
 	u64 ack_tstamp;
 	bool no_sta;
+	struct cfg80211_smd_transition_info st_info;
 };
 
 /**
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 3e51ce0155d3..bf81d67f42ac 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -20234,6 +20234,191 @@ static int nl80211_abandon_st(struct sk_buff *skb, struct genl_info *info)
 			       info->attrs[NL80211_ATTR_LOCAL_STATE_CHANGE]);
 }
 
+static int
+nl80211_put_st_ctx_ba_params(struct sk_buff *msg, unsigned long tid_bmap,
+			     const struct ieee80211_st_ctx_ba *ba_tids,
+			     bool dl)
+{
+	struct nlattr *ctx_ba;
+	u8 tid;
+
+	ctx_ba = nla_nest_start(msg, NL80211_ST_CTX_INFO_ATTR_BA_PARAMS);
+	if (!ctx_ba)
+		return -ENOBUFS;
+
+	for_each_set_bit(tid, &tid_bmap, IEEE80211_ST_CTX_NUM_TIDS) {
+		const struct ieee80211_st_ctx_ba *ba = &ba_tids[tid];
+		struct nlattr *tid_ba = nla_nest_start(msg, tid + 1);
+
+		if (!tid_ba)
+			goto nla_fail;
+
+		if (nla_put_u16(msg, NL80211_ST_CTX_BA_ATTR_BUFF_SIZE,
+				ba->buffer_size) ||
+		    nla_put_u8(msg, NL80211_ST_CTX_BA_ATTR_POLICY,
+			       ba->ba_policy) ||
+		    (ba->amsdu_supported &&
+		     nla_put_flag(msg,
+				  NL80211_ST_CTX_BA_ATTR_AMSDU_SUPPORT)) ||
+		    nla_put_u16(msg, NL80211_ST_CTX_BA_ATTR_TIMEOUT,
+				ba->timeout) ||
+		    (ba->ext_no_frag &&
+		     nla_put_flag(msg, NL80211_ST_CTX_BA_ATTR_EXT_NO_FRAG)) ||
+		    nla_put_u8(msg, NL80211_ST_CTX_BA_ATTR_EXT_FRAG_LEVEL,
+			       ba->extfrag_level) ||
+		    (dl && nla_put_u16(msg, NL80211_ST_CTX_BA_ATTR_WINSTARTO,
+				       ba->winstarto))) {
+			nla_nest_cancel(msg, tid_ba);
+			goto nla_fail;
+		}
+
+		nla_nest_end(msg, tid_ba);
+	}
+
+	nla_nest_end(msg, ctx_ba);
+	return 0;
+
+nla_fail:
+	return -ENOBUFS;
+}
+
+static int nl80211_put_st_ctx(struct sk_buff *msg,
+			      struct cfg80211_smd_transition_info *st_info)
+{
+	unsigned long dl_tid_bmap, ul_tid_bmap;
+	const struct ieee80211_st_ctx *ctx;
+	struct nlattr *st_ctx, *dl, *ul;
+
+	/* ST Type */
+	if (nla_put_u8(msg, NL80211_ATTR_ST_CTX_TYPE, st_info->type))
+		goto nla_fail;
+
+	st_ctx = nla_nest_start(msg, NL80211_ATTR_ST_CTX);
+	if (!st_ctx)
+		goto nla_fail;
+
+	ctx = st_info->ctx;
+
+	/* Build DL context */
+	dl_tid_bmap = ctx->dl.valid_tid_bmap;
+
+	dl = nla_nest_start(msg, NL80211_ST_CTX_ATTR_DL);
+	if (!dl)
+		goto nla_fail;
+
+	if (!ctx->no_dl_sn_transfer) {
+		struct nlattr *dl_sn =
+			nla_nest_start(msg, NL80211_ST_CTX_INFO_ATTR_SN);
+		u8 tid;
+
+		if (!dl_sn)
+			goto nla_fail;
+
+		for_each_set_bit(tid, &dl_tid_bmap,
+				 IEEE80211_ST_CTX_NUM_TIDS) {
+			struct nlattr *tid_sn = nla_nest_start(msg, tid + 1);
+
+			if (!tid_sn ||
+			    nla_put_u16(msg, NL80211_ST_CTX_INFO_ATTR_SN_PER_TID,
+					ctx->dl.sn[tid]))
+				goto nla_fail;
+
+			nla_nest_end(msg, tid_sn);
+		}
+		nla_nest_end(msg, dl_sn);
+	}
+
+	if (ctx->pn_valid &&
+	    nla_put(msg, NL80211_ST_CTX_INFO_ATTR_DL_PN,
+		    IEEE80211_CCMP_PN_LEN, ctx->dl.pn))
+		goto nla_fail;
+
+	if (ctx->ba_params_valid &&
+	    nl80211_put_st_ctx_ba_params(msg, dl_tid_bmap, ctx->dl.ba, true))
+		goto nla_fail;
+
+	if (!ctx->no_dl_sn_transfer && ctx->mgmt_tid_valid &&
+	    nla_put_u16(msg, NL80211_ST_CTX_INFO_ATTR_MGMT_SN, ctx->dl.mgmt_sn))
+		goto nla_fail;
+
+	nla_nest_end(msg, dl);
+
+	/* Build UL context */
+	ul_tid_bmap = ctx->ul.valid_tid_bmap;
+
+	ul = nla_nest_start(msg, NL80211_ST_CTX_ATTR_UL);
+	if (!ul)
+		goto nla_fail;
+
+	if (!ctx->no_ul_sn_transfer) {
+		struct nlattr *ul_sn =
+			nla_nest_start(msg, NL80211_ST_CTX_INFO_ATTR_SN);
+		u8 tid;
+
+		if (!ul_sn)
+			goto nla_fail;
+
+		for_each_set_bit(tid, &ul_tid_bmap,
+				 IEEE80211_ST_CTX_NUM_TIDS) {
+			struct nlattr *tid_sn = nla_nest_start(msg, tid + 1);
+
+			if (!tid_sn ||
+			    nla_put_u16(msg, NL80211_ST_CTX_INFO_ATTR_SN_PER_TID,
+					ctx->ul.sn[tid]))
+				goto nla_fail;
+
+			nla_nest_end(msg, tid_sn);
+		}
+		nla_nest_end(msg, ul_sn);
+	}
+
+	if (ctx->pn_valid) {
+		struct nlattr *ul_pn =
+			nla_nest_start(msg, NL80211_ST_CTX_INFO_ATTR_UL_PN);
+		u8 tid;
+
+		if (!ul_pn)
+			goto nla_fail;
+
+		for_each_set_bit(tid, &ul_tid_bmap,
+				 IEEE80211_ST_CTX_NUM_TIDS) {
+			struct nlattr *tid_pn = nla_nest_start(msg, tid + 1);
+
+			if (!tid_pn ||
+			    nla_put(msg, NL80211_ST_CTX_INFO_ATTR_UL_PN_PER_TID,
+				    IEEE80211_CCMP_PN_LEN, ctx->ul.pn[tid]))
+				goto nla_fail;
+			nla_nest_end(msg, tid_pn);
+		}
+		nla_nest_end(msg, ul_pn);
+	}
+
+	if (ctx->ba_params_valid &&
+	    nl80211_put_st_ctx_ba_params(msg, ul_tid_bmap, ctx->ul.ba, false))
+		goto nla_fail;
+
+	if (ctx->mgmt_tid_valid) {
+		if (!ctx->no_ul_sn_transfer &&
+		    nla_put_u16(msg, NL80211_ST_CTX_INFO_ATTR_MGMT_SN,
+				ctx->ul.mgmt_sn))
+			goto nla_fail;
+
+		if (ctx->pn_valid &&
+		    nla_put(msg, NL80211_ST_CTX_INFO_ATTR_UL_MGMT_PN,
+			    IEEE80211_CCMP_PN_LEN, ctx->ul.mgmt_pn))
+			goto nla_fail;
+	}
+
+	nla_nest_end(msg, ul);
+
+	nla_nest_end(msg, st_ctx);
+
+	return 0;
+
+nla_fail:
+	return -ENOBUFS;
+}
+
 #define NL80211_FLAG_NEED_WIPHY		0x01
 #define NL80211_FLAG_NEED_NETDEV	0x02
 #define NL80211_FLAG_NEED_RTNL		0x04
@@ -23157,7 +23342,7 @@ int nl80211_send_mgmt(struct cfg80211_registered_device *rdev,
 	struct sk_buff *msg;
 	void *hdr;
 
-	msg = nlmsg_new(100 + info->len, gfp);
+	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, gfp);
 	if (!msg)
 		return -ENOMEM;
 
@@ -23193,6 +23378,10 @@ int nl80211_send_mgmt(struct cfg80211_registered_device *rdev,
 	     nla_put_flag(msg, NL80211_ATTR_FRAME_NO_STA)))
 		goto nla_put_failure;
 
+	if (info->st_info.ctx &&
+	    nl80211_put_st_ctx(msg, &info->st_info))
+		goto nla_put_failure;
+
 	genlmsg_end(msg, hdr);
 
 	return genlmsg_unicast(wiphy_net(&rdev->wiphy), msg, nlportid);

-- 
2.34.1

