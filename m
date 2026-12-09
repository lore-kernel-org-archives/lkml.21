Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827987;
	b=Sg/0YbjoycRriGw+qm/15bmzOifTKM3qxAC0vkVSg13UQqo0o4KuzXYUqFKRuQZbCv+N
	 5o8qxhfzTwat1RSxnVPmn99uKlEWrd8mk4TqGsnHN1MqPhcL7BNsYR9/IGnoKoWTgi0Au
	 Olo7r4hSaldtX7EM7pWqvib4MXJR3DbmOxPWfxDrWUpt9pkQqObmnmERqYiEVGj0zom7m
	 CJ08naqmX5A0Mvc/Y6VMNlR4TmrwpZfOpv9kWy6K1ub/uUJWj19quCtbJUrlNdUxfAIDI
	 BABfN1puceA4JyVWyjvQYAcVgPW/zA3i49Y4KGNMUyr4m7mkt+YFVguDmff2rcfGWvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
	b=vWTUlKxE+VFC6Z+BGQG/hgNawZr6YVS80ELjoUAbKxT18qBkkO1DlGQlqN1XisKwgsMc
	 Gwo98dgoaRpfQtwyP2O28WvvjH4ANhkqMyH08a2kOyPV0UwvEd1p6w9m+Bbaae8DtYnht
	 6rX0j/eOsG2lQBknh1FOzyI/q8GTSrPz7An2jXDkWcMdOsBNoaSgAd0MnD5UGfrbWlcty
	 flWoIo6gSN4aeXTn9mH4ngS0E3ASRMVJw7mStVnx9dIe134Bfj0zohy/HU9tg4+CLXHwB
	 6tETFAwge2LYN8IgyjLRDrWcXSXICIHW3kkV2+B3CavNX88ieI/xDp4kr0oa4MRTb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E79160A3804
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E79160A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASB9V2324231
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=; b=OYPzQs7GmHhzG1qU
	feBZlBFH8HQu5eaWiCHw8C/pUSmp0mnB2F1fEYi0f5ILnG4JNhluKiFdd3TM998e
	0urLFahKAyPNi0xyE8YjeRggSRnPlhFL/acLPjEn6kdBTHG631GTY4GWd26SUeAQ
	Pucn4EKUTjEuRg6ATufmhFMitMeU2Sji55fFe8lyIeuCP4MvNEflv1hX1IwDNkjC
	UQ68KjqI1lQdaMLvDq3tEQFh/BYX69knpvk2BRY36pTjIoRIujmZCEqqf7HQKbOM
	JsyxEkx0iUaCjbcI9QOb9CAUrbXd81ZGD7aty+cPLnwU2va6mlTSe1Dstqm5FIrN
	Ba7X/g==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhwpv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:53:06 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f04bdf4122so18932e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827985; x=1797432785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=g7XrysONCd9DFAHli9H/bNofbCsXJs+fJSeu4Spbc+5IFkxLyOm0F3+naVoJRz13ee
         v+ixe+GZToLfQKNQFR4/vXmuQQejF+IdC0b0gcgZNrkJ2tBA61KrkoQxu27dDc2Ez4zr
         2BUaJv0sruPoOS+mB3eInLEUiuChTFFVD3ftJzuXjAVIrAeJlObFQ86qiKnpHh6peP1G
         HEuIRkTD0fM8ZFVdjLUg6iWBYMfYVP3zOePw+udmFXdLcwz/t4xPLiQiPtN73ihDDr7E
         9+B/p+wGvmDHb30YS6mlDcm+gIrhKY8GramhWI603P2bfVi5iuXE6JpTqR93x3o6APBp
         XEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827985; x=1797432785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=GUyGreuGUqgQ86Ur1RorPTZHBZANQY8E67L3qu0uYWAZ/hswaGohgYcq4Zz6XScTXH
         bECLDPjt5R9Zn1TeyH02aP7ZqesXrTb/ZjhgbVX9NsbVeKjkw/BxxqYRBVvgoj8FK1ih
         /n6lXqE+Dn1SASkMTaa5Cn2rIvHEzPZSo9vpjN36uzILfSCtd414x7KZMzrxQezsGAsH
         jVtglFezcd82Dt3X+XxCOVGOA+ibOuiCqPDtmGiB1dnN0K6EdJ9CnwnN5uiC1ky1fQYx
         BC+zsVFjoeodwsUiyWDxIRMasUOuyvs6GbiLfX7TizQ6xDgwy2U3MC2ZwKMgJfK5yr6C
         m+Dg==
X-Forwarded-Encrypted: i=1; AL+hErHuGar18gkCKfvsaWGuD15Ly6RDUD14tK6PXbfykLJf7lI6QQ4Rbcx19rghT7wIvFzWGdDtYXjm2Vtsquo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGexyIxBwFxfs5997MBtDZz/VQdN21iwIrhaZ6o1K2tGjHBcMui
	FXrKfca6YiHoKKfk2PFOTk6+P+Yio3yD/A120/pJlAoi0UCqpOQ0sVQHTVGYZV28SbUOtz4i9p1
	niPDm9ifXt1X6GrDOuK/bFhPPkjRZ/SLJiMPwAK4jpJEHldeqkP8INOxGOdF1QTQq+XM=
X-Gm-Gg: AZFdTZdxbLd8x+BFJYa3c5VGEICCwwdwwJoYiB23FuJe8ECdIHWjW/39G5za7OJ/eUH
	i2lStS9HvVLEu4gcYG2OvFXB8uCbWUDeivSVZ6SUCJl0Wu6tGWn5hDKxjQIlZ/lAIqBC1pLwbep
	qucYntwKtkELLdVvtHXp73DIXwbnggZRdjmjbsNTxrUxAepfN0Isw0DW04iKi1sGUVXbzfsYo62
	FUQwm7Fi/XUF4TM9f0s3FGChxlMYGkK/0/j4Ql403eIhGxKqxce1WdOldysy0fo6Zo+Gs2wJrqE
	MH5kij3aOVdm9pXRW5t8ug+vmMy5Ym+xeHeQWU/Ad4Xt9HcJ/FvBFAVDMFOuAenRszi54DNfIdu
	z4wHRCLTBZzimVCysqtWady2qDEwngwx+IDzh8lFe8pcEwrytinYMITQ3KIFqQn1MFZsOpQ==
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663163e0c.3.1796827985469;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663113e0c.3.1796827984998;
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm87064766b.3.2026.12.09.06.53.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Message-ID: <1adc096d-9735-4929-a3b2-90929e8f9bc1@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:53:00 +0100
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
Subject: Re: [PATCH v4 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dhovAiEs9o674PrXSOHz-wH7pXW7YVwn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX+Th1TkwJ5+cx
 LFp91AiQyAtlg5Pu2e25DlsGIr6kRWB7FPzKwI1ZBQG7uCPPkBvG/KQfp2s5mJxG5uFSVzg4n+9
 F90+2jR0gtzinxAdAnNDFwgRSYkqDjNzfD5e4pmxx7nrqktR/Q3So6p9ektoWzdAz7P/eyRpiT1
 zi1L7R6bWYzjhG11yfAqlwfCY1YhHhTGEP4VIcZNBpl2lO9NX9CXrZgUYPvpbEYvS0vz54iZ+La
 zf71f0POoT5QlWs3Xavp9miGYJPXsp9TD49v7vPuAQTe51CpdPCk262GLmwQRJ67NYFTRqMhXwi
 Yjp4+77Pi8nkVpH1I/F/c5MPzjB/fmguflmgvESzf9AxuWSe8kb08IfpJSea+IR08vWREdHPhMR
 3V5dLkDSOdwQxKAnn7t3EYGYnLHdspV/osjdogo7+9hnVK5dLDYRVSUt7WhpIyAUpaRi+2lmrmS
 9xgyllcge3AbipQ/+9g==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b196b52 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=SXzkmgPmAAAA:8 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=n0UiGyqFXKWOzHnssRgA:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22 a=EWLf6cg6Bh5aS0AxDgDu:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: dhovAiEs9o674PrXSOHz-wH7pXW7YVwn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX3Io8erAsEmtC
 shTngZjv8P1oJa1ie5ARH7XZb7JnQ0cPgNzWLZNa7cRVFyPZw2x0PX9FAaFRVJCO9m0EZ/MkDwT
 TwpejNKd5k0DHW5z5TGmMDMGS/S9RYk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On 11/17/26 9:23 AM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage (in millivolt)
> read by the battery temperature ADC into degree Celsius (in
> millicelsius) using the provided lookup table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> The lookup table is generated using a Python script:
> https://codeberg.org/lucaweiss/batt-ntc-calc
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
