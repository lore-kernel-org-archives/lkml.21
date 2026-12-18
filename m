Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599475;
	b=zvKStZN7Bn5dzpEnEmS0qdA+vUQtR7wiwMHTZY3+lSOqkINIhm5E72BrXyzDHzKkleYd
	 9DDC1kbHE+t0sqnQlNcBcvrs8OfKbIgRLfGh1joI9wFqtSQ7c3vFAN7yBA4bXKtu6pF1L
	 Pt5NJpGkN1cTDjXxT2VrE5qt3pDeTeQY2ijtfWdrvgsbEE7CGZgf2KpHhtCMT6dbuFZwu
	 MTVq4H+7fCHo95FR9N0Smc6NKcEkLLWK+2xFEmMuVVdGj5POHrt7trdub26w68WcFpC0O
	 qPJlKao72d+FmvqwANf32M+BKDc33yaAXO7FRLqlZCG37Bh3dGzWTII6wMPU5/8bG3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=;
	b=w6N8rzEj7FHMtt2/N/GltdETodu/eDnhZwqQTyuO3ijVbKjukbRGTCLVWQqw3qlpdtu2
	 LvLmVoJjIO3H/IZSp4zQzoWeHlgFeaDZwP4CZBOYpn7EXpmoA8IKaenNS6pTxI2+ZViYM
	 GklSzjZXob9JMvrZUHiA/1WPCjPz6gJns6jNBcHauEtCxu4GJgl1olCOOUFk1ctixhSsA
	 ebiSZZT1B4dJSAl1/vbTfQowJ6D5N8NiS+LuudWzPgMWP98Qy0AyWD7DkjPVdOhDGhBt3
	 4EmPWPI5EVFOs4pA7iRScUfzBUs9T4pDVr2TdMwYc5rEqZLJ2zjpFL0eF9ATokF/OLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GiwWWFHr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XY3BJ6oU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BAA606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7BAA606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GiwWWFHr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XY3BJ6oU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmf23460788
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:11:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=; b=GiwWWFHr343/W5ab
	4B7X00RKtLOBPTyaQ4Bm+c7K0fsoGns2YyDs1E3q4uq+YeCWUq1Grr4PIJ2RW+88
	S7AsXJNxGzy1ar+2a3Ueg3aRq8u/AptAdCAiuhfjrRKZi3agwdBIV9hQlL4Of+zI
	qZNidstEIqtt2bJaa677wvUJTzIEp8mTrWuVnAtexqlRBKIpY6rhkWyIIQa/37fJ
	Ps1mnWVE68EDWMGge/NtfVRbhEFK7nePiSD63j/CkEeNjTDzPhaK4wQ+dUB5sMMd
	bNw8fOmQbqM5x5TZMRn4312e59No7s851/oMG9dazB2DpaYxVuGahHruBSwCKptG
	wuxe4Q==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9mgh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:11:13 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd835c9fc4so10870137.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599473; x=1798204273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=;
        b=XY3BJ6oUNqQkN46lTQaB1TvWKHHdw8dLopLI739/pyQrtzNh7nRl63WWr9POsO7RoO
         wzVOZjbGpMLSzSR48YF6djV8zs/0lUZaZ3RTP7TNZ84a05LYpCZIywrjy5tc8rMwGWQE
         QVQPPQHURPawIMZJdOBV1cmZS5tyAamnMTouz4w2RTTSxt5vLtw9TtxTS+K9goy6pPFk
         00Ekr502+wUQLlTHgOTSzqDL3MfJ64SxuXBXE5+/lSaLlKwo/zkYbEOZOFWuTyV/Vzcl
         NWQ6/2Xtly/IZRpfTfC2y+izA/hXIh9EEgmse/G18bL7CondimRpOiO9BwLxI3Pn7l0Y
         Z8iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599473; x=1798204273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=;
        b=CqjRfSuvsQA8zXyN/U3/jww2XWHN1bykgn58OJCBCxO/QbfrA4V63WHBNTz96NRURX
         5580gXcjoyZ/62M5B1m/KploJnskuJfRr+xVMJ9MAtLSXS3w6JR2cxmVVPAAT1D9hnxW
         /j3S9kY8r0oU0LFjkxFVzy/glb0bvg9HtvysJyT/dYsIJ7ZAw5zQ4oLXUsaDZOZQrk2M
         dgsUYIlgtHGFyd/veDQR2rLlLu/X/iay575xRSRPta+NsER9Y7vSHTX4a0ZFbsQH7uVG
         sTnqWLWwK6qZxouSW9vHogzghYJLD8vtT3K5Q/olMNwzbFfMEVzmf3tR3/p5v8/KiC/V
         5wSg==
X-Forwarded-Encrypted: i=1; AL+hErF1hvFEkXXXY86lqJsH5+nC5NZVS3CqyIAAeQZFkdL8cw5vt5gukAW5kO42KdMv0bPYF7TWLJmA+I6aRPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+FIau9/WXTF8+Q5fSHnolsDLZgTrxdJky8wle+TADWO3LSlBT
	wD7iDaFydNGKxPJKPLctAFN5aAQMTfvWB1KEGvD6Wn/l/3a7hIUbN1WUyAPXrP35senhdBKTHLL
	iRDcPSNM05ygXZAJ2f5HvHPZjPVWWzTznRSuZibmUi+rMJg3OtmnHejuBuAdUpL/Yv3M=
X-Gm-Gg: AZFdTZfG2SprzPtbGdwYPcF8qFtHV+8B/O7qmc51byVfxGzsle8qD8KCXRP54xZfqgE
	7lS0kGnKJqZb3rhHge1N8MsYyZQ6ZfZ6yWgMl0C4Sxji84w+vMp0jAVrbTlyv6Cd+KR5aDa5WCH
	wHmlBTbzWKLLcsHXN56KNY0zVYuc0W957jM4BWd7q5WWYZxGHBi5fTY2R554YfiZAgIVQMJlZee
	LSI9j2BrpMjRWpgJHMIumpm8IPQX0ZtXu/EkfLCEh95xzTiRZcgZD/AaVFJQr1Bet+2AxgwgFgu
	pvPvA4iL1uH3gCp0scDvgOHAER2NL7XvQAZRRjekd2xj8GXYKn8unIQ8jk0BllcW/z1bYt3VCJH
	NocJSP3nelRSAaZNQ3vb9+n0P6OHZCekPxVLu9r2PTrWWDvfKAmy+qmhQavI5MztxzUY/SN2oAG
	8TBW16zA==
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2724159e0c.0.1797599473305;
        Fri, 18 Dec 2026 05:11:13 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2724121e0c.0.1797599472838;
        Fri, 18 Dec 2026 05:11:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160134366b.23.2026.12.18.05.11.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:11:12 -0800 (PST)
Message-ID: <f1d45e77-cdd0-4136-b77c-b7e7e8fc31a6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:11:10 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add PMIC thermal support for Agatti
 QRB2210-RB1 platform
To: Raj Aryan <raj.aryan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com>
 <8ddb1fcb-5d16-4a58-8279-a8f574021626@oss.qualcomm.com>
 <au2aS7m7DrpA6B9R@hu-raryan-hyd.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <au2aS7m7DrpA6B9R@hu-raryan-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _OHNMfE2E0nONON7qkmOVC5zroP0Enur
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/DaF4S4c9KJM
 NCG5Tt9rasKqKXAA12MtnQ8neexMOEOSesM70qHi7OzTOIYFoBKzATLXzXdiObKJF0eqJQxBm3g
 nEBqqtFprOZre6vUnaaTxW9B6gPbRpk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX+Hcn44bwEYvp
 WDT7R0/buwqt6/acaEPPRGxTNHhiA9zEDy5JexOtw1vpJ5wiAw2tf2KjpJ/vbSbmpehFm+4KCGd
 W/3tzMoF59b4yaMKkCrmf6tDl6Ve/gQQxmcoeNqctg8+U0jTI/uRoT/5b5jKsWSYPKvbFmQPcBC
 qOY0o0Ax3wIV8ElVvSXh46t1mQk9U3kSdZAQNtdC64tMTNcj0cP6yPHr/yQfOO5/kggwRAVPKQZ
 wP+m+shzEz7kCxIz6vOSjEYXODkOyYlPZYaHeZ3ksUlNR0SQP9Cm6Dv0FCg1evE2mCTBWmWDHG4
 h8mEFT19vWgJI1xnLNWaAORNqEIbej3uyjzmACkykm+SDJ9Ba8ST6CotPbQUnmGelDOhMfrDbhX
 YpFFxg1++6MuwIBD1m0sCrAizr75/GdJKfyFFzYr86wMNXawuW2pl5vLu4F/c7LyI4hkMZRd9Tp
 ua6MaLlIxiKmb740VhQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2530f1 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=fnr9FNEcw7MFidiveuQA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: _OHNMfE2E0nONON7qkmOVC5zroP0Enur
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

On 11/6/26 10:13 AM, Raj Aryan wrote:
> On Mon, Nov 02, 2026 at 02:06:27PM +0100, Konrad Dybcio wrote:
>> On 10/29/26 2:47 PM, Raj Aryan wrote:
>>> Add ADC channels for msm, quiet and xo thermistors along with
>>> their ADC thermal bridge nodes and thermal zones for PMIC
>>> thermal mitigation.
>>>
>>> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
>>> ---
>>> Changes in v2:
>>> - Moved XO channel into pmic DTSI file. 
>>
>> You only moved the channel, not the associated nodes, please
>> complete that.
>>
>> Konrad
> 
> This change is specific to agatti QRB2210-RBI board, if we move the
> associated nodes in pmic DTSI file, then it might get included by 
> other board files which might not be exposing them.

But that's the point, the XO channel will always be there, no?

Konrad
