Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655649;
	b=2NlNnnjHgDReO8AYfs1WvUOKiHUgRt1LTB0crJAXU3E/wy58oX5Eqdtp6oS4fbD72d3z
	 2DSsQEVGi7zrL9qPqLjRsflBA13PwjJERkoyMGewZwFj/CpTeF4ijbeE7jAjEtZi5WIAz
	 KFhEAe+6ygq3RkLLvH7pok0pnntNupSbVSkXl/Jw5Jv3jZYpj0zHVUHLA+D65S7gGfwj0
	 YOl5K7cVb5OLcML5h3UN9hbd5s5H6zSFUevk0m2kFqnUd1KUbtRexqP5Z3QmvL5hhhTwq
	 OxargdNVkoCnrsa5ZLr9ouOBFwOSrpUbltKnh5bpXtJjfjDrmcuJS/6bZ4S0M4cg5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tmri+b3zORUzD/jUQRlBcVfQ4DiS0qNwRXiHl8le7dU=;
	b=GX6nS1rIwPLO+tEOcaz+grAPAWCnJWVymUO2F27rfL5rhH95CszcnK/ojWUPNB6jXsmO
	 Uzo5jf+ruTlgMdcI0K1dt3RuDPaPGMBlSRSMn+kzn6ppLam0TMzgM/IZj8abBotQXZDUR
	 NU9TCze8WwKSzKyqWFGzHqycWebTnfceIHLchBVDE8cdi/0+NWKLDXNlr5xJoqMvlvAuS
	 dQPlHvIXNofQ2thzf+m+u3MsUy22Ro7Svh/nvixJlbx3nNXQUoi1BntDCOome4uc9Y5xV
	 i1dR4mJp1YwGcZIShxyVcOpa+dwOIATImA/QEegWJxdY9i8PhLfQshL9bCyvWLAyIAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mB839XeJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Dd0/3eW6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C6B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mB839XeJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dd0/3eW6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQ1iZ2535628
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tmri+b3zORUzD/jUQRlBcVfQ4DiS0qNwRXiHl8le7dU=; b=mB839XeJ0hP/5GZP
	OtSOTbbm6RZGnu45z1vyPrJqCpYXioYOOzEFLfsPQqjQLDattCmN2x/p2qIc8465
	8IzJrE5D5bkZjz8Z+jZR+LmmmmLWmgvRCINmlan88INsVtW0LmKlXNLPe8iXUVa0
	PSu+PzXyMvojZ/fZ7lXAgszK71Z0F+c/AodjPXCkH3VBcbi8skPSpnT75Ict12Rf
	x7q5XO/82yRzG6Fg61jVOr3Z8KR6Geuf6oP9F7Bim9suPqpXpzEhelVkbz6DCv+g
	HktoYeTPbNC38qIbrMgpeLA25pH39tshkMExErdDK5MfrFye4EBOAGe1WQDvZ5rW
	8966AA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayt8bt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:08 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71b09ea9eso108948245ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655647; x=1799260447; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tmri+b3zORUzD/jUQRlBcVfQ4DiS0qNwRXiHl8le7dU=;
        b=Dd0/3eW6JQDDKyDC1Pu71UWh/UpgsBYs2qbw8ZMqlA7f2zgHIJe8mRRcihJ97pPm3L
         vSwxukol1bJGhPAjnQVdrr836dDseP0xl4wJMr29wV1NMd9nJbBghpysAa/UJw09OWoA
         wBCTkON48JfTTb36L0VbCYv9+OK+rrvSQq20QchpOez+f8NIuq+DyBNmYxifSn5AaIGX
         tKSHMH93ozaLmyWjCFQgIYmJk7CKqtWIqWcSsSJFa8/09+enAxRWgzjO9j+IHAGWr8aw
         +tHcYjpwbz8ODGxxvEPDawI1oSPTHumd03PDHl604aV2mGTkGLTO8HhGjSeXrQKa1fY+
         Rg7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655647; x=1799260447;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tmri+b3zORUzD/jUQRlBcVfQ4DiS0qNwRXiHl8le7dU=;
        b=wiutu//CQcLASbifHeH5d1SMdjJf16TRBXgfs6LnYcw2wUE+ACzj/NKKkfcOZHXSqd
         GlzRWELCQa2WzWiVRofc1aKchYyojQ69XyO2zb1pJkVkt8D3AgBvcCf9kKH0H0/GB4qb
         LfBHQ333uGwt2YcLe95sLLzkOyAPr76gE7WfcuxAQfMSoYUUVoGJbVcOO2JLrY9amiv7
         bTqE3dCdO/M4SuBnA+tvsm2JVY+XUI1R1Qo0CaQHsdqR6Aub3rhmV5lq+NZ7atTHbkWz
         putPL86+3tgNIiyNGb242LU9tKCkwF7LAltrAqICWuIK2viT/huWdwNHgDOqa8X7qsrF
         ATpQ==
X-Forwarded-Encrypted: i=1; AL+hErGST9yOMb15oWYBSZGKZbl9gvJzJmBSOtlGOZRjOnX6D+h0B5HfwRmnb6mw8BSnIgE2i88KcW98irm6UVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/SDVckjwVx+LMnc+nSukgVM5DXAE3sqOe/3gvhmoFP1uCGGvZ
	5ch2xIKoktvRyqEm4MMOCd5dgDML/YnmuJIyNSj2tTnoop94QYBmos5idjgq5bEO3JVpPmDPKzR
	2mEgR37QuOfLSvxYCDLHR1390GkIe3bW8iJtLskBIekCtju8D0URIdvMCEl7r43InCvw=
X-Gm-Gg: AZFdTZfntLJIaw1OGZyaax2XYxNc2qjS+tb8zfQF9n0IdqmmeJL8EPzHe03jQMxAtLy
	lKrNrE13WJmjNgdL6keSSSfYJtX4mlV6BIIVfXNylAFOze/lu2Qtz7HYju/H6XuBaN7Mwsi/RvO
	YYzIRhXiByKDky0Q2DhOj8FhncIUltmNzCdsVWKU2TRKjr5ENSO0tA1Ey1+/psr1Ob5QYHog/7A
	oWyxljqwz5nL03hS4mZHgfxlTA4EJg1yFtvrDB1SnURCixgUw8abmxDG7MuxIOL1T1OU/YXEjf5
	2kz8DX0Ew9t/8LW8bsEUGs+NL+Z5DWc/7eUChzBpgMIYhWo8yOlZZtKc6DAhGgz1BUZj10PGIsP
	IxCeTUAFhw+t4nZGmdHxVZ5N3ngsbkB+kBHJNCiL+K66TJDE4VVmvPiiL+V8gEiq+Xs3k4FLZD4
	OUW+94WaKpAKoQ2xUXdJDP
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id d9443c01a7336-2f77210e1afmr232608795ad.20.1798655647209;
        Wed, 30 Dec 2026 10:34:07 -0800 (PST)
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id d9443c01a7336-2f77210e1afmr232608555ad.20.1798655646672;
        Wed, 30 Dec 2026 10:34:06 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:06 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:40 +0530
Subject: [PATCH v3 04/15] drm/msm/dp: calculate DSC candidates within
 source and sink limits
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-4-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=14331;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=teVDw6wO+LB5+OKo+L0zRK8m6/veGZ1KBIRtzX602lA=;
 b=UyS8TtDCncjL2q2WGTpOYs7X0og14GwlcCA06LSDGOaF6HjPtdYxeVNIFB28Vkd++lSgGIG/2
 rdjjQs57RxlBIF8AWhzXQS1ncYqL2ux97Q8GcD1VqKPxPLO6kR+h1Xn
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX0K18L1yuuQDc
 L1yBom/Ir+fc6wFGKQ2XUnXB5WheZew+PHzGDCyljrhhi2Ur920u/m94h0bgFBRUIGm+G0zGJRV
 Eom8XqGqy+qfg9HicyOUEHqEzwRBDXw=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b354ea0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=L-5fNAHhw_fhWf_X4VQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: uCsMxzY1ZDmQdL79qrvluJ4YiMMRWJtr
X-Proofpoint-ORIG-GUID: uCsMxzY1ZDmQdL79qrvluJ4YiMMRWJtr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX+7fqtf8X0xzH
 UY2GJQa3yQ9cx6pnE/EIq3z7zLN+6KGwjiW+z5CZ06rf6mFbzc1bs9cwyRygukq40T1ksVCtma/
 6xujsoWDYOa1SPclHuzqfspAKe5tuJzcBAdgCFbwtNesQiQXeuoT0qhzskcmfkHFq3FTaon8ViO
 A+hw8v5rCMzoQGZtPnFfLKEB5SX9qY9h7vTTU6bPiLT+JDU0Kg5GmeuVzR7QdLVBhrva8DsaqfL
 PUfjnncFeF3iQOCWSniQF8onTb0povLbugYq+T/TpQ/xkOh1UfyX+mbwOrjQ33L4nr3PzOSRc+1
 V5t3X8bo0awx113JbHn2fsqRNL39CmTdJnIQvd+ESIUM0MqB+I7UmrWBZ/ByjL8kSWWIjwu8IEn
 TxalmgrxCrlZD60EVJelGkF+Vbbvhu8CviN4KfDwtJbcYHly0SEdHS9yrZjkiq6KUnJBZ9PwxC8
 //jQ+EaIvCxaq8vSJPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

When FEC is enabled, its overhead has to be considered while checking
whether a DSC mode fits the available DP link bandwidth.

Add DP DSC helpers that build an RGB DSC configuration from the cached
sink DSC DPCD block and source encoder limits. Validate the sink input
depth, slice width, slice throughput, supported slice count and available
link bandwidth before marking the mode as DSC-enabled.

Store the selected DSC configuration and transport accounting in the
caller-owned display mode so later patches can reuse the same values for
MST payload calculation, TU programming and hardware setup.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Kconfig       |   1 +
 drivers/gpu/drm/msm/Makefile      |   1 +
 drivers/gpu/drm/msm/dp/dp_dsc.c   | 268 ++++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_dsc.h   |  35 +++++
 drivers/gpu/drm/msm/dp/dp_panel.c |   3 +
 drivers/gpu/drm/msm/dp/dp_panel.h |  11 ++
 6 files changed, 319 insertions(+)

diff --git a/drivers/gpu/drm/msm/Kconfig b/drivers/gpu/drm/msm/Kconfig
index ed1c4775d1e9..65b49aeca6e4 100644
--- a/drivers/gpu/drm/msm/Kconfig
+++ b/drivers/gpu/drm/msm/Kconfig
@@ -122,6 +122,7 @@ config DRM_MSM_DP
 	select RATIONAL
 	select DRM_DISPLAY_DP_AUX_BUS
 	select DRM_DISPLAY_DP_HELPER
+	select DRM_DISPLAY_DSC_HELPER
 	default y
 	help
 	  Compile in support for DP driver in MSM DRM driver. DP external
diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index b394a7ccebd4..cc14c5a47fb9 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -146,6 +146,7 @@ msm-display-$(CONFIG_DRM_MSM_DP)+= dp/dp_aux.o \
 	dp/dp_debug.o \
 	dp/dp_display.o \
 	dp/dp_drm.o \
+	dp/dp_dsc.o \
 	dp/dp_link.o \
 	dp/dp_panel.o \
 	dp/dp_audio.o \
diff --git a/drivers/gpu/drm/msm/dp/dp_dsc.c b/drivers/gpu/drm/msm/dp/dp_dsc.c
new file mode 100644
index 000000000000..51c5560ab394
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_dsc.c
@@ -0,0 +1,268 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights reserved. */
+
+#include <linux/gcd.h>
+#include <drm/display/drm_dsc_helper.h>
+
+#include "dp_dsc.h"
+
+#define MSM_DP_DSC_TGT_BPP	8
+
+/*
+ * Below this, groups_total in drm_dsc_compute_rc_parameters() can drop to
+ * <= 71 with slice_height's new >= 8 floor, truncating the u16
+ * slice_bpg_offset, and slice_bits can underflow against num_extra_mux_bits.
+ */
+#define MSM_DP_DSC_MIN_SLICE_WIDTH	32
+
+u32 msm_dp_dsc_line_bytes(const struct drm_dsc_config *dsc, unsigned int lanes,
+			  bool is_mst)
+{
+	if (is_mst)
+		/* MST MTP slots align each slice to 4 bytes with 4 bytes of EOC. */
+		return (roundup(dsc->slice_chunk_size, 4) + 4) * dsc->slice_count;
+
+	/* Each slice ends with lane padding and one EOC symbol per lane. */
+	return (roundup(dsc->slice_chunk_size, lanes) + lanes) * dsc->slice_count;
+}
+
+u32 msm_dp_mode_bpp_x16(const struct msm_dp_display_mode *mode, unsigned int lanes,
+			bool is_mst)
+{
+	if (mode->dsc_enabled)
+		return DIV_ROUND_UP(msm_dp_dsc_line_bytes(&mode->dsc, lanes, is_mst) * 8 * 16,
+				    mode->drm_mode.hdisplay);
+
+	return (mode->bpp << 4) / (mode->out_fmt_is_yuv_420 ? 2 : 1);
+}
+
+bool msm_dp_dsc_fits_link(const struct msm_dp_display_mode *mode,
+			  unsigned int rate, unsigned int lanes, bool is_mst)
+{
+	u64 required, available;
+	u32 fec_num = is_mst ? MSM_DP_MST_FEC_PAYLOAD_NUM : MSM_DP_FEC_PAYLOAD_NUM;
+	u32 fec_den = is_mst ? MSM_DP_MST_FEC_PAYLOAD_DEN : MSM_DP_FEC_PAYLOAD_DEN;
+
+	if (!rate || !is_lane_count_valid(lanes) || mode->drm_mode.hdisplay <= 0)
+		return false;
+
+	required = (u64)mode->drm_mode.clock *
+		   msm_dp_dsc_line_bytes(&mode->dsc, lanes, is_mst) * 8 * fec_den;
+	available = (u64)rate * lanes * 8 * mode->drm_mode.hdisplay * fec_num;
+
+	return required <= available;
+}
+
+static bool msm_dp_dsc_bpc_supported(const u8 *dpcd, u8 bpc)
+{
+	u8 bpcs[3];
+	int i, count;
+
+	count = drm_dp_dsc_sink_supported_input_bpcs(dpcd, bpcs);
+	for (i = 0; i < count; i++)
+		if (bpcs[i] == bpc)
+			return true;
+
+	return false;
+}
+
+static bool msm_dp_dsc_source_supported(const struct msm_dp_dsc_caps *caps,
+					const struct msm_dp_panel *panel,
+					const struct msm_dp_display_mode *mode)
+{
+	const struct drm_display_mode *drm_mode = &mode->drm_mode;
+
+	if (!caps->num_encoders || panel->stream_id > DP_STREAM_1 ||
+	    mode->out_fmt_is_yuv_420)
+		return false;
+
+	/* DP wide-bus halves every horizontal timing value. */
+	return !((drm_mode->hdisplay | drm_mode->hsync_start |
+		  drm_mode->hsync_end | drm_mode->htotal) & 1);
+}
+
+static bool msm_dp_dsc_sink_supported(const struct msm_dp_panel *panel, u8 bpc)
+{
+	const u8 *dpcd = panel->dsc_dpcd;
+
+	return drm_dp_sink_supports_dsc(dpcd) &&
+	       drm_dp_sink_supports_fec(panel->fec_capability) &&
+	       drm_dp_dsc_sink_supports_format(dpcd, DP_DSC_RGB) &&
+	       (bpc == 8 || bpc == 10) &&
+	       msm_dp_dsc_bpc_supported(dpcd, bpc);
+}
+
+static int msm_dp_dsc_pick_slices(const u8 *dpcd,
+				  const struct msm_dp_dsc_caps *caps,
+				  struct msm_dp_display_mode *mode)
+{
+	static const u8 counts[] = { 1, 2, 4 };
+	const struct drm_display_mode *drm_mode = &mode->drm_mode;
+	u32 mask = drm_dp_dsc_sink_slice_count_mask(dpcd, false);
+	u32 max_width = drm_dp_dsc_sink_max_slice_width(dpcd);
+	unsigned int count, encoders, slice_width, slice_clock;
+	int throughput, i;
+
+	throughput = drm_dp_dsc_sink_max_slice_throughput(dpcd, drm_mode->clock, true);
+	if (!max_width || throughput <= 0 || !caps->max_input_width)
+		return -EINVAL;
+
+	for (i = 0; i < ARRAY_SIZE(counts); i++) {
+		count = counts[i];
+		if (!(mask & drm_dp_dsc_slice_count_to_mask(count)) ||
+		    drm_mode->hdisplay % count)
+			continue;
+
+		slice_width = drm_mode->hdisplay / count;
+		slice_clock = DIV_ROUND_UP(drm_mode->clock, count);
+		if (slice_width < MSM_DP_DSC_MIN_SLICE_WIDTH ||
+		    slice_width > max_width || slice_clock > throughput)
+			continue;
+
+		/*
+		 * Hardware can feed at most two soft slices per hard encoder.
+		 * A wide mode can also need more encoders to stay within the
+		 * per-encoder input-width limit.
+		 */
+		encoders = max_t(unsigned int, DIV_ROUND_UP(count, 2),
+				 DIV_ROUND_UP(drm_mode->hdisplay,
+					      caps->max_input_width));
+		if (encoders > min_t(unsigned int, caps->num_encoders, 2) ||
+		    count % encoders || drm_mode->hdisplay % encoders)
+			continue;
+
+		mode->dsc.slice_count = count;
+		mode->dsc.slice_width = slice_width;
+		mode->dsc_num_encoders = encoders;
+		return 0;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static u16 msm_dp_dsc_slice_height(u16 height)
+{
+	u16 slice_height;
+
+	if (!height)
+		return 0;
+
+	/* Prefer the DSC 1.2 recommendation, then an even divisor of the frame. */
+	if (!(height % 108))
+		return 108;
+
+	/*
+	 * drm_dsc_setup_rc_params() loads first_line_bpg_offset = 12 from
+	 * the 8bpp RC table below; VESA DSC requires slice_height >= 8 for
+	 * that offset to stay in spec.
+	 */
+	for (slice_height = min_t(u16, height, 16) & ~1; slice_height >= 8;
+	     slice_height -= 2)
+		if (!(height % slice_height))
+			return slice_height;
+
+	return 0;
+}
+
+static void msm_dp_dsc_dto(struct msm_dp_display_mode *mode)
+{
+	u32 bpp = mode->dsc.bits_per_pixel >> 4;
+	u32 divisor = gcd(bpp, 24);
+	u32 source_clocks = mode->drm_mode.hdisplay / 2;
+	u32 produced_acks, missing_acks, tail_clocks, residual_clocks;
+
+	mode->dsc_bytes_per_line = mode->dsc.slice_chunk_size * mode->dsc.slice_count;
+	mode->dsc_pclk_per_line = DIV_ROUND_UP(mode->dsc_bytes_per_line, 6);
+	mode->dsc_dto_n = bpp / divisor;
+	mode->dsc_dto_d = 24 / divisor;
+
+	/*
+	 * Restart the DTO at a complete group boundary. Credit the residual
+	 * source clocks only after simulating the remaining acknowledgements.
+	 */
+	produced_acks = (source_clocks / mode->dsc_dto_d) * mode->dsc_dto_n;
+	if (produced_acks >= mode->dsc_pclk_per_line)
+		return;
+
+	missing_acks = mode->dsc_pclk_per_line - produced_acks;
+	tail_clocks = ((missing_acks - 1) * mode->dsc_dto_d / mode->dsc_dto_n) + 1;
+	residual_clocks = source_clocks % mode->dsc_dto_d;
+	if (tail_clocks > residual_clocks)
+		mode->dsc_extra_pclk = tail_clocks - residual_clocks;
+}
+
+int msm_dp_dsc_prepare_bpp(const struct msm_dp_panel *panel,
+			   const struct msm_dp_dsc_caps *caps,
+			   struct msm_dp_display_mode *mode, unsigned int max_bpp,
+			   bool is_mst)
+{
+	struct drm_dsc_config *dsc = &mode->dsc;
+	const u8 *dpcd = panel->dsc_dpcd;
+	u8 bpc = mode->bpp / 3;
+	u8 rev = dpcd[DP_DSC_REV - DP_DSC_SUPPORT];
+	int ret;
+
+	mode->dsc_enabled = false;
+	mode->dsc_extra_pclk = 0;
+	memset(dsc, 0, sizeof(*dsc));
+
+	if (!msm_dp_dsc_source_supported(caps, panel, mode))
+		return -EOPNOTSUPP;
+	if (!msm_dp_dsc_sink_supported(panel, bpc))
+		return -EOPNOTSUPP;
+
+	dsc->dsc_version_major = (rev & DP_DSC_MAJOR_MASK) >> DP_DSC_MAJOR_SHIFT;
+	dsc->dsc_version_minor = min3((u8)((rev & DP_DSC_MINOR_MASK) >> DP_DSC_MINOR_SHIFT),
+				      (u8)2, caps->max_dsc_minor);
+	if (dsc->dsc_version_major != 1 || !dsc->dsc_version_minor)
+		return -EOPNOTSUPP;
+
+	dsc->bits_per_component = bpc;
+	dsc->pic_width = mode->drm_mode.hdisplay;
+	dsc->pic_height = mode->drm_mode.vdisplay;
+	dsc->slice_height = msm_dp_dsc_slice_height(dsc->pic_height);
+	dsc->line_buf_depth = min_t(u8, drm_dp_dsc_sink_line_buf_depth(dpcd), bpc + 1);
+	if (!dsc->slice_height || !dsc->line_buf_depth)
+		return -EINVAL;
+
+	ret = msm_dp_dsc_pick_slices(dpcd, caps, mode);
+	if (ret)
+		return ret;
+
+	dsc->block_pred_enable = dpcd[DP_DSC_BLK_PREDICTION_SUPPORT - DP_DSC_SUPPORT] &
+		DP_DSC_BLK_PREDICTION_IS_SUPPORTED;
+	dsc->convert_rgb = true;
+	dsc->rc_model_size = DSC_RC_MODEL_SIZE_CONST;
+
+	if (max_bpp < MSM_DP_DSC_TGT_BPP)
+		return -ENOSPC;
+
+	dsc->bits_per_pixel = MSM_DP_DSC_TGT_BPP << 4;
+	drm_dsc_set_const_params(dsc);
+	drm_dsc_set_rc_buf_thresh(dsc);
+	ret = drm_dsc_setup_rc_params(dsc, dsc->dsc_version_minor >= 2 ?
+				    DRM_DSC_1_2_444 : DRM_DSC_1_1_PRE_SCR);
+	if (ret)
+		return ret;
+
+	dsc->initial_scale_value = drm_dsc_initial_scale_value(dsc);
+	ret = drm_dsc_compute_rc_parameters(dsc);
+	if (ret)
+		return ret;
+
+	if (!msm_dp_dsc_fits_link(mode, panel->link_info.rate, panel->link_info.num_lanes,
+				  is_mst))
+		return -ENOSPC;
+
+	msm_dp_dsc_dto(mode);
+	mode->dsc_enabled = true;
+
+	return 0;
+}
+
+int msm_dp_dsc_prepare(const struct msm_dp_panel *panel,
+		       const struct msm_dp_dsc_caps *caps,
+		       struct msm_dp_display_mode *mode, bool is_mst)
+{
+	return msm_dp_dsc_prepare_bpp(panel, caps, mode, 15, is_mst);
+}
diff --git a/drivers/gpu/drm/msm/dp/dp_dsc.h b/drivers/gpu/drm/msm/dp/dp_dsc.h
new file mode 100644
index 000000000000..6d7b3f64126c
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_dsc.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _DP_DSC_H_
+#define _DP_DSC_H_
+
+#include "dp_panel.h"
+
+/* The TU calculation reserves 2.4% of link symbols for FEC. */
+#define MSM_DP_FEC_PAYLOAD_NUM 976
+#define MSM_DP_FEC_PAYLOAD_DEN 1000
+
+/* DP 1.4a FEC payload fraction for MST payload and rate-governor budgets. */
+#define MSM_DP_MST_FEC_PAYLOAD_NUM 97582
+#define MSM_DP_MST_FEC_PAYLOAD_DEN 100000
+
+struct msm_dp_dsc_caps {
+	u8 num_encoders;
+	u16 max_input_width;
+	u8 max_dsc_minor;
+};
+
+u32 msm_dp_dsc_line_bytes(const struct drm_dsc_config *dsc, unsigned int lanes,
+			  bool is_mst);
+u32 msm_dp_mode_bpp_x16(const struct msm_dp_display_mode *mode, unsigned int lanes,
+			bool is_mst);
+bool msm_dp_dsc_fits_link(const struct msm_dp_display_mode *mode,
+			  unsigned int rate, unsigned int lanes, bool is_mst);
+int msm_dp_dsc_prepare(const struct msm_dp_panel *panel,
+		       const struct msm_dp_dsc_caps *caps,
+		       struct msm_dp_display_mode *mode, bool is_mst);
+int msm_dp_dsc_prepare_bpp(const struct msm_dp_panel *panel,
+			   const struct msm_dp_dsc_caps *caps,
+			   struct msm_dp_display_mode *mode, unsigned int max_bpp,
+			   bool is_mst);
+
+#endif /* _DP_DSC_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index dde2b0a2fe72..bb6730ea2583 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -189,6 +189,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	panel = container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
 	dpcd = msm_dp_panel->dpcd;
+	memset(&msm_dp_panel->link_info, 0, sizeof(msm_dp_panel->link_info));
 	rc = drm_dp_read_dpcd_caps(panel->aux, dpcd);
 	if (rc)
 		return rc;
@@ -378,6 +379,8 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return -EINVAL;
 	}
 
+	msm_dp_panel->link_info = panel->link->link_caps;
+
 	if (drm_dp_is_branch(msm_dp_panel->dpcd)) {
 		count = drm_dp_read_sink_count(panel->aux);
 		if (!count) {
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 38b08a157565..f26e989ced3a 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -7,6 +7,7 @@
 #define _DP_PANEL_H_
 
 #include <drm/drm_modes.h>
+#include <drm/display/drm_dsc.h>
 #include <drm/msm_drm.h>
 
 #include "dp_aux.h"
@@ -20,6 +21,15 @@ struct msm_dp_display_mode {
 	u32 h_active_low;
 	u32 v_active_low;
 	bool out_fmt_is_yuv_420;
+	bool dsc_enabled;
+	struct drm_dsc_config dsc;
+	/* DP transport uses six compressed bytes per wide-bus pixel clock. */
+	u32 dsc_bytes_per_line;
+	u32 dsc_pclk_per_line;
+	u32 dsc_extra_pclk;
+	u8 dsc_dto_n;
+	u8 dsc_dto_d;
+	u8 dsc_num_encoders;
 };
 
 struct msm_dp_panel_psr {
@@ -50,6 +60,7 @@ struct msm_dp_panel {
 	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
 
 	struct drm_connector *connector;
+	struct msm_dp_link_info link_info;
 	struct msm_dp_display_mode msm_dp_mode;
 	struct msm_dp_panel_psr psr_cap;
 	bool video_test;

-- 
2.34.1

