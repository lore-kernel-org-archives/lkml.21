Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415887;
	b=P28KtN//7pYYFpKluASHH9nWLEPrySsv+pVNla5dXbdcfv8ZtDz9CxVtw1OUqNY1aTSS
	 YzB+tYMekTGiPRsyGVMRxWRjxQ1xysJOD8txcPDCOJsAGGDcSFcgME1Ix2Dw1illd7bfM
	 3qZSravnzpagrD8SSEFAwit5hYBiMmiY4B4fveqD2eKe+6bbPAVwk+jCj443EPUOg9M9w
	 CtWijdlirW8RBzG6Z38ysSU2QLEM2VP+n2sYAWi6MXbz7y7JP75MfeEEz3AqdVB2Fz9pB
	 uoRo/90Im4Xw0MOjrzXAdUajtgShiUY1+jjWOrB8qGiMb+Bf+s0pXD8AEq7Jo8PGpJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
	b=5AU9SHUQWjgPwk21nxxRzZFqQUXUhbbpm5EyzC/LhzHxNWlZdezv+1hqSXIMEOCgwhfk
	 JTxN4tDS+se917Lm7sJKBftl5zrhqGFrbbt8nXNpH0bE27babbcmPGxRR8qb8/lPIOUax
	 1qpDAfKgK5tugbCWnNrBHtrVCuOrNy5zqvfM4PCiO2NFugeYN8/3DZ2UZqnPhVWITMRiI
	 WsOG29eFRoKFzoy9jp2B2au0nof4GYs2Ue5xUkC9SgdLqCT4AnRVLR+a0bJlevyFiasOq
	 is8fjyLva0cimdlpjOy+zyJM5RS5ylq3kboPNXR+AgppqDOTeCVgBVVBdfFWWzA1CZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/KY/MVE";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0921E606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0921E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/KY/MVE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8C10S939858
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=; b=k8oQ6UVw9S+eCZSs
	zXANI/WkDUItDJY968Vy99Zi2OOojC840pAnRHYMawCKAlJUvXPoLlTUC4s8zZcL
	YtdDipnO7CaQvntK83K0zZh6CS45La68aOs+IB5N0fXxnjANZfOiq2T9CxNUM+Ho
	TspyhEJAkVsrUOmdP5cFtf779QXfafhkbSGlnbDYok/M1jr4pi9bWKvg25XQCA/A
	rB7BirbcKvy6HaMd46hdGMSaYIgSDrYxaykwhN2tKQ5yRL1rqaI9oxKSZPUOlv4I
	QiqfAhPugEmgoaDKQeVLvFlqJ6CxwAmnlWxKw/q/Eq2Y/FWNM0mMUk3Q++1WYwZW
	qcDoBg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5b32g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:26 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2372861cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415885; x=1798020685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=f/KY/MVEEQfMVgVYZh/5wTOOqvEUWYRRee4NQtWANvaYOtxsEBzcY/FDktZMN87aPS
         +1zK8CTjysT/dFOWYtmo/FMx9il8FTLrp/hnAQqrgT0PnaTu4n7JVSXgR5sj6NX0R7xj
         nS42KnvZ5g2RPmdAS5Fiyw++kNPwlWOIcjhgp4yx9wc1CNG8i1s8rFdzJdUXs78KYdJE
         UFkU01EVAqZ6ptpSU9gTg5mYI9/IhjImd30Igy/IafYrYATjp6kzBkkU+YL6VQMpzoKk
         4xXvWlb42O/h50ePWQGng1leEY3pPogJn0Ij/N5DFGZ8w6ucVStlh+ogwAlKW/uxSuDK
         HMMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415885; x=1798020685;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=DlQZzJfjhnwN2ym/Zln+uNj5NmjXS4R4xelO/gjZwmcw3P0b0BdTx01infbuaaYyaD
         VdwUCfP1i5HoHd8t1jTVfkankn1LYFIGtpr9VKQKWEnoeJEgjuaa654s23f1MSALA/L2
         xlPJIft9dMf+8Z0XY1HAPt7G1uoFFNrTfDPF/0SPvC5Va/bQTnUTph7nLqlXtCtkCDvS
         18ixFvOnJFA6v74jqRSq4F8UeZaftM1LXjJ4zjcUH7PfY5M6B9CMh6whunlIGjOWkM6x
         E03qghv/bIup7wCQ/x7MQxRXKmk6tPWxIBaRnvGR/UVmb/K3lV01fwj/kXP2PhWqx+n1
         +uQQ==
X-Forwarded-Encrypted: i=1; AL+hErHsFmQVJGQJ68T1XeYPMRmx5L2sGgRx9AIUwSc9OyUjf5weML45gCwUl+8OryS/zRWxb1G8Ip+XlUTo8Ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHf5PMax4Tmq1qnn1sYzMiX+FFWoPTiE4wRdizH17An9hb0H89
	9AUeD+UZgDhUIiCXA/i2H1LWOh7uInPwhXNE+Fw0nPMlCJemVH+Tm+XMCNCqlaqt/yzQ/lW5xH+
	0UVyiJUhz6sfes7cf09ihiBsQXH7ele43bIqUGNCzPRyZhEy/7W2pw74cKEZC1v45REQ=
X-Gm-Gg: AZFdTZfvERkTE0iST4xsmvd5ErdKjiPbqrlypEZBcrvyBqLAW9oI7nlQ5hj47ueZ/Jf
	y8vDQOCh+DtRsvYUs58NgCymYyoBtI63WLxeBme/MPzaJ5arThWLOABRTTBBsFSdy87wIjbObOf
	EBkhUpF8TB/heouRZ3HQoSoaPi+xuzQv1KDcSLwP0TcIhmyEsSbul//WGdfOZAznAb6TepwPKOI
	+8/Q7vrpmYEWFK1NHAwOT7WynELhTtfk9kQuOAHqcTpKLsLbF5w6nKoUwcXVkylfUBFdx58mzQW
	WPoaMwqQV2mpfm6W/QPgoUIZcnSs2VtxoFFmP2IN6HWBXJAIW12FuWM6yb5oKY12VhqWm02B6z4
	ELrYL3KNj2vr1l5pLB1kRP7PrqMbBxydE7DRGbDT3Tu84+E14Vvu4M2ooOzLbe2UJi6D44SiiQD
	rwzmWjig==
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5603ddde5f6mr38769881cf.4.1797415885122;
        Wed, 16 Dec 2026 02:11:25 -0800 (PST)
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5603ddde5f6mr38769231cf.4.1797415884529;
        Wed, 16 Dec 2026 02:11:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm63867166b.80.2026.12.16.02.11.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:23 -0800 (PST)
Message-ID: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:11:19 +0100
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
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX/xCEWdYAySE3
 ugXeE7XDsJf8a9GPHMQc/pjjQZH4wdenlLvSs8pua/nJ/ZLB+lG92kcwzW8/HhjwRQcmdHuR2Nn
 GpHr7Ys9Z7HpuuRONnMBsBuj+MG447M=
X-Proofpoint-GUID: D9gfIeuW0AgvXKzk61u7he41VP_R6PVM
X-Proofpoint-ORIG-GUID: D9gfIeuW0AgvXKzk61u7he41VP_R6PVM
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2263ce cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX8nWTAp465VAg
 RjsvwLbkAHfGhu8vDkXYmmT7sJfkFJXKt6bk02gnwQndHxKSQB+yGc6kEqIi4gD4jckdssE6/cX
 YvUWwx3njxxl1ng0+3qlTdp+5OrEzyho9Lv/9fAfyDhXnmTXqKLYWylHprtEVoC6T324ZwjDgiw
 hddY/25t/MLhnes1J+xjztxysaT+MLU3Y38vDU7LwuKZPVsz3VntzTGR7iMZI+FYCeyp2Mwt80Y
 rINm7ZZ81009mwL/x3PLW7JxP0KFFa61wFND5yQoH7LvaYjF5XXH19dQ1C99jdQiIyVX0KxGgkB
 SSrJa8fhAA39PQWotIUbgTvx5/Dbdb9m7Yi1C1u0kAh8mK6NP5TGiY6wtmHvZI9LYGhSwCMIbln
 AnRGmHmhqswBCOnEIq4/HzKd7WUJf01gunPfdUV89WRX1147UVqb7O3NK0ni0brsBwbFbz75EWe
 WD7ciZRVtExQjZrv4Aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The playback-side WSA SPKR codec DAIs sit next to the speaker-
> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
> buses on the same WSA Playback link. One MM1 playback open brings up
> both chains via the machine driver's multi_direction_codecs flag; the
> SP<->SP_VI control link in the topology handles the DSP-side pairing.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Sashiko has 2 concerns for each DT patch

https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com

Konrad
