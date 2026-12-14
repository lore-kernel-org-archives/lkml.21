Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263104;
	b=wfzaVeXnvl45/ZdW4htCUMgFgyUkizHXj9Ou0CRqUPypwPDAZ3nTBgfKffVAo+iC9deW
	 2cBYa6SJfMdhE8inWwvVdbiQYVGEJVGbgspWi4MIDl5/lP8tLmUmliDzwVcdPWqNWpnvF
	 UYMdOCsB5St0z3gt1o8u/JBuhRBiLwDwd2C0WHhoUobMRZuJ3YXBJbpU737gx/c3T1EmD
	 DyC+mLIlZ6BLQyAsKroCaRM+8O4v3hyXJa4OwMVnYKrjhVo85zUSGH6Uw3+94JTsM7O07
	 RHQzbeLvAILVMgfa/vck4gTgHB3N0wwDwZqPsEll4CSANiQvXDE/Lfogcw7fgqKNGYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QFO4lHNxMKavBZ3tAYftYV4sRTIdCuXykAYMfBcTqNA=;
	b=PV2DpvO6CuP2R8QbW/JU33gqsZ5yQTH+ZapP65+hTO9J29M/B0I4MW4bdN//4u8kx0i2
	 mz82Wc4kDixfHktKMXc85ycK872ZP9tZEN7mudC8+GPdFLEQ0yB8z+idhUryPDBTBrBKx
	 BWgyzhnHjPyfX5p380l0sbnChfL6SOEPijw88jOtGWe0Uc8tc7PCYwy1EWwjwOKqSyFt/
	 8mS5c47Nj0gVfM3qKAbcqCW4VEyYIRpJfDMKQockzOwbvsFgiPvY+akowr/cwIbCBu+aK
	 OwohH6up2z+gEnHD8lxGHheMoyb8iY/3U0zo/X0GlVdjoOsmDc0CDu44a4/nM22h6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmKjiF38;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=grSXsfp7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C50606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmKjiF38;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=grSXsfp7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjtgS367548
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:45:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QFO4lHNxMKavBZ3tAYftYV4sRTIdCuXykAYMfBcTqNA=; b=dmKjiF38XWoP+jzC
	r6Ekl9j1zhKw88nX8qLRrPjuNe+XQ/1ifPQLpBvmMGTJA1omQYZ/AHnHQPDNuaZJ
	NewqQk8aTn/e1HPPyyf4CSj9MaX8BIbbNbDXY6FvCYizoN4XcT9R4t033hAUD2w+
	OPJv18s/jib4dzp5LiWg28k+W6+IjDFRi69w8qp37D5Q1lIGvlqYZtPklubZ0W1P
	55NAEUPpYfQ0Ke3G4ucDU5lsB3tdGS/1AFeTdTJftMIkzz39XWvUnRwcpgkdewRy
	y3L1q+e6J8y+2ODBWyRBiz9iYGU+ExhwgCu1OzzkrBQfBzrD5jEVHwI/m+dk0kvx
	oxZWww==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hktb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:45:03 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db02f5350aso131132137.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263102; x=1797867902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFO4lHNxMKavBZ3tAYftYV4sRTIdCuXykAYMfBcTqNA=;
        b=grSXsfp7HRLezvkPLqnc780I//+JY9EZbAw77SFh6QAqD6jfrK78zbK4ieMFT9LSfu
         YUC1u2C3gVnxMbDrKGBF6QHR/poYxanQP1iQp4O7R8v4sBh2Vd/7veg4WgxLSW9Ly3U+
         FQ6/1XVNYVrFNmC9kehdkWcCsfT1ixmwoNhJrqRtm5gww+6y+FC9mNhkfNnW/L37pvA4
         3UeQbY0jqpoGitvPi0KOD8ljYUxGI7VOB+Y6MMGO+Unex6SJtM2HSgvpVWeOC7yvpKhD
         2vcgpZ7m/9Bd9BZ3rumEmGSdSNIwoY1KIk9IREZXDczu64TJVaoAzuiq7w8NTfAe6kVS
         iFvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263102; x=1797867902;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFO4lHNxMKavBZ3tAYftYV4sRTIdCuXykAYMfBcTqNA=;
        b=WYL0CWtxMBjVmJx/9zY5GbgBgovHT++DzriPXli1H7GlzRZ00yGEW+W71P3dXArq53
         5GYycuzWZbxJqMoaNMWsSU+cmS4CjtrEFQwBEh8jHsbZOaNlVUfa71SML0tpQ4jUkIyx
         rBlHUEB6q60aOt5l5j9ktSE8szP1LxdEnELX7cjYgzDUNour+aj4aHy9KqcYAHGIuBpN
         zYH+sLDkgzyAEle0t/u/OT1L1AsD61I7VDHXZpYQH4Wo7ouyf1/VcCvLazomSLrWzdbd
         P2KN1AdqtwDIeGJdFiJtaLMR4vFQb54Aw7ysfgd4NYLMLHfTQSVRrMv6Fy2IC3mxewOd
         nHqA==
X-Forwarded-Encrypted: i=1; AL+hErEKLu67sUXpC7ubzVze5I7T/Alg7M8ioiCMeRBKe1wEbibWSdEMueuISXcw7T9wxqIMByvgXK9P1x9N0+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwj3VBT1UEeVtAQDYEemn/3LM+vbliL4B9jjkX3WtqUgVNzfr1
	0CAPlctrQygMbdDKTMv8D/YyS+hu27jvBovkGa6gNBv7GuvYLAfVtJzL3NyD8rWqkC8zJsh18kN
	5pePE+HOvEcvvIwQtecbOp3E0BBj8EqzGkP+0Zq/WR+KgZBak1O831XdkZ44GR9oXC0k=
X-Gm-Gg: AZFdTZcL0UCUHhlHOTJQrf0VNRdQXXLEcpeKZqxySopTz0mhL6pFN13YcbZUhfPsUtZ
	YtEYd3HRV0LjAB8A06+70/2vPP3EIbFtGQtfgHusfDrTG6VW3ju2lz+l39vqr2S2CvW1mSA88W7
	gHMs87Ku6nby5FQCbE7cQfpsYBVsv39XkHaksQLGDFqKKDwasZdqnUfhkHvgGmwLXNodsEEp7Dl
	b8/nRZIFN0fy1VypW7X02U1AZd/1g5iy9jLK7ajPYg+s6f5SdmNAkZ6GBDkA1FWzrZuYtIX1W3f
	1X+rKpM3Cculfg74Odz6YAjZLw8xbRDanU8rq0oGymSFrA9bxuULDqXmXGw1x687m561Lgur3Uj
	SxFktknDL19MX1lGvt1AHe4M/1PP15rZJawbQatC5D/G15GxHWC3sgm5ucx4Xh1/j4qyeKQ8=
X-Received: by 2002:a05:6122:c8a:b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f17c848823mr4434368e0c.1.1797263102368;
        Mon, 14 Dec 2026 07:45:02 -0800 (PST)
X-Received: by 2002:a05:6122:c8a:b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f17c848823mr4434354e0c.1.1797263101965;
        Mon, 14 Dec 2026 07:45:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3ccbsm192473866b.32.2026.12.14.07.45.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:45:01 -0800 (PST)
Message-ID: <ca3d4478-184b-4b79-90b6-1fcbf3573505@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:59 +0100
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
Subject: Re: [PATCH] regulator: qcom-rpmh: support XOB-configured LDO and SMPS
 rails via cmd-db
To: robertijtsma@gmail.com, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-qcom-rpmh-regulator-xob-v1-1-be75eba9b1ba@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-rpmh-regulator-xob-v1-1-be75eba9b1ba@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b200eff cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=qGlwdcRZ7fAEJojS8RYA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: 4GEOjqlfdnaQylMzuNAD0iJ_PQ29DsSM
X-Proofpoint-GUID: 4GEOjqlfdnaQylMzuNAD0iJ_PQ29DsSM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX14cqGvnawn7q
 9lSOi799JPaEevZmOZ4EcuKKrz3ZkGciT4n2ZJUvin5xDuIwdW9zTZrCMOOHavNhJ8aAg05JFHs
 FDAjxMtkjE4NDzYfcm3d0iZMTZddURaK28ahSZ6tYdpCIP0LKrDTpzZ7KG17IE7YYAyUTKRPUco
 fikVYI3E++yfQNl1hBWFhEye3Lq2PjA/SaH/AAfbKBnHDB07EBNDU3WdNPFjlcxw72nwncxGkg3
 en3o95KBfqduLd67SCBxvrcXIMf4kc0/FAuxHT9r8Iy14bJSzOXqAHKUE6IKro71l+PnqTQc6C8
 Dw53kUsb0j9FnK0wJDmmFMftuVdan+TqIZ7VecadfTvM5FMWVgVSFXes7mn0v0Ryz3RBu50aFG1
 z2FUKo13Amuo6t3E/RHElnWmgKTKXWD7DOY6Zp/dbfp9VC454ymi+ndtCgKd5c1z6y6gZar8cw1
 /AvOSzlHJKPTHyrhUEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX6UYwmUTWgZcX
 KMXEkXMJxer58qsI+TIUhX8Cmw9A/2sHAGEU9Rt9B6r4EYKJ8tlFiTtiD6zZ9OzLtb+OR/JArmA
 YzPIVk7GzoHhnlMJBslQhRE8D1k46QY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062

On 12/7/26 2:50 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> As documented in qcom,rpmh-regulator.yaml, the RPMh Oscillator Buffer
> (XOB) accelerator can manage the enable state of fixed-voltage and
> fixed-mode LDO and SMPS rails in addition to clock buffers and
> low-voltage switches. Because a multi-PMIC platform has more physical
> PMIC rails than hardware VRM slots, board AOP Command DB firmware
> assigns fixed-voltage rails to XOB slots on a per-board basis and
> identifies the accelerator type in the Command DB VRM v1.0+ auxiliary
> data word (1 for VRM, 2 for XOB).

[...]

> +	/*
> +	 * In Command DB VRM v1.0+, auxiliary data indicates whether a PMIC

I don't think there's any lower versions

otherwise this looks good

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
