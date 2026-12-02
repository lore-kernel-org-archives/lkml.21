Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207335;
	b=MTGV1VnjL7cXZz3+1aVNecFU8HGTef2/EwiLpF6hHgq4IfmMs2cWid+5zTaaSn8LVCUS
	 H4jTakHMYHRi2Vwma1YztNFZeYswdjdSvybVaZvvRXF7AdRbnGZ6aUypixA1v9jlgMDuB
	 hnxGCxShy3dE4gKDNEbDVtarJIfMye4jvoWBd7txLMF/HueCfPPo39jSyip9EpxqDwKKy
	 r1V96ZVgUa+rUc0XLrxKGuy/w6el0aIIqLVXD6ZKi9zrFDabfC7h6hogxOl3+hDbPU+Tm
	 CRepcryRWR03lgU1kHarDmGeCfTwpN6Z2vIvC6GPNqvX9WLJ0AoVPhya4tk4z1KZ5Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UzE+3gs9b8nRTTD257uc3/mId1hoPyK1Cju52YaCq14=;
	b=HDTggIdOMi476sU6yQMg85WqjKxzwEPJEzDmQEDk4+PR+P4FYnjoU2vjJbnsU9FrLZkk
	 kgVw+41GRA4Kj6PptaOOVxjzBgWwEtHhxUmlC2GXtMIYiHaQ/a/C41JKS0jsEDK6t+CAx
	 lQrnXuRJXsBi8E9bHDRpPvV1tEncJmTDFSsOfGxaBCKtclhm5SfneJxuZIo4Dmn1osP4P
	 Zc2sWWCgguiMvJdhir1Fyu6xn72e9l2mKWrdm3iNu9XjS2HRIq2Y+VEUei7RMLO4Tt5C4
	 f1Qjn2bxrgz9O9Jss3tEGHfFi39VHZVY+akjWrLw/VS8wuoPwDOfS7QCpwT5wFLeWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J1fAfl3r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CVP8zjVg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358EA606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358EA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J1fAfl3r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CVP8zjVg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p60X2382915
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:28:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UzE+3gs9b8nRTTD257uc3/mId1hoPyK1Cju52YaCq14=; b=J1fAfl3rPaJPyeU/
	gxS+nroCOX3NO80Z3Alzal3jI2l2hBd55nm1nLxA3xBRoJNGcy9TAo7regzcWcXj
	duKsVprGD/i+H8soZX2B0H13etndWhDtt4UVy/umvfDj4rA3LSdqzZvmd3J4F3xt
	YRICMmQ+wxm6/GHyZZmrxDHunh64n4pyUNRZExKE2jmxiw4eyC28cqJyMk1wxCOt
	d9GCp2aXVmAb6MLb/hdbweN5at3rt/z/gIsB8MKWC1iwKkZmObtf/IcsVx1XpGZU
	ixe7qfP5q6j7BBRvolW9mwuPXZgDDgAM3yO+1Nf8cfXFBZ0mKa+RhkEcocKib3Pb
	XCUJNA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jv83-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:28:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso10473424a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207334; x=1796812134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UzE+3gs9b8nRTTD257uc3/mId1hoPyK1Cju52YaCq14=;
        b=CVP8zjVgoaMoeNyhV+JZ7j8lfJ/vJFzOjJ9fmMZCiPbV4DF9q3EHVbYxx7YLf6+Lnn
         skL/hGbqbFps6aJkD3VlJqek9CKuAkHE5ZTWmaW/jEzrxOVSGsz0H+CiPLmgNvoWfV6G
         4lkUS6CxpJXf1eiEJ2xMAEyn3n8bfwp7LMYCgqoaBjHcuhX6aBX3bbQX+hXwXedkKIek
         rA+PhDz69fMC7liglx2q2P0tXIUXBpr/zzUqxy7CxXHDfgjxd+NT3d2UngyfF8UZjqHD
         eBS0Jhitv7826nT2J7xwvc0IVRLgKZIRBCrZK9/emftWgOPkdc71eJSVf5WITjGk7m5x
         Mpnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207334; x=1796812134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UzE+3gs9b8nRTTD257uc3/mId1hoPyK1Cju52YaCq14=;
        b=kxSI7TLo9H6JBeuCh/4KuBt29I/2tocb6yRDBIx7ubkTQ+BZfGNECfoVuBt8rM+Pwh
         3wlkFYrqggxq8jwkCFPEPTYtuxLiWBURREOI406T70wMx0blb0VF7aD1mK+iSK1vajnE
         dol41lreJO6twMA34d0NsoqyY7kY21OqOp7yp2SyODjcC8LKypBcPhlyaZmvfkhK7SMB
         6gdDWag2mLjprurVwnoSZDtqu9cUaA2vzg++0GIT69auVqWTYrHqpvD3j0oN2WwqooHY
         mdS+J4P3+8C6xNzjGi44Ej70Q6p0yy0jOAddvhKdVBllZRw7kvPn+uIaMQ2n1WKrOY3G
         vtZA==
X-Forwarded-Encrypted: i=1; AL+hErHedwJHczik3rDvMo7XkJvHxtWvrpwiM+8LszCTEItDovxdLNwUxadpuIuKmzk772PM4UP+CCWozgR5CLE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Tq7Hh8RUGG5DA5/Eu+dGemjCFReziZBoseONaxTzXTAVdyCEe
	1pLTPoHiIDbG9RlFQS8V9Qep1x9/BXg16zinYsxFGvHWD8OTCLfGEDkEQJyzggB8TPln4CG02e0
	blXHvfAqPQKNf/wbQ9km/qeElSTY4x+oFxo/rMYLBpUtv1lUbIKjk01naat+dbe+wFSKFsw2tNw
	==
X-Gm-Gg: AZFdTZcJjaj3mJPUcjIlB0RII2tRFX5HVBe9PigZ8aFuQK+n93owKxpJ2JI6Y6lu5mh
	ukMnRufsuG7kWlIBe0Hw5zSB89+xOi0ttAfTSg+uT+j4zJWn9aDuTWUxp0Dcqw+6OYZiJAsgNKD
	iXkf4HAdR9wOojz9xWJLcgJyDbXk3CyQm7O+O0kuHF11NXah+GvP+kOQxKE4pCte3OR+2+FJZf+
	FvZlt4HmXiYQnhlk08x1tq2/hk00X14p516PQE/abK2lY5nzN4xRSZ4s47391FHJERje75PNz3b
	c6SeECPN1/90f5ZQoElANnPJMg9CvD9dz+QvgAf+C4d7m3rfcd5USO+7sbds51aG8V8D7SjtTsy
	C5vosVYxBFevD/Qb3EIfw0OWHAVRkj+1OHJvszaGvMMf6qPQKPrRBpGKl/SuUeq6DD4U2DEf8Ed
	rvK2YCD9lPCKecAulGAxdADx10KgTgFJ27BSqbkbQ0JwXMjzM6207tZWH9GElwdlVZ+4hh40k=
X-Received: by 2002:a17:90a:fb14:b0:3b5:7d1d:8844 with SMTP id 98e67ed59e1d1-3b57d1d8f68mr6180607a91.5.1796207333463;
        Wed, 02 Dec 2026 02:28:53 -0800 (PST)
X-Received: by 2002:a17:90a:fb14:b0:3b5:7d1d:8844 with SMTP id 98e67ed59e1d1-3b57d1d8f68mr6180596a91.5.1796207332890;
        Wed, 02 Dec 2026 02:28:52 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:52 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:04 +0530
Subject: [PATCH wireless-next v5 09/19] wifi: nl80211/cfg80211: add support
 for ST context programming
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
Message-Id: <20261202-smd-v5-9-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0ff2e6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_Z7glQiJnUmudaO9CU4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX74EruCPtdL3r
 yGBk13Okt9uslHh4GGdhd9VL7IxeDYBzoe5T/BrTWGyfoBdlmIOUDYM8ClkGvMw2xCpv7Fy/IaR
 PAw5w4ReleBdSqOIfLW3kV74alERjYo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX0+sBp1sVpbnc
 oeDrBRImB1tyjT9tg/DiUZUI1Wo/TwXa1pDvR/LhFGYYpKfB9+yQZyi5mBzgogccVwsswRuNvIq
 qNRvZWzjs4BJMNbYwdHTvrisQtXCLCOP/FEu6E5iNMQkZr1YSBoaNmdSt4V3NRZJVhHaVF6FqM6
 2/dXR0ylO6Bx7mEO7Lq7af2KfAjsmDCsrCshSA2ibgBopGb6Rh+Qx8dSrGIDnv1SZ/jXbSAFqyl
 gX0Dz/mmQNT8bGWaVxpQEyu4Z5aZ/FLGARLJdORnc73ZxJZvlz1sTQ6I3T8RBTeZf4ypN1TV79P
 ppEYqVvLfXnZfGZimgWuGNaRjPRjhFkjNxRfd3IJ5MSE3ZNhgKqIgAvw0Tlc7xQ+0qfZsuq68n/
 yBInLgGyPjxVNz2AgTwRLu6KVcQLd0UqBZqXCyHBzleDwlUiB2JTBDI67ah2nyfWKxy2z/JWu02
 ESvqEdKgnPnlrsKU0WA==
X-Proofpoint-ORIG-GUID: b88X8ng2totsBhhhx4PYSC6zA8z2ghhp
X-Proofpoint-GUID: b88X8ng2totsBhhhx4PYSC6zA8z2ghhp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020041

On the target AP MLD to which the STA will be transitioning, the dynamic
context collected and sent by the current AP MLD needs to be programmed
on the TX and RX queues to enable seamless transition and reception.

Such data include Sequence Number (SN), Packet Number (PN), BlockAck
sessions, and any driver-specific data.

Add nl80211 support to handle NL80211_CMD_SET_ST_CTX, parse the ST
context attributes, and invoke the cfg80211 operation on the target AP
MLD.

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/cfg80211.h  |   7 ++
 net/wireless/nl80211.c  | 323 ++++++++++++++++++++++++++++++++++++++++++++++++
 net/wireless/rdev-ops.h |  14 +++
 net/wireless/trace.h    |  34 +++++
 4 files changed, 378 insertions(+)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index ade029268548..5269719c8d15 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -5407,6 +5407,10 @@ struct cfg80211_smd_transition_info {
  * @execute_st: Execute a previously prepared SMD transition
  * @abandon_st: Abandon a prepared SMD transition to the given AP MLD.
  *	If @local_only is true don't send the ST abandon action frame.
+ *
+ * @set_st_ctx: Set ST context data for the non-AP MLD. @st_info->ctx is freed
+ *	immediately after this call returns; drivers must copy @st_info->ctx
+ *	if asynchronous processing is required.
  */
 struct cfg80211_ops {
 	int	(*suspend)(struct wiphy *wiphy, struct cfg80211_wowlan *wow);
@@ -5811,6 +5815,9 @@ struct cfg80211_ops {
 			      struct cfg80211_st_exec_request *req);
 	int	(*abandon_st)(struct wiphy *wiphy, struct net_device *dev,
 			      const u8 *ap_mld_addr, bool local_only);
+	int	(*set_st_ctx)(struct wiphy *wiphy, struct wireless_dev *wdev,
+			      const u8 *addr,
+			      struct cfg80211_smd_transition_info *st_info);
 };
 
 /*
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index bf81d67f42ac..f76198cc0e84 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -20419,6 +20419,286 @@ static int nl80211_put_st_ctx(struct sk_buff *msg,
 	return -ENOBUFS;
 }
 
+static int nl80211_parse_st_ctx_ba_params(struct nlattr *tb,
+					  struct ieee80211_st_ctx_ba *ba_tids,
+					  u8 *valid_tid_bmap)
+{
+	struct nlattr *ba_attr;
+	int n_tids = 0;
+	int rem;
+
+	nla_for_each_nested(ba_attr, tb, rem) {
+		struct nlattr *ba_tb[NL80211_ST_CTX_BA_ATTR_MAX + 1];
+		struct ieee80211_st_ctx_ba *ba;
+		int tid = nla_type(ba_attr) - 1;
+
+		if (tid < 0 || tid >= IEEE80211_ST_CTX_NUM_TIDS)
+			return -EINVAL;
+
+		nla_parse_nested(ba_tb, NL80211_ST_CTX_BA_ATTR_MAX,
+				 ba_attr, NULL, NULL);
+
+		ba = &ba_tids[tid];
+
+		if (ba_tb[NL80211_ST_CTX_BA_ATTR_BUFF_SIZE])
+			ba->buffer_size =
+				nla_get_u16(ba_tb[NL80211_ST_CTX_BA_ATTR_BUFF_SIZE]);
+
+		if (ba_tb[NL80211_ST_CTX_BA_ATTR_POLICY])
+			ba->ba_policy =
+				nla_get_u8(ba_tb[NL80211_ST_CTX_BA_ATTR_POLICY]);
+
+		ba->amsdu_supported =
+			nla_get_flag(ba_tb[NL80211_ST_CTX_BA_ATTR_AMSDU_SUPPORT]);
+
+		if (ba_tb[NL80211_ST_CTX_BA_ATTR_TIMEOUT])
+			ba->timeout =
+				nla_get_u16(ba_tb[NL80211_ST_CTX_BA_ATTR_TIMEOUT]);
+
+		ba->ext_no_frag =
+			nla_get_flag(ba_tb[NL80211_ST_CTX_BA_ATTR_EXT_NO_FRAG]);
+
+		if (ba_tb[NL80211_ST_CTX_BA_ATTR_EXT_FRAG_LEVEL])
+			ba->extfrag_level =
+				nla_get_u8(ba_tb[NL80211_ST_CTX_BA_ATTR_EXT_FRAG_LEVEL]);
+
+		if (ba_tb[NL80211_ST_CTX_BA_ATTR_WINSTARTO])
+			ba->winstarto =
+				nla_get_u16(ba_tb[NL80211_ST_CTX_BA_ATTR_WINSTARTO]);
+
+		*valid_tid_bmap |= BIT(tid);
+		n_tids++;
+	}
+
+	if (!n_tids)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int nl80211_parse_st_ctx(struct genl_info *info,
+				struct cfg80211_smd_transition_info *st_info)
+{
+	struct nlattr *ctx_tb[NL80211_ST_CTX_INFO_ATTR_MAX + 1];
+	struct nlattr *tb[NL80211_ST_CTX_ATTR_MAX + 1];
+	struct ieee80211_st_ctx *ctx;
+	struct nlattr *ba_attr;
+
+	st_info->ctx = NULL;
+
+	ctx = kzalloc_obj(*ctx);
+	if (!ctx)
+		return -ENOMEM;
+
+	nla_parse_nested(tb, NL80211_ST_CTX_ATTR_MAX,
+			 info->attrs[NL80211_ATTR_ST_CTX], NULL, NULL);
+
+	ctx->no_dl_sn_transfer = 1;
+	ctx->no_ul_sn_transfer = 1;
+
+	/* DL Context */
+	if (tb[NL80211_ST_CTX_ATTR_DL]) {
+		nla_parse_nested(ctx_tb, NL80211_ST_CTX_INFO_ATTR_MAX,
+				 tb[NL80211_ST_CTX_ATTR_DL], NULL, NULL);
+
+		if (ctx_tb[NL80211_ST_CTX_INFO_ATTR_SN]) {
+			struct nlattr *sn_attr;
+			int n_tids = 0;
+			int rem, tid;
+
+			nla_for_each_nested(sn_attr,
+					    ctx_tb[NL80211_ST_CTX_INFO_ATTR_SN],
+					    rem) {
+				struct nlattr *per_tid[NL80211_ST_CTX_INFO_ATTR_MAX + 1];
+				struct nlattr *sn;
+
+				tid = nla_type(sn_attr) - 1;
+				if (tid < 0 ||
+				    tid >= IEEE80211_ST_CTX_NUM_TIDS) {
+					GENL_SET_ERR_MSG(info,
+							 "invalid DL SN tid");
+					goto err_free_ctx;
+				}
+
+				nla_parse_nested(per_tid,
+						 NL80211_ST_CTX_INFO_ATTR_MAX,
+						 sn_attr, NULL, NULL);
+
+				sn = per_tid[NL80211_ST_CTX_INFO_ATTR_SN_PER_TID];
+				if (!sn) {
+					GENL_SET_ERR_MSG(info,
+							 "no DL SN for tid");
+					goto err_free_ctx;
+				}
+
+				ctx->dl.sn[tid] = nla_get_u16(sn);
+				ctx->dl.valid_tid_bmap |= BIT(tid);
+				n_tids++;
+			}
+
+			if (!n_tids) {
+				GENL_SET_ERR_MSG(info, "empty DL SN nesting");
+				goto err_free_ctx;
+			}
+
+			ctx->no_dl_sn_transfer = 0;
+		}
+
+		if (ctx_tb[NL80211_ST_CTX_INFO_ATTR_DL_PN]) {
+			memcpy(ctx->dl.pn,
+			       nla_data(ctx_tb[NL80211_ST_CTX_INFO_ATTR_DL_PN]),
+			       nla_len(ctx_tb[NL80211_ST_CTX_INFO_ATTR_DL_PN]));
+			ctx->pn_valid = 1;
+		}
+
+		ba_attr = ctx_tb[NL80211_ST_CTX_INFO_ATTR_BA_PARAMS];
+		if (ba_attr) {
+			if (nl80211_parse_st_ctx_ba_params(ba_attr,
+							   ctx->dl.ba,
+							   &ctx->dl.valid_tid_bmap)) {
+				GENL_SET_ERR_MSG(info,
+						 "failed to parse DL BlockAck params");
+				goto err_free_ctx;
+			}
+			ctx->ba_params_valid = 1;
+		}
+
+		if (ctx_tb[NL80211_ST_CTX_INFO_ATTR_MGMT_SN]) {
+			ctx->dl.mgmt_sn =
+				nla_get_u16(ctx_tb[NL80211_ST_CTX_INFO_ATTR_MGMT_SN]);
+			ctx->mgmt_tid_valid = 1;
+			ctx->no_dl_sn_transfer = 0;
+		}
+	}
+
+	/* UL Context */
+	if (tb[NL80211_ST_CTX_ATTR_UL]) {
+		nla_parse_nested(ctx_tb, NL80211_ST_CTX_INFO_ATTR_MAX,
+				 tb[NL80211_ST_CTX_ATTR_UL], NULL, NULL);
+
+		if (ctx_tb[NL80211_ST_CTX_INFO_ATTR_SN]) {
+			struct nlattr *sn_attr;
+			int n_tids = 0;
+			int rem, tid;
+
+			nla_for_each_nested(sn_attr,
+					    ctx_tb[NL80211_ST_CTX_INFO_ATTR_SN],
+					    rem) {
+				struct nlattr *per_tid[NL80211_ST_CTX_INFO_ATTR_MAX + 1];
+				struct nlattr *sn;
+
+				tid = nla_type(sn_attr) - 1;
+				if (tid < 0 ||
+				    tid >= IEEE80211_ST_CTX_NUM_TIDS) {
+					GENL_SET_ERR_MSG(info,
+							 "invalid UL SN tid");
+					goto err_free_ctx;
+				}
+
+				nla_parse_nested(per_tid,
+						 NL80211_ST_CTX_INFO_ATTR_MAX,
+						 sn_attr, NULL, NULL);
+
+				sn = per_tid[NL80211_ST_CTX_INFO_ATTR_SN_PER_TID];
+				if (!sn) {
+					GENL_SET_ERR_MSG(info,
+							 "no UL SN for tid");
+					goto err_free_ctx;
+				}
+
+				ctx->ul.sn[tid] = nla_get_u16(sn);
+				ctx->ul.valid_tid_bmap |= BIT(tid);
+				n_tids++;
+			}
+
+			if (!n_tids) {
+				GENL_SET_ERR_MSG(info, "empty UL SN nesting");
+				goto err_free_ctx;
+			}
+
+			ctx->no_ul_sn_transfer = 0;
+		}
+
+		if (ctx_tb[NL80211_ST_CTX_INFO_ATTR_UL_PN]) {
+			struct nlattr *pn_attr;
+			int n_tids = 0;
+			int rem, tid;
+
+			nla_for_each_nested(pn_attr,
+					    ctx_tb[NL80211_ST_CTX_INFO_ATTR_UL_PN],
+					    rem) {
+				struct nlattr *per_tid[NL80211_ST_CTX_INFO_ATTR_MAX + 1];
+				struct nlattr *pn;
+
+				tid = nla_type(pn_attr) - 1;
+				if (tid < 0 ||
+				    tid >= IEEE80211_ST_CTX_NUM_TIDS) {
+					GENL_SET_ERR_MSG(info,
+							 "invalid UL PN tid");
+					goto err_free_ctx;
+				}
+
+				nla_parse_nested(per_tid,
+						 NL80211_ST_CTX_INFO_ATTR_MAX,
+						 pn_attr, NULL, NULL);
+
+				pn = per_tid[NL80211_ST_CTX_INFO_ATTR_UL_PN_PER_TID];
+				if (!pn) {
+					GENL_SET_ERR_MSG(info,
+							 "no UL PN for tid");
+					goto err_free_ctx;
+				}
+
+				memcpy(ctx->ul.pn[tid], pn, nla_len(pn));
+				n_tids++;
+			}
+
+			if (!n_tids) {
+				GENL_SET_ERR_MSG(info, "empty UL PN nesting");
+				goto err_free_ctx;
+			}
+
+			ctx->pn_valid = 1;
+		}
+
+		ba_attr = ctx_tb[NL80211_ST_CTX_INFO_ATTR_BA_PARAMS];
+		if (ba_attr) {
+			if (nl80211_parse_st_ctx_ba_params(ba_attr,
+							   ctx->ul.ba,
+							   &ctx->ul.valid_tid_bmap)) {
+				GENL_SET_ERR_MSG(info,
+						 "failed to parse UL BlockAck params");
+				goto err_free_ctx;
+			}
+			ctx->ba_params_valid = 1;
+		}
+
+		if (ctx_tb[NL80211_ST_CTX_INFO_ATTR_MGMT_SN]) {
+			ctx->ul.mgmt_sn =
+				nla_get_u16(ctx_tb[NL80211_ST_CTX_INFO_ATTR_MGMT_SN]);
+			ctx->mgmt_tid_valid = 1;
+			ctx->no_ul_sn_transfer = 0;
+		}
+
+		if (ctx_tb[NL80211_ST_CTX_INFO_ATTR_UL_MGMT_PN]) {
+			memcpy(ctx->ul.mgmt_pn,
+			       nla_data(ctx_tb[NL80211_ST_CTX_INFO_ATTR_UL_MGMT_PN]),
+			       IEEE80211_CCMP_PN_LEN);
+			ctx->mgmt_tid_valid = 1;
+			ctx->pn_valid = 1;
+		}
+	}
+
+	st_info->type = nla_get_u8(info->attrs[NL80211_ATTR_ST_CTX_TYPE]);
+	st_info->ctx = ctx;
+
+	return 0;
+
+err_free_ctx:
+	kfree(ctx);
+	return -EINVAL;
+}
+
 #define NL80211_FLAG_NEED_WIPHY		0x01
 #define NL80211_FLAG_NEED_NETDEV	0x02
 #define NL80211_FLAG_NEED_RTNL		0x04
@@ -20850,6 +21130,42 @@ static int nl80211_set_sar_specs(struct sk_buff *skb, struct genl_info *info)
 	return err;
 }
 
+static int nl80211_set_st_ctx(struct sk_buff *skb, struct genl_info *info)
+{
+	struct cfg80211_registered_device *rdev = info->user_ptr[0];
+	struct cfg80211_smd_transition_info st_info = {};
+	struct net_device *dev = info->user_ptr[1];
+	struct wireless_dev *wdev = dev->ieee80211_ptr;
+	const u8 *addr;
+	int err;
+
+	if (!rdev->ops->set_st_ctx)
+		return -EOPNOTSUPP;
+
+	if (wdev->iftype != NL80211_IFTYPE_AP &&
+	    wdev->iftype != NL80211_IFTYPE_AP_VLAN)
+		return -EINVAL;
+
+	if (!info->attrs[NL80211_ATTR_MLD_ADDR] ||
+	    !info->attrs[NL80211_ATTR_ST_CTX] ||
+	    !info->attrs[NL80211_ATTR_ST_CTX_TYPE]) {
+		GENL_SET_ERR_MSG(info, "required attributes are missing");
+		return -EINVAL;
+	}
+
+	addr = nla_data(info->attrs[NL80211_ATTR_MLD_ADDR]);
+
+	err = nl80211_parse_st_ctx(info, &st_info);
+	if (err)
+		return err;
+
+	/* drivers must copy @ctx for any deferred processing */
+	err = rdev_set_st_ctx(rdev, wdev, addr, &st_info);
+
+	kfree(st_info.ctx);
+	return err;
+}
+
 #define SELECTOR(__sel, name, value) \
 	((__sel) == (value)) ? NL80211_IFL_SEL_##name :
 int __missing_selector(void);
@@ -21785,6 +22101,13 @@ static const struct genl_small_ops nl80211_small_ops[] = {
 		.flags = GENL_UNS_ADMIN_PERM,
 		.internal_flags = IFLAGS(NL80211_FLAG_NEED_NETDEV_UP),
 	},
+	{
+		.cmd = NL80211_CMD_SET_ST_CTX,
+		.doit = nl80211_set_st_ctx,
+		.flags = GENL_UNS_ADMIN_PERM,
+		.internal_flags = IFLAGS(NL80211_FLAG_NEED_NETDEV_UP |
+					 NL80211_FLAG_CLEAR_SKB),
+	},
 };
 
 static struct genl_family nl80211_fam __ro_after_init = {
diff --git a/net/wireless/rdev-ops.h b/net/wireless/rdev-ops.h
index 44a4255bbc03..824b606479db 100644
--- a/net/wireless/rdev-ops.h
+++ b/net/wireless/rdev-ops.h
@@ -1755,4 +1755,18 @@ static inline int rdev_abandon_st(struct cfg80211_registered_device *rdev,
 	return ret;
 }
 
+static inline int rdev_set_st_ctx(struct cfg80211_registered_device *rdev,
+				  struct wireless_dev *wdev, const u8 *addr,
+				  struct cfg80211_smd_transition_info *st_info)
+{
+	int ret = -EOPNOTSUPP;
+
+	trace_rdev_set_st_ctx(&rdev->wiphy, wdev, addr, st_info);
+	if (rdev->ops->set_st_ctx)
+		ret = rdev->ops->set_st_ctx(&rdev->wiphy, wdev, addr, st_info);
+	trace_rdev_return_int(&rdev->wiphy, ret);
+
+	return ret;
+}
+
 #endif /* __CFG80211_RDEV_OPS */
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index b0ff3cc4176d..7806a2edb26f 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -4702,6 +4702,40 @@ DEFINE_EVENT(cfg80211_st_evt, cfg80211_st_abandoned,
 		 struct cfg80211_bss **links),
 	TP_ARGS(netdev, links)
 );
+
+TRACE_EVENT(rdev_set_st_ctx,
+	TP_PROTO(struct wiphy *wiphy, struct wireless_dev *wdev, const u8 *addr,
+		 struct cfg80211_smd_transition_info *st_info),
+
+	TP_ARGS(wiphy, wdev, addr, st_info),
+
+	TP_STRUCT__entry(
+		WIPHY_ENTRY
+		WDEV_ENTRY
+		MAC_ENTRY(sta_addr)
+		__field(u8, st_type)
+		__field(u8, dl_tid_bitmap)
+		__field(u8, ul_tid_bitmap)
+	),
+
+	TP_fast_assign(
+		struct ieee80211_st_ctx *ctx = st_info->ctx;
+
+		WIPHY_ASSIGN;
+		WDEV_ASSIGN;
+		MAC_ASSIGN(sta_addr, addr);
+		__entry->st_type = st_info->type;
+		__entry->dl_tid_bitmap = ctx->dl.valid_tid_bmap;
+		__entry->ul_tid_bitmap = ctx->ul.valid_tid_bmap;
+	),
+
+	TP_printk(WIPHY_PR_FMT  ", " WDEV_PR_FMT
+		  ", sta=%pM, ST type=%u DL TIDs: 0x%x, UL TIDs: 0x%x",
+		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->sta_addr,
+		  __entry->st_type,
+		  __entry->dl_tid_bitmap, __entry->ul_tid_bitmap
+	)
+);
 #endif /* !__RDEV_OPS_TRACE || TRACE_HEADER_MULTI_READ */
 
 #undef TRACE_INCLUDE_PATH

-- 
2.34.1

