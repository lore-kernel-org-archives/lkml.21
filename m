Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998691;
	b=cKsf7jDYsDDPnY6BmEqzNbyEP9vCIAMCMt8urUqztG0O+HQEVQ8oGvUyD2vQHGbHyyx2
	 ry6RpMcgX7Px4egSkVL2083WTGeNNKrkAFo+LEsqyoUVEnY5fyTLnj0BjfOjOLf7W+0dE
	 ZwTb5MZiZaGpGoHmwSExnhvgBoIuuV30T9DL9YHQ204VzS4+wG1kHhvV2nWVAy9x9MzVZ
	 +UrBApxxZRZfMYqoFnjbHhoQZGCCNMePL1/y9GGgrdVNmrYJjnRR7cIL3Qe5BTSAzEJMU
	 hIChI1rL6UjiO0Xo5JGwlPQBDNSOTGZ3yw/tLtJ/ipHIB7rhwCl7aIm5PIcSlaOkibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998691;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
	b=llgcqSKNBfEQOnxFYmLQ0G0I/DExmWL4DErCKdIChQRBlWVazr8e0VcKjk3hDsuQnerL
	 AR4zjH1coPUz1tpeH/WPRF9275STF9tlmuWLV0Qtc4+gifqF/IkR0tcuUe+KZIXhjOjyL
	 C9dBjtnCgL/UJ/0KGS3J9M9YStoljThw65iQvoStM1NEfUp/oiwdPlhd/m8piqwJloQKd
	 mWXRp7gdKcBI3SXCT3hM8zIRX1UqC0IyFV9TyOp5hsuCdPcN9oCGmmMPb6pLNZnrb1Zja
	 QOpra9WeqlFPsgnFvuzBqTSNR4wdavU00C166Da+isHJrTvM3mrO50kvD6h8jGggsPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ioog2tCd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B79E606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B79E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ioog2tCd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pU7Z3513016
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:18:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=; b=ZFbH4THu3sM/8+Hc
	qnw7ANFUPDSz1f69ISDXn2I/PHEbTY7ALCVPZ3/4DrH0CxnWpSZu4ixYuI5Q2Jg+
	DLHr+2LnxealF1Q57uV/GbGzptm0dMBct9CtvansSwOIRMVPALCAcCtQnOW2iWvU
	AxOzBqOaSDkDsUawKj83pLxDVZIsuMcfdt09+zbd0JS620wlkF+WVttHm/kBf6/z
	ONfx1KkufE13geWkyewDG6xJyaV33c4oI0IN9agsSGcgFXM0T38MM1fqbPc6dkeA
	2YWBuJCy++Msl8hzwI1u0e0rFoWeDRW1qeCXBZfYSzHEUoqqYvxWdriv++jE5+W4
	qblUIw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbk1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:18:08 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so28050137.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998688; x=1797603488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=ioog2tCdENr+k0gGCAcxCPfLDhN1pspYaZ9N7wm67xNVF0PS8ZVi6ebPzSuoneJQfC
         i4XHd05cInmhLJxAfOJVZc75VWxKAhkEAC4Ndp25+prKnMLa2dd/jl39qe5PJE5VtiGc
         Hs4zRrEYVX1s72yzfnfB9YXzMsDLi8ssp9EJLi4R0LW3PxrqOu3nn0gtGOIZLHXWPwkR
         9L05YiY2KjNrbghwkNY0U9zz/i0G0auz/JAN5FsDBkz1OATkNVJji/kS3AhylPsbdtul
         7ZqgnuFOku9ql5rNrS5Jj5MxADctg4I9J4MEgH97knJtwA+IUJIXM88vjYXr3uDfp0rY
         2c0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998688; x=1797603488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=IbuQ8qDi45Yu5HOwdkkrAnj1zlqpRm+A6i4tit7NrrAYdfKo6A+Tm5TaCOw5n8FLyY
         Id2iuaeWbfOLC72MK4jJm2zHastFZSyNwwLN6ltM/lBXfi7b7fj6BVCcHBlnFEzz++/m
         4ilQ9Egh7od/Kj3F8rKPdljPmZn8BKxqLZ0VC3nkqpfuNAUEns60FQgMpFIuEeT6Cg3m
         onM3y6uUvO4YB3PTR1kRx1EDablCrYYEbDKGiq9A6HNAOHo8Iiq8/CKNU5YgZj8J6zps
         RC5Ujnr2utWdbdtUolF4aVCPLWYDoczM67xOj2SvmONFGRDCfaHBWN8Dc2aC9lsoLC0+
         VItg==
X-Forwarded-Encrypted: i=1; AL+hErHls/mSo3cvaNf3QnXo1XufXEP20W7n2zkfgEjB0w2DWVjFWTom8Q3LcE6CPv7RwxiNvalKdFuYyn8An0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOi1oE6U6gJyHmg04tiYtIpTB8PNvjapt93LsuknczBATvu0h7
	4OkKJ5mkkoV/q5d8Ztrr2TL6MWkdyZPQhq2jRCbApL7vF5ZQ3Zd9hM5HsJ1RjkDvhdApbPKKPhi
	O20beTfdaoC2sWqeVD5SOIzQ6hzdY0u/K5rkAmay1CJr8bvLgPwTfIiBE9um0lhNF9IU=
X-Gm-Gg: AZFdTZdR/KHN3TUiz7gdy1eEpB1EuIo/ZIKjRE7qgZ4LQhtsczM2Erjvxsvmgf7Oco3
	JFbVXSCNG+PGjRS/O4kD2QRIOITvpCupgMffgfUuISA/QnxQGU7PwGtCqrYcENCra8eNBDMMwge
	4dCxrl7aSzATgXpzCXiLHpd1k4Ya8WVCjCKIEuA5POOKOQhlNSQhxcMnK6TmH0/RFs3/fC05VPR
	hD4zFdyU8Qht1fI+L4WoBCU8cNbcopzrX8gzmL+IlORXVBpuK1NovX7H8yBnd6wclDjSfj9r2kk
	y3ZcXQ0k6ZAcHKhVU2mtJ/UBjbmbCtrKmy3LZ1LdApQIsSfZDoFaVyPMwmZ7BOVPe8z6FFduWT/
	kH9zKkzP/xl74wR4d2LRHIZ8UaMZeSE8YTg7pRDj3ep17iLtuLV93qeu6j8FLoYO7aUDB3yE=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148703e0c.0.1796998687919;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148638e0c.0.1796998687334;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm85672466b.13.2026.12.11.06.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:18:06 -0800 (PST)
Message-ID: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:18:03 +0100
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
Subject: Re: [PATCH RFC 0/3] Support the Nord CCI CCU output mux
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MxJ3mgHDdNwv-20yFAwv7GOBorOIU29n
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0620 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gIUBf7DKTi6cb_oZSvEA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: MxJ3mgHDdNwv-20yFAwv7GOBorOIU29n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXzF/gGRvgSRKq
 pmt2/ZTfw2nClFmNOrQJG4EGdbqLuZqIFGIrfXkxIY8gonJWuD4bZsZ/EPhtvthEXHsdgTfTDMS
 OT51gV9hPYQin84FHvJvxZQFnUwC0cJPHpnRNoRBSeCXhuuJlVgKpfcGQR1GdKuJAQsZEYBxKQj
 V9s7zN+l7racAZ1apC8WFNBgSJobobaHhpCvPoU6/qPXRbHfmdUdFpI0/w/ZHlX6FWhnadPGiSY
 F8fhUnvu787MhSA+jVN7O2lIpXSRHoIZrZ2jWvpd/lIgM5aRX1sb7cGKIr7EDkaPd3VdGJFGwDf
 T1YLDCtgzHQiwkD3AUbLCbRr8Q1+0QMI27+sBcG23NKZKm0m3kwzK3RTbtC62ucRVh4khTovOY1
 M3/7Z4Z7oCZGOqMJjvMXKjRN1X5Orm/DtXpO29AkP/RczYuRpEEReHK8xYL6DtYBrI0RPqhKaWb
 aHFFyn1B0jy6+dbVa8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2YJLtV8HOSNa
 oyJKuvgzmiJaYaz9phB+ZYnJ2eLhWk4oANLwo7OYfvoIPgYFR1dwYt5KsYSBWyOuk/yxeMJAMO8
 MlWh0/FresOaUmKaRrqTXTZh1mF5S+4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/5/26 12:10 PM, Wenmeng Liu wrote:
> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
> CCI I2C ports are routed to the CCU, and the CCU output mux must select
> the CCI before it can be used.

I think it would be useful to explain what a CCU is here

Konrad
