Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523222;
	b=Je1tXBEXIUgypa9t4CbQ0RHtmZLg6fWzPsRFdk3gLxyA/gwEV4IOXLQTKUq+OJtZ7x4A
	 uppTCDf7bgZn7cfbt0d9W1qr3YOEpxi/XhBV1qQxbjA+WNGQhvwxHGmM3IX5z2vHsUThJ
	 bK92uFK1SVoyPuyOv84wTdygVUV04nLZoqcsxwzaaXOyV4BMSK6rogVctECXquSAsG++x
	 8MNo1PFR2jKA8QvbTT7x/K7j6W7QH8a7+9c5EbG9P3BabDqxhCsTMcpa1rFfTcQrSjGhX
	 YfxFhxuIIwEqwY7sbAMCh0bJveYVEdSyJOwPOeoGzUKZWO5WoVFMkk9gJNsIEvQh6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523222;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A/USmi7eNj8zAle4m2gAyg6O1FZF/UMJnCxX9YiohJE=;
	b=47BncwWCDuHCirHxvND/B9cFay+c7zzdy3SPokYcb1ojdl6DZp4/Jf6b4tDDrPxMvUk2
	 HZDbGG6wQwVMP+yu01K0Gq1jekO5zaQOv3SGEbOvIvSCbzpxlyDhD3JJNvUjyumNjYUAA
	 FyjTHq6Mr8HnVJK2fobXChEOIRjcef3nJEIvNPAO7OI3/gxvtBmMr7HGJoBVPzTTvxiNm
	 g5x66N5QkyaONmqdvGQgYfq30kPo9SVypIkZ83ZEPjeQIr16H5gD6R9phEHU9ScNLl17M
	 xS/smmFEUGqt7PoFE7OhVwrzom0yYFfkZ7XWlTY1mpLnadZhCHs09J0XgpOKeCFw7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdoLwRX3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZlz2biJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20F3606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdoLwRX3;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZlz2biJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5NaaSD3552538
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 02:13:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A/USmi7eNj8zAle4m2gAyg6O1FZF/UMJnCxX9YiohJE=; b=mdoLwRX3Vk74w9PV
	Gmlk1NsEbPkFoa7S5tT39kcnFiXCgEiP+6AoxuUiISb8jUTaYpAo3vUsNTfmGShX
	cwjFnJbSBLaF/5aozVzy1esChM//NksA4/1nLnRPiuyXtBn6PYoValmqqbHwXq8P
	zCZBfxQO3WMEFif5y7lmBE2xUjY9RntfCRxqEVJ11RcgRmFzGPLw+lgpcsgrAzlS
	tni3NVuaK15vD9bkK2IvVkQ2+N/JYZ+ej6LNe+l1rrVYDK/102IUDMJMRC19+sJp
	S7MIzvL2CaWNgydhkf9q6U3a2meHPENyOaKBwj4jDrfptJD1kEV8wBsjtsZTEPxE
	62plUQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4tt6h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:13:40 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b155f4eb8eso28115197b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796523220; x=1797128020; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A/USmi7eNj8zAle4m2gAyg6O1FZF/UMJnCxX9YiohJE=;
        b=MZlz2biJvZreeItEj00kRas5eVmBmZz4z/Lm7wDp4TJOjsJWpe5IrS3jjtwDUx1HAv
         OdD//c5WYmGa9EcqW3kvGsTADXhENG9JZdLmY885WCzwtWWcqwZy+6HzMMpK//FMMJQD
         3HG9w3j/3Xhw0j9/ZiiM8I4Bg09V9YmDwqQ2iAaDYRmUin2T2U2UZASjazwZEnmgtgSv
         FfCJre4ee5TpxdiL0/7wnJUROYjmS37mkXBN/KGAi/QMFdVz6BmgxyPyL8nIsiSx3FPF
         WlRVUNdcAqNxIHoB8UQAyfovTHmAvuoUd8Q36PO+EepVXWcei1zLxM7JmyTj2IPLwIL8
         evIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523220; x=1797128020;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/USmi7eNj8zAle4m2gAyg6O1FZF/UMJnCxX9YiohJE=;
        b=d6AMZh7acSxPZHj1EGUlE3W9IlGKRMXSCT8fAdl30+NqwW7V8LKWKn6aE4KSvnEP5u
         HBWLrjomGwC4Ar/G6dwxkMBlrBqXFHRmElJ1Z4BR32DK8ZX9Nje+YopJpuViIwyQvEPI
         /kb33Zvb8MrX0s9tfTjY4CUrpr3TwNdpHa1OnY1HYsnh2akcoVSi08BR2P1WS6QQLsl+
         Ab/R9PlZkh8LPk6lvjjlI42PfptzYe95BkZbsOGCZEa5sl0dxjJtkdyQpjQUv2VPgWoK
         1X4lx/CPf1eSqwHNzRqwPdKMeOfjca4832NtALt1KhJBig3R66MSQ7PXvxBH+sX3cbzc
         P0eg==
X-Forwarded-Encrypted: i=1; AL+hErE07DhowezWNQyiHBAErJi5XtzrAMuuc1fpz7XgLGLnjd1FB5cGwnsv0HWda8Q+4pYhbzYDwew8LIJt9pg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYVY2vgsuIgzcqiw0AUX9NOCvvagjQDZGgNGrBhbaTsM5atMrD
	++eDoRKBJRTlNhV1g7sOkWwMllDpKsJdbU4nJ2ksxyW9XnzltCChYVThS9gsJq6f+MCAlH9lxeO
	UQBAo6FCRmujSFvpCXaLYw9P4DYH7B4ARzAQ5jVzdwSh1qxbdRsATupZegv5UFS8HF/Y=
X-Gm-Gg: AZFdTZeb7k+Bu0K1Uqb1N03nKUPY92IEKLuqDPLIgM6XiBdJW/heQBj2fstSFYWEpgF
	UbEkkktSi3ABUjWSKlmqF9OwImt7CWpNUbQHpQlEDcaV1F1XFaErBrb35sdW6AuQS34PVudK5Ak
	8A5XzBHtcK+FXTxEqwKLvJFe4Zh1WZIJHf8XPa1mxHL2/S2KNvuFZ/e9xKaC/wjCBkiptYBH0jd
	22avrdDglIyshndm8z8yGyQ66arCI43MsVa3C9KZHIwpyEDpE+PTQtQ9j8yXafu7HxTwIjmnReY
	h2pYryGGAvJCffQ6ABgJbYAoEjfilPQKpGsUtt/gp/XmjyO3G8j6X3oZj7H/PBg8jAQGvvpgi09
	CfIdrdIWtfjbjumvtuFG1sntkehSmHWRufSOtP/Pejm6QEjkG+6h0vCWSQ3zaghx9MYD/z49as1
	9LwP2DYiw7og==
X-Received: by 2002:a05:690e:13cf:b0:67d:b3b0:e040 with SMTP id 956f58d0204a3-67f72437f76mr2424019d50.28.1796523219765;
        Sat, 05 Dec 2026 18:13:39 -0800 (PST)
X-Received: by 2002:a05:690e:13cf:b0:67d:b3b0:e040 with SMTP id 956f58d0204a3-67f72437f76mr2424006d50.28.1796523219186;
        Sat, 05 Dec 2026 18:13:39 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c084800sm2862923d50.6.2026.12.05.18.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:13:38 -0800 (PST)
Date: Sat, 05 Dec 2026 21:13:35 -0500
Message-ID: <a6fb27659c36013a522d171ca70f1211.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>
Subject: Re: [PATCH v2 0/6] riscv: hwprobe: do not report disabled extensions
In-Reply-To: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: IycJrgD8aRkoORuVCXL4mNB7La8WEt5m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwOCBTYWx0ZWRfX7b0hzcuLWiPZ
 h6oHpe9Y/+lSqLxpisMc/LttvjvnbLcE74jc2hsfkutHYtRYLWqjCD25Pk3VmcM/NKDtkG2X6WT
 /6n9Sp+ydWwdo/LgE7o2ZY3H85/NtAs=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b14c4d4 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Lj4mkhC8-jEZD33ur6QA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: IycJrgD8aRkoORuVCXL4mNB7La8WEt5m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwOCBTYWx0ZWRfXyEeUmcubc99k
 sScMUzV0CnCShKX1lyjj6Qtr7TO+iGZnhNdsT1RQ3sH/x80NXfi7rJQy3s3dp1nb6UKjoVokDw8
 cDHtL3aCsrsl3g5C3akKQd16E60B04tLZXapMN3nGkdZhJHKg5qYMnTUxyccBaV8VL3M+K34T7b
 XZYsu9lMmX+9nHLQE1nmks73L23n6Ap5K65Osgzm102G0TMk/sV2tJ3bcFtV2n7cWGkISnOzre9
 WORW+hwi39/zUDsi0jHaCJiddHgdq9QxpCoNkBf16KX63DxFGQGhyiYwDfOEEj9BHyibi74hHBb
 nuZvUQbMz2Z7Ev8gQCbf21lQsuVH+ebgix1NWi3lAWhg8U/i0bTWcDjUp2NFXFE5X3t+mYPJVlx
 mAHwd3kw9vlPnAvkXCsDL56BvOZJCe8dzjv8vWLlsWrc7KOgyfSYBEpp5THmSg4l23WDFWQVW6x
 uMYugaGf2ULYWDDZSJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060008

Hi Radim,

On Tue, 10 Nov 2026 18:50:42 +0100, Radim Krčmář wrote:
> This series improves the situation by only reporting extensions that the
> hwprobe caller can actually use on all queried harts.

Tested on QEMU virt, v7.4-rc1 with and without the series, that hwprobe
hides the extensions user mode cannot use.

Patches 5 and 6 are vendor-specific extensions that QEMU does not
implement, so only their hwprobe reporting could be tested.

Tested-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Test plan by me; test execution by AI.
