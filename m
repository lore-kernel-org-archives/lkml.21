Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655660;
	b=w8yY1veHwWqWshWQC7IwSvcQ1Y2pgjPpd8yaiHvI19NQlpNeZ8gKh7hazgLrF89wL0xK
	 K81ZZi2HTvKV8/ODhU/mGK6eVo2gK3HkKD7vc/vQsVhmtCX1/Da9BmRg2ua9RgCFbILsS
	 ML8FdiAICDieg4VuRZq0oT7gRmwl1UeX8qRpEPndsEor0l39Rbr+x8rgAAesQfR2Knkiy
	 jkKpVUM78lwtK4S4HHrih1dw0ttFzl3JB1rsPJiDP1lrmJMxJWBo29nfCn7dM58vyioDj
	 htoLCy4N8RAkhN6PxRBgLtwGjHuv51dE2AGvIBK4HpxuyPyYqd9klKXevObY+ve5nRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=It7dcMGrOUK9oKm0Ra37nFZYrXnhWi5yaych/iQrjXs=;
	b=ABAP0qyThKwoRv1/+uOBrhT9g1RAKF4Zw7m8ZypEkgVqnG2OSfI3TiW75LzFw/8xNaFQ
	 lrySYFwFP3f/tzO2SIOIjOcpGuFDL8X2/YyKUlH1b+fIYTHHzFvudA12RKchW3/CqgtmD
	 YmL0jybH4IIzY3/hqERXaPPdQrbsMjc1HwRPJXznQBqrX6Zjsh2VKXwksTNPdH+6HkhKf
	 ugJvpK2UZuQ1iGlg3TS6dzzeOePuRhFsCz2AevPjiZ30NN3fg0EZ62OS71X45jxSIMGqw
	 wjHt7n5TfpwqgSXZoeGhyIcytbBzBiHsMupf3Y4Xhx/9i0HwUccrmnelWYhbwmgeeUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pFFg20tq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3y37OYZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FBA606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FBA606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pFFg20tq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3y37OYZ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQJvQ3035571
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	It7dcMGrOUK9oKm0Ra37nFZYrXnhWi5yaych/iQrjXs=; b=pFFg20tqaq1okzvV
	pDcsvEae1TnoibLbWUVPR/sqmxnWiP5zB86rlpA6x5fvtMJylHd7SYVafxxBt4Gx
	JOabSKYURxCi0BiXIpnJrjk3W3Qf9e85fDsx05/6k2Mav1b7LWQL0JT5qN+kBnDc
	wcH4D3yvBTq4UYV/dKZ9TgWHt1F8/QLYFCe3uxJn4XHOe3eZFgtff09W9XkHulVP
	pivf2TzBOOMXQtVhFSz76Q7Wv/tUmXiZ3zh2eCC+mn28stwKq4+zDuol3yY5Ct9X
	d6cvs5iqBXmvkuJlNR3Vkb6Fc8sXXEaBm++lJM3YNngjI+3DLCsvchpvjv3e1baA
	3A23HA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa42jqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:17 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so65756765ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655657; x=1799260457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=It7dcMGrOUK9oKm0Ra37nFZYrXnhWi5yaych/iQrjXs=;
        b=P3y37OYZ1LcwiP2xI1YWHpOLhvgV/xbfx9vcV5J1mu0Dx1DECGbzhrkzYMIc+qPPHR
         2WY/Ai3m2D/Ik2YFj3hoE99MF5DyxKxPsMwy1Kf4NPsef9ahfKbVvNBxate07WTAsFQu
         xvNjO6BqTWhha1Zruc3ECP9EP7puO3+DDIfJ1yj9aIXtgwjknceCqUrImz1N9wNUfd6V
         bNvLXnCcE1oQuQCe2rzxlLS8vHS+EWDwdYpDBo1GHEafrd6NPX/q/3Ckkk/vBgDxXi6H
         9/cNBdhUZ+3VAV1ZPG7iKQe012ihWIOTwWClWCdUcwZLLwTXHFerZeppufsepFht+gCl
         D8AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655657; x=1799260457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=It7dcMGrOUK9oKm0Ra37nFZYrXnhWi5yaych/iQrjXs=;
        b=bnRyVjX3K4GlG0hwKcYgwVPmd/Ee9xc/83Q7pTpRBUMCDk642zyh/Bwf4utkEdTu3g
         KGxXWwtxmt782oHuVPsZvRMhfNIyMbXFaUalPbeZ0k1bRQkdsfUieEIX1eQdzyXF7KrE
         f88qz97YrpBJOQzZ1H4iYAeHvX43qb5H56jTNtMtQe9PRNAbVJM8VK+/910XGX/ggflE
         3EoP5nm1jL325V2QCVuyBqIuvwmbH6Ukew8TwDMyXEMtafeNR7Jfr5RK5ktuTHS0rVbj
         IAtCOsznzZnAExf0Rc6OAHcOINxoLMhkyVyGzXIBusQkI5mO1rzRcPgmbHtcSa5q0Cr+
         fsEw==
X-Forwarded-Encrypted: i=1; AL+hErFxdBOy8qyBlEvZ/5BiNp1B0daIWvoBqNQz78VQfX+321cuuyGAFQbm7cj0KLbMwp8sO4AVZLqXDLoCgz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyRTTd+IqB2FMySo8rj9OMkRz+5WVolZY+Jzu9g+w9YNjvEiOd
	gIsO9zZGTNF/IHk9iWat+V36rgOD5CMeshMNPS8+2CgS6395nPw4ev+KAD8lhAvHxFNsFcMw/mK
	s2HEQ/tm+/hW9tk+vQHLaIvtHR3vqP47wkZaW/pgXVtQtgLyInpln4atxqe3BDQ/XECg=
X-Gm-Gg: AZFdTZdoA0TBlx64wQngPQm2XaM1LL11WgzLIfM2qflOzzl8Kiw+71b7ogNv/LDyLga
	mtFs82B1BYMQ8CewgKaNZv288JttsciTUEYw8PWH+cFozZbZYQKqkUQ+o/6x+HCNbcwtF/Y72bu
	cs3Uk4/CljHiBOespe1BfLpSyOwwFMzLY8WnDK0qaJ7l3hZdfeiPVkeATSs15QFTG+3HZQxo0ks
	hgULP8IoBKMdk8Z98V1DX/eddxXFnO7VishTjd7LK0CzngY0mRRuHTqX6avbkaZladPslTp5BLX
	zEvj86bMxsJNuzgWxv+mtHYEq//SYhT0zyVt4m43IzfQ02zIZovnyti24WVVDp8ly1rq+2bwIkx
	bVu5NuQ0Lc3YUXUYJ2CBEU+Zf2tXJb6gLFaxXLe5x4gF5kp4sesgVDU2UpBbdHjeaY6HxHYVtfq
	3BgDndDqMNYnysq6Z3DFXI
X-Received: by 2002:a17:902:fc86:b0:2f7:4ed9:3bbb with SMTP id d9443c01a7336-2f772110a99mr168086495ad.4.1798655656576;
        Wed, 30 Dec 2026 10:34:16 -0800 (PST)
X-Received: by 2002:a17:902:fc86:b0:2f7:4ed9:3bbb with SMTP id d9443c01a7336-2f772110a99mr168086305ad.4.1798655656032;
        Wed, 30 Dec 2026 10:34:16 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:15 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:42 +0530
Subject: [PATCH v3 06/15] drm/msm/dp: use DSC transport bytes in the TU
 calculation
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-6-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=3414;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=wPIPRTndoeixPk73HOj5qDj/yY/it0DCjIJ3IRcbZOk=;
 b=1SJGNazJVoku32RptPhus1eSHn7fBM2NV14VigbGF5iPpEFla+ybOkN7wLAAbu2vGdKcmcgK3
 lTMyLyOqLKkDrxG5BHiuVBStC2kuXT24kqp7SFBZeKfmFnpkQGjFwWX
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXw7IbJI7iifua
 o/MjKJv9jC6Kc/pxmPjJ8IUbgDqTGTV6uHMgNrOXiY24axmIGophHxC0EeNv0WvT6DNTtf5PO45
 LxKshqSdyd9dDKWmWGg0ZMunIwhBWBo3pgGXm+Y/JN1YCufKvsjQuiBYsGGf/ZcLFSsw7TPc1Fk
 Cx8GfwyJ2ylt4rbfkJ2EJl7zDdjOnyjaIhkedMm0FMWn41qHANTlPncRUEUSvBJoSc2qpCBpGb4
 VIZY3lQMoig7CVQZhtYKfV+2KFRY+tCuipK3OApa0qH90T49mgLkTjlnEi/JQDC+/fzFaw9yHPC
 DSTRfh8+WPz8wBYZQgrLrsj66GZop/2gahZAyW6Nr1ye3NtG3rhu+D03bwuVUM0v+BJh5y1VIM+
 TsReJA4ukE/Fw0+D/TqoyyiDBCSoyZI1ZjSU9evuiju60+6sxouyFazdL+r5L5E19lHE5+stO8x
 hyAHhV2Qe+aOwNow/hg==
X-Proofpoint-ORIG-GUID: Cbf_MNBljR2yqtpHFO4bLgNUDfpN2Iz3
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b354ea9 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=e4A-YHOuI4y2uksrtMAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX45JtmQktsOuv
 skTmRz3f1hj7YHaPPIVkYDW15Q+X6tUloHQPPT1DspSa/cCMaRCmT4cjz72CwTDDhOIB8YdNaCw
 aBocbKmMSjU9WsF8jtCjtwQpdmI/NWE=
X-Proofpoint-GUID: Cbf_MNBljR2yqtpHFO4bLgNUDfpN2Iz3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

The TU calculation has to account for the actual compressed bytes sent on
the DP link when DSC is enabled. The transport length includes the slice
payload, end-of-chunk symbols and lane padding.

Feed the byte-accurate DSC transport length from the checked mode into
the existing TU algorithm. Represent every three compressed transport
bytes as one synthetic RGB888 unit, preserving the exact byte demand
while reusing the established fixed-point calculations. The uncompressed
TU path is unchanged.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 8a5fc035dec6..d69bb59fe6ae 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -23,6 +23,7 @@
 
 #include "dp_reg.h"
 #include "dp_ctrl.h"
+#include "dp_dsc.h"
 #include "dp_link.h"
 
 #define POLLING_SLEEP_US			1000
@@ -103,6 +104,7 @@ struct msm_dp_tu_calc_input {
 	int fec_en;     /* fec */
 	int compress_ratio; /* 2:1 = 200, 3:1 = 300, 3.75:1 = 375 */
 	int num_of_dsc_slices; /* number of slices per line */
+	u32 dsc_transport_bytes; /* Per line, including EOC and lane padding. */
 };
 
 struct msm_dp_vc_tu_mapping_table {
@@ -900,6 +902,17 @@ static void msm_dp_panel_update_tu_timings(struct msm_dp_tu_calc_input *in,
 	if (!in->dsc_en)
 		goto fec_check;
 
+	if (in->dsc_transport_bytes) {
+		/*
+		 * Treat every three compressed transport bytes as one synthetic
+		 * RGB888 pixel while reusing the established TU calculation.
+		 */
+		tu->bpp = 24;
+		tu->bpc = 8;
+		dwidth_dsc_fp = drm_fixp_from_fraction(in->dsc_transport_bytes, 3);
+		goto dsc_timing;
+	}
+
 	temp1_fp = drm_fixp_from_fraction(in->compress_ratio, 100);
 	temp2_fp = drm_fixp_from_fraction(in->bpp, 1);
 	temp3_fp = drm_fixp_div(temp2_fp, temp1_fp);
@@ -925,6 +938,7 @@ static void msm_dp_panel_update_tu_timings(struct msm_dp_tu_calc_input *in,
 
 	dwidth_dsc_fp = drm_fixp_from_fraction(dwidth_dsc_bytes, 3);
 
+dsc_timing:
 	temp2_fp = drm_fixp_mul(tu->pclk_fp, dwidth_dsc_fp);
 	temp1_fp = drm_fixp_div(temp2_fp, tu->lwidth_fp);
 	pclk_dsc_fp = temp1_fp;
@@ -1189,6 +1203,14 @@ static void _dp_ctrl_calc_tu(struct msm_dp_ctrl_private *ctrl,
 	temp2_fp = drm_fixp_div(temp2_fp, temp1_fp);
 	tu->ratio_fp = drm_fixp_div(temp2_fp, tu->lclk_fp);
 
+	/*
+	 * FEC's lclk_fp derating can round ratio_fp fractionally above 1.0 for
+	 * DSC streams that just barely fit the link, which would otherwise
+	 * make valid_boundary_link exceed tu_size.
+	 */
+	if (tu->dsc_en && tu->ratio_fp > drm_fixp_from_fraction(1, 1))
+		tu->ratio_fp = drm_fixp_from_fraction(1, 1);
+
 	tu->original_ratio_fp = tu->ratio_fp;
 	tu->boundary_moderation_en = false;
 	tu->upper_boundary_count = 0;
@@ -1506,6 +1528,14 @@ static void msm_dp_ctrl_calc_tu_parameters(struct msm_dp_ctrl_private *ctrl,
 	in.fec_en = 0;
 	in.num_of_dsc_slices = 0;
 	in.compress_ratio = 100;
+	in.dsc_transport_bytes = 0;
+	if (panel->msm_dp_mode.dsc_enabled) {
+		in.dsc_en = 1;
+		in.fec_en = 1;
+		in.dsc_transport_bytes =
+			msm_dp_dsc_line_bytes(&panel->msm_dp_mode.dsc, in.nlanes,
+					      ctrl->mst_mode);
+	}
 
 	_dp_ctrl_calc_tu(ctrl, &in, tu_table);
 }

-- 
2.34.1

