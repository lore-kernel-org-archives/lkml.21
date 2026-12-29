Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559407;
	b=Lq5qku0ahHqrQ5m7tT5uESK0XGyyqVHWOl61z5+/OHpMQmkpzkpAdCjIr03lq4o4FoU8
	 QjecoEDcZvDrQlInOqRRovwP4MkmqnVdPzyPxmxEK0tRHAYiJgYq6jFNQcXwI3yZHQQf3
	 bJAtbkbpFHnQ1IQXIThvGBF2P4tRv3Q+QjBlvBfBZXTdl+A+tohS8coqFpovL+XG+eDFS
	 A2TB6Nwv7rtdwNyMGLpum91BmfomtLQCWpT9jtbA6cAnz/fV74HNiXqHj67huAwero21t
	 fO6MW2tBwSi3wADGzJDnWmqvWbwsLe4HaoZ4ohdxxVVIlRQ36ldCwJOW41DsYG2VdRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=;
	b=KyqWjqY+qsEk99BX8Um3pbn1A+JT1/KfpBk+0yw6rMEIDfc4ZlqFTPixxN9XAoMmVuco
	 iiuSKCqJ5D8b5kqmUe3bc5o2+t+AI7q0kioTwXvY+VVgVljXTXSueij6ZvoF6G9pWBuh3
	 xHDKoloHr9MzFmSR6c29p8RCUShP9FfCat0yK2Ihaz9SNcuCQvXb86RCpB2NrgWAiiwXE
	 rfSmJ/wp9CfrGT6mDEojN9ZDj9J7Ki+ZXE8f282dUh9nC1LBvYBE7OvR6vOvZ6VAseTnx
	 AkPDwdv17upp2bSpZ2kiZ7HhD7Fbu23GdkrlozChOWrlkMoMJRhAYcHxm3dK1TZOgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OnchOCKW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TM6nNFxJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57A2606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57A2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OnchOCKW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TM6nNFxJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFUtYB571167
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:50:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=; b=OnchOCKWuEQvLCWK
	5Edu2/yiOhCukfffHF7m60THPxb+GCJ2z4nbwEmBf4DD2TgNgCsYHPVR3cwEuzQ/
	teIJkm9kTwn5+GLILSLwO+HDs664miTVABa+GvZAUNq91FGLiz+Yf1OPMj2y9T7q
	sSdGAEW9+kkXcKRSdnUZgvCTWVZVlBp4RM1f0AA/vwnQnapt0oa4GaW1CtL+1vwz
	RUkRUxgohgrRipnuif47U9nuR3LOsJbUwbHrRJvWZrxSJdJKEYRYgtFllgCxr1K+
	g2o6XcU2LtBqAfEr7UxZ993SRd0y74qARVy4iczLd0i5jAk6yJiEntjPNOjUXl9G
	v3bsxQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9x89xw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:50:05 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc38e4292aso2688868a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559405; x=1799164205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=;
        b=TM6nNFxJ1ju1phTcQJgsNSjg2EPvCwBYXaNzqhluEbLJTgE2y9tjhAzI/Z27vdBY6q
         tomu/GmH9S6AKYOwDQMEsM2ZXUUiLw8caXpRTzU9DtEDABO4l22saKH7ULt7XniMm7h8
         g6xAPKFtZXtcnSIzgNfB1Iy0tI+zNxe/cDrvjGFhfgI9T6BscAqZaO67UuXBdSRBSamp
         Y0+00pib1sy8yGLetLoUKEBpiJAc+n/OKxJGjS7thZfboZNiO0xTBmyzEE4FW90HbzCB
         5VGGSqo7KJYmy8wAM9LDNO1vkZwMTrg6t4E9Edo2TB/GKoVD9mSAiK5Pe2SLNp8SyDXy
         VZJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559405; x=1799164205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=;
        b=QiCr2xDQ2LiLa4l1nbaTYD27XMD4VvT/xKtShzHxo0X6eFoGfnVC9n+p+74oA0hOsF
         kF6m/bylrip8Qyptu63DD5rpsCzEZtuXVn/Mz5Rq8EOR8uJOevWY7LJGXXLK2OX1jAy/
         C5ECs+fqYyWRwJUShOXlUCADOsuFFY71yM4ZeZ0uehSzmqG+6KFyC2ELLxXDdGFP4Xck
         y4wkRnlc8iX1pWnOBdbx+l2O9/FK1+5VZ3SqAtapPUnVaIvrU5tQqMVxgjy2U3dkF7Qk
         6bBheKzT/HUm0+P8nEm846Zxqa+htlkRxcOopaMrIDd1anZ/bY0r2jSFpsag/ejryU18
         /nzA==
X-Forwarded-Encrypted: i=1; AL+hErEAYDIwongD++FQKBRaM6MLlI811vY1gWtVo2VTActcCugC2Vwp8qhIlNarZGiX2nhGy6kId1k5FApvLUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFF2ewAlR4lUwnTiO9sKOugXGSI+dfajhzWw42XOY4SVfvHSsM
	8hvFckl0ZV/7vXAoFG0ZL0kN0DK3USndcsrJmCcpVx6ZOR/F6GsKoBYu5jY1ND7XjvABc6XYupT
	jenvWgcc9cXlS8mPpe4oDO5ACLlwumkkS1wkQNj+fz1W946iDDjpRQdYsDeUi54r/oUQ=
X-Gm-Gg: AZFdTZc/TVUIdK4XVDYZGLy3jxPVqbVk9D6TUDoQtafTXwF5Un6+dEB1wP3z2EQq4U2
	pjR6GBo9YWMCKSZo2SXpTF39Pba2rDTA2x+sFUWf8aOVmQ2M5xzSlycMn4gbLxoDQr4j3CLbvNU
	zc4o1Mhou5LCPpQXWu79FQtKi34vFDj2HrVapp5ATnydzaUplw+n2pnMpKMX2831+o+xJv+p1xs
	A8gsTtCbjaxaZxYyLUHXJHrf206I1njuThtA7SR/KsTSr/uetvTa5dtRiGA8ZESBy0D3wm4Z/E/
	VvKpb1eP3BkJbnuVGFgFIXU5LhTQypkdsfi26fz8rQDvBNPfMx5oANanep+3cnYcnCe5hUIP4Xu
	7iaWjjZK69RkH/ZVSwjGIU9gpPZhfQQy33QgDkwqmKCe1EHVvUbgbJmKMylKoJiY5/M5se9SE5/
	zyOhj1dxm/ww==
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbbb7cceaemr18896856a91.37.1798559404716;
        Tue, 29 Dec 2026 07:50:04 -0800 (PST)
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbbb7cceaemr18896823a91.37.1798559404004;
        Tue, 29 Dec 2026 07:50:04 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:50:03 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:24 +0530
Subject: [PATCH v5 5/6] drm/msm/dpu: filter writeback modes using writeback
 maxlinewidth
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
Message-Id: <20261229-lm_fixes_final-v5-5-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
In-Reply-To: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=1672;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=zvEVmvSDJ9JGtMbzEHfewfgahKSa3TTN53UwJNkaaCs=;
 b=d07DKrzKlEMGgjhzXpDQaUlTs6BT/0FUAarS1MF6W4oUTswoGbURWNIoQuBAstlNAf+kX/SbH
 vaH9Y/KmL8SAPA8/3D/JIk5IRT6nluGUFjVAPJr5MJo4MslTtLueYVz
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-GUID: u-9TGA9JyA9b73M9b0PFkeRDc7-aZ2rP
X-Proofpoint-ORIG-GUID: u-9TGA9JyA9b73M9b0PFkeRDc7-aZ2rP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX4HA0KGIw42dW
 GJCepAN6oSw33paloYvkbU9Jo2dd1iU1e6STKsFBfWa8bRjPvMSpcqSqo2Dh+1aRAeRWxmm9pm6
 Wo9nES+fxr92m/xEP2NNlj3Nh9ilncZjcGSK52Outns4eN4ZmHntm97p+cHtNMPfOKl2par8hCo
 cDbK55nKatFCa9J3IKYnD9ZnIhLiLsWDAOHcHm1O7txsGsXkt5TVK4MXcaQe3xKbWlTwAlrsfK4
 3iMmjkEQ7rkNIFrvgS6TjCoeN9FPWr1o0ehPQa5uiC4hdWTZpYzw2GQsK7TkB3qhDA8fRanXEbo
 4PA7N9xZAcr2DYKQPzuvRf7sN0vcJYNrHUExwOUK5TS0tmSx43d/eqc4KuTnZbHd2d3y7CpD1gI
 BC8NKFwfndVosRZLYzkQ/iLH7engfPQ/9jj9lWidzX5M1CF+5RGJvRMItaEBksLOloZ8w3htu5j
 PWU4/oZsBAR1kGLJtIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX2rncz5hlQMIb
 H8sR+3j87ykR3rIrtC03S9dH134s2AiVrz/snCctnLZioFAKvaKdJBsYMUWS6BAdL8kVIF4RVCe
 iXY+3xufDG4gqHU7hZc/bedXAoYft+s=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b33d6ad cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=K26iOwrG_T4ePdtMxkgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

From: Jessica Zhang <jesszhan0024@gmail.com>

Maximum width of the writeback mode is limited by the hardware buffer in
the WB block rather than by the LM properties (LM doesn't have an actual
buffer). Use the actual hardware limit (the writeback maxlinewidth) to
filter modes.

Signed-off-by: Jessica Zhang <jessica.zhang@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
[DB: fixed commit message]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
index 44797c9443ac..25f8e47bc9d9 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
@@ -15,14 +15,7 @@ static int dpu_wb_conn_get_modes(struct drm_connector *connector)
 	struct msm_drm_private *priv = dev->dev_private;
 	struct dpu_kms *dpu_kms = to_dpu_kms(priv->kms);
 
-	/*
-	 * We should ideally be limiting the modes only to the maxlinewidth but
-	 * on some chipsets this will allow even 4k modes to be added which will
-	 * fail the per SSPP bandwidth checks. So, till we have dual-SSPP support
-	 * and source split support added lets limit the modes based on max_mixer_width
-	 * as 4K modes can then be supported.
-	 */
-	return drm_add_modes_noedid(connector, dpu_kms->catalog->caps->max_mixer_width,
+	return drm_add_modes_noedid(connector, dpu_kms->catalog->wb->maxlinewidth,
 			dev->mode_config.max_height);
 }
 

-- 
2.34.1

