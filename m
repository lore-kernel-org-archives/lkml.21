Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342161;
	b=pKV+qKrzujd0sqC9RZCKwD+LyWXOPcqibPs3txdBMpfOFcQ+2/IalIhlOZuXDA4GNGyw
	 +z4/zya7kH97ZPuptblBxaA+CTGINtuDuyfMkYxdMFVs6xeT5+oyyuF6ozdlcI3nW9WBa
	 3/i3EZOg5Bt9LIbPlEkIcKAkJJdA5dzAMSuWXSuwoiX1g8kKRoQw3zaSEmFuBRndyvYG+
	 3MFXhVZvaI4KB8CL4DbgkKMy25gDoQ4MT3JK9QMNgvgDgoNc69GiGYrT9cB1QqPsJm/cg
	 OaE0l0RZOhRyZAWCI9KI+GKywOEVdbp12LsWcblY7YtFmFlaMY5kJVuErUG0hXp2bzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
	b=QuPrEZOFOXApJo41It3ay84bNtV7KHxxnHwfU0m3L8Dv0UjbIKSx2Av/KwAvMPF+ot2j
	 Lr+4yqc9wruzMIwMQOu0O/w/eGbx04quEWpmVeYhBGJ1X3F/OKfkQaWOmxb5hd9k1bLJT
	 k+Zb5DMvufro0LNeSvsnP09WysN1HGNKBEUWSSAlT7sQvEY5RPOnUvL11UqAi88KRS5M8
	 gQv+Y7VfpwFZ3Nrwq3KZoRQAEI8Q/hSCChBalKB9oSOJGu+Oq5xdt1IAuKd3r6XUubKeZ
	 UGmnBmEw1Bc5f949IyYS3lctSFlKdO5lCLEqSwrlnBS+Ob2PzBAL9S47Yqr36Sm6dnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkIx+IpX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDABySKp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C32660A2602
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C32660A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkIx+IpX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDABySKp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6F7u3161619
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 23:56:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=; b=RkIx+IpX7/zY2IWn
	vdXN+F4fEjAw9qmkxguYbDpbZuV0eQ8XVW/eSk5tMaVhl7eTTrY0EftInqo+xHY2
	g4Pi5kes7AXRndhrHASTgZjahgau+PxQuUnkKbJ1MZeUXEJuIl8awo1ZrEKTJAs2
	wYtQmhELWxu7F+FIPYecR7IsgURBRmRtTyBhJoKP/Wbnr0M7vj1weCr9UpwKeQf4
	uH7BurdlFytdpbPgouHtgfifj10deYs2icGVGYBLqp8xAyorhuSOrJ3G/0pirTNv
	JwmRUx0Ox4sdh9wXjX7SpHuwV/BIaq1D92fjyIXUGK1+yM/+ioxqc7sxh4pm0IBq
	ld+W4Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21gpe5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:56:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3847a8f4e77so66764eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796342159; x=1796946959; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=FDABySKphN/fO34OuMu5CcUzxXXPS6u2+JQ3KN45Q1z4fxIMLBIEQFg7dNPc7N+Gvv
         6rHXr/crcy0yF4vF+zaBS/YthkrLwdSWZ5mo3lHMblJ5O46SUSt/FC6M2PKQqrF4d1Yg
         YTvN9/1u3AVdHjIWzjQKNX2ZE8ashjyXska5fbhnB/8ZRsmi+2AqwWi118M0zVBMDPlx
         E1DbIj68PQo/iyACcjkBWPhsrgv8JcUAt5wZeAFU4upW5ZCMnuYsFwsKo15BVlIA51tL
         m8u/2YEk9xqtHILmd4BQpuPfMd/AwxDHVTV0XbWieNjnqKhLipaqX9nejDoP0dx2ylhS
         ZilA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342159; x=1796946959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=vihzVHJMeZyA6j9Dj5CDVjkGev+PX90NzG3KRdtgjFU0wgXboszhVgLUEw+AQiGMZI
         JLIoOAbm4FkTCt4DzqcUlbEzNtVmN1mwJzKRbHJ58NaDTKdQrTelAVR8NHTdo+hLTEK4
         7/8rLn3B/PApgjAT/rzIL1H3Ao/o4s9AIy2ZtRUP1J4cx3i1SH1nfEYeC/yvJ0qts9g4
         ckIDBwe3Xg/Aak12BOjwZVCEh6XDcUSh95RPgmXyB3JT29wPGDQ1By1eC7He/jrFuTE1
         tztfQ3k6u0S5+gDVj6Ngrr21kY7i4NlxfTraeAvpY15Atf5Q9TrDV0xcUjY/JOUi+Nm7
         Zm4Q==
X-Forwarded-Encrypted: i=1; AL+hErHnu/AI+RnZA7miIqze8B+eofGpSFIME5a/lpKYX71LMyz+1+h1BA+1gI4dTq8QD42ksIQB21Md5igPLhY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KgsHE1P4Po5cdiSP7/fPkCu1kG0QFL+kuU5njkAHnvmrXO2mP
	DdqzNxp13VFs4kM1D+2amCRqBSc86rbV6ixon1qD0BgRYKbI5l7nK/6w4pIREeHF5zMz0GVL6f4
	V5CY+2olp1M0t6/3oSA3YA1AvZ/TDsAQSOdIPScV3LrX2J2TQ0w316wthvPDM5AJzx+Y=
X-Gm-Gg: AZFdTZfA1bbIFxeTSspsa9mob8suDZm8tI2rkvX/e5WuTpst1aYslzWws9AAriJqfN5
	cgRUPnlwahTZhygeLJQhxUHbpmMSXm69ZDeaoNAs4qGqTNTJz8m8AQvfNXjksbHmI4RvEBzyMFC
	9daOy5jg4mnbMsQZSi0wxyjGyA8GM4UL4DsIoVP1xa76G5RpZz8bHDIppgRPD5ac82cw1rDSCCl
	uklRTVToa+CVdMWw8s7tMNKzCsBWezEfbm9hwLJCACxF4lSQQn0m1G6eVDHVlg6EnqTcE7QCMqa
	dvJbjufyd2hwvQMGw1vcUcY4zR9ede3Hi6M+aPcIGdNv/CVxTncjw7n/RU/vLorr0T+kNbUe5Td
	rysl/qK+0xpyDyaHHSMQ33LYKcuaAX8W86GbjO1hkYLRY3yeeQicWZwELfHFnWgxEBAikHYGU2a
	hni0JSbN94cCHcmPoqFaTO1eTcLCpTrcJJ
X-Received: by 2002:a05:693c:65c4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-3875209c343mr534762eec.2.1796342159295;
        Thu, 03 Dec 2026 15:55:59 -0800 (PST)
X-Received: by 2002:a05:693c:65c4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-3875209c343mr534728eec.2.1796342158756;
        Thu, 03 Dec 2026 15:55:58 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm1141237eec.4.2026.12.03.15.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:55:58 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:55:49 -0800
Subject: [PATCH v13 6/6] media: vivid: add VIVID_CID_S8_4D_ARRAY control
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
Message-Id: <20261203-enc_roi_enable-v13-6-d10229418161@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342148; l=1950;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=phTucLpL9q/Ln4EuspmbLUgrEFTjSDEVwhc3zvWhwqo=;
 b=pPTqaOCpxKtjtWhDNRh3OYG3cMM63BMDIpgYFMNyar1Z5Bd/NaOa020W18WZRxqhr3/yafAvL
 YnIkUczBv5/Awa+0/tJuhtGqoKJBOC0G+WdwSCbrLwlULQFLYjA9rwq
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-GUID: q0oYWMt_KKufZNFR1XB_2JvmIVelCOUI
X-Proofpoint-ORIG-GUID: q0oYWMt_KKufZNFR1XB_2JvmIVelCOUI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfXxOMRHJA9HcS3
 xKyGj8nFD75PzJso4n1wLWwcv9KP0fJtebLft8RcGMqLClesd9FfWbjXtU4RWDUJtA2ZuikBApX
 csgwrWoq38cszWLcGz52QciIgSOOT164NPp/XVxT5+u3en7G2pxWZ9IieQLS7sVqCzNpzbJnzqO
 OHX6dAzVL/sH3BW6ytrMb9RZCgW9dnfgRYI32Nvl+BBMoaKnK6h3eQ7B7eTW5t06FHoFBJ5ibUz
 jVXIQVQgTzjCyedwAyB6xHbLdIrvgc/qG3t44Yj9JP7kWA0VKtktrEuMDje92ZyNlKYlmAMTIPG
 iTdmKuHcSy82/qCEygK2z4aE8X4uzjrMlkXGo0Fs2OTqvzbzSj6ArJis9EO2D19CmBDLO+qW3ys
 I49MOZffLAPgtSoY0Op5l0RZMqVJBPr8ug0ENV3zmvLdR2f72ue3J8AN5CHTq0pbOakQXyuRNmv
 ZR+uZ05xshiBBEOREPw==
X-Authority-Analysis: v=2.4 cv=ZbGIpcVA c=1 sm=1 tr=0 ts=6b120190 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=sfkT7zIqho72fKKtG6sA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfXwXHomcgvKhw8
 uZUUMwspKDwGoE5uSxODxWM3NfSH06co9w8KI/5oRdyD1CAi3sF9fDORE8u21d6nTNRR28ZsqsA
 t/XRPkdkXFgguyMvfzA5j94W5m2dWlE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030095

Add VIVID_CID_S8_4D_ARRAY to the vivid driver to test
four-dimensional arrays of type V4L2_CTRL_TYPE_S8.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/test-drivers/vivid/vivid-ctrls.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-ctrls.c b/drivers/media/test-drivers/vivid/vivid-ctrls.c
index a8a134b36720eb56683fa6b3175032a090db1a2d..60ceb4e1804c24cff93afac9a59ec180e539093e 100644
--- a/drivers/media/test-drivers/vivid/vivid-ctrls.c
+++ b/drivers/media/test-drivers/vivid/vivid-ctrls.c
@@ -38,6 +38,7 @@
 #define VIVID_CID_S32_ARRAY		(VIVID_CID_CUSTOM_BASE + 15)
 #define VIVID_CID_S64_ARRAY		(VIVID_CID_CUSTOM_BASE + 16)
 #define VIVID_CID_RECT			(VIVID_CID_CUSTOM_BASE + 17)
+#define VIVID_CID_S8_4D_ARRAY		(VIVID_CID_CUSTOM_BASE + 18)
 
 #define VIVID_CID_VIVID_BASE		(0x00f00000 | 0xf000)
 #define VIVID_CID_VIVID_CLASS		(0x00f00000 | 1)
@@ -272,6 +273,18 @@ static const struct v4l2_ctrl_config vivid_ctrl_s64_array = {
 	.dims = { 5 },
 };
 
+static const struct v4l2_ctrl_config vivid_ctrl_s8_4d_array = {
+	.ops = &vivid_user_gen_ctrl_ops,
+	.id = VIVID_CID_S8_4D_ARRAY,
+	.name = "S8 2x3x4x5 Array",
+	.type = V4L2_CTRL_TYPE_S8,
+	.def = 0,
+	.min = -128,
+	.max = 127,
+	.step = 1,
+	.dims = { 2, 3, 4, 5 },
+};
+
 static const char * const vivid_ctrl_menu_strings[] = {
 	"Menu Item 0 (Skipped)",
 	"Menu Item 1",
@@ -1740,6 +1753,7 @@ int vivid_create_controls(struct vivid_dev *dev, bool show_ccs_cap,
 	dev->pixel_array = v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_u8_pixel_array, NULL);
 	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s32_array, NULL);
 	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s64_array, NULL);
+	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s8_4d_array, NULL);
 
 	if (dev->has_vid_cap) {
 		/* Image Processing Controls */

-- 
2.34.1

