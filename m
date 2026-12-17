Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529274;
	b=1aQl6YOjbP9oMvlAjs8i96EhWpjUfQsTFV4lsZm9+vBjOJ4vJxp0KftJtC7HGEOSwphK
	 gjPgieiK5X+pz3d83h0o3xNxjBz2m31srVofgsTT/ovDQe6jfsK6F/U8sA1N1nx6mpHde
	 /aZZ+aQW/hwIOGFm6x7z1p5f56iRRbRACbFVr3qFJhG+KAjYKy5ET+774iVRB9WjpQTzK
	 yFynBYgpQx/vinbR2QQsGbniTT/ajJ+thnFKrGSUT/Sqs8rUieujnnu7ozh4yRQ7M5pdO
	 7xtofxzJfnXmRLpe5o+ySLadO13+LB6J+pSLB4FKkEI+vDlcLU0mfo11Y1r8ZtjmH+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2vEDDMbMdX7g96KJKDAe7bPIAPW4hQI5H7zzsRUMJlM=;
	b=P+/LV5h4eSylWpVl4XNyLu32XRogVVRTH2BJyRtiP8kINezXlC82IEFt/R1XNX5LMg0S
	 eHto6jAgwMC5P+2q3ioMCG4dUdLDkvPR0vTHGYgvKn2ISUmTmOmxUFhfY1oOR8ytc2Gvh
	 Di7+NB0T3LKwbmY5Kd/HEOM+gvSuMj1OzSXB3Yt2JnJy/hOLmP1II/CF+t08WnIA6N8De
	 tiNRuIUTEb43RJepQNCZznXt0ukQD8VkYY8ae61k/c7XHwP5L4Wu79Za4ZV5aDRWiaxvp
	 NDkLNklATx1JHQXFNaH+tzdktx7tAunDv9g/h+Jf0R6PnXUDiLTb4RcQCAJXUcvqfMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OyiutLDi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCi0fyvG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFED606A6A5
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFED606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OyiutLDi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCi0fyvG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8beW1801426
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:41:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2vEDDMbMdX7g96KJKDAe7bPIAPW4hQI5H7zzsRUMJlM=; b=OyiutLDi2vbychKD
	UklM9BAlKav2zfp6ZQ2khx5h6ewVy/y+FTwG6Lq0xikaLAMz3ajz97b8AXRyHRCJ
	dlSsw+nvxhkzcIN/iuxVMSpfKPb94p3NEy8tAjij0xg+Rqh8og7C/RnSJnI/SMFd
	s6pbuX6OMeacGYV+YLa6ykUkUhB/d0O247BBIq3uM0o/zptLHFwXuP9gZpvnFSXl
	BHwc8Z70z6NJxVt+qaV5A+AEQdzbjI97p0+J0PkaSg50OJy5n+8wAeRKuPoGxMZk
	snufOELfFLljGWTjTKEYarjJxOhyFFV4pxVCxoOE4AqKfqQDXDN3iaTxM3g+8Qf4
	pLuRRw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90rmed-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:41:10 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1c686e60dso42496e0c.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797529269; x=1798134069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2vEDDMbMdX7g96KJKDAe7bPIAPW4hQI5H7zzsRUMJlM=;
        b=HCi0fyvGz1ycrcanw8l8omiJ5vs6haDdJKPNYOS6zaS9YdWVJEvnmWxL+oxNkLqtwN
         jHiiIOZkfe5eXGoLPrSgWx7wEoTVpQTPOejgT3Dg2EmYi0ABV0FDKqHUY1/fpebiss8z
         qGFg3CYYgZfbN6vdVOlFp8DvX5gOcVfnVRgWqseAvd4lYkoob2CM67QutKx8UQfGeSC7
         TQzEbLXX+Dn59slfH+OM7RKTN/In3/FkFOeuaPqZlCDyasIxCUTBFhC2zcZrnmzR84kD
         SHxsBlB3Sr5MLYjwb4OOxA1zeDcI3GjEnZQlHYGBpIzeHsUJvo6zkAixwzkTh8yh+5Pt
         Bpew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529269; x=1798134069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2vEDDMbMdX7g96KJKDAe7bPIAPW4hQI5H7zzsRUMJlM=;
        b=WVbjFJu6uQJeoWIVCCNi0yych0szj38Tak/FayteY5GCVpPoMEbS0bCqiWFgzBwgdp
         AI6iBebzBRihqeK/aFzEBfYNhBM1xdadqGAwVnBlBq7wkDVEuTDLexw5iqb5MJ/2f1hl
         6tFqab+VYtx2T8k02shmbIFKMGYREHEvaITV2tm/fTzOAUqeWGPP4K4CzVhzzFMp4lOW
         r0quu9At0O1S9ix5GV9X6mancnnMrDwNVZmnafIybsfsimaKfNfD/friE9Zw0nE18QWj
         BuIa9dE/zxP3rr6Ikaq21k4VnvD5ghLOn1JANz9TJVNLgOtYgDPSD35A+IYcXkc5PEx0
         xYxQ==
X-Forwarded-Encrypted: i=1; AL+hErFXcoz6INmN7CoHEnszh88hTuluvmXwgQDdS+NRuUzVl5+OuvmGK9Zni6EwiwXS/fQ+G20AGGZRZ442eTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDo36qzj+dVlISjuGGlm0REHhelUIZb0B4ZU7uPL3SMvFsBLrh
	0HSzawS5TqfvMZGLrqaVUhSCuf3HmawYeaGvFO1sDmru8TWzp9qiI59+dEzl1ruMDrE2RRiY2re
	CAd4DY6gokKiXladhMYwlGOG36WT+JlMHfM5j81nU60mEj+Un0QWnlCdpbKtVarC/0sE=
X-Gm-Gg: AZFdTZdIoFOvpw39X39dwVCqUw9Dzm6CvT/T541ovYt/XtG3hfdkxigAq6lfFz1dVGu
	F60XNnJ3IE+9GFhmurxeVVcYdt1WohxrkchJV4pKQ3Y0Khl4pH216Kb7Qzd3be1eiTdXGpIYdLI
	5KwT75JnAsu8ShYFAjvdwmqPXRkK7Of8Lqtkq4TtQUfjH29FTgrgax3bZv+ZYMj1SoTGUiWJcO1
	mSQTAAxBLJdPPvJKFcpZT5gX08cN1xFK5hCiTwAZe3g9QK6VKuHG/Glz5WofIT/rO8QZT8RtJyd
	KEEFbM7rd4vr3nUYj8nYAB1Ihe2NEABZBPen0fsOBb8rPddOdrKg5hL+Y3jhBWKV7txytZp+klp
	tQQvmlzxEhf+CfClHMUoIicoO+PYmbPelc7Zy5uyFDh0KETIF11TtQYENS39bQPJ5zpu5DNJna8
	Klcvuv2A==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1716733e0c.0.1797529269424;
        Thu, 17 Dec 2026 09:41:09 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1716709e0c.0.1797529268872;
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0a00sm202020866b.62.2026.12.17.09.41.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Message-ID: <65228133-19ae-4be8-be00-99749f5c75c2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:41:05 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, David Heidelberg <david@ixit.cz>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
 <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
 <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
 <77f63f15-922f-4506-932e-b8e1ece00ece@oss.qualcomm.com>
 <4ltlsubyavnbreqsmh3lhzcvuc2udeealjalvtzbzeo233tgl5@aia4eraqz2xv>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <4ltlsubyavnbreqsmh3lhzcvuc2udeealjalvtzbzeo233tgl5@aia4eraqz2xv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: sXcHOXwKszK8qYub34TFH-HXNpcSHiZg
X-Proofpoint-GUID: sXcHOXwKszK8qYub34TFH-HXNpcSHiZg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MCBTYWx0ZWRfXxKDnwJmAiRni
 FSpgnQDbNFEICiSm0DCK3ziozAcySbAbnTBI8x4spetfT5nw+yrkJBzrLr7GIFZC5y7EZolwpia
 zr1QiiOCP1d11b1H6+ktaXq9wpi/gZC+tl7r3k95ZPtJIUMd0+YUtyIpRGCKQrnGyD7kgVRnJNE
 TxeabSv9kJbkxFuXB/CuZhh87FY8g470ELHc2WtCxMxB0ha+phLzhJSbO0B0wThBKRQ2Fqhul74
 EzYdiKvFushcWsEYsVZsJa+A9OEcEdKRqM2WmLJkOAyCMVrn112451FsDFf2CrdhgGpMmH7S3Xf
 A+qjnB11OfZZATi5Vt2i5aSt5XKvgtd+FobsDwxWND+8S8wM+7MK1hNXd4w9Rbo/gppSHVt/hlK
 j7n4AC5CxneD0OhKa8ylTOi7+Bwnh8y/AZ2RAgmY6NLkmNlW8O3zuHcT0dc/XyTqGuKxp1cfkuW
 w35SSF7nBZSwJPTqECw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MCBTYWx0ZWRfX3OJo+9DEzby3
 oPZmZOpgt1uPeg2e5/Ra6V4m5+eaRboqI43pi1DqWdu3mPnakyyzXd8E5raOLNLEF304zgWCoL5
 PvPkS4SC9gEzEDUZ38opeBMY/u4rZxE=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b241eb6 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ksxQWNrZAAAA:8 a=P1TI9m3lMneD5YM3EUkA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170070

On 12/17/26 6:28 PM, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 12:09:07PM +0100, Konrad Dybcio wrote:
>> On 12/17/26 11:56 AM, Dmitry Baryshkov wrote:
>>> On Thu, Dec 17, 2026 at 11:04:00AM +0100, Konrad Dybcio wrote:
>>>> On 12/10/26 3:40 PM, Xilin Wu wrote:
>>>>> On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
>>>>>> On 11/27/26 9:31 AM, Xilin Wu wrote:
>>>>>>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
>>>>>>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
>>>>>>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
>>>>>>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
>>>>>>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
>>>>>>>>> non-secure SMMU global fault during video decode.
>>>>>>>>>
>>>>>>>>> This was observed while decoding H.264, where the faulting address fell
>>>>>>>>> inside a DPB buffer mapped for the Iris device.
>>>>>>>>>
>>>>>>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
>>>>>>>>> the SMMU.
>>>>>>>>>
>>>>>>>>> Note that the issue was observed using Gen2 HFI firmware.
>>>>>>>>>
>>>>>>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>>>>>>>> ---
>>
>> [...]
>>
>>>> And given Dmitry's semi-recent advancements in gen1 firmware feature
>>>> parity, I think we may just drop venus support for newer-than-sdm845
>>>> in a cycle or two.
>>>
>>> I have this patch ready, but I was a bit reluctant to post it. Maybe I
>>> should, listing the recent iris fixup series as a dependency.
>>
>> Let's slow down with new platform submisions until we can fix the
>> iommu dependency..
> 
> It's not a new platform submission. It's dropping of the on-par
> platforms from Venus, as promised before Iris was accepted.
> 
> The IOVA ranges affects both Iris and Venus. I'm not sure, which IOMMU
> dependency do you mean here.

I thought you also meant the 845/7180 enablement here.

And obviously all platforms need the iommu fixups

Konrad
