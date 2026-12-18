Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593484;
	b=nRynlPfF2pcyofRC8gYamcxexveOBLmRWfWHvLqxzYMVRTydyNv1lZXkdLJYkvKgSNBt
	 roSlUnFZXzpSJk6CO7xA+LkwtxI2UmvbHQXfJOaRXLfo9YUHHrHj61qM7XWLlchILC4iG
	 jDTv91odkzkYmE/zyE7g+0lGdqWSF1rn+gSHC7kd6zmWcbZFZ5EKXs181+g2B+3ipelPV
	 E8vw0ohQS4dRFcgLHH6LIUxFGfSO3BjiBCEJs3HSuV9XnvJrdnMxoXXq28RHQ+9/s7pVH
	 SdURgGArMzJ4/ggj+B9YL2kE55M+soGmQiQBztbQBe46fdcB25GZHL6g83lvNzXJkeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593484;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=;
	b=nN15Imtuq4+xWiRUYujepBMbh/KDdHIQHWmAWcOOrhcFANU+7dqdMXdq7c9FjfrGP0+n
	 1rt4aEX5BobKc4gnEAY99nrQprbbhkdTaM73OQF5LAxdani1oMTlZXZfCVR0zeUWJyN+L
	 ORDlMD6Gf9xxnuQwGbs/rZsZTO4Y7mZM3TqZi05t7l4sUsxR3i2MQSSEGvgT12fF4jGW0
	 PdoqkqxE5BKQOTaVEi6R0icxtukhAs7QEMJcUj8Ub7ye3qTKTs3JQSQ1doNy5UbxuYXiY
	 MTsY147/Z7G4gWUDc8XKTSTbIjTaop0mZveKTDUdSw1/i0oKGAFtA3uydaS6YYej9NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TC2QxiqE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhTSbJKQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4C6606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TC2QxiqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhTSbJKQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4piY3006539
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:31:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=; b=TC2QxiqENDrRt+uP
	NS4Qm1vmkeGvHqJzCk4TFk5dOJT+XtcqNrbIeA7Fj7gbmJSKNf28ytRiHY5k6KRt
	4SvH+CJf/bhH7BKlFtZ+uIniq3kAya1cwHbA+Lrf4DaDsyLIFIB9k7VP00ix+PWg
	Mr8mynUyDbzaa1jaNGbS1JoFZU0RfQfiuguyyb6h1LVwoVLzvlC9Ux8EHthUjWhq
	eXbsQbiKaTMzzxINEGhdRGV6kxUMHQC3JRU4HllT/wKPKEGh6wjc8uWXSB5rIwZV
	8bQCQnu3sOx5FaN7RuzMTJlwrnpQV1JMd0o8YYcjZGApsmHLpHBY42+wlStQt9c3
	mtYdxg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg9vj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:31:22 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so92430e0c.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593482; x=1798198282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=;
        b=hhTSbJKQfRSpVkpFi1+YZVbrjtTWRZsdEYowyC6SeoRHhvsZaWOUKPLjQbM4gy4ken
         cOFFGNgovy6JEz55k3amaHY3w4SjdIsBzdNHX1tFIC+3rwC0Rr9SABN1vcF5DzGAYQaj
         EpWQj2nyApK6KdVsYhJBEvSjR9aQOpqb2lrk/VJDMF6AlRokQhi0Fhrwxl12w9fOZnA4
         MVknc7JmDVl8/B2iX32YpDSgZEH8/nFT4baWYnZ0QIbR6wtTpumT8L2ArNUE+pQqEGwJ
         FabXS9wM5m/kaBAdgJiOBrzMdetgcffxsePzIHkZOiQFHU3z/i49z/evXA7FHE5M5kQ7
         xMuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593482; x=1798198282;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=;
        b=gmI51i33HsZ1ujAZpBaIag8BegE/uxY531ofugP84z2dfr0BWmKWfqCgsIOPmKXQi2
         JWmdAwhinzXrZq1cOyVgdVMcg5tzxeTAAhopT8c9h3MB/H6IJfZYSXckVo7vyUv0onLo
         T3mIDEQel2d4V7Kb2mIJeq0b7OXvrEuk9Th/08vVuMcYDQ42lDKjJczCaXnGhvyJKbPY
         9GFjxw+uzaOiE2jhxy/VYg4pHNd/jgJWUb7p5AQ88BdGCpKRNx6tUXm+gxV2sW340xvc
         0310HLUAeOSXYkfDyUW7lc+7ZLSSe65Vk5nlEDw/Gq9OJdMPwzt6d9ySW2+Qhsb4/5vP
         vDLw==
X-Forwarded-Encrypted: i=1; AL+hErFsFeVA0XO6FH4I6GIPclF8fyrb/0FMYBMFjTHrvi7hxQ6bb91DmMfkca5Q06B4VPn3VXB3cI/fDxYf6uI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlGj45OWvEKi57k4agcV3tGI0uwwYi/iMBtGy7Xut69IfPTexU
	4OXSgMsmBLUoLEOszB+5uebv+izesFczfhgY9HcjpL16bPmIwt6L4Iyb1iTvoCPnGtlkNqzL9MC
	0O2VIoghJbqb4wAsTT9UUWGpyDOXFPcqDILID+/IqmXYC/oTWkCl0yaQzxctSU5CPkAE=
X-Gm-Gg: AZFdTZfOd4XOFNdSEDBK8l4oX8i38JCmIjZhQeA+Ai+PAOYEtDzXxm8o84Z73dSiPK6
	8JC+6xSmCawXtHCtGwnQpbB6MJWhnrnDjM/xXzQQa8Eh0O9MabxJGcGiCExOWlFd70zzIQ06duQ
	Z/S8fS+ElVcPJq31XUdB/p03LYFKDlfeYvfcFKvnbCS/tXLKQCfro2SMSXGowD7tP2tsITHqDar
	90/bF7N32AynhJ77oWIQAgu7o0nhPks/R7ft0iQpgAfyoRbWkCWlVi3/sXcUR9cdZULTzCG9ur/
	GLakzw7GGWnNY9BN5r3W3QFr0WTRSAjD4rzVByuBXyTfZFN7stPD/zeHimQhdByt3y/ZspOFJ9Q
	rhJpaQmCyW6r99u9iekTk2eWib4vBmyZuv/UHbSGyVIw2KTIFQpgh9MDFrZx4inMGNSFsRiuYgc
	oxiQYkyA==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2633570e0c.5.1797593481723;
        Fri, 18 Dec 2026 03:31:21 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2633550e0c.5.1797593481165;
        Fri, 18 Dec 2026 03:31:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm256837766b.17.2026.12.18.03.31.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:31:20 -0800 (PST)
Message-ID: <d7945d4c-650f-4e99-bd18-86f0dc7b3fe7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:31:18 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/11] media: iris: add SC7180 support
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7IsvgDbT8NwAwjhP9uxfcafPNvDudbgl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX9aJSi1UUp210
 Y2Y7HyN8+J9hmzxthSJztUJFDoc0SVJ+ZPfg/R1RfkQEVBm438eataYSrsW1egfeCBS186ytfZT
 HOY1JnKw2jhohyt13GOVNO8yuHL45kgfozdw6O0rCRLrJyj48CNMWWSQC+gtrOSgAhbO1F+CxQV
 C6xY5U4OTcQr+JNaD4jdSqGP1gibUhcZCD4xN6b7Em69dViIuhWpl4+nVSgbGZs4bVOtuK6MKeP
 TfchENlyXB4k4a667JQrHaqVPY9cl4ONUEnMvFycYi46rYmXoVRrDkZp2PmDqj333bDw8DGcos4
 JC5YgXB9TUNym5X+NEXC7v9ZtvebFcqCPRKlNTUv4i5bhslsjh1p9WE+yxXdsqPQr7udtXQlpMD
 1NK885CaXed1mPsDID9Y5OUst+eIp3Th+wVqUtFeIqySRqrAeK/vBiDwwvM+EBDQeu2tYtK3cg6
 n6wlmZyEa1o29EU2r1Q==
X-Proofpoint-ORIG-GUID: 7IsvgDbT8NwAwjhP9uxfcafPNvDudbgl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXzn3hnWZvAgh/
 JVQrDcFbRutYW2Zh9IebnUqnjdaBrXiKpkJT6yjH6ETLdvgj5Em+oYJqAhAme89XE5yzcTowchw
 J5e27pOt3bDf8ex7wNDZSamLyQgeTCg=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25198a cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=ZWXULbhTZP1F6FOqTKIA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> The SC7180 (and QCS615, which uses it as a fallback) video core is an
> AR50, so far handled by the venus driver. Add it to iris: VPU ops for
> the AR50 register layout, platform data for the HFI 4xx firmware
> (qcom/venus-5.4/venus.mbn), and booting that firmware without TrustZone,
> which the trogdor Chromebooks need. Venus stops probing these devices
> when iris is enabled.

[...]

> On SDM845 (RB3, with the DNM patches) the series was tested with both
> the venus-5.2 firmware (VIDEO.VE.5.2-00023) and a venus-5.4 one
> (VIDEO.VE.5.4-00064), which the RB3 boots fine. v4l2-compliance passes
> on both the decoder and the encoder with either firmware:

If that's any useful, my sdm845 phone uses 5.2:

QC_IMAGE_VERSION_STRING=VIDEO.VE.5.2-00051-PROD-1

Konrad
