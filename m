Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512352;
	b=2mptJTo/CaH2PkSf2uUbKp6Jc+NF6ZSp8L1Xq/wICTXtoClzprJkxbJLC9o3OAy74zeP
	 0wLfKsxNJh9ASPZOcIIlsQu3O72MoCCWiHgSEFSbKzoxUtdhfx1zzzB8AnRDYI0uV63OT
	 kSjnYt89ZQHjcbG7q3Hmnj4pMGg2yhIdpxjz0YYHy84Xnz2D3FcTzx211zvrIJgu56deE
	 rnAgXrHIXWll2BWcXHca5U+8H+5i1ioFUSqiqaAnuEOr6WPz/15bbPeyCp7SEvoHD1M/L
	 NyXW5Lo3sQtEujO/0wlY9XirtWDlT0h7aKZIMXL0eaqCWCbK0zHhrWdSSCPavYClQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uypNqxNF+ns1wW+o/do22A3BIiywp72M1WvtWZLnaP8=;
	b=d6m4DvjlWY00SKsGj6T1E2nLlWFoRNO0uvy605jXsRtToF/CGlSUXBSx1A/ezoo40ECg
	 yeoLBuCTmF+m13r279lDU5lp1rOiDSQLU7ql6qHd0JWiYIk+JqyJhcKpqjWImhSJX5Cut
	 +SW/FLmYxQIaqrAPxVRmwZCYOvHsJZRAhZAMVEoCV9Dxz9YpwQ/DmjBKz5wDloMAU8egF
	 O7MinQWnIQNf2cX3PZ6mREQEbe9jfBLSxaLjMYm4pZ5VgT2FqhQ8Lt9Czp5WQUIl1qyz4
	 xGVMpsuKBN3wcbV8tetZeC9jB+V7uWV03IUZQ8VqhpjgY0GJqt8DiQ7JdM3XwwJc6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Lv/4aQJJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hB0SHRq8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B396606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B396606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lv/4aQJJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hB0SHRq8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K68kK919159
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 23:12:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uypNqxNF+ns1wW+o/do22A3BIiywp72M1WvtWZLnaP8=; b=Lv/4aQJJHUHSj/r3
	nzLap2M/0rxZ6+c2OkuO8FTqavTIX53mCGfeUMjf6whaMSV16+f3dIc0NsxQ+AUY
	UioKZuP7Eq5kZQ2kQZsuDRETH47CpP0uGf+lMIBmjJWyYZTl6Yp20vprGpQwMn0z
	QyHmyekSFGT7iVwtK/dHTcKqz6uaxZrn2NDkSxSfeh2MmzjP0hS99jgvNu08XiGw
	In1nJtBNNrMHWsMYoQrDa7ZIqUJ7yuB2Db6KYtvwyWuukWJH++8z8WPSIOPQzJtZ
	/i0roXU2ShoEMay9G00Q3mCip+VXX2/U1iMLjiPQU4TT4HlFdLQh/dQTBmvrskDx
	UauJDw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshj923-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:12:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so367471185a.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512350; x=1797117150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uypNqxNF+ns1wW+o/do22A3BIiywp72M1WvtWZLnaP8=;
        b=hB0SHRq8cFB19lfpMOXWXxUywNauEbvzvIv97sZktH1PZuR+Bno4pzLfu2TUDCJdTB
         nJAXVSlWjffrQ4TaPQPCrk1il4yhmD6turSgYJmMgEZTmHPANWRssP6C3WHqRWoJwYqL
         rYoxZeoQTHC9UNFMAjxJpQoPktz84+qSEchvP/Teqnjq3Ch9W3D4nbKttcfAMzVsLG9r
         RjJL081mQXAjluCmH8MRXInYet3+XU0OyyXl6cqhWVzaqfgV/hhlRdDkemmMmIdS37xa
         +rG0OKnNDrHsEz+4qggKCKWjuPDxuDBP/CiuGhJKugYqyk4dItA2A6mSAbz5v/QgDpn9
         zYUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512350; x=1797117150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uypNqxNF+ns1wW+o/do22A3BIiywp72M1WvtWZLnaP8=;
        b=f/0PznJkpcWPUnoD0Saels7Wo5CAOcxC6unoskJW6e4+LWT9qMP9AaQ3m6dXsqDEGs
         BMbqxMLgxpX78HNk2/dOFgoXS75lDTI13jfUOBePY4ws7TxNgaxVusDZgPjgMsEdFNvr
         iTPCAeY/NxY1RNDTduylao1daBGuVAU2+sxyJWvGczn1UMKFj9gySSTeQJ1+AWbchL+x
         1dSHZc5ST+6BXRVz7SayG7o2afo13NJ7IVR8lrF4zS9ToXQeROY/U+o30S/5wX40oRtu
         tgOknG7fElYW4dg/A1xOZxrfaRP8/I4O3U+eFTiSoVWr9zroQ6ixpSG2RP4TN6NHxDIo
         aBtA==
X-Forwarded-Encrypted: i=1; AL+hErFocuTOuEZKcRipZBQt8ZyQAc6L2tF+VlaVESyKYihyNpJUC951YawyMtPrRyNpkBWOLaey0h63yQiD0gg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hgvje3pX/qrP8vRqWodJBmNYEU5x612jchO6d+gQyk3kvTrz1
	GZlEZaxfwK0bzhR0sZ9fXRaknrOblI8E53pTYeyLPAL8xAEJHX8jGrEzRy7lU3SMom7Xd60lC69
	WgfKbu1fEZ6wRnC7wyngK0cwn/R+DdMt9EFPvjsUOrG7Lvn1kxZw80t94eY+krXgVyjA=
X-Gm-Gg: AZFdTZcIkvMeDPNSHYOoaggdpTHfVaMvICpl4ehKX3oLOysQrRap/pdBZaneJ3sCF7g
	PYrnG5YojNeTTWvxVR7bDX4+PSIemCOlTfM0ov6JoxSQEeD93vnv7dMxvUrC6qBjeQGadd9Cxa7
	CTnkHRMgiL8HtN/7OGvC32SHvcao7WaAMl5Kk0R/awCjvnXlpHmeNE7Cf7KD4nOxFkJh2D5zuUd
	yvrG+fJ5vlKQrWSlQk0gqjuGSFCpjFrfvT6z/NPZjcwZuyud7E4NIDxgGpu3SH0Vim2iOLFx6nF
	vBs8WWIaH9SI+nz+HkcuByQ0Trd21hqN3lE9WEb2VZgfsHe4QVnkpvnCORZHVzUGDdzTZWbCVK3
	H1PJOgzZbJjxLQibgJbhYrBPoFFH0bHZ+ApfYBxmggqQv+ANbr0gOozIG+bVbvGOdNm76B+D33O
	b3jvrlznJnIFxqsD+Lfu5CXKDSC4fWvQYDrTuYcGxUP/sWSm8oJR0N4pqQ9E438A==
X-Received: by 2002:a05:620a:1a21:b0:94a:7b5d:a288 with SMTP id af79cd13be357-94a827cceb3mr1041776285a.32.1796512350015;
        Sat, 05 Dec 2026 15:12:30 -0800 (PST)
X-Received: by 2002:a05:620a:1a21:b0:94a:7b5d:a288 with SMTP id af79cd13be357-94a827cceb3mr1041771685a.32.1796512349450;
        Sat, 05 Dec 2026 15:12:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:48 +0200
Subject: [PATCH 2/5] media: iris: decode 10-bit streams on HFI gen1
 platforms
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-2-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8096;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3ucpW8Lok661O9qWZfOUD0hMwtU3eGCzhd9j/soHjuY=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bIrABzwyW8cmITbp7wqkxL2PXzGf+WZUo9SQl3tfWL8
 /Kjmvg6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRnUfZf7OZPc1jLv+xOcK2
 XOBuhAmjbtv658yV6Rbe+6sn6fj4m10LqjsW6b7Vbq7sXOOMo5b1eoI+FgciJVmOhum35CnrlYa
 yJ7wXSbne59Fncp1bNuPbsbotd/JSd29ddq3RbC7n/EO31soeUlOP17+b0Lf0dBZTw8/jK245W/
 /nV5k+h7O+bHVWxNs375w8ggI/HOC9oXg19/Yf743fm6ewrvUvtDDd5Pa3avGhh/cn2V2/wWIZd
 7r+uwOPlbjp+Qr1YJMnmhGHej0N5y596Wyf8zm5wGtmZPBvZ/cDP+P+6j1Krvh1TEgz7bqi6ybd
 ndsiue0qWnO+zbt+OeLUv5yTRjwhbCcm9lzU94q5/aYAAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfXwtbhwtjN/0d3
 SYrn7i4+Re9da/EKwrM6ZWfpYvSBRtVxFQu+1pmDLa+s7QJCsmm14gxS/dI8ZG0CRC5cF6gI3D8
 JEfIgdmImkx6JR7mKM7sgHGOR0cv40Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX1A63JzNPaxLA
 xEM9Ys3h4ntFC1Fr1e8fhfGBcbibU8gA718fE+MKwArWjfWgUFm2BJYDnSVhuOS/hCjeN0A+nae
 rij/kzOrRpMxlMo0bhA9HTDqc5N+T2iNOdTBxvFE74CBW70c1eNLFEjs75SDumagt1Gmc5P+Aij
 EZIvlTFqC6HR+aawfPK24GQvNX8kxohOsGqZbi6NLsawepPCFYiJgwJU7l9Ynv5QRYWZCJ9LH8K
 Qxk4iStOuXdtbzdGug3FrA/NhvOiZpVcw8ukFuEuzi6zEdUlD3qWZhxzvqQpRtrS6TkvTFhJq24
 7N/wkwgjSr040Rvr1G6ngQ9NHAPPY2DeR7n6ZtOXSCO60RXJzYwEhRAfGsWfEUn6pRA4vgY+e24
 uqfpJ68YTeJE6C1GEGnGAuWckUbTkNlaF22E3ZCss+d6AUJWTcJWiZxooSu76uTG1qVYR4QKwzq
 aj/NdX9szXjtyIPMxNA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b149a5f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=RGMRGVxXQLaAeKVE0s0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: dGjLSMwKbPL8IUHqQbJkPJGkfEwrgo48
X-Proofpoint-GUID: dGjLSMwKbPL8IUHqQbJkPJGkfEwrgo48
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050092

The HFI gen1 platforms (SM8250 and the SoCs falling back to it, such as
SM8350) reject every 10-bit stream when the resolution change arrives,
and the capture format only offers 8-bit layouts to the firmware, so
P010 and QC10C cannot be decoded, although the firmware reports the
bit depth and supports both formats.

Accept 10-bit streams, switch the capture format to a 10-bit one as the
gen2 path does, and program the 10-bit colour formats: compressed P030
(TP10) for the reference frames, P010 or compressed P030 for the output
frames, as the downstream driver does. Send the P010 stride alignment in
the plane constraints instead of the NV12 one.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 33 ++++++++++++++++-----
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  7 +++++
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 34 +++++++++++++++++++---
 3 files changed, 62 insertions(+), 12 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index bed0e0adb524..7a3c6fd0fdc5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -954,6 +954,20 @@ static int iris_hfi_gen1_decide_core(struct iris_inst *inst, u32 plane)
 	return hfi_gen1_set_property(inst, ptype, &cu, sizeof(cu));
 }
 
+static u32 iris_hfi_gen1_color_format(u32 pixelformat)
+{
+	switch (pixelformat) {
+	case V4L2_PIX_FMT_QC08C:
+		return HFI_COLOR_FORMAT_NV12_UBWC;
+	case V4L2_PIX_FMT_P010:
+		return HFI_COLOR_FORMAT_P010;
+	case V4L2_PIX_FMT_QC10C:
+		return HFI_COLOR_FORMAT_YUV420_TP10_UBWC;
+	default:
+		return HFI_COLOR_FORMAT_NV12;
+	}
+}
+
 static int iris_hfi_gen1_set_raw_format(struct iris_inst *inst, u32 plane)
 {
 	const u32 ptype = HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT;
@@ -965,21 +979,21 @@ static int iris_hfi_gen1_set_raw_format(struct iris_inst *inst, u32 plane)
 		pixelformat = inst->fmt_dst->fmt.pix_mp.pixelformat;
 		if (iris_split_mode_enabled(inst)) {
 			fmt.buffer_type = HFI_BUFFER_OUTPUT;
-			fmt.format = HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format = iris_fmt_is_10bit(pixelformat) ?
+				HFI_COLOR_FORMAT_YUV420_TP10_UBWC :
+				HFI_COLOR_FORMAT_NV12_UBWC;
 
 			ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 			if (ret)
 				return ret;
 
 			fmt.buffer_type = HFI_BUFFER_OUTPUT2;
-			fmt.format = pixelformat == V4L2_PIX_FMT_NV12 ?
-				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format = iris_hfi_gen1_color_format(pixelformat);
 
 			ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 		} else {
 			fmt.buffer_type = HFI_BUFFER_OUTPUT;
-			fmt.format = pixelformat == V4L2_PIX_FMT_NV12 ?
-				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format = iris_hfi_gen1_color_format(pixelformat);
 
 			ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 		}
@@ -999,17 +1013,20 @@ static int iris_hfi_gen1_set_format_constraints(struct iris_inst *inst, u32 plan
 	const u32 ptype = HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_CONSTRAINTS_INFO;
 	struct hfi_uncompressed_plane_actual_constraints_info pconstraint;
 
-	if (inst->fmt_dst->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC08C)
+	u32 pixelformat = inst->fmt_dst->fmt.pix_mp.pixelformat;
+	u32 stride_multiples = pixelformat == V4L2_PIX_FMT_P010 ? 256 : 128;
+
+	if (pixelformat == V4L2_PIX_FMT_QC08C || pixelformat == V4L2_PIX_FMT_QC10C)
 		return 0;
 
 	pconstraint.buffer_type = HFI_BUFFER_OUTPUT2;
 	pconstraint.num_planes = 2;
-	pconstraint.plane_format[0].stride_multiples = 128;
+	pconstraint.plane_format[0].stride_multiples = stride_multiples;
 	pconstraint.plane_format[0].max_stride = 8192;
 	pconstraint.plane_format[0].min_plane_buffer_height_multiple = 32;
 	pconstraint.plane_format[0].buffer_alignment = 256;
 
-	pconstraint.plane_format[1].stride_multiples = 128;
+	pconstraint.plane_format[1].stride_multiples = stride_multiples;
 	pconstraint.plane_format[1].max_stride = 8192;
 	pconstraint.plane_format[1].min_plane_buffer_height_multiple = 16;
 	pconstraint.plane_format[1].buffer_alignment = 256;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index d4a066d8765d..982300cf9c33 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -163,7 +163,14 @@
 #define HFI_PROPERTY_PARAM_VDEC_COLOUR_SPACE		0x100300a
 #define HFI_CORE_ID_1					1
 #define HFI_COLOR_FORMAT_NV12				0x02
+#define HFI_COLOR_FORMAT_P010				0x4003
 #define HFI_COLOR_FORMAT_NV12_UBWC			0x8002
+#define HFI_COLOR_FORMAT_YUV420_TP10_UBWC		0xc002
+
+#define HFI_BIT_DEPTH_LUMA				GENMASK(15, 0)
+#define HFI_BIT_DEPTH_CHROMA				GENMASK(31, 16)
+#define HFI_BIT_DEPTH_8					0x0
+#define HFI_BIT_DEPTH_10				0x2
 
 #define HFI_MSG_SYS_INIT				0x20001
 #define HFI_MSG_SYS_SESSION_INIT			0x20006
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 4d4bd5fa92d0..b445e5e1a6f4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -101,7 +101,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	struct hfi_pic_struct *pic_struct;
 	struct hfi_framesize *frame_sz;
 	struct v4l2_ctrl *ctrl;
+	u32 luma_depth, chroma_depth;
 	u32 full_range, ptype;
+	bool ten_bit;
 
 	do {
 		ptype = *((u32 *)data_ptr);
@@ -173,13 +175,36 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	/* pic_struct carries progressive_only: 0 means the content is interlaced */
 	inst->is_interlaced = !event.pic_struct;
 
+	luma_depth = FIELD_GET(HFI_BIT_DEPTH_LUMA, event.bit_depth);
+	chroma_depth = FIELD_GET(HFI_BIT_DEPTH_CHROMA, event.bit_depth);
+	ten_bit = luma_depth == HFI_BIT_DEPTH_10 || chroma_depth == HFI_BIT_DEPTH_10;
+
 	pixmp_ip->width = event.width;
 	pixmp_ip->height = event.height;
 
-	pixmp_op->width = ALIGN(event.width, 128);
-	pixmp_op->height = ALIGN(event.height, 32);
+	if (!ten_bit && !iris_fmt_is_8bit(pixmp_op->pixelformat))
+		pixmp_op->pixelformat = V4L2_PIX_FMT_NV12;
+	else if (ten_bit && !iris_fmt_is_10bit(pixmp_op->pixelformat))
+		pixmp_op->pixelformat = V4L2_PIX_FMT_P010;
+
+	switch (pixmp_op->pixelformat) {
+	case V4L2_PIX_FMT_P010:
+		pixmp_op->width = ALIGN(event.width, 128);
+		pixmp_op->height = ALIGN(event.height, 32);
+		pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width * 2, 256);
+		break;
+	case V4L2_PIX_FMT_QC10C:
+		pixmp_op->width = roundup(event.width, 192);
+		pixmp_op->height = ALIGN(event.height, 16);
+		pixmp_op->plane_fmt[0].bytesperline = ALIGN(pixmp_op->width * 4 / 3, 256);
+		break;
+	default:
+		pixmp_op->width = ALIGN(event.width, 128);
+		pixmp_op->height = ALIGN(event.height, 32);
+		pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
+		break;
+	}
 	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
-	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
 	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
 
 	matrix_coeff =  FIELD_GET(GENMASK(7, 0), event.colour_space);
@@ -235,7 +260,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 
 	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
-	if (event.bit_depth ||
+	if ((luma_depth != HFI_BIT_DEPTH_8 && luma_depth != HFI_BIT_DEPTH_10) ||
+	    (chroma_depth != HFI_BIT_DEPTH_8 && chroma_depth != HFI_BIT_DEPTH_10) ||
 	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);

-- 
2.47.3

