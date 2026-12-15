Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322998;
	b=FwUVZ64QyIpHGe60kFOERzrthrXd/bo+yG3+IF+yxnRdeRWg1Udg/Tg9FhU1vyM9OFFU
	 vgmW+8vE6+qCiJIGOTTtCFmEV53RkHGOXDNmRqNXVFkuZU5hQr7DXBkMpYNLnyy5PNf7+
	 Q4+m8y5kPz1mqAK+XCUe9fm1W1SEbthzMgtvQoqBBlcedbvQ0JbEx6N5A6IsI0nMzHb4B
	 BNjuq1JocesOjMLP6jw6fYDjGt0dK4KW+09jvZJ+M9iosUS2c3Wfb1BvLNilemu8t1SBs
	 q/LMPU0/Tg0SgH47QDzVQDJClyASbfUBjIvR5PEWtra+jFpFGDzs5y/Q/2V5V5AUAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
	b=iOyTA5uevkV5GcGfy4LUAQ/lpJ4WfeAChSjZsaXkuA37auG8vfyYz/fcgKdrOo0pOeqi
	 okRJ0nzQXTeS6Z6ciIUAulCL+jsDyF2LK3bONAGgHQ50uX0k5JYObrFoG25Sq1+ckoKq/
	 ydQm1WLi0yxAWe5yDocgJ7Y9ZgQ0iJaotC8Z9GC24CAN/9VtLyMW16/Ps82kzuPhDgcEr
	 gxGIf0DZAdDPPR8mqUJoh0ANusOqIJ8VO04yuEsfLK5r9yPRO3jFLiK011m4S7NOaEo8f
	 7XsSlgwZRpEBQhwVRXgKwNTS0mbaQDYdP/WQXDZXlR046DZ67AIRj0+jZpF3J64Leug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M/dctEeY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRqYLxb4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1F6606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1F6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M/dctEeY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRqYLxb4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53OUj144938
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=; b=M/dctEeYRbOXJCz0
	d52J/3uc5sKNzt5OGa+TofUHV8UhfKh3INxZXya2Mi2qqH+s3Togx5KniD8eurjL
	4xzF/altf3/3GHN2ynlZsp1spiTYaZfg8T0+7JNS/KpseRq6/fcF6d7NbeEnPpmG
	+plynlr8hsbtvvhHs8DjdO8xjIZCgwEZ7xVYnF7vLSHBsE+0cJoFAnbrYQ/JP2d2
	7c2n9Ir09EfyoalUDddwBdbKS4w7lafOcDz6ZQPoGbIgMwVzdMexBPsmDRjly5Vq
	23mbtVtOcAtzFHLjLCH6oLrPTi9LI0EOXKMlHrl3QmXMtKgTf6xb0LGFQP10dlSy
	EYnupQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgq9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:23:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so972291cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322996; x=1797927796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
        b=BRqYLxb4B58eqpoeFODQmZdxb3azSqLBG0V6qMMx3Us4QIyTDFTJlDxccFpzgQau+S
         LuewaPvRGdR3A3S+FU/Zywpy33DK42dmuo6KDH/Tnj9Agk6l/QI71Ik051aQ8v8Y86CY
         9XFVOS7UDhrKHZ6Oaf5hSqNh91d9rObqVz7Y91DHntLQDmjpShgTGWyquLnTvJr1fCA2
         B232NK50S2bFinX5sdutFidCIPzb2EIszBdoH01yp3vyYQsU1ZWBoryYonp7BP46njIG
         CNYmt1q1hGIV3di2aZzUy++Wj7em104wlHaGS/dRh4VV/IiYqrSeSaOQQ8tjfTANTY9H
         oSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322996; x=1797927796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
        b=lYGJwuUhFnJJCOdHoCcmLNVMPC9TErFj1xghGF3lQuikO0BJiYHk15yjhjFyPQc8Rn
         IRf+UfP23da1edc1/1CX2Yi3o/a6GDh2FOJhM8B2AevBXQssMawcAax6+p5FaV7MIcGw
         xTTV+TfN1LKlpr/d06MQaPoiEuj+A0aBbRyX50k1QT2JZq/FYDe+VbdOgbkZ2E9vrl+5
         2hMF8qH43x7s5h0LVds7d4j90rSq6oyfwlWJ0lMS0IcaLKoKnLFNA0ppeR9h4c9Rw11J
         JHs1AFABjK9ABB2T1JGwfNuGmmEle2mQNHvQ9m8cCKwyJw9ieMZirSfTYD4arlzjJ2Ec
         bPHQ==
X-Forwarded-Encrypted: i=1; AL+hErHABzESDNDrW2btVVvtmSAM6XRJRgwiEyna2fVSpcoQOG6Xm267r+su/daSR17FEn0uHKk3VZPjgZ2MdwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pZBgW1/F6V0VIdiLwhQrQcxwcBkI+GcO1DCfmflht5Zou2PLG
	REML4G8U9oiXyxBM1Ayry11clsARMma3OxvJVLKhv/8bmsUcmnMktgXwyOPTZhxu7WKo2Iq/cP2
	xNtOH3xk3b2QSzOofAtut7tI6P5sMhdRNDmKA2glfKAZapvW6Bu97JuaM+SrZiGTFZ/M=
X-Gm-Gg: AZFdTZfQZbDB60u2vUOT4WYAYpHv9ZLZBSGG2n4RABjnNO9dIBbHTbDR1ipJXOo/TER
	Zjfo1HLFZakBato20WG23lvvWXav6D9Dviz3tNTunjAeQgIYT8D3lShw/hZ9Ef2AdqKLyWj71BF
	+U5Ky7Tgn5Wktfj2pinzSDBoTtfDK3bFrChlRkeasASOA5I8eXZAgC6VqTWLCsK7a2sLktxvQ6Z
	9sbaahUflY0n3k8Myp0t9+dRxy0aqMPrLj0m7JbDZNo/4+XVDbPO1c/FEQ5biJ5EwAd1zCGw6Nq
	cAoAOliIZuVYc3TatMCCxnJbfz3fs/1BuUKk+1VE0kfczjUUKMm/caTmUAqwfxMBoIR5QoepZMr
	Ihy6yqi9J0JqIoVskrPeKb7iGCpe4yi99yNHceRHxupwHdNY3qVKS21M2RL5PGzeooe7A5zE=
X-Received: by 2002:a05:622a:4d46:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5602ffd0189mr37677141cf.0.1797322996114;
        Tue, 15 Dec 2026 00:23:16 -0800 (PST)
X-Received: by 2002:a05:622a:4d46:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5602ffd0189mr37676601cf.0.1797322995523;
        Tue, 15 Dec 2026 00:23:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892532sm31127066b.49.2026.12.15.00.23.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:23:14 -0800 (PST)
Message-ID: <77553c45-25fa-466a-8e06-ac8c8c2955d1@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:23:12 +0100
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
Subject: Re: [PATCH v2 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in>
 <20261214-camano-pinctrl-v2-2-bbc722e61a6b@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-pinctrl-v2-2-bbc722e61a6b@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Z1eQ1OTCdo5Lud6_Yo-r1xVz2G_RmFgv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX0b53jcZdUN7N
 fYpA72n6Bg9e2/EXTi2A5lSqM34L62nZw5YJ1rFtAS3uKBWl0z0Tpqu32zsTDgm4WRTDoIaUfPN
 4ur8G4UrsulYi0oOQdgev1xeHS3cTZviG/fLEWRBq5O0CZsQftvlhKVsLAtXq2GzTx8waS+yBgM
 4Iiu/U7NtnKXCs4m/b73WcGB6cf7WtwhBjCiUroFb4bvm6OAQE71W2A28eAmmhntetmedadCkjY
 5co+HShp4YerqD0E0aohM2GazzWcsg5dqvdxk9UOh8/5V/D9J0gb2cysRqFy2vp7YXBqjDnehu4
 V70+MV27a4ao320Tp99Ehy1e+iBa4PigeSVPxEpQKt8F+wZPkqSkI43ihZF7g/9535itfz/EQD2
 3zwaHpQjUfuLyU+7NLpOu2gyWexC7RkLd/8AcLa5g0aJr1xwyqmQMjbyJHaLtiqC8NaWjhRfHyV
 D2cr5ySb6CZ0mYM4Vig==
X-Proofpoint-ORIG-GUID: Z1eQ1OTCdo5Lud6_Yo-r1xVz2G_RmFgv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX69JJfFNWKImU
 C/lkKDVUMZ662tGJxYDpIFvZYo5EZlfZdvB12heJKpIHl+SXicC3KxrAL/zzq0Bg5tJbVq0eARt
 acTBZ7QZ8gx4TCwgt+7GGSRxArNrHGg=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20f8f4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150033

On 12/14/26 5:08 PM, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
