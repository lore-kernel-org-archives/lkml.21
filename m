Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423084;
	b=QlokC1KyQjk4AXqZAVRBCWVH8XsI6R6ZBPJeZUKNtb3jkiVKC2/Yx0yKBbr7RBH1K0Ff
	 w92Fn9zmQThSk9LxzEkRsYAtYueAaNHddxOGUOl4TA+zaY1pTYs3G/22XUx2YUtzV/CQt
	 /1rxjVsjzptlJViMrCh+s8iiVRqg7lXPb7Ex9m/uyE8RhLGSFW+F5oH4BJaEvA+tsq4Xb
	 clX0qVK7nC27emco+xfigLKy9i0XLm7DGiS6PZPWVYNvHWqWl2Zns4zcLuamyyPfkShRu
	 q3rqmOrr78pB3zBzigzNr7Kk637/XxyhWbYGeazfrOHClox7JCBgkfQIKGmU07H7p2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=;
	b=RAEpndSAS+uid47dONM5tVNd3avrIFrLKNYbw5r9H/6F+CQb2gSlNWsrc+m3E4SP9Wv6
	 CSMw3go7ImT7msmBxAaBZOcdKX5G5DNBza4rGtglaB3/4GtQ0BM/4xtPhOXHuuzhL2rXO
	 85xvXofmdBXgixycOt959yXXJ5KFA4+SjO9D5dHaJR3xLP0iVBvoNdoHn91L7Vs8Tj9fZ
	 rCZQaCKJ3Ar48hdb92LA/pRrIFMIZOb6nkiTwN1RKciWklXeXC0vsj8VG4K6XWH67nVgR
	 BBhUbuIMbWj279+LpzFrCVj7dEB/JkQzxGhBF5vnmoJvrmGQjO9/+a65Z3qv9uofMoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MY2wTcb1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iyc8x3js;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B02606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B02606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MY2wTcb1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iyc8x3js
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGU63506574
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:11:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=; b=MY2wTcb1WblRu+0+
	CLKIN55PgAgAeqhQsUnFkKxll3q4D5lozZBZAX7pnODhucgwsWoYYrljLR57MtMv
	6aRBRZ3tYovRVp69PetGalTAlaJ/CBkLsKr5dQ5Hr2wVhBKkifu12C0FNkJW7rzR
	bzLkQ86qg0w6p6kW1lmK6QvYe6RH6sssO0S/x9shbNPDCwiviscV1P6sNYzHF6WN
	WK/3dgstXJ0vzDd1QouX/WBO+k319vFwwPsNvgGEMmqPtrpTP5NfynEOAk04MEJf
	jjDLYT4rbLAbtjDieiuuqMiL0SgtAHJl+m12jbFyt+2FPseR9xA+MtrNbp/fgmrl
	oO0oCw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tuxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:11:22 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a1887059f0so2096241.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423082; x=1798027882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=;
        b=Iyc8x3jsGYPhlD7mPZp8+YGyoFykhEeZVNqTfFSVCpDWXaYvHFHPWT9zHnov1dyZPu
         hVIxsuMY8o97dMTWdtrdLCQbRGFLEI92Elesc8nkN9i8vHN09JVYpdnkLJN9EjPsKFWT
         EJn9gnBxs3yp1yfYPhAboBiMGs79v5ZHfPZRcVxtdDZULgo8bFI10eqA2HauZU9M5xDO
         bkLrtuV2kOEwNYGK6sW9iP61Se2BefNwbTjclUEe/4e9hxkQ6j8TaaPEBu5xBPrUU8LQ
         nOTV7gEZR1dQY3A9Oopxl0KATyfY+NCGRbL//9qVw/TlpL1IrBZjqHtaPD58SHg+2aUE
         5cQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423082; x=1798027882;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=;
        b=2Yrl6F2NI0jW/1JRRulioVsvx8AEfEHkPj7POnXztmM1R46WuDPUjCymjyz1T8dQpB
         CFvOFG49pF1hzxCrh1YIhVUuh7MdLg8yyZEryXbiVh6pgAkqlnO/qYIy5YMU/uclTLsw
         45yazejZzdo33o2lYcuy7nYJQCGBusixuha/kHKaYznqZunhfqAhAGQkA74Q2SnmC24K
         CghznD4gluvD3HyOgi90LBeLyKGPG+EKZdBZULt/T+pwaidXv1EjWTQ+Sia8n+lfxRD8
         zVBszz5BY1rmj+bXV3Y84BTtpDCZ7Za2Bp2rY/ohMU76cdSS5o6kfrB/OW3NYRGDXu+N
         PpMQ==
X-Forwarded-Encrypted: i=1; AL+hErEsZK5WFKLydezYSZkOoUXwxyN4upv5cCA2jHg0DX2RTwsEQ+rpitI7OiTgUPL3RE6W+AVDbwhzNbFiqW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+a+d/WYm9C3rfZyaMWIair4venvOAf0lr5FMhQooZeyOoRE8W
	Chd3kb/o0SLMEJxuG5zzzDk6ErlJNCP4UUdghfU1f03d5CP5ZaDReqBpOXywsAmQIO037D6ca9J
	SGjE+EosdoIWZnEt5UOYAFQdLT6K9YnoMxNBjVpJ3sflSnElU8qTTWxEHHhr9tXC4meM=
X-Gm-Gg: AZFdTZdctoKZBb0sQohn4dq1BuTblnjyohYfuENXS4hVXVuzxTOGyY0d5c3mG47mCty
	kacBcEjbw9k2dhCBceagPSJvNEmrAqLnYoNEfe5AZ2XcFrPddsMzodM9LJyW8UCcS38tsm67reB
	NwdHFy/861tGOO2m8fpzvMYOc+48Re2J+/gU19ezd9OJf2kvTTLcQ9MqUddAzf5FgozxtUPlDP1
	4F6YzmCsjOrMwnjeZlRKd4h//RUlEsyZVsU+PSPTCDRUuCH8gupi9gqi/EuHTQUN8tWxH9rl82Q
	gMspihwK53yeHknUHNkVahK0pyLvy0O9KY8IpIdmrE2CJOjL4yRfcxKoIYkIrgqGLL7B1PB6o2e
	p4XJBzB8YZuHTLgMPKs07wimgQ13ygkrhtQjiw1d6Qa0ZO2MwVGCbz45xsP1qxvc7R9jzAnLdpy
	yifalcZA==
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1343856e0c.2.1797423082356;
        Wed, 16 Dec 2026 04:11:22 -0800 (PST)
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1343833e0c.2.1797423081823;
        Wed, 16 Dec 2026 04:11:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cad1e1sm73569566b.5.2026.12.16.04.11.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:11:20 -0800 (PST)
Message-ID: <7bb6883c-4ebf-4487-95c2-56474a87cd61@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:11:19 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: msm8937: Add MPSS remoteproc node
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212-msm8937-mpss-v2-1-f9bff8b76f5f@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212-msm8937-mpss-v2-1-f9bff8b76f5f@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX1SchKSCuIhzb
 3c1iXFvm5DLxELG0FUPVQN/m7TtTvI6eUKC7R9WymKcL0QvH/8LDAYRe/8lqV1UFBQHOcqkao4j
 0vyB651pglLCl5+XelfOX/2VRtCQH6mP/5AusZXuRcAut/5eNROMDxf17nP8huGM7jdilQVaXe9
 gCfniZyF9mVfeSHSxocqwmiOixahX4ND2Sq4bXh3K6lU7EPhraGSJ4kQag4bkGtYpYmZ1VyQbBv
 fhjtpcxezK/0U7PnUYnFyw1ew33gzpHyrzq0TQtGlR9dR6tStM/dy2AGHUT6epbHi0U+RjXTnjC
 rxqxyGQLQZkeAtM55uUS7fXdI5O92bJbyDYxFlP5wehsm7ftyJP3ze6JULDE+A9pY+bdc6Am61e
 2UPExFLrlzqNjNZdhE21iB3u61GA05FjqUASCfCZxQ6etxVR9UG1FgE7JAOyFxGUlJrmZtaKxGW
 ndWExV/cgO87XASQeRA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b227fea cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=2W-51tZ6_LMShuiSeSoA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX0i26gr/Rafbf
 BRuw1l06VRYfeftqbdzF0Ct3Gj8Zubw7Htf8kUmIfS3sVVw6Nu61WWJLNY66Mvk03i23JM06aih
 JHtPueZg/r9mL0eoOpDRFA2w4XVN6uU=
X-Proofpoint-ORIG-GUID: q79ReKU6Q7R5WgZyksx-1JK2C8Ifyn8j
X-Proofpoint-GUID: q79ReKU6Q7R5WgZyksx-1JK2C8Ifyn8j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On 12/12/26 8:13 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the MPSS remoteproc node with its BAM-DMUX child, SMD edge, and
> reserved-memory placeholder to msm8937.dtsi.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

[...]


> +		mpss: remoteproc@4080000 {
> +			compatible = "qcom,msm8937-mss-pil";
> +			reg = <0x04080000 0x100>,

sz=0x4040

> +			      <0x04020000 0x040>;

sz=0x10000

Sashiko points out the current sizes cause an OOB access in
the driver

Konrad
