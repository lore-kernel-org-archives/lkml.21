Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908770;
	b=KLumb0X/7NJOuwLhZt/8ji5TjM3BrJ7oPiLxEl7LA+1GPXSeoxLr2amkxRukb/QjAoid
	 vf6i3/0pjG605G52Sb9d3n5m8esRc016McT9JAzJy1kHoicopHY8yvygN/hYE23dREYp1
	 S+m4hs5haQg1i/n47j1kPZDaGHWxN2CV/qvDjfR0l+2yv7JrlqwNoL0aQot5v+kgRbfn1
	 iTQDzBwi1ARDg5CMh4b8ETk4lKAG0K2wEEyEGrliwki85GyydaNGhvMvxxBaFARUqyNAJ
	 6nFvvZ3xhQe4lu30/q5t0irhQGXGUejCt2Vrp2EdnYY5AjzNZcQHFwI6jZN5eA8/c2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yYLdoLvo65+Q7uC+aylp5mCLf4r814PsQ8WYlVZ+3RE=;
	b=cToXGnqTqS3de4aKrRe54qA/s5G0NImHFn/DC52ZZmL0z4rqZH9X0Bpmu0l+exn6QzWM
	 S7RXBkAHKCKbD5h8j+tekddeI85Eszzg1UK1G2t1UkqBDRrVUTlAhxzyhMPvwPkUBJkLg
	 PxZgd5jUrV4yTrUV+hAAOyHWb8bvr5BprEDjX+fQcKYIfndWhHO+zqfacM/AY/ti/a9zp
	 QgSjWT4B+mQaleJLxpNG1PtNgZYCCKXpnAFrKYO2lbQDjioV3TQrYBH2tnxui2KxlK2sZ
	 +3XXBmozlsNyBIcflymKrAQFnBdFeywcu+IxAaCKsP4IOEM6Ul01Iwu9iBsDr5E+nMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AW6efYpm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RY3GSJlg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11D460A3802
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11D460A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AW6efYpm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RY3GSJlg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kVmC1045852
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yYLdoLvo65+Q7uC+aylp5mCLf4r814PsQ8WYlVZ+3RE=; b=AW6efYpmBdftRxis
	J9WZXTgfAk/ZS+VppVcQEDctOLr8i4pCZqfGS5lFvoLsiD1rNlSvpoPxX4g1S4e6
	LfiXwxwbtTp1S2Q4aqVPjej3cpG2TygStsUmzANQmyIAHY2uraaXKuMMe/4aG53R
	1UVqRMs3CFgJ5ipsvoBlt8wQEYoJj7EwdNyiR2B3olSXZ18mJRZ5haxA+eNQfR63
	XjsXLKknC3J28dWuIIKEMzmj6DRKkFzhAca6UtlJoi0dOgrz95u7mfoCkapIqi0G
	ZmoDqF8xUXv/mfIhxii9DmjOSiWnKlYZJvgoJdC2SNJd9csWgOX3azg1Qk4IcOcI
	TW1aAg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyk1rr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593a2dso18345585a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908768; x=1798513568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYLdoLvo65+Q7uC+aylp5mCLf4r814PsQ8WYlVZ+3RE=;
        b=RY3GSJlg415sqPuNEAuVq+wikweqdLZRVp8wrF//z/L1Up9a22aP56m0lQzaSD7xp4
         ugjWPOpg6IjuYtIOKLNB5UwpdoloKus/xk5bZ3sOV9ejS9AOWz3vjF+D9e2vxAuPu5Tz
         YzIHbM1DZAgHNe5zdTJkpitJkFxE60GqE1SIwKo2yYE4Ou3M9w/3UkNXUor3lD2tZrBv
         HFF/srrRwWGOV6z3yUOlcsucOEwEZnXxqFgPt2N5ad6qgnMBiPj0y4kYYhoUP/LSq4zp
         skukDMC3m5b5B7G6b9E/XmOCOEmLGDoAUyr/dI0EYyLRRwH7lCzzuygX5wxBCuJG38qD
         evyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908768; x=1798513568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYLdoLvo65+Q7uC+aylp5mCLf4r814PsQ8WYlVZ+3RE=;
        b=FjHh7BTpgzPG+iWHt0y+bhvfJ+97kAwXX3CdzPh8wh+iLMtredRJNbNmGWJGhXrhJz
         qHp7LadARjBlXumQLJ6U0uD/mkgN0gqeOHXqiGVTMruhCKdHuKHz/9g1pMuLGL3twC2W
         3hd6TFih15imkQp5uILTxJA1o/A6Y/ur1iVVlXyvAqzXHC0zkdbznFq97tTQPS+aJK5l
         PN/bjVSNyx9VOPpMAvUYL4B8lIU7Fh9HtARmoRwbt+wrCBOw+kQKr38WHxV3SzFNplJt
         F8ptAY1IzsXZhVGriLknwlOIWX5T4h4X02RmrrBfsvNvKMVOCceHyU7t9KFRG1iCqEw9
         GaJA==
X-Forwarded-Encrypted: i=1; AL+hErFbGrYRf5ArgE1F4EJHHVn27QUzf9kWpa85rXsePKDyoIc8tDi2SOrtDMHBkQQx6Qhu2ump7I/KUckOqPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaN1NZ91xpOvNQDGfQT5/9LpGs7BvO44R+bKRSJAPToWzNEYbI
	hzUC2D15HWHStvTAiGpehwiZj/DzozwdvW6erL9L4qdnK7N7U/FC5jbvYDfq2uGYFOPUc1ywWr1
	idT2uzQOiECl8j++cLO4yAyXGpXWg/Omz05xcDZQNs54fQK/5fMwi9jQALcIYUy2zpGk=
X-Gm-Gg: AZFdTZfiL5vm5QmvwR8i4DZxTbtnTzTE3IfNLROiDBIgJjvQ74Gw4efmjXzxvj6fEUs
	Jcvkn7jgvyrSkynmiM58Spi2suKqlMxIdxrUEW8peAiIpByf3mteVYhZfWAsXPt8LrHPgafmDeZ
	YocmVAqYAb1rTPM48WbVhbloBe0trj00c5yaQyBAQ+FcxnoI5bm9wMBIUdh67kG7zhk55owF41V
	GoSugUalnwZlJw/9qRAO3Sn5vQXQ/uYt7f/7rHWFB1P3g2Qp8sNjM+EKeTDtgAW6yag+MQv8r+s
	fVijTIfoPppmsOQSPoQpQVGXT8WylbF0xJ7Kxnyhb7GpQFH7il1/AK6/Otm9340L7m5XzhY6b6I
	2U3IYj9rcGEyEAU3nv14cu41LkK4PjEfZbBODgPfRbF+lCsYhclLJ4DEt4N0LnGVbAZWR/kdG6p
	3OkKgUoNqlKg9jgzLdCR+wa51++TfFzik4K3bnbup9eFdhfSDLKMWUxv9QrdKeNEvwZ8QCQy3y
X-Received: by 2002:a05:620a:a49a:b0:949:bd26:9334 with SMTP id af79cd13be357-9562ba39584mr83033985a.37.1797908768168;
        Mon, 21 Dec 2026 19:06:08 -0800 (PST)
X-Received: by 2002:a05:620a:a49a:b0:949:bd26:9334 with SMTP id af79cd13be357-9562ba39584mr83030585a.37.1797908767701;
        Mon, 21 Dec 2026 19:06:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:06:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:39 +0200
Subject: [PATCH v2 7/7] media: venus: hfi_parser: use struct_size() for the
 property sizes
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
Message-Id: <20261222-venus-8996-v2-7-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1662;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BtveES8MGSRjbXzu7x65eSLl5l7I1xPOQJrLQB5ADI8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekFCRqeBcevBlm+jyDG9wN/hKV4tFsU/3Aei
 1UtjzPojDiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpBQAKCRCLPIo+Aiko
 1QjYB/995oW1n6Aw6SVepLFIA52ZO6u4HTesOtaVNCgpSahfUmwWrp7Qtp+rsfgqrvPwhFPWsiP
 CtZlH5Up4EEr7d4SQvspWsDnZ1aDcJM9jSpRs0TQ412muPwkwSPG/8vIlo+UeyV1aoGbDyxevS5
 kfWmL+Xy7UaqwAkluqrDSRjfGRgaEQYmtXxEYNiVJ5+rwHer2obrYvEQ+cum1yfnSNUbkKg22MP
 Mf/cyj3yrZ3MlDGotABOHA6ZKWL37wOmSe3guobhFMvv9cKk6oLmskvOw+0HHk5gglPrx6ulmDn
 UBNZzjsZaU19GjrdxjpTFQY5AydPFEb1fMMTh14vWP87BvW3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfXwAFVZJPSNQ7f
 FFMnQd4C0cPz3QXlEeOdq45sPD8q2LPmVR1dbqpVT8zFii4qEOUK2Y4tWq6n1d65KxkZu92Z12A
 vksFPdR/TuTex5yJqm5bnycneE6PHSQ=
X-Proofpoint-GUID: -bmxfGi7omUImmI-ocH78J7GAnafIqcz
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b29e920 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=mEIORkzCgtBcBt5d4L8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX70k2vBjHFeF7
 Q80OyA+2Q6OPkNfZnywxd1ZlNNcErG0KOCzaOwlJDZVA34Nnruz3gNHvOoFsa4+RKeBuEoXYEpd
 DAK3/uW2txpbFN0nnNqPbtnP4ixcuHXpDwoVglN3W2oylNcV2DY96v7v7VvRxXpYx21wE/9Ypze
 07iF5ykMREC17DYOpjbzv6LeYAyKYNu0MIlxLY9GRNcPDDZD4a9mFW+ysr9T84rtYnOy3xZJKtL
 RZ+NOkF0zJ+6gsQUIaaNXeSrEomIN8ylrdiokAuXnmbU18OUgKWZVEBzpBDtApUnl9X4OsLcQmB
 Q1+XGTSCl+VX6wec8DKWJB4joVB6UfHACUUOKhQL3+iMtef7R8K51YV0RGZRY7kqr5Ptx0kxA9e
 MFAaCDPtJwT1FYBM8GbN1K4Fg2tkV1PpBMVvWVJgMm4sRxGqN8UkjXpsYa4c9ZEUPjRPZW3vkW0
 yciTK/y/3mhy9mmMZXA==
X-Proofpoint-ORIG-GUID: -bmxfGi7omUImmI-ocH78J7GAnafIqcz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220009

parse_caps() and parse_alloc_mode() open-code the length of their
flexible array payloads, multiplying the entry count by the entry size
and adding the header by hand, with parse_caps() spelling its header as
sizeof(u32) rather than taking it from struct hfi_capabilities.

Use struct_size(), which derives both from the structure layout.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/hfi_parser.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/hfi_parser.c b/drivers/media/platform/qcom/venus/hfi_parser.c
index d07845f37c55..4f6b09ca61af 100644
--- a/drivers/media/platform/qcom/venus/hfi_parser.c
+++ b/drivers/media/platform/qcom/venus/hfi_parser.c
@@ -6,6 +6,7 @@
  */
 #include <linux/bitops.h>
 #include <linux/kernel.h>
+#include <linux/overflow.h>
 
 #include "core.h"
 #include "hfi_helper.h"
@@ -85,7 +86,7 @@ parse_alloc_mode(struct venus_core *core, u32 codecs, u32 domain, void *data)
 		type++;
 	}
 
-	return mode->num_entries * sizeof(u32) + sizeof(*mode);
+	return struct_size(mode, data, mode->num_entries);
 }
 
 static void fill_profile_level(struct hfi_plat_caps *cap, const void *data,
@@ -146,7 +147,7 @@ parse_caps(struct venus_core *core, u32 codecs, u32 domain, void *data)
 	for_each_codec(core->caps, ARRAY_SIZE(core->caps), codecs, domain,
 		       fill_caps, caps_arr, num_caps);
 
-	return num_caps * sizeof(*cap) + sizeof(u32);
+	return struct_size(caps, data, num_caps);
 }
 
 static void fill_raw_fmts(struct hfi_plat_caps *cap, const void *fmts,

-- 
2.47.3

