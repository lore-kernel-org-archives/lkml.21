Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796483872;
	b=pd1tC5T+fYFPx71H040/XntVOtXjUWAbIF+dFGe4/DI6p3VeDncuFg/jIzKDX4esPqwe
	 h7C8jFw5xRcLLJQU//fPHBsvXPD2bPfQ5QSdwDsHGMZvpKPa/jjtSUdY2JsDWB7NGZSC1
	 k3oWn0DUFq6D49vauh9mB3nAJ372eNvm5WmD+RJ1JjRkKb4jOJ5cejtDT/XYqcK6o3ynz
	 is+emwDfKNLRtTtm0HP8FLzdCBF0UZ550TQMjz18NsCcklqxOpZElTWBUBe3M8+EzjV+t
	 Lgj6Re3BUlCiQHjkKKjdJWzYiZNKv1HKo99DVEFbnNd7O7vt97XRNwCf2yfLdnS3nYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dFmJF0GLV+lXPkR0RpwM1/TVHyUG8j9jAZqZkgI8N2w=;
	b=4zCNSqIXZ6sYjLbNRiDsxOQ4xqfm3folYxQgHzt7cepLDZnsAWFVcSyyNqCRACJVQMQU
	 hM1nHgewyE0nrnxisu9+JyNF+hJfXA76WAskdfYLXRvnu4k5a5du7gODFarPHT0LU+v9Q
	 skut7E6/QV4/To57yvVLnfj1SHa4tPAeQRUhQzyUTZv4pPYS1mz3/FxEltieS7QMAjFHk
	 pRLi+71AO5zscW9aEtg+frbMye+mcF8Sukt71hzams+MCOjzo3TCsnha3lKHN0aKPJGd9
	 zGWb9DmryViaDXHSf7iKheojJS33NktXrQOVBzs9Fgx52QiM4EPjH81xKxpx5OqCS8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zv+fG72S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Up0kwl7A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA9D606A337
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA9D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zv+fG72S;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Up0kwl7A
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5D6Wg12623410
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 15:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=dFmJF0GLV+lXPkR0RpwM1/TVHyUG8j9jAZqZkgI8N2w=; b=Zv
	+fG72S702XRR9B+HWzKwVZKPdcse/JNbyKmF3DTKu0nGot1aBGs4w/A2hI56KtXz
	H6O/cxwE4c2Omq6qhReX/VgxemAHIygihkPki9zDZyeLYF9pCjdigDtvFv10tlCU
	z9Qpi17ifJ/ILONGHM356ztmeC/Eh09XxWQVQzf4cGPWJyAH22BYHFV/5AiPiMhT
	z6FAmg4twJuK5Qyl6FQlJnTCRZB3t+FkgRde0+aIWiNfcDwVDRvtNwoGxIH0A8ze
	Shg9ML4rT1fZ8TVSAloV/NBrnfYT6uxiSVcK9jrIy06BMxQF65wDeGob9aIZeWag
	xPTZOy4MmVxut15Xn7kg==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmws910-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:17:49 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-49e379ab077so1907958fac.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:17:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796483869; cv=none;
        d=google.com; s=arc-20260327;
        b=LjcE1S0/+rryPnwZzMLuqSwVt16nYsfegezxohDHyMH4gelob20F6Y9QV5ENh1W6Rz
         b5VOxUCo0/K9lUlxhV9+9jjq35+Dj4srESbnD0FmKRGI3GSbsIy/n/nNy5qMH+f++SrE
         mPrwtEeYaQ+uVikq7eVeHUaRCoIpg1O5O+22GpDK8htpEmvnl2ZxtRTGyPQKTnzWZHeH
         UnVfvpxvDPTimfAuvYUxg9E+X6L0HtGWF9zHrdUXW71kvkTVtIN5kvqQfB9z2avlNf/w
         jNHbHIGHeRwONbqkEYQTGq4dJliXH8TDnujDrI7kStIhM1Sr00oT7UhnaXVRjDcIXLgt
         buqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=dFmJF0GLV+lXPkR0RpwM1/TVHyUG8j9jAZqZkgI8N2w=;
        fh=6DJiSYS8+QejhJsAy/DNd5G62SXUgzn0G3dRMdi6gDc=;
        b=q6IMCxRLxMkFUqpqc89i5C/B624Vm/opqZopYWiHER3lpUVDnKqLkYF4fOTUkFPnMb
         h9rWdCWsD1DtFNAjPSEETcdmelvgrD+KrZJIcv52QfQofpctJJJ7pk6pKudaGP5bDjDz
         XC9Cab46TVqEzunIXJvX7nICyx2+bdlgeQbYsoaToBCjPjmQ0/njG5zfLIjDOE9DodtE
         rH8bCENdIMGbNtXxcVa9Tu/jmBBZ6ZVmuR5gXfXYDWyvGNEjs9Ibf7RwLAOY9Eo/Fcld
         CC8liYRpAb5czIv2weoXv1iu1G47vmAteyWF022Zkptp4SoGaT1cyLjYy5N3LN15r0TT
         Di3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796483869; x=1797088669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dFmJF0GLV+lXPkR0RpwM1/TVHyUG8j9jAZqZkgI8N2w=;
        b=Up0kwl7Axi7BF+ZJZwfAhZ1D/JQAKDdDbu5zckWIMmGHCUo80e2qVuCw3Ut+lLPq03
         +5Ldc6AxMmkiGlGR7sYmWZbaceRiTRD8FF0LdeF5EUYOWrrVGTFTXvlsETrf6w7P+lEx
         ovvID2SG6Ibq9X0TwkjmJD5aJDVpnvbX1MqMmxorAkLqv6VaftDx7Uvkg7LzHlUTGbCm
         5FTzQMB2aMv72fqflR6RuYH//FVK7znTxlNBw/fRLUWjYkID8nCMVRSIgk79tDNDmopU
         hbxCa6P7WDaRejPoxdKorrLvz5iXUBl1hi/2DO/+AgVPsLxR/UnQNHbpoQB43oi1csjI
         ObwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483869; x=1797088669;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dFmJF0GLV+lXPkR0RpwM1/TVHyUG8j9jAZqZkgI8N2w=;
        b=kfodBM2xph9iioxtDTFO+Ar7zGEuJ1y+F6hWWN2pIeNA+gBggWdsl9ugHkK19umU/w
         HGY9XgxeyxC3JKtz6DZeiA6FW6K6AQxR3zt7t6cGh4dloSxPacq7jWphL2NoYY8gcxaR
         aCVcT3xfQoXCsqSjz1IzSqJDF1LlyJmBVoRfpdXTZVOtbOfZjVCtO2QMsNp36/PmI4uR
         +FFnOpCp2vrlZjRAWmn/iXZmMfdUC85XLs6xL0w1talWwb34pJD5xR1+9F0DnKbv43fP
         jyPhSa9F/koFWGrzrhxkAGB5+FuBNb1ELUgw301Yf8SUzawN2FAqjSLVZC1K5ReNJazE
         GwvQ==
X-Forwarded-Encrypted: i=1; AL+hErE1yC/U8CvJ5fQzk7P3wsypbTHMX2IrvUvjeMbkXtNbhZRFq0DRzM2/lVp2xESo4fKp4JVyZ7T39C4iUj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIRNdVvk9prveZ+scpec+6oiTS68X8Q2FEJFRg4vUznMKtKg2k
	r9L3Vefu+MAmUyo0PRM6+fqvPYuq8ctbaswEaU4koWEunEW3476WRT76DRjiff3AUwCn8u0fsYU
	JZgWfZS83O9izH2TcKK91Pmv1ezdJUBw0OG59AxJDv1/CADQ8RoeixT8vUi1RxV8vtDY5Lz/lyE
	KdcYUIbOZ13YG2vNamhuAne9R0a4vESAqt6Tuan8IZhA==
X-Gm-Gg: AZFdTZdP35PYRGxTxYgya1zrJwA1V+VJx2cdbAJOQtnSoJ3RNcIMv9Q/Yl+cZ/aJYmm
	s+38rcw4ABGSiykdfMW5+wtVBTj0QlEx2KHsONpptbFH+7/VZcgViJEXNabV8gEvtPPUIcHKjnn
	Q37INoa1nITwx74fgmxBOcpJRRhik4hrkCkzduEPTSFwD0LYO5HugdbNdfW2+t/KdD4sKF9GpTh
	LlP4HY/0WdOP9IGd+cdJg==
X-Received: by 2002:a05:6870:31a9:b0:4bc:cac9:2aaf with SMTP id 586e51a60fabf-4e3d5d356a0mr4431391fac.19.1796483869177;
        Sat, 05 Dec 2026 07:17:49 -0800 (PST)
X-Received: by 2002:a05:6870:31a9:b0:4bc:cac9:2aaf with SMTP id
 586e51a60fabf-4e3d5d356a0mr4431368fac.19.1796483868600; Sat, 05 Dec 2026
 07:17:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106-preemption_aware_hangcheck-v3-1-852acf72102c@gmail.com>
In-Reply-To: <20261106-preemption_aware_hangcheck-v3-1-852acf72102c@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 07:17:37 -0800
X-Gm-Features: Aa3M54qi9VIEZZndNsVNUQvJg6x1fmChMkbOvyqkGLCnNgd5wcJY0dx9oKEDkxU
Message-ID: <CACSVV001OA1S0JLCovxzJTDZe=akV+iqUuhwf2XrPN3OXP2_0g@mail.gmail.com>
Subject: Re: [PATCH v3] drm/msm: preemption aware hangcheck
To: Anna Maniscalco <anna.maniscalco2000@gmail.com>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: NomAl5vJurULOSIDgkSV--gAXd9M7icw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2MCBTYWx0ZWRfXyyszUMXrkFpN
 qqPPLXL9Mw7Opb8bTZvFgIzsRF5f1VOLeYXhSW/U42oCHHO67hd3QLOzW61sJMoRXnW0oiPESYJ
 2TpoeGrkaFCOpGi5+CJyxPtTlXPPCf0=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b142b1d cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=e5mUnYsNAAAA:8 a=1SCuDXUzBmRLjJoZ0KQA:9
 a=QEXdDO2ut3YA:10 a=1zu1i0D7hVQfj8NKfPKu:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2MCBTYWx0ZWRfXyYkw2yQDSNz9
 v1qcBz/jidG0hqxOmiyy7WhxzE83PHcqA9FBX1wJLCvgyK9Hf54oyeisMrFzWAz0evVFN60bqX8
 NqUTxQQt73p0Cgm1VkYqLtMhNk3K2bjNB9fSMELY6ZT3jGbCtpcJQGKzynGvPn1EU9hBTfO6klz
 Gk6URO/NrmhIjNO8Xb+teKRAuU1Iua+GEIQQ2sFlpA/Fgp70BcGIevGEJR3R6DPQYNjHPN2Jsu6
 Pk1KSRhVq7s4ruyjl42BKYaAuytJslISBn1k3pwS2brF5jb9cPUli2NJAEH2h5Q/rA9pH18KMNs
 mfL0TQl/qySxWtY+bi9r6V7z2AhlH0W3wwA93gcHckZcnfBTJ3GbXd5W1/jnuGh6eg3CbecvEqh
 ATxjlgVutO6QbdrwuH3KLs0sguSL9j3Pvopbf7HggrgVEz1tcIl4lANG6/j51zgcAH6UsirDvE6
 IpcxzxUiZUfovNjNMfw==
X-Proofpoint-ORIG-GUID: NomAl5vJurULOSIDgkSV--gAXd9M7icw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050060

On Fri, Nov 6, 2026 at 8:46=E2=80=AFAM Anna Maniscalco
<anna.maniscalco2000@gmail.com> wrote:
>
> Rework hangcheck code to work well toghether with preemption.
>
> Track the time a job has spent in a ring by storing timestamps of the
> `CP_ALWAYS_ON_CONTEXT` register at the beginning of a job and when
> switching rings as well as reading it back if the ring is currently
> active.
>
> Signed-off-by: Anna Maniscalco <anna.maniscalco2000@gmail.com>
> ---
> Ever since we added support for preemption hangcheck has been somewhat
> broken as it is not aware of multiple rings.
>
> In some cases it might not recognize that one ring is stuck if the gpu
> switches in and out of it.
>
> depends on https://lore.kernel.org/linux-arm-msm/20261102190010.720443-1-=
robin.clark@oss.qualcomm.com
> ---
> Changes in v3:
> - Addressed sashiko's feedback
> - Rebased on reworked IFPC disable series
> - Link to v2: https://patch.msgid.link/20261029-preemption_aware_hangchec=
k-v2-1-be0056e1f02d@gmail.com
>
> Changes in v2:
> - Various fixes
> - Fix interaction with IFPC by using OOB vote
> - Link to v1: https://lore.kernel.org/r/20250911-preemption_aware_hangche=
ck-v1-0-974819876819@gmail.com
>
> To: Rob Clark <robin.clark@oss.qualcomm.com>
> To: Sean Paul <sean@poorly.run>
> To: Konrad Dybcio <konradybcio@kernel.org>
> To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> To: Dmitry Baryshkov <lumag@kernel.org>
> To: Abhinav Kumar <abhinav.kumar@linux.dev>
> To: Jessica Zhang <jesszhan0024@gmail.com>
> To: Marijn Suijten <marijn.suijten@somainline.org>
> To: David Airlie <airlied@gmail.com>
> To: Simona Vetter <simona@ffwll.ch>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: dri-devel@lists.freedesktop.org
> Cc: freedreno@lists.freedesktop.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  drivers/gpu/drm/msm/adreno/a5xx_gpu.c     |  5 +--
>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c     |  6 +---
>  drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 54 +++++++++++++++++++++++--=
----
>  drivers/gpu/drm/msm/adreno/a6xx_gpu.h     |  1 +
>  drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 32 +++++++++++++-----
>  drivers/gpu/drm/msm/adreno/a8xx_gpu.c     | 12 ++-----
>  drivers/gpu/drm/msm/adreno/adreno_gpu.c   |  3 +-
>  drivers/gpu/drm/msm/msm_gpu.c             | 56 ++++++++++++++++++++++++-=
------
>  drivers/gpu/drm/msm/msm_gpu.h             | 11 ++++++
>  drivers/gpu/drm/msm/msm_ringbuffer.h      | 10 ++++++
>  10 files changed, 140 insertions(+), 50 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a5xx_gpu.c
> index 16c7335c4b1f..8800352455df 100644
> --- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
> @@ -1251,10 +1251,7 @@ static void a5xx_fault_detect_irq(struct msm_gpu *=
gpu)
>                 gpu_read64(gpu, REG_A5XX_CP_IB2_BASE),
>                 gpu_read(gpu, REG_A5XX_CP_IB2_BUFSZ));
>
> -       /* Turn off the hangcheck timer to keep it from bothering us */
> -       timer_delete(&gpu->hangcheck_timer);
> -
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
>  #define RBBM_ERROR_MASK \
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gmu.c
> index bba5468db42e..bcbe1b949217 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> @@ -28,11 +28,7 @@ static void a6xx_gmu_fault(struct a6xx_gmu *gmu)
>         /* FIXME: add a banner here */
>         gmu->hung =3D true;
>
> -       /* Turn off the hangcheck timer while we are resetting */
> -       timer_delete(&gpu->hangcheck_timer);
> -
> -       /* Queue the GPU handler because we need to treat this as a recov=
ery */
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
>  static irqreturn_t a6xx_gmu_irq(int irq, void *data)
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index 773c1727dd31..179e42119307 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> @@ -519,6 +519,9 @@ static void a7xx_submit(struct msm_gpu *gpu, struct m=
sm_gem_submit *submit)
>         get_stats_counter(ring, rbbm_perfctr_cp0, rbmemptr_stats(ring, in=
dex, cpcycles_start));
>         get_stats_counter(ring, cp_always_on_context, rbmemptr_stats(ring=
, index, alwayson_start));
>
> +       get_stats_counter(ring, cp_always_on_context,
> +               rbmemptr(ring, last_job_start_ctx));
> +
>         OUT_PKT7(ring, CP_THREAD_CONTROL, 1);
>         OUT_RING(ring, CP_SET_THREAD_BOTH);
>
> @@ -1474,8 +1477,11 @@ static int hw_init(struct msm_gpu *gpu)
>         /* Always come up on rb 0 */
>         a6xx_gpu->cur_ring =3D gpu->rb[0];
>
> -       for (i =3D 0; i < gpu->nr_rings; i++)
> +       for (i =3D 0; i < gpu->nr_rings; i++) {
>                 gpu->rb[i]->cur_ctx_seqno =3D 0;
> +               gpu->rb[i]->memptrs->last_job_start_ctx =3D 0;
> +               gpu->rb[i]->memptrs->last_active_ctxcycles =3D 0;
> +       }
>
>         /* Enable the SQE_to start the CP engine */
>         gpu_write(gpu, REG_A6XX_CP_SQE_CNTL, 1);
> @@ -1838,13 +1844,10 @@ static void a6xx_fault_detect_irq(struct msm_gpu =
*gpu)
>                 gpu_read64(gpu, REG_A6XX_CP_IB2_BASE),
>                 gpu_read(gpu, REG_A6XX_CP_IB2_REM_SIZE));
>
> -       /* Turn off the hangcheck timer to keep it from bothering us */
> -       timer_delete(&gpu->hangcheck_timer);
> -
>         /* Turn off interrupts to avoid triggering recovery again */
>         gpu_write(gpu, REG_A6XX_RBBM_INT_0_MASK, 0);
>
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
>  static void a7xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
> @@ -1861,11 +1864,8 @@ static void a7xx_sw_fuse_violation_irq(struct msm_=
gpu *gpu)
>          * to legacy blending.
>          */
>         if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
> -                     A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
> -               timer_delete(&gpu->hangcheck_timer);
> -
> -               kthread_queue_work(gpu->worker, &gpu->recover_work);
> -       }
> +                     A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
> +               msm_trigger_recovery(gpu);
>  }
>
>  static void a6xx_gpu_keepalive_vote(struct msm_gpu *gpu, bool on)
> @@ -2293,6 +2293,39 @@ static u64 a6xx_get_timestamp(struct msm_gpu *gpu)
>         return gpu_read64(gpu, REG_A6XX_CP_ALWAYS_ON_COUNTER);
>  }
>
> +static int a6xx_get_ctx_timestamp(struct msm_ringbuffer *ring, uint64_t =
*value)
> +{
> +       struct msm_gpu *gpu =3D ring->gpu;
> +       struct adreno_gpu *adreno_gpu =3D to_adreno_gpu(gpu);
> +       struct a6xx_gpu *a6xx_gpu =3D to_a6xx_gpu(adreno_gpu);
> +       int ret =3D 0;
> +
> +       /* Inhibit IFPC while accessing registers: */
> +       guard(ifpc_disable)(gpu);
> +
> +       /*
> +        * a6xx_gmu_set_oob cannot be called while holding a spinlock.
> +        * Limit the scope.
> +        */

I think this comment is left over from an earlier version?

> +       if (gpu->nr_rings =3D=3D 1) {
> +               guard(spinlock_irqsave)(&a6xx_gpu->eval_lock);
> +
> +               /*
> +                * Make sure the GMU keeps the GPU on while we read the r=
egister
> +                *
> +                * This should normally not be waking up the gpu since th=
e
> +                * hangcheck timer shouldn't fire when the gpu is idle.
> +                */
> +               if (a6xx_in_preempt(a6xx_gpu) || ring !=3D a6xx_gpu->cur_=
ring)
> +                       return -EBUSY;

ig the `if (gpu_nr_rings)` part is inverted?  Otherwise the reset of
this doesn't make sense

> +
> +               *value =3D gpu_read64(gpu, REG_A6XX_CP_ALWAYS_ON_CONTEXT)=
;
> +       } else
> +               *value =3D gpu_read64(gpu, REG_A6XX_CP_ALWAYS_ON_CONTEXT)=
;
> +
> +       return ret;
> +}
> +
>  static struct msm_ringbuffer *a6xx_active_ring(struct msm_gpu *gpu)
>  {
>         struct adreno_gpu *adreno_gpu =3D to_adreno_gpu(gpu);
> @@ -2892,6 +2925,7 @@ const struct adreno_gpu_funcs a7xx_gpu_funcs =3D {
>                 .progress =3D a6xx_progress,
>                 .ifpc_update =3D a6xx_gmu_ifpc_update,
>                 .perfcntr_configure =3D a6xx_perfcntr_configure,
> +               .get_ctx_timestamp =3D a6xx_get_ctx_timestamp,
>         },
>         .init =3D a6xx_gpu_init,
>         .get_timestamp =3D a6xx_gmu_get_timestamp,
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.h
> index c0d7ca0969e1..36cf6d7f3d44 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
> @@ -105,6 +105,7 @@ struct a6xx_gpu {
>         struct drm_gem_object *preempt_postamble_bo;
>         void *preempt_postamble_ptr;
>         uint64_t preempt_postamble_iova;
> +       uint64_t preempt_postamble_cntreset_end;
>         uint64_t preempt_postamble_len;
>         bool postamble_enabled;
>
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/=
msm/adreno/a6xx_preempt.c
> index 1e599d4ddea1..e85a4d0e9257 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> @@ -21,14 +21,18 @@ static void a6xx_preempt_timer(struct timer_list *t)
>                 return;
>
>         dev_err(dev->dev, "%s: preemption timed out\n", gpu->name);
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
> -static void preempt_prepare_postamble(struct a6xx_gpu *a6xx_gpu)
> +static void preempt_prepare_postamble(struct a6xx_gpu *a6xx_gpu, struct =
msm_ringbuffer *ring)
>  {
>         u32 *postamble =3D a6xx_gpu->preempt_postamble_ptr;
> +       uint64_t last_active_ctxcycles =3D 0;
>         u32 count =3D 0;
>
> +       if (ring)
> +               last_active_ctxcycles =3D rbmemptr(ring, last_active_ctxc=
ycles);
> +
>         postamble[count++] =3D PKT7(CP_REG_RMW, 3);
>         postamble[count++] =3D REG_A6XX_RBBM_PERFCTR_SRAM_INIT_CMD;
>         postamble[count++] =3D 0;
> @@ -43,6 +47,17 @@ static void preempt_prepare_postamble(struct a6xx_gpu =
*a6xx_gpu)
>         postamble[count++] =3D CP_WAIT_REG_MEM_4_MASK(0x1);
>         postamble[count++] =3D CP_WAIT_REG_MEM_5_DELAY_LOOP_CYCLES(0);
>
> +       a6xx_gpu->preempt_postamble_cntreset_end =3D count;
> +
> +       if (last_active_ctxcycles) {
> +               postamble[count++] =3D PKT7(ring ? CP_REG_TO_MEM : CP_NOP=
, 3);
> +               postamble[count++] =3D CP_REG_TO_MEM_0_REG(REG_A6XX_CP_AL=
WAYS_ON_CONTEXT) |
> +                       CP_REG_TO_MEM_0_CNT(2) |
> +                       CP_REG_TO_MEM_0_IS_64B;
> +               postamble[count++] =3D lower_32_bits(last_active_ctxcycle=
s);
> +               postamble[count++] =3D upper_32_bits(last_active_ctxcycle=
s);
> +       }
> +
>         a6xx_gpu->preempt_postamble_len =3D count;
>
>         a6xx_gpu->postamble_enabled =3D true;
> @@ -54,9 +69,9 @@ static void preempt_disable_postamble(struct a6xx_gpu *=
a6xx_gpu)
>
>         /*
>          * Disable the postamble by replacing the first packet header wit=
h a NOP
> -        * that covers the whole buffer.
> +        * that skips the counters reset part.
>          */
> -       *postamble =3D PKT7(CP_NOP, (a6xx_gpu->preempt_postamble_len - 1)=
);
> +       *postamble =3D PKT7(CP_NOP, (a6xx_gpu->preempt_postamble_cntreset=
_end - 1));
>
>         a6xx_gpu->postamble_enabled =3D false;
>  }
> @@ -263,10 +278,9 @@ void a6xx_preempt_trigger(struct msm_gpu *gpu)
>         /* Enable or disable postamble as needed */
>         sysprof =3D msm_gpu_sysprof_no_perfcntr_zap(gpu);
>
> -       if (!sysprof && !a6xx_gpu->postamble_enabled)
> -               preempt_prepare_postamble(a6xx_gpu);
> -
> -       if (sysprof && a6xx_gpu->postamble_enabled)
> +       if (!sysprof)
> +               preempt_prepare_postamble(a6xx_gpu, ring);
> +       else
>                 preempt_disable_postamble(a6xx_gpu);
>
>         /* Set the preemption state to triggered */
> @@ -382,7 +396,7 @@ void a6xx_preempt_init(struct msm_gpu *gpu)
>         if (IS_ERR(a6xx_gpu->preempt_postamble_ptr))
>                 goto fail;
>
> -       preempt_prepare_postamble(a6xx_gpu);
> +       preempt_prepare_postamble(a6xx_gpu, NULL);
>
>         timer_setup(&a6xx_gpu->preempt_timer, a6xx_preempt_timer, 0);
>
> diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a8xx_gpu.c
> index b6250a2bd113..f83de4de8b35 100644
> --- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
> @@ -1184,10 +1184,7 @@ static void a8xx_fault_detect_irq(struct msm_gpu *=
gpu)
>         a8xx_aperture_release(gpu, flags);
>         a8xx_aperture_clear(gpu);
>
> -       /* Turn off the hangcheck timer to keep it from bothering us */
> -       timer_delete(&gpu->hangcheck_timer);
> -
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
>  static void a8xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
> @@ -1204,11 +1201,8 @@ static void a8xx_sw_fuse_violation_irq(struct msm_=
gpu *gpu)
>          * to legacy blending.
>          */
>         if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
> -                     A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
> -               timer_delete(&gpu->hangcheck_timer);
> -
> -               kthread_queue_work(gpu->worker, &gpu->recover_work);
> -       }
> +                     A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
> +               msm_trigger_recovery(gpu);
>  }
>
>  irqreturn_t a8xx_irq(struct msm_gpu *gpu)
> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/ms=
m/adreno/adreno_gpu.c
> index dadfe4c69438..9218fc567144 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> @@ -335,7 +335,8 @@ int adreno_fault_handler(struct msm_gpu *gpu, unsigne=
d long iova, int flags,
>                 struct msm_gpu_fault_info fault_info =3D {};
>
>                 /* Turn off the hangcheck timer to keep it from bothering=
 us */
> -               timer_delete(&gpu->hangcheck_timer);
> +               for (int i =3D 0; i < gpu->nr_rings; i++)
> +                       timer_delete(&gpu->rb[i]->hangcheck_timer);
>
>                 /* Let any concurrent GMU transactions know that the MMU =
may be
>                  * blocked for a while and they should wait on us.
> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.=
c
> index 8ed395cc69f5..5232305de58a 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c
> @@ -467,7 +467,9 @@ static void recover_worker(struct kthread_work *work)
>         struct drm_device *dev =3D gpu->dev;
>         struct msm_drm_private *priv =3D dev->dev_private;
>         struct msm_gem_submit *submit;
> -       struct msm_ringbuffer *cur_ring =3D gpu->funcs->active_ring(gpu);
> +       struct msm_ringbuffer *cur_ring =3D gpu->hung_ring ?
> +               gpu->hung_ring : gpu->funcs->active_ring(gpu);
> +       gpu->hung_ring =3D NULL;
>         char *comm =3D NULL, *cmd =3D NULL;
>         unsigned int noreclaim_flag;
>         struct task_struct *task;
> @@ -629,11 +631,11 @@ void msm_gpu_fault_crashstate_capture(struct msm_gp=
u *gpu, struct msm_gpu_fault_
>         mutex_unlock(&gpu->lock);
>  }
>
> -static void hangcheck_timer_reset(struct msm_gpu *gpu)
> +static void hangcheck_ring_timer_reset(struct msm_gpu *gpu, struct msm_r=
ingbuffer *ring)
>  {
>         struct msm_drm_private *priv =3D gpu->dev->dev_private;
> -       mod_timer(&gpu->hangcheck_timer,
> -                       round_jiffies_up(jiffies + msecs_to_jiffies(priv-=
>hangcheck_period)));
> +       mod_timer(&ring->hangcheck_timer,
> +                         round_jiffies_up(jiffies + msecs_to_jiffies(pri=
v->hangcheck_period)));
>  }
>
>  static bool made_progress(struct msm_gpu *gpu, struct msm_ringbuffer *ri=
ng)
> @@ -651,11 +653,31 @@ static bool made_progress(struct msm_gpu *gpu, stru=
ct msm_ringbuffer *ring)
>         return true;
>  }
>
> -static void hangcheck_handler(struct timer_list *t)
> +static bool check_ring_timeout(struct msm_ringbuffer *ring, unsigned lon=
g timeout)
> +{
> +       struct msm_gpu *gpu =3D ring->gpu;
> +       u64 start, end;
> +
> +       if (!gpu->funcs->get_ctx_timestamp)
> +               return !made_progress(gpu, ring);
> +
> +       start =3D ring->memptrs->last_job_start_ctx;
> +
> +       if (gpu->funcs->get_ctx_timestamp(ring, &end))
> +               end =3D ring->memptrs->last_active_ctxcycles;
> +
> +       if (end >=3D start)
> +               return (end - start) > timeout;
> +       else
> +               return false;
> +}
> +
> +static void hangcheck_worker(struct kthread_work *work)
>  {
> -       struct msm_gpu *gpu =3D timer_container_of(gpu, t, hangcheck_time=
r);
> +       struct msm_ringbuffer *ring =3D container_of(work, struct msm_rin=
gbuffer, hangcheck_work);
> +       struct msm_gpu *gpu =3D ring->gpu;
> +       struct msm_drm_private *priv =3D gpu->dev->dev_private;
>         struct drm_device *dev =3D gpu->dev;
> -       struct msm_ringbuffer *ring =3D gpu->funcs->active_ring(gpu);
>         uint32_t fence =3D ring->memptrs->fence;
>
>         if (fence !=3D ring->hangcheck_fence) {
> @@ -663,7 +685,7 @@ static void hangcheck_handler(struct timer_list *t)
>                 ring->hangcheck_fence =3D fence;
>                 ring->hangcheck_progress_retries =3D 0;
>         } else if (fence_before(fence, ring->fctx->last_fence) &&
> -                       !made_progress(gpu, ring)) {
> +                       check_ring_timeout(ring, priv->hangcheck_period *=
 19200)) {
>                 /* no progress and not done.. hung! */
>                 ring->hangcheck_fence =3D fence;
>                 ring->hangcheck_progress_retries =3D 0;
> @@ -674,17 +696,26 @@ static void hangcheck_handler(struct timer_list *t)
>                 DRM_DEV_ERROR(dev->dev, "%s:     submitted fence: %u\n",
>                                 gpu->name, ring->fctx->last_fence);
>
> +               gpu->hung_ring =3D ring;
>                 kthread_queue_work(gpu->worker, &gpu->recover_work);
>         }
>
>         /* if still more pending work, reset the hangcheck timer: */
>         if (fence_after(ring->fctx->last_fence, ring->hangcheck_fence))
> -               hangcheck_timer_reset(gpu);
> +               hangcheck_ring_timer_reset(gpu, ring);
>
>         /* workaround for missing irq: */
>         msm_gpu_retire(gpu);
>  }
>
> +static void hangcheck_handler(struct timer_list *t)
> +{
> +       struct msm_ringbuffer *ring =3D timer_container_of(ring, t, hangc=
heck_timer);
> +       struct msm_gpu *gpu =3D ring->gpu;
> +
> +       kthread_queue_work(gpu->worker, &ring->hangcheck_work);
> +}
> +
>  /*
>   * Cmdstream submission/retirement:
>   */
> @@ -826,7 +857,7 @@ void msm_gpu_submit(struct msm_gpu *gpu, struct msm_g=
em_submit *submit)
>         submit->ring->cur_ctx_seqno =3D submit->queue->ctx->seqno;
>
>         pm_runtime_put(&gpu->pdev->dev);
> -       hangcheck_timer_reset(gpu);
> +       hangcheck_ring_timer_reset(gpu, submit->ring);
>  }
>
>  /*
> @@ -923,8 +954,6 @@ int msm_gpu_init(struct drm_device *drm, struct platf=
orm_device *pdev,
>         if (funcs->progress)
>                 priv->hangcheck_period /=3D 2;
>
> -       timer_setup(&gpu->hangcheck_timer, hangcheck_handler, 0);
> -
>         /* Map registers: */
>         gpu->mmio =3D msm_ioremap(pdev, config->ioname);
>         if (IS_ERR(gpu->mmio)) {
> @@ -1006,6 +1035,9 @@ int msm_gpu_init(struct drm_device *drm, struct pla=
tform_device *pdev,
>                         goto fail;
>                 }
>
> +               timer_setup(&gpu->rb[i]->hangcheck_timer, hangcheck_handl=
er, 0);
> +               kthread_init_work(&gpu->rb[i]->hangcheck_work, hangcheck_=
worker);
> +
>                 memptrs +=3D sizeof(struct msm_rbmemptrs);
>                 memptrs_iova +=3D sizeof(struct msm_rbmemptrs);
>         }
> diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.=
h
> index e7912d2180a5..ae83e5059eea 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.h
> +++ b/drivers/gpu/drm/msm/msm_gpu.h
> @@ -101,6 +101,7 @@ struct msm_gpu_funcs {
>
>         /* Flush perfcntrs before reading (optional): */
>         void (*perfcntr_flush)(struct msm_gpu *gpu);
> +       int (*get_ctx_timestamp)(struct msm_ringbuffer *ring, uint64_t *v=
alue);
>  };
>
>  /* Additional state for iommu faults: */
> @@ -249,6 +250,8 @@ struct msm_gpu {
>         /* work for handling GPU recovery: */
>         struct kthread_work recover_work;
>
> +       struct msm_ringbuffer *hung_ring;
> +
>         /** retire_event: notified when submits are retired: */
>         wait_queue_head_t retire_event;
>
> @@ -816,6 +819,14 @@ static inline void msm_gpu_crashstate_put(struct msm=
_gpu *gpu)
>         mutex_unlock(&gpu->lock);
>  }
>
> +static inline void msm_trigger_recovery(struct msm_gpu *gpu)
> +{
> +       for (int i =3D 0; i < gpu->nr_rings; i++)
> +               timer_delete(&gpu->rb[i]->hangcheck_timer);
> +
> +       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +}

It would be nice to split out introduction of helpers like this into a
separate patch to reduce the noise in the main patch

BR,
-R

> +
>  void msm_gpu_fault_crashstate_capture(struct msm_gpu *gpu, struct msm_gp=
u_fault_info *fault_info);
>
>  /*
> diff --git a/drivers/gpu/drm/msm/msm_ringbuffer.h b/drivers/gpu/drm/msm/m=
sm_ringbuffer.h
> index 0bfb6b0f42fa..6209c2fd3e67 100644
> --- a/drivers/gpu/drm/msm/msm_ringbuffer.h
> +++ b/drivers/gpu/drm/msm/msm_ringbuffer.h
> @@ -39,6 +39,9 @@ struct msm_rbmemptrs {
>         volatile u32 context_idr;
>
>         volatile u32 perfcntr_fence;
> +
> +       volatile u64 last_job_start_ctx;
> +       volatile u64 last_active_ctxcycles;
>  };
>
>  struct msm_cp_state {
> @@ -77,6 +80,13 @@ struct msm_ringbuffer {
>         uint64_t memptrs_iova;
>         struct msm_fence_context *fctx;
>
> +       /* Hang and Inactivity Detection:
> +        */
> +       struct timer_list hangcheck_timer;
> +
> +       /* work for handling GPU hangcheck: */
> +       struct kthread_work hangcheck_work;
> +
>         /**
>          * hangcheck_progress_retries:
>          *
>
> ---
> base-commit: 446a86f7c96426b3f9f7d23d239c95cf9dd95ffe
> change-id: 20250911-preemption_aware_hangcheck-8b9b3708efcc
>
> Best regards,
> --
> Anna Maniscalco <anna.maniscalco2000@gmail.com>
>
