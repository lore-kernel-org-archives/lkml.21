Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398850;
	b=gRY8Yqsjw49XGRPgj+51YKVF7xS0+q8OeUh5rJz1fP42Ek9hDOX5dBW+YCEZ0ysV4kqf
	 vNziNlpQVfSUh1o0Db6wu7OsRQ+IyRGSJ5BXhjl7bbKOl6wyjBY1mdMtkQAniDIJ98EjV
	 QtyEDyWwr1de2oQwfyKS4jL0lrjFlkliEhKYzdGhUxp8wf6EwrO8fIAZ3uoSN9SwqtAWp
	 HBSQkVoet1v9bGmu1bhXaU7E4Z9EVaYHsQ6nO2JriLf+widA2pWshvtKC3GD0+gBvheNe
	 otmTbTLordPiPTW0Mqqffx/wvSRpmbund4OQE7c5ywrF8Xmgv4zkEY7eEPEOldfnqiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
	b=SmQmkmetxDMT73pzTe6z4Yx3/E50z9iE+fS8ZABi/TyfWtzIMbWxmpq8LVOFNuu0D7ea
	 He3TZe+blXzT2Bz7buJ9B9MMGYwSy9kzbaFhUhc9XdBBK/LiPDaQj1Jga04Z8LiB+RTFd
	 uCGBiVpbvz613WjddSCUJgUUnjpsB3dk+Tx8dGu7hAE3Q5mwNrouSCHHaVsBuCiPmk/aY
	 k0YlH2VD8BMLqCrESgBW0IAZkQvPCihx1zjsLPvAyKsiq/vrARNzAco5yu6qEKDZ0ObQF
	 f6+3Z8HnLqvKEUmAkgOiDZfjFaOOrTZn2E9pesL8VCZSqgmMRV5Um7saDXDTHIQVEvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PdDo/1Me";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtQmFiBe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B99A606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B99A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PdDo/1Me;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtQmFiBe
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bQCW3734202
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=r/xjY+RSOGr
	8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=; b=PdDo/1MeYbxNDq9Z//HQE06fd4r
	5qDb5snzqJsnBm2z1LcFf1mjYG77PiC4WPoGBqog3kEu+muSgj91QnPSZlHZJtnq
	gAD57jjcHXMIdE+Tw9pM4cMcw59NmLLOU0DShmFsMSWgZBgi0oeQt9jcUci6Smhc
	NO3VVjd80E3NIh8ZbMpctFSzMOFLLiWCZdI1TaLQYvuhiljKGVScEfdLrGBSECxv
	/WpNCYs7zJD/tAAz9/kwrbCw5WyZ59eWLDcsCandiBuKshitxnrprTtj3nYT3qsA
	aaoEDWEs1STfKBZ4oo3/aqp0N/+IVOvoxVOVTL5PqKEGbVcKgljEtPe0qbw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yyb8xm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:29 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1536200a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398848; x=1798003648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=WtQmFiBefjHT0VjihmO2iecxFqWIicQH4mBuU1UorT1NOWjyLggTdGp7bmMomSsvM7
         NxKJPE6vnmEJf/rdsqlVDKg03pv6nHYpbCDbIxBG+bPeU1GuzGYkr0Q51t6imSHm48zL
         GU4zo+qZAT6HWLqkqd6EswMXIbKUgw7BoCYUeI2l4qOPPB2J+9vXOI0JiPGLZ51SWXcr
         9qvohg2CwVB/LctvRLsrS3FLjtsz8I3xBIwb5LfKkUg7l0InYteZ+q73g5UbIcf/EOk+
         vdt2F8enizXDZsEAKweiADXW7bcOUBxiugw1UKPrjQi84Cw5hJRoSFG7mP6iPxFjmEnw
         7vMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398848; x=1798003648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=yi9Kw44lVn7C8RgE0xAgXWo3uvcoregkvP6TJVU7Qp9ou0ihqWnx4wS2IFzHgiV7h+
         BN9N62LF/Nk0tSpzt8f00RCBDgoG+4jurpHjc9CrSM2ksauQgQy8ydNB04fy6haPsiki
         whHStSuPJyaI+d5AHxwprddEUTJR/iRqFw4gNCcQSxjwawgCmEfzg9/FgqpW+eBAUfEG
         X5lvMEyfatXv8nVEfKha7YUJGi3Ivd8WMt8LL94B8rRTLXz/sPzJxl1FSCb/dUCzPK5n
         Xi8V0qDhp0GlUwqSpwyo7RsdhJWTHD9BWSqPLFSwp3OstJcMeQDH/RYPOjLyaLHxHDzS
         kN3A==
X-Forwarded-Encrypted: i=1; AL+hErFAeb2SKzGszv7LSQ53v625gijUjaodqbkRob6Nu/V/MkbaNpARlMWdzUkKg6CdkuTT1XhLlD/zHHjhXEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPr+pPHITB/Xfnix3UC1owibkbFNoQ+zeij8XOqNQyat77237+
	6qlujNcznlsilAvbCZsCeFPLxQ1eA2hq+IJ6Z4IM6TbETDpxprP3N22F7VUlIWeJ+ej1TX8Lf7+
	DI1QLpFa2c2+KMoULhYeISAjLmwYz0q8LW92cxeTEt9ydrnja7CufOX0FQxOFVtGicH4=
X-Gm-Gg: AZFdTZdz6Ia/o3cYbodF1Qs6RBNTT0U8wBjX+7uE+cXvBWdJ2haTQE7GwwCXKEK+YQV
	WlkHYWETI5dKfpyzlUwS18jyy5wSxMjst2VhbvWva0/5GTe4nkLrR4LS6Wv2CJ04LfXlLkk6eu0
	IkcEVFCNmaoojV9QYrhCvi6ljr/K7bZL4urqg62rIGW9u+uOROtcP2pa0L2FJHHUfydWoI4vNrE
	Y/xkKoqEkr0iFPpK7YDhA7l48tbvbm4jIm04EIct5XKyj0PQ4yaaFxNwlzMSxybrFfXhn5zFR5w
	NiW3htwFER5hswKQtUmRwNmsTfTEAvSLUjG9L+LL2JFL8Poz4eWUn7C3biHiBmwWsXIVHMuF0jx
	N30co20fzfITVgICAi0ElJc2elYpWz6ESpbGowTAoKZnTgkEHUrMxXt46xx07DAzxKsEHxhQUms
	mZbNwbrikXRwunWR5UZqvsvVxhSUs/XxbH/OJdMAECbuPDnOU=
X-Received: by 2002:a17:90b:2252:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b94ca0b629mr852392a91.48.1797398848138;
        Tue, 15 Dec 2026 21:27:28 -0800 (PST)
X-Received: by 2002:a17:90b:2252:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b94ca0b629mr852367a91.48.1797398847440;
        Tue, 15 Dec 2026 21:27:27 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:27 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 2/7] wifi: mac80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 16 Dec 2026 13:27:13 +0800
Message-Id: <20261216052718.796129-3-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b222141 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=wOVc4LG05g-LnUb9HfUA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: DdsO0Y0v01EkDBBeEuQX_VfZ_RdaCIAs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX4oPkhMXEqCOT
 KUSf+SVCbvsiZHdRJQIdHwOdFwbxqkEXTCWvru0LOmVY50Y5vck5jJDLIzmPpfDP/CMrniuqC44
 +sS6o704cjH6dZ/MD6z9RI9UnQL4FTds20j2NS9C1Gkv2hO6qV/MBsNIgDVsZ5HKIgfLF6eWXyV
 4kQYRHkZPvrRINY+mBowtUk1m+8ONTPoiQatMvJ+Va7wTuRBi7D5YoTTAZk1/pEoT2I6u4gg5Jn
 +MK84l+hhGld0Yrx5VitMk0/9kw/u2duOcYxqyAfgErOvidOUYHBBONVCbhr904LkX0IwIdwwyQ
 wDy9ha9msddQq/CMCdBq33HBzUcOLDSEtMtLC0p6nxGhbVVR6ULnyXmi59tqiiEbCUfV0Qq/aP5
 NBDrYqWjKfgfhddnAl67jvLCTkNV2C09WYZ57m6UJJ3Re1xcndXTEYTTIGsarNilO9j+fIERCWf
 ASCkwB8Qu4rfZ09RphA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfXwL0ArPVtl4mx
 G/wP7s7fLef6L+MsUO7XXYEogph16ZBp3eLJuZy8ETmstkLdH0idYy3jTdinW1QKect2bgUiDha
 f0YOiUSUZyL+ZOHTiajayEp6fhu6Cd8=
X-Proofpoint-GUID: DdsO0Y0v01EkDBBeEuQX_VfZ_RdaCIAs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

ieee80211_ifcomb_check() unconditionally rejects combinations with both
radar_detect_widths and num_different_channels > 1, even when the driver
sets radar_detect_chan_limit_override. This prevents mac80211 drivers
from using the explicit DFS multi-channel opt-in.

Treat radar_detect_chan_limit_override as an opt-in gate in
ieee80211_ifcomb_check() so that drivers providing channel-scoped DFS
handling can register DFS-capable multi-channel combinations. Keep
rejecting such combinations when the driver has not opted in.

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 net/mac80211/main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index dd00f126f037..10e1b210b3a2 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -1113,9 +1113,13 @@ ieee80211_ifcomb_check(const struct ieee80211_iface_combination *c, int n_comb)
 	int i, j;
 
 	for (i = 0; i < n_comb; i++, c++) {
-		/* DFS is not supported with multi-channel combinations yet */
+		/*
+		 * Allow DFS-capable multi-channel combinations only with
+		 * explicit opt-in.
+		 */
 		if (c->radar_detect_widths &&
-		    c->num_different_channels > 1)
+		    c->num_different_channels > 1 &&
+		    !c->radar_detect_chan_limit_override)
 			return false;
 
 		/* mac80211 doesn't support more than one IBSS interface */
-- 
2.25.1

