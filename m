Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462960;
	b=YpehW5llpF5yBf2nAjtONF2x2+TIt71A9z9n8K4wWmkWNTG1s6ZddK8eP5+Vlpz3wwUB
	 oJSUokhfxpyURCzEsMw6Pty45dJh8abat3GepSCFzhizEfUg9kUv1ngp45ZEaIVY4pxXG
	 mZCOTZAI6L8a3bQXQg4v/YxoXQyJwJRavpVOFout6ssO9hPHwAAh8NLOPTzwm+jFxRiys
	 m49ql+FNKCTiJRNN2DttD2IgKhJPSlaAgn5XnG3Mtf0gnq0HmEaGxH0gbABSb0LUdr/Qm
	 EdkY34RJZLt82T+WD2EbkobcYsmHLvwlrfcqgaFQXpipXQ9u9iY8wzhbDaH/KpwaiVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=;
	b=wVYlClta/fbefVs9I9vj4U062Ot4jV81wbCu8nJ3KJsSQO5nTfb2ABYd0D/8tcuzg/hW
	 DoRKYGBNfLdrDUWdpI617/O86PFqRdZ8wfx+1Z+r8wwbzjJKGXgv2kNgn+yUcymizLVIa
	 t19B3DcvyOGVeegMaAu5meW6Pjw0eC8/4qWr7jQ89RUV48qVrjHIeYK6vBZ2Puv4bUGR7
	 YcaNrFn+/9Hsv6g6l3yKWGHjerZ++Q1QTp3t3O28kN23CaB3EZnLbadqfydIckAEpkl/S
	 iHdI84aRhDSHor8ah/YcjczculssZKqjXksyQffgB4qlgHd4aYkDK7lvFwkozIkG0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9z6n6CM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MfUWRS3m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579D360A6F43
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579D360A6F43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9z6n6CM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MfUWRS3m
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6joC3166640
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=; b=R9z6n6CMVennaR/y
	iHzTQNUKfadQBLQWvlScmi4KkdtxUXvi0Pc7gItnIeEUtPBji6jpAVmWSWeDPQ2p
	kfsIUwU6zcllStqdbc78JWBMEXSa9G1ac+Zk6LJTIHJnNIiBHUEbmz6WZ2bCSlAV
	Hzj59NumXwuLTvDJ7dyxP5lvEI0M6Cxs+Q1KEV0uxODkAKYaMwh9LWIVGzzNdn3U
	IGWyH4TQjELl+dMM3HYhS77OLF6f6NYBvilOKQg06g1TUTJhB/CDgYvUbU8onm2z
	kB/mm+LeFb7j/Q/t8Ktrv7937PLj57uNemosZTjpfPFbHGMfCYAdvLF7wwt7gAMn
	PfRAlg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:59 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so37909085a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462958; x=1798067758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=;
        b=MfUWRS3mRf86tDP9M0PqyLLhrVXGlcutRiuQCHjBltvQns0gIjE+tgqT76AXZdM1y+
         vMT+/VC9xA2dqji1VjjMQI+Ak5wfuczNNlretS5arBGWzsnQMGe4Wx+/1hys/XALCMAd
         dj+/h4hoxZzDrtvXXFTrsD8nHsE5EK00lf2UOk5D2qVss+Q8M6bhy+8aVGxBLF8fuy9X
         xGodMS8tvjOFpov/PB96yQ67ivn1NKLDj42uqsf8U4qeVozoJ3jWnTRIT5I98Ee+KEvs
         UWvbt+Om6PfYX+EU0+OaICkBWzgFSW2B4a3m+hlmGcsHWMe3MIyk4M19gSSq5Zqi9Vh8
         7g/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462958; x=1798067758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=;
        b=OukEESFPo1W+XvnMg9Xjrx0X8Yf4pUceunqpS4GmIUcmS7r/c6JGZQOcyuE+lTFQ5V
         7xN6COFDTU4hN921lXcVPw9aoAeEjRzlJvZDdb1YVCcvC7JZUP/aiueKod8uU1LN2g9f
         lrrycku09kFuw9PNz1aodtvtgS2tNoauTjNcGdDUSXWQ2JF8oyvZouoNhhNi0JDyXX+t
         fYnAeMJ+lzLFdOLrts2FxK/cg34gwegEWOhKz0tWJB3KbPHSDmvOsNcXgmyfdLZeYdSS
         Z0/YEYH9viTwDnjJ6eA+bxmWzUJ6NeoIHG5lToMOsGs2DMpsNdf7LjIF3wL2zIngz+vo
         woUw==
X-Forwarded-Encrypted: i=1; AL+hErEqusnZvW3Qrv6gaUjyG2pE4v1NiTI9M5+OZUl/DU7GiBWDHsLChmWr5urFeO0A2pDsuWxR4MM5Sr6mVus=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhyloea0OU0bUfSD8OdrLAUCFRljsUQu30UutqhdnqU+x/drVa
	lMYiSrHUQFCuihIi+KeU/TP4xhvcuOjAHeGuxS1pg7iPFayixPZ1Kzj1P9nA1S2JkhqW3uovpLk
	hvEmHlJ7bojsIDUHnD0ibcMzStEyk4bQUx6WNh97FV9eQvWootubPle93EmxJvgPW7kKvHWnOLB
	o=
X-Gm-Gg: AZFdTZfpkwckLzxCaKP5LAQFgBT2nyOuDFa5UFn0rfrdYvh2y/zfg555yFgXP000uDK
	LCgiFA7hPrIVeE9YO9YacdITM4RKgp7Yr3JYeoLK1OTsw8AXUNEZ/vsRktiNABAQIoXL2d9F58v
	zHpjOFNieVhvyY4M58SbtWo60gWRR5ryyYLG8IAuU9NEV7rzQ2+0CADuqClI+uKNg691nYkkFgE
	ZASwg/+I7f6GVws05PvfG44061DREo/8aVgQ/fKBZ3Brzl1CJU4J4EOVonrWjv1tQ5lH/0TCC+u
	VJkXazqMlSrh7umo65PzmHpyKSBjxd9AyBfC8kKbSfceKoprtixfMF0oDfPagUeCtxHFXxHkteU
	0q0cQ8AELWRTKoMtKAsWv3R6vFd5eCmZ459G08sAV0m9+edPodeGjdelqXrJBUSIUSmKMa/l6oU
	+K9rmcYMFb8nbPYUiA90Ro2BCmbmdFuwaJ5TiZX/Nbh5uGDKqN5A9Gb0ZOTYQsDID/dUrbRhnr
X-Received: by 2002:a05:620a:44cf:b0:94a:d495:7e1e with SMTP id af79cd13be357-94edb5bab70mr80923185a.23.1797462958511;
        Wed, 16 Dec 2026 15:15:58 -0800 (PST)
X-Received: by 2002:a05:620a:44cf:b0:94a:d495:7e1e with SMTP id af79cd13be357-94edb5bab70mr80914885a.23.1797462957927;
        Wed, 16 Dec 2026 15:15:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:56 +0200
Subject: [PATCH 25/27] media: iris: ignore Gen1 flush returns that carry no
 buffer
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
Message-Id: <20261217-iris-gen1-fixes-v1-25-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NyvxqsKF2WyyuemsGsaDqh9dPJZ317B5GHNlS+jsRsU=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydMmH1ogjzctXl+6YW63+q8btAE/90+QTnMeipTcVS
 c9fy76qk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATCW1h/836++0D60faIfba
 637fSxALYuiP/dzgUDt95bJ6Fiap7y/N86KtG2eXW6bLGYbembXs4r/L9qHHrvUvbv/MFvH04Ow
 17hlLbrQY3LRXyHQM63G4XJHT+2NC6GWPww458es6P9U4/MtcunsLg5C99QM50zOS/1bWajMXGH
 ab6p5zN9u5WtKLfXthSdMP489Tgtw27NY0Pd1bXJnPfUJcsncOUwv7gtP/0sr1pDzm7alsfH3un
 Ep184onmUK/662Edq3+8FtUiiGyomf/mt6Ji8snpRtXa03ZvU3czI7lkj77v4U+L6YzX3/qphyz
 04Errau+QuSS2s24W61/JlrEv7zG+XS+TDGvff/G6pYkAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: EvbiLg9O9Ed_MSDfgtJB0V1A3v0LzJha
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9tLGw0CnUvxd
 UYAYlcJD+9hWCczgL0BkmIoxD7Y+U7eYhdYUCjnB1Nw74mPDgBwK2bKkiVeE7xfnMtBffnoHvv9
 weAHKA4cFnf0GqsNsSAyMcmmeEIV03K+shiE92TsW5AgQ7U/YBCb4LQwyg9qHoRJNvHuppCMPha
 whAnybbCgngmg7gvdDDycWvJn1Wv91qOBN+ivpBxCkbymp4R0CSLIEcE2Hnz4ULT7llWorbL0De
 h+ZJUelaujfDRZ5DUNPhBTC/8+vWQoBUlxFS/ptDkiZI4eSh7zOaZxz324eWw/j13jAaRhtJoot
 mMApDLJFr6rRB7sxBMOJclyaa3s8u2l8J33wpzsI1mHSLsxUc43ooFkLs7QLwwMB/wZ5+E2rhUb
 NWCjcSudXbYkorFb+ZY0/YoAmgxbaymPO4ljUYuqZ5wcIctxxRgrGUnjBc/fD2a5DL9PwgwFMFO
 qxW1PeuuasJxJD/beYA==
X-Proofpoint-GUID: EvbiLg9O9Ed_MSDfgtJB0V1A3v0LzJha
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxF1dDx6UPFDb
 G5iWkrZy6KVHKdhP6Z8AobcjhL6RJmHEA3c4to7QyTiC8Qk8WpkKCNAM+WLSDw1cr0U1A7JDoZq
 8TlpB3X4rB4SZK5Mwv0X9HVyGZBWbkg=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231baf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=hJGSUtoe9r1DIYRHtv8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When the Gen1 firmware is flushed while it holds a decoded frame but no
capture buffer, it returns the frame with a zero buffer address. iris
finds no matching buffer and moves the instance to the error state, so
the teardown fails with "error in ftb done". There is nothing to
complete for such a return; ignore it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index c8b6e198a386..256bf720cf06 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -451,6 +451,10 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		iris_inst_sub_state_change_drain_last(inst);
 	}
 
+	/* the firmware returns frames it had no buffer for when flushed */
+	if (inst->domain == DECODER && !uncom_pkt->packet_buffer && inst->flush_responses_pending)
+		return;
+
 	if (iris_split_mode_enabled(inst) && inst->domain == DECODER &&
 	    uncom_pkt->stream_id == 0) {
 		buffers = &inst->buffers[BUF_DPB];

-- 
2.47.3

