Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249416;
	b=Eilh/Xe8POoKQlThW/+oY0Et2YDsPMQLtrYE/TFoxqa0PKnq5IfrxtjtuLAsiH249blG
	 a5zyQK+fFzBOahKSSuRklH5rI8YuKezOIKqJ34e/PCuWACWPybKN+zzJn3lreB1IjAda3
	 qJe5UgYTu2p3DoUu9VQwYou5g2TK9HGKspezHRxZHtJ2XJY2xnP7H2MQcMOv1/Q8zrPUM
	 0M4SFlhnXayqrxlJLK6FP7juTjUi9DRzMfsSa/C3dvCb5su6DF+JJ/pMSqSdYFIkQPIxF
	 wuNjz3O/X9xoPnofHk1oX/vU4RR3flQxspxwBp0fcsBXClviIEmah0UYJzv44nFss+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249416;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=;
	b=LD9HMyjVHSTyd03RN7EOMlcx83CW1xRwemO+wwHXB/h8ALHq/i5Go633KUeumJCTMoxJ
	 ESUPzmR2iAsEWzKyF5/LiM2Cbql4t8uTV0Goyzil68vK5d5spqmIVnyV317oO9xrnng7f
	 nGdn45HNeWCRyGkuHJ+aj9VuQpY9BIqSIO9cUTX7TtRQ+qwJcOcRU1s7oqAA6LwcGTjrN
	 chJkDOL2A1nhSrfvXL/Pw7luXlFcFSvmlfvlnQ2Tb/LfZ5SBCwwD2BW+shGUYe6CZ2gVk
	 bZCEKgfXECURS1TPSro1lWvgGd46Q1MDP8XXRT9IIaggmfh2YjtJ3AtztpzvUQNTYIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB4bR7eB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+wjm2RN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E359606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E359606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB4bR7eB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+wjm2RN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHYvv1966680
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=; b=WB4bR7eBlBJtbV3I
	j+/hVxkheY6xozWDlVrKL6Zik7oiVAXpSVm46IiDDRucCMb6XUQWbxXI1skHUBz+
	YLhCamGjcSPXUHq/PomfJr0EqDsHMfJQcZyi1lElDE4f/o0/wAeZk87sakGgAKOD
	eHHHgE6F+s38089yumBxRoaA8Q8J3HGvA82HimiFQ4OS6CMY4eCBCuGQR8sjpKWP
	uuppxFVd3+HGxcWJZOrt9PNmOaztfwX4k085JSdOwJy0JF3bInBSnfL+NPtCIhdY
	3ZqhGMzCdibXP7TbyA/UuFL5vcvPH2hgNBo8/52SbnbBhBIORWvdvkh0n0ailfmU
	EeaMFw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8jx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:56:55 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-920fc1d3ee1so7796706d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249414; x=1797854214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=;
        b=B+wjm2RNE9g1+/bdiIrsOM61NVPjaXvrQP0cf2HN9QJxDxFERX0NXuU2vYoH0pUpfZ
         1cd2HJtVPpFUwhYOk6gXf6KYn9CcBvQrM0zBhgbS6wrubvlUc/YvsbZF8lfTkneHUDL9
         lxcAjQ95EYv+YUh0NB8AiuwMC+H+hr9yzVHhisW/+O/LeQKIHLZvyiDhyzWYKkEVmTu9
         5FaC/yQG/Cqyi2mK9y/xoUrF3t8UugdobTxO4zWlVbEPPH32MGb9lsZnRQIDAWNQaS+q
         pSQPiOPamhnBpm+RUCYC/6Ysy5MJsfdDeKD9EbsgUAm7ZmgwjsMKzDU2KmIXSi6iSy1m
         yokQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249414; x=1797854214;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=;
        b=TpBTrUxDyKzB7JYpYSocfCNL+HXYQs0D2Saw29JgB8AIAOmPxa/zzLAug8PblgyHlN
         HjeshopuqZbEFw+H0mkqHSudbJhHMBJpz22JVKBuLNaNpVYlD9XkIRQIVOQBWEltwJAW
         oFWL2TfPZ0FwUzbbQkuGzjD6t6HpRhUOD7W01HskPQA58ftl0s7+DLLQcibH/yqihmNo
         dx70M9BivdpaIcNZMU3Cny0+mo3gA43FBbJq+U4Z99z+5IxxeK4U0oWJin6qNA2T9YMX
         okt4wpWxq7RVzPn3nYMmDjPMRb5fRIqQj2xnIDZnuLBwo3kr5DF6yvuPwVJb8YB3sAam
         TyLg==
X-Forwarded-Encrypted: i=1; AL+hErGK3yMSCvUhLSRW5iztfEQOfjLBlU7aJuBOIsI+G3Eb+z8a95Hz9J9qxWOdiNmwC2yfRyjfjtYCnGU9PJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuityIB35qVT/gLsQ3difCa4sotBQy4FUNlPnJms+VGCDtRhRQ
	8C1mFi48UxbS/vudoxEzUIhDl35wvt2LK1HnCAO+hwaiWfqdmN5DjlfJQBAR/aAxhdInhGG5LVp
	b397t7A/49SviGp/hmOBSzRMRY7mgDOt4C9wyyxBm+gUADNzr5N4QB8A1L3iHkDXjGd4=
X-Gm-Gg: AZFdTZd01KBOj6JVW7uCdiArKfvm5nIh7WhNtolCSSR/osPZ5ojrOXXSwevjx7RIXw/
	4BdnfWgPug/OdOKmhBskoPrDrJtSWc8uF8WMb76pjmNAdLkzvxIeS0NwqUHXiE27GwQQcA25srU
	R0nGieaZ6DoAotzvfKz4Xx1DxgjDX8kT4hKKDXjCrSyHNZJzCgbFqQZCbB9g9tl8cVg5hq3T5+C
	m+GtilXa6hAldyrOJYoTRFmWzsZE9zaqbqUyjEKUfyt7yefgjbBgW20oAMpOycRzFeIJlzH5Msk
	gK3luM8tJmGqW5e21mQ0e1qr5QsNiXL8E/6HBrGUhIJn/csNZ1y1uXfcM0N0Gf3us0+3/KFJSVC
	7pP02XTiC3fJOIN0u+NtdzkxAodFdWNuXw73RCOdq5AS5E0sS6Os0GFkfnhLzoSdrjHWoriA=
X-Received: by 2002:a05:6214:21c1:b0:923:c21e:5b1c with SMTP id 6a1803df08f44-923f3e3cb5cmr195454636d6.5.1797249414059;
        Mon, 14 Dec 2026 03:56:54 -0800 (PST)
X-Received: by 2002:a05:6214:21c1:b0:923:c21e:5b1c with SMTP id 6a1803df08f44-923f3e3cb5cmr195453816d6.5.1797249413481;
        Mon, 14 Dec 2026 03:56:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b1f4sm1897253a12.9.2026.12.14.03.56.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:56:52 -0800 (PST)
Message-ID: <2604a490-fe43-40c3-b446-9b13c2acbb76@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:56:50 +0100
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
Subject: Re: [PATCH 4/5] drm/msm/adreno: Add speedbins for A660 GPU
To: Demeter Barna <me@fromdisposition.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
References: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
 <20261105-b4-sm8350-gpu-v1-4-a7175cdd6512@fromdisposition.org>
 <56ac1346-3164-4418-a00a-168323787535@oss.qualcomm.com>
 <9bb065d6e969a550eec543cc888d1bfb@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <9bb065d6e969a550eec543cc888d1bfb@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXzraDWq0WSYv7
 fqtAE/82/bCWQWAZZYd7cPJDcQd62p2I4IvQ3CPRGklxLtAev9UVxqbKeiBaQSRYVYuiCaXclZ/
 bHHHLhuQ39cWvtA1KYfNsm/2oZsD+E95Rcdj+Pu0BEwqsjg6EO8IfKhrT/71RYPnR7u3jhpw1qD
 dLTy0Z8BUIRBo8DtW1hdZPdyqDkBAQS91ycHZSLxBpYX2HryJWfzVqfFq1GUrbZBeyZFhrGG6t9
 Kon/vKg53dVoYqspWGttW0indbr0L5YkQ6/8aYiFw/qjkLAq5E3NO+o+qxyB79o3zJs4nqe+28g
 Xjk/2+yQ87t8SjjNj/ocrzPW3PwKdOWePmq/BuJ7PrVLfptlpD7Ih4jU5ZV58aS4Scg4Fc/YHvC
 d1CSr5r1/MI715SF7G2DIxJ8uyccMMvN7Ecmd3I7JYGGBlesoKfsLy0XdHw8PFtM3R018NajzGs
 OL9Zon1cA8PIYwL5Tug==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fd987 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=cOfL_LdV7U9gyIxE0UgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: odqt9_w4v3HV2eb9piCpWsOEyWkLf4NY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX/GShfQ9MMBqA
 jer/cb/l30yxyDgXJA90GqsK+gP4UCllU8glvaon8kUEGU8zK962PIlbvgBbaUDMaGs5D3LMHU3
 K4m5DCOovPqnHX+K5NNjlvVtArxNCUY=
X-Proofpoint-GUID: odqt9_w4v3HV2eb9piCpWsOEyWkLf4NY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140047

On 11/27/26 1:23 AM, Demeter Barna wrote:
> On 2026-11-26 14:29, Konrad Dybcio wrote:
>> I only see at most 2 bins, what's your source?
> 
> The downstream devicetree. The one on my device (from
> lahaina-v2-gpu.dtsi) has two as well, 900 and 840 MHz, and my unit
> reads fuse 1.
> 
> The 738 MHz one I took from a newer copy of the same file, where there
> is a third table for speed-bin 4, for example in what OnePlus publishes
> for the OnePlus 9 on Android 14:
> 
> https://github.com/OnePlusOSS/android_kernel_modules_and_devicetree_oneplus_sm8350/blob/oneplus/sm8350_u_14.0.0_oneplus9/vendor/qcom/proprietary/devicetree/qcom/lahaina-v2-gpu.dtsi#L903

Got it, thanks

Konrad
