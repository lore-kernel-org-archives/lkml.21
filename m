Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042340;
	b=f8rTmW3k8W8fmBT1EaOdN+4XFCE8yiS1Nnm0Pw6ltMaQGNNnOe6ODxgvXQxZ2iPbEeOR
	 +nbdQp1QsjRTtLwegNyIt9TKrNhtSTbzjXWr35Oj8QbGkE0UGV1YcYpaKTAZRpH4St+Kn
	 M5Z11EmGO0GaYfuXizEW6radaMsCtYq4rFs+CqSWwSBEQUmQvL07gXKVK38TmARHYIq2L
	 q2A3g1dofJ5sAZa6EA/kHBM3Vh0SFFA86nG3VPW59TqPBPYi/yo7B4otiIOPNkG4y8al5
	 cvz9//N26GUNAUpq0dfy8vXrYLzC303nc5kxB1sprZaA5JE1so6jQD2d3ui35Svir9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=;
	b=xxqNPzKubjd5/Jae/1zJ5KjVz/yOMG0oD39BHjU+IjSLkWCbKrwbUVfpf0tuJqW6E/ZO
	 7GPcElNmzCEgimpzM6vzutYSCWxGkPfKvC0qUn9QOE8Z03dwYehgJCQ8aYwFy73oKU+s/
	 7BHAzwC2ELWp2ZBQ4OdSzDSCXp8V0+y8USfhp5ycGHDAmb5EkzQRbz4+NCmJZe/Qw0ENZ
	 C6MbJaFIhT9u/6n/q2msdO27x3foZJdF6d9k2JTVVTZHAtKJxNhSW/l6/5CO963vdaIC9
	 sjpuLoMKhPez/28UbT7wGunuX+fZ8v7ns89GLSDmaIECHqarM/VgRF/Xc4mHvTEGztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQeEHI7n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPajDCm2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEAB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AEAB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQeEHI7n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPajDCm2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3oQb1431454
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=; b=RQeEHI7n/YXUfeEn
	cKwAgcfHItRb67AHdVRWr3wADTfuFL5ZO10yuL3bhC4c0H9BGEWtYp31tqnniQ5X
	Ffe0Zb9ddTy9RFSIuD4cQW1X00PKrfybegeB8IuFspnugkz3azC945OBp3rDktTz
	gOaIJDGZWWZ6FgLJf1aSQBXJeUTQ+6u2KibBqJKHGPKVBXYjQBRRo91mR3tV12Js
	SL7bhTZUEm1LLfHlXw5ko9RQWntBLkOlNWfBBhYnJApvUH2Um6IbkBvhLwrDCIx8
	xjvZeADFLG8m9xm6Lmqy+DbL4zt2MOSgYg0NtAuWcMVX7r8XkrFS/vfvKjXifjfo
	wL/rTg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drjrk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:38:59 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc781089b9so277609137.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042338; x=1796647138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=;
        b=LPajDCm2fFudH88Slxqw2zkPrPPMBcMtr/XUfUjMZ9pI1rbnAqsnBVDudOVp373Bws
         ZY7VDS7n/0gK8XNi/FrdiDQeUTQHUB//jvWsLYNN0EcX+H/SwJOfCe8x6NO2IXurukyd
         0RE3DTM5G3bGNkzJdjZW5ZXRt4ZW+agnMPcXzXLyX/G8hfwNOV4iTF/lAy6JOkQY5cpi
         iI6qT4+Sr2fNf5n0W8QcG2NaSNiZllf+BrOj4v+kMsh5+rG7vf8Ix5tm3d5f+8fQNWED
         xRF+Pax7iZ6aJh2or0anY/yd4Ck72CTiz4j/aFpEhACEZNp2qEKFjUOiWoN5cDOAHgK0
         BZUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042338; x=1796647138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=;
        b=JkBkl4UxkNudB/j/Yrt/UB9XpcvQtUUb+0TMviT1xIvsh9e7hGTGmeZFAvh9+tWvTI
         /onwTuhnSzahR9jajmm5jbYu461NMVU6/gs1EwYCMvW73AJIn7vgwDgjhXQ0euoJdFdG
         FPMo5shOjfiR3DOgucCQEbS6TeZEL6JVJFNbtHUZAqXGL4AJVGAbK/vptdRezTPQqEwc
         Gke2J++ZnwBS6jTFH6b7nnUJ83r9Bskm2fQTdmvi+QF2Pkw0UE9jzdin0k/+mh2uZcgf
         ZEahveHpLIm5fMhg8OQEWzEc6BM4WnfJ2FcKi0S3nvAHanEsNIl+uvzHtgqUTrpQUrKn
         UzLw==
X-Forwarded-Encrypted: i=1; AL+hErE57wIOKErPpVZTtEltyzdUggaEUzuszRBfv8v/VLLbuqEs5qf/OAigcnoOxTyTxLYrrn7Jd6xhK+C7U50=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2hd+22QMjbCrKy/wqOmj1NKDVdU72Jpjv7Fw8uqiLqfeyYxEj
	r9ywlfoIZOS/ULnUh9Q0IM7iavycQmd0s56Cl9fEbwxfbGZq6pzX4TpSzAzO75SJ/TiBLNufUbC
	0KlyN+tcHFxqKPbQeKORxDctJ72sNWKPkgd1dhUALvweUG1+6aWldmoSNslWYOf2zk8k=
X-Gm-Gg: AZFdTZdgvQfnm/Up2UpZShJfS4aXd66gUclOeHr7NIiw3nYoQK5U1GfjuZoGxg/qnn+
	Z6xWcrp2Q6mfHnWYinhSzZ0W9nCE1qPeHJA7sad9zUsJSaB/bQ/KWUdGfEVKA0WaOvsRhl5pB9m
	8pb+i05W7kSgzPJPHKuVt5626GyYXGEF1MEGoTr1IDvfQ5UkAiObRnJJXMhwfTUgpccf4QzDuIf
	PhNNOwNRD5hyZhPuBu2DgkR7FVyRfhUKfTd6XTcMhDrSbBYwnNsCcZhHYei5djDOCAhV24Rztw1
	WaaAE5XQIZwjATp55tDUviPiL3bvbLHfD+ohCDMOzawYVccYOkSBPJLXrYTyMTnTpywCfi2zkOS
	SQPBQIAaaLudcY7ae4rrWd7kOuMNKE4tgJIBLxjlgFAtGcEOua3SmUwT0aZ5gpDo4yHiXGKc=
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr21284851e0c.1.1796042338495;
        Mon, 30 Nov 2026 04:38:58 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr21284804e0c.1.1796042338036;
        Mon, 30 Nov 2026 04:38:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1157214166b.8.2026.11.30.04.38.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:38:57 -0800 (PST)
Message-ID: <78648eeb-8813-4b81-a736-71c027a0ef88@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:38:54 +0100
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
Subject: Re: [PATCH V2 3/3] arm64: dts: qcom: lemans-evk: Add SDHCI support
 for eMMC via overlay
To: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261125082055.488583-1-monish.chunara@oss.qualcomm.com>
 <20261125082055.488583-4-monish.chunara@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125082055.488583-4-monish.chunara@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: NOy0bckqf47J387pYSWEHsCspptO2ijK
X-Proofpoint-GUID: NOy0bckqf47J387pYSWEHsCspptO2ijK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX4HZYkLPa09iT
 P7bsCaMpPjUl5EwabF09aoG897v5ryt+P2n0ggflpqRGQBqxunvLv3hKljoNg+Jawj8PWivU2/x
 AGXIz0voB0Cooo+i3fRB1HtnLMdes8OCLNK5qBj1t24fsalx0o/y2PUA5CFdj6NQpC/g5JnabeN
 zw83rVV3pUNKe6df1f7Gg5a19gcCQYAvHizEBpSfAcWCel5CqpzE0p8lDRjFo6fSdmjrw5AciZk
 IZWGYywfcxziH1HTk0hEB+BovoTv9MYYehNV8QmkTvGMUqguIB3rs896zhC5RYbjSJ85P+XW8wL
 oxnOZBNyx6aod8IksQXzZZNIT0lG/aC5OdwcArFD7/vxBiqW86NeTyzQTETOZMuUIAQkaIogx1X
 MBUK7nymckoHaCf3weayb5PVAX3ZslwTnq1S0rbZCAqURDGe3vguqu/eMfoKDoapeCaGiJdTUOk
 v/FqaeO+LuQPAKRl3+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX6NlH2T8GTMeu
 Miykalz2TgreANg9zQKLEigSReMb0cWC6QKVEchecX8vGOqrgjV+K8d9U/bQJC6ZOeYmnUnor9D
 tiiQl+FmzWqxehMuNqmuW99UGDCRdNU=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d6e63 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=7tiKL81X4lKZbUuvFVQA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/25/26 9:20 AM, Monish Chunara wrote:
> Enable the SDHCI controller for eMMC functionality on the lemans EVK
> using a device tree overlay. Configure the corresponding addresse space

typo: 'addresse'

> and resources for eMMC.
> 
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---

[...]

> +&sdhc {
> +	vmmc-supply = <&vmmc_sdc1>;
> +	vqmmc-supply = <&vqmmc_sdc1>;
> +
> +	pinctrl-0 = <&sdc_default>, <&sdc_rclk>;
> +	pinctrl-1 = <&sdc_sleep>, <&sdc_rclk_sleep>;
> +
> +	pinctrl-names = "default", "sleep";
> +
> +	supports-cqe;
> +	non-removable;
> +
> +	qcom,dll-config = <0x000F64EC>;

Please use lowercase hex.

Since this value differs between SDHC and eMMC, are there parts
of it that would be constant across platforms and could be pushed
to inside the driver?

Konrad
