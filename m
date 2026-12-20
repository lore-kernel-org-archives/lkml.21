Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773938;
	b=nmmGXX4R6k7zfIX9lEqGZYk8eRzfspytCpBd4iXuxHCDiwB5vcrh88/A/pdc/E9fK6XV
	 M68AwRla0P59MOEjeZta3MXFT+XQhgqwlf+AAkY0L1cDL+twHKp/qCzP54dtHH6v+bGql
	 L1sqECX64WGx5ZmtiMKSnaBH7ATvKven/sYEXlpkG3JF8cEsa6F6kKDNgP5IbhWDnzpkY
	 rZszMAvTtbHnFkXtaK2y/ZeysDEgGMxPX/dRUhcbcmsbhNISDWaxp12ZgSqf+ftb49Qqn
	 9F2cigE8sM5z6eFrF6NV29JpTM5HAWt6bFqIBTh5VOWtulNwI/Y9cpCO8fIc4LPCvmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=;
	b=F6g1r4pxO11XtstNMkF97mP+IVI83bHMIYJogLlV+/Y9QsrGUewoAHLHOHfINgkxR2Rj
	 4i5t8efCDmKbQE5q9abo02S5nWPv/5e4QYnwGntqybMRATg/nQTssqVSZ8htBAlLZeKl+
	 Ba+ogWw/Ys3ebHue6rgsdq2At5MGpI3dm7UM7G9q2n8S7Ed3/jkE0BaYoP3TwYwZT4hs2
	 B104xXpXgjgmSlGOaOYJV6ZJWTtqcMqjAQpfYGOSae3jZ1AYTkdhftT/bWDXMFyxojz8a
	 Gow3F17zBHm3a88dKiXjQkyg9OgDu/036SoZdjJi/0Nis5hN1mDAllLV8bLo0dLnxhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pDda4F1r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNqc6oVz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EB9606A338
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41EB9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pDda4F1r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNqc6oVz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9plZ42785494
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=; b=pDda4F1roXsTol/i
	SagbluHjdjFpcdAIHzXD1hceOM3Wn+fkH6LRq+IrVg7UnOWvgbHNeKJI9ezXYVKS
	QIbscshEHF1MRdhNfOKrvzelIVyCss/eOaC2Ip+uBFAu1TO/6DHJfAvJntADlFTY
	ClDsfjmyXyCP4Fq+Yn+zhNSyEpdlgs/q1y6CBT9Kwsd4jk1JkShqT4c1hjN8QSwR
	6BD3wgITzJhzBMCRDkFTqM8MAzkej1Cqx/MnNJdL4Ftvgqk5KXwurE9SHNG1DQW3
	gnkEls1SYeAoRTM6DX+w96LIto8d6xblIvt8ScBQVdoLcSYmIY4MnpW2+lZ2lkI1
	hAJihQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8k2ea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:56 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so2390722a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773936; x=1798378736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=;
        b=VNqc6oVzsT3vyQC0v62azPY3P/fuxiuxe5/Kr6HkPPKeBPnAUVKIrkNpQRd8mXGMqh
         f6FtI+0gbDhjoViUG55DqgH9d3WQYP00U02CVqMNrymPoChQK2zAfnADCUrF2ZEwpNxe
         gnEIP88h1EqW9ZhnzwnLJeSF+8syHBY1K7fdvm5IDYONlJ2LvS1PPXP8ywFuG1IrV6po
         yamWJcVwi4dhP7fl0IBa5DQXL9w467z1CsAMXcS75XI2Ycxh40/O3e46nwhPYSlSh7B9
         dJNeUpRfusqYPEU9V0KnwvcUw277rmywNRwDsFj6ZFcbuLZ0mldhOARzUf3gdW3RcAz4
         33fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773936; x=1798378736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=;
        b=OX2y4bmfSG2Fb8vv3qReX01xwx+uz/prT7XGltaNogGY+mxkwNgUK10IkOHlaaynpK
         1QcFkAy1KzvYZNimOdGCItZcQz3z8MeN5AJugroxYhdmOqTYN88Py8PeWVN+JSg/Aij9
         JHqqgNQwj4O43JCcXwKZ5hFSWvbkV4hzGPDMdEVUCXYAAZUxcq8dt4qR8DZ2zhgkT7vO
         mjgzBDpmvI9qKxgRDhoFlcDXalqb0qAJXBmtZmm9HKuePK6X+9yor24C6R55FRG95BW4
         p6ZP2FmIxHm0HwWlWqeoJRrSvHcokPD6NX6miPvoLXii0OU5BNzJ7jjDjVGxqQ61903L
         ZJWA==
X-Forwarded-Encrypted: i=1; AL+hErETrKtd01pxvQb9HCyhqQB4Xt9COojwuCydAjY5UeztgmpisrmDg/gRUx1quKGoG0HRtx5+C9NVoBDcBEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiq6Jz1DafOmYzXIicsorB70bTPznMI+UedotFt0LPZv3J6VwZ
	Koxoidf10Sxt51+FZbIO4VcYUFvx4dBqrM17IKrpv1e6NfRfSMHcPdo3ednSL+8pbUHTkfpnJcB
	D7mkTfG0/2yhgghkLwlmB5L0H0MJaGkb4GKpBfcGlbHnGB64XCXMX7RDSPDayhwv/QPg=
X-Gm-Gg: AZFdTZdhf+4PAF2AnZqKOUBahPxL2XKz7X09zd/R8bpLelAKttMndOBp2qWUAHDy5Wn
	vwRzCq+alFXh9CEfrxo4Wja05S7k1I+NYNYLdKQD01c/KmC5ZL73MEWWRqaFGBqGhbe0JwjYkwS
	reCGfr9wKsAC5/P6x8VKE/TXgSiLF+05eLKl9OsyT+W0F3yCPdQhH6rKWljkxB3ma1JrE1sGZR9
	uRNGI5mzuKOBsN0vjsxwvEV4XGmVMIEhIFs0PehKie1fagGmKVoXTQKo7saIYFT6iYFb2MkZ939
	HMtnrHqJdIT5lJa0hChRQdLsrm07flOLPgwlZ06WGhpa8NUpJpGZDUwJFUMa+PlQeba4p0jXS2v
	Dt1BEmUMVtvn9MPPxu+ZGMkZVTiHBGb7Vzi9OvRLvYrQVctCxSKzSjZxfFWES4i8jK5yWGYJ+Hl
	cfFw9MYmSUe2s1KTSKC01a
X-Received: by 2002:a17:90a:dfc8:b0:3b9:c51c:6c76 with SMTP id 98e67ed59e1d1-3b9c51c6e8amr2460081a91.40.1797773935709;
        Sun, 20 Dec 2026 05:38:55 -0800 (PST)
X-Received: by 2002:a17:90a:dfc8:b0:3b9:c51c:6c76 with SMTP id 98e67ed59e1d1-3b9c51c6e8amr2460062a91.40.1797773935223;
        Sun, 20 Dec 2026 05:38:55 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:54 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:17 +0530
Subject: [PATCH v2 06/15] drm/msm/dp: use DSC transport bytes in the TU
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-6-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=2746;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=pkhHVgk8WGWJs+lpPP1VS/NbaAllfFL7pMklT+acBsE=;
 b=6EkAVNSYSpsVN+VxVoi7k6mxK5RfIAa3jQuTiumJQXM05OQRTk5w3SJSv6EQMn3qp909yTW0N
 1mFkrFF6E3SDwS6/5FrCgbAYBTFa2IEi9XizHq4tk3HQUPt8gYSTEwp
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-ORIG-GUID: Cpew6ucAGefPhyqbJlZXwpeOdcMX_qyi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX6Hhj8J2W1Mss
 k7dIHo8yP16B2BQDHwbfk/QOEMjhIA4fo7MuRAtuZ/ZWK3VUJ4z0MVJu4u1H1QJYhSO5J/DKvQ2
 OrzWyBVU/ErHoaa+Gd/KgJLibjETbgI=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b27da70 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=oMKn0NEuG-ROcJ3CQuAA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: Cpew6ucAGefPhyqbJlZXwpeOdcMX_qyi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7siaOhRxtl70
 n7gdjUVgOYHd7dl9J36samgtWzPG60BDGDdT17oYzBdREUBbhqW5ODnyzXqnGvP9FrTPqyqYwjj
 xr0kCyc7IVDugeBVqRaKfEHb11VqmD6PPSDahx/tgjWMd0SeYIPGnXaezUxo+RLmvMyCjhdjWio
 QxZyLsD32OWJgY/eU2/jCT3KWafyrxbSObHUIAC5M23Bx2XYcZeyPTnHQbZGJ+hk4LvaX5E/iEg
 0Y6FUa/rGFaSG4jIbs/QP0lvskQCIawxG+LXcRIMgyIOGYp/Z6fFGSXgbT134wQGFdMm2y1xDbG
 9FSrQBa1gRLgAoLYLOgfGo6GXqXPjnP2dwFckXOR9D035MX7X00BRBSfh0Zl2/1SBebfemkX7vb
 9CWYfPkSvIciUe0ZzC+odvtW8TbswJg8w4m32Jmnp75LchfW5gCHqNiu6LE7HM9cKL81a4CyJW/
 N0kWhr+jluf1D74gLVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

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
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 8a6c600b1242..de0aabdda68b 100644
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
@@ -1506,6 +1520,13 @@ static void msm_dp_ctrl_calc_tu_parameters(struct msm_dp_ctrl_private *ctrl,
 	in.fec_en = 0;
 	in.num_of_dsc_slices = 0;
 	in.compress_ratio = 100;
+	in.dsc_transport_bytes = 0;
+	if (panel->msm_dp_mode.dsc_enabled) {
+		in.dsc_en = 1;
+		in.fec_en = 1;
+		in.dsc_transport_bytes =
+			msm_dp_dsc_line_bytes(&panel->msm_dp_mode.dsc, in.nlanes);
+	}
 
 	_dp_ctrl_calc_tu(ctrl, &in, tu_table);
 }

-- 
2.34.1

