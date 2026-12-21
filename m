Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853848;
	b=DYzjtWKLyJHRl1XFclPZjpNKbW17sTr6QKjBAXnpBjWaFPHKPvHtrRojp7oPTElL4Br9
	 terosT7LOfwPQErd1A6hTzfInnOC1FChtEM0dRW+036WcfdfjtamFY9uBV+yEJxe/sLgk
	 n0d1e5kcEyL+2e0YWtLAadiqe9bSV/twexjf5RZGAQ/FYieHhQlEnvV5NFo/FbLjsTK7z
	 FtTaxXMc/3KBFILd3UPXbhCbJc7MAa+t0xen39QVHo8ILjGx40GjhfSzxD3mNcmBGy2J/
	 LkZhxoeNomWYMkJKtaZwdKVfddGIXyhGtMuIf+m7zhPilahzc+KP/oB1qPgsYKIYohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853848;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=;
	b=MEuz9J+/4ybxFOEzSE3GcDgbRQ4Znqg7kyQH03QdTcIAzGYsIHocIBmFmW5akVMHrZ7z
	 l4j6jZa4uwBc7jDH2S+1b2N9V5VFHW252AV0pUTCca4BqSbYrwiBC712hKpu3hIlvDSW5
	 jkrRi8+GxnPAIohUbz0hRyBheNz3LtrmSrK8Z7T2uSD/00mxyhNE4OBP+O2h1y4poPNGf
	 MjA+FJbzq4TfXOZaUkJXK+SHK3FwyVolxmqm9lv6cn/wfx8eZt1SZ/wbP59uASO0SldqI
	 L0O334a8Dk/5L8aQq9E3glAbr7ID8RArSHuSB3MpocUXKjPvyQSNIhzxYIQqTwCiEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmrWR3ad;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hyFkjVRn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BDC606A686
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BDC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmrWR3ad;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hyFkjVRn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVCIs4068192
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=; b=lmrWR3adB2JCL2g9
	zBanT5ieOpHd3kI8Rff3PaHJL5NSRFTg4iQw9p8LKFpYgIxk+/d3q2PWkWIYLo3y
	5Zg2eOl9Ha3vcYOgeB2NJ2UXJTQiJC5NJOeztThlwtGvfSkjxK+hBuKSK/Fo2i2a
	mQAWJEKmH+omi9DFeCh9o6HPwS7sDBI2pG8vCptGJ6sSzsb/UalsnPOipq4/1l8g
	pTGZmVzPcUGISKVmmY/SfTZECSLUtRTlbQpO/97DjDXLYAKdGSlZYcZ7WPSD3xoS
	nr2NGslPQtba+9BwmM6gZSyQc5ewHAuEUfHkE6zS74kFDmxvISvEdEBk54DfcXVj
	AVOdxQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6s6bm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:50:46 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92492f10849so1199576d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797853846; x=1798458646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=;
        b=hyFkjVRnWdJ6cKyeagg7DK9AH577CoNOQjcLHsE/RsykAtFjoytr4z1ZCEE5AjdZoV
         lc3SUbCdBQQsOIYdglhhpXX7ulNH/ryP6tS7/Yqpp3xgIE9l9g5ZWwoTqpKq9HpqPfXs
         CipBkilIxhkSYazGzee7/dEYcV5Mloe9jGkutuQW16rj/TJ4H/4MAUo8v7Gt75QaU9Tp
         FSboqG3jmTkwaAQGL8JgRQrl/0Az/fKOv0OjdkLlh4GU8U0Z1mTh9rOQcRmAEmyv/+On
         MNBZ8FnGbYKnjfnWFUgZYawYZhQtDcSRrP/Spui4yfI8YSTGsQMLOyhwGW6o3P20EbTr
         OQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853846; x=1798458646;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=;
        b=zde2CeLk27Ny4WsLmCsDGcuLjk011cdv0aO31idizNB6WJcT0DSo+T8L+zr8ugDumR
         Rzt2xCX/AcDQPBtAxIgMpCeZPWvMWfd2TYaJJVY16oheoRJxcBC1zpg5CEXoxzXWqW2S
         Dj5XttCnPHSA2y0kBsBLx6rfvV4ECn4ug71Nm8KpaO/bw0ngCi9azdSr0XUVwQNRz8c6
         c8lS1Uk7WwGfRsNKQSEs1wL6hipOFauMYRtPUAd3kg86cUw7SpnQf05E8psiSoqLLh14
         edP1GgWASsKNwDtHtLrviibknfq1vjm5pdVX/LmQVl9ritCAo9pWDvuLYsu8LpuFzCH8
         Ya8w==
X-Forwarded-Encrypted: i=1; AL+hErF372vcznlJCp5KDdTQLq1gLyc2H4cDihtjGHRXH/qK0+K1AA4pkTno1dQDvUCP5keT6vjzRBzRb4iQj/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnOIcqAX5ojTxi0WQ+v78QC3ea4PgR6j44f/V2CO6WmftZ5GFg
	hZ46Pdae/Ocb7LXBMhDFeIPgmP3mQdTJWkZ4RJypCUfF/VAV5eUHvkkSNFS6nIhDxVibwd+dvYY
	1LXjQhtoDrP6oX8u0EZ9ohnM18R+WQX9e6MCf7e/B2U5qd5RXzTufl10eEpcrHOA1PEc=
X-Gm-Gg: AZFdTZfcfXw2I/goOXtGlbiyZ0Z0WHe5jaTh8XUQuoVCnutJ/rI+xqlDAJ3IlZPIEpy
	lqj00b06BQHsFkajn+xdn/GCwAoQWHmFTdms+d8zTzzSjaQY5KTjzPBXr7wdPP9OG2dxJjmDFmx
	+ZEeLoNx4/ccRIIEsBaZ+T3sbtBMT7mU/dBTLc7PHKfXbCVG/GU32B84QMrfJf0JZlw493ZjEeA
	oAyMNyAT/EUuu6+0wS7iBgMPWu2uT6H9PyLl6bFGNXrd/QoztvW8qoPpgCQXAzZ0Xv8hsBDuXfR
	fZhw7T6X04xUhVyO6OBG9pQfTSxBPum5RqYMPWwMazOdlwwruU0RzSukMx4QEzn6rd4/yX65gRy
	og4nIhZ8k5RK3AFOqAZpr9007qwh011xTLipUHO4LJ3BeI9pw5iDnm0rXddHGJ08HmY83RnelXg
	9Zc7LQBw==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr57304761cf.5.1797853845882;
        Mon, 21 Dec 2026 03:50:45 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr57304471cf.5.1797853845431;
        Mon, 21 Dec 2026 03:50:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm164675766b.83.2026.12.21.03.50.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:50:44 -0800 (PST)
Message-ID: <fae6c7a3-c438-45a5-a941-e7bdf3155be9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:50:42 +0100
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
Subject: Re: [PATCH] drm/msm/a6xx: clear initial bandwidth vote on GMU resume
 failure
To: Nicola Nicodemo <nicola084@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261221111526.12324-1-nicola084@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221111526.12324-1-nicola084@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXzqWUmVJMnAn9
 +yFodCnZS7jvApo93A0qT5WGOFzgXdBy8LYjWIo+QNCYJFzSbTtsD36r2NnOXInQZrsxp12JeCP
 hHAq4ExJ0k0tjC58/8wwby09Ad9Psp8=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b291296 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=KWrv1P_FxH310fcWyUIA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: RsrQx2PMmZWbNq0h7zSZ_ND2wmYOc6Vp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX7TJLhk9LuRKw
 KrpCm89g2fyyHqeOpedq3X+hxMnxtecn7x9fhCKn1tgRRSOpmjFP7IUhbiFkGAAqnj1Ybo3q/7x
 4/shstTVQ91E0WQv2g0o+nc/vmYhQ7UxJpRE4WsMpfKFWjMTZzUpQabq5qWzuJyZLLStEKL4qDd
 kbon1cPE2f7mwXJdfwcxVaj0plLaQCb547QvgdLkS6HOVBREfGN5O5OlOYgmIsQH/mcmbquZ9zA
 rD2qI9Q9hM4hNFcpo/atRhRMJLPoKRUdVlhjhFx36DwNqYHDtmr7fOcf+pPZBtkx/w7PwRDYq//
 6pcjatQ0ss18sGevsJn+0+9TEUK95bgPhOY1fXV93YHZlUxaHYStNg7IQfK1KhNeEEu2RHc9hCy
 RlyjZq4v8cniL/wBH/WJzoVa9PbKzCL4ppqEMiSFnVkswALEn+c0QaLZiYu0cR1E0TCD31eXHTO
 t3w5eO2KWU3r3r3Yjlw==
X-Proofpoint-GUID: RsrQx2PMmZWbNq0h7zSZ_ND2wmYOc6Vp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 12:15 PM, Nicola Nicodemo wrote:
> a6xx_gmu_resume() calls a6xx_gmu_set_initial_bw() to place an APSS
> interconnect vote via dev_pm_opp_set_opp() before booting the GMU
> firmware. If a6xx_gmu_fw_start() or a6xx_hfi_start() subsequently
> fails and jumps to disable_irq, a6xx_gmu_pm_resume() returns the error
> directly without calling a6xx_gmu_stop(), leaving the boot bandwidth
> vote pinned.
> 
> Clear the vote with dev_pm_opp_set_opp(&gpu->pdev->dev, NULL) in the
> disable_irq error path of a6xx_gmu_resume(), matching a6xx_gmu_stop().
> 
> Fixes: fcf9d0b7d2f5 ("drm/msm/a6xx: Add support for an interconnect path")
> Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
