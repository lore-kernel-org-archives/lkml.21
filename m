Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326603;
	b=mePV6UU4cyjs3eTyBja7++0YE4ZXSVmm2JpjYMFXcG2U40vHGWOoGcvobPwN3fG4axZe
	 pfx3pffRJdLBX7dsXpiYW2PlcubL3As73UocQN4QJccphWwQ0hFlrc9NSTUL4SmAhcpR7
	 zh+W1NxU0UUjqaloJeL7cC95iP8iaE1hyWTdxSky1SmobeAajnWs5/JQuqw6SvDMLoASo
	 V3Iu09MV0edgSVoCzC7VmkM1XuCHj2TfeQg1HA6Iu5ccA7CXwGUSM2KNNZXiFV7/8J2Dr
	 KnFOoA0gZKqZEEqAPRG+pRF2fZAhT2ebV/jNQHv0Ude+X7TB4e3IAbhan2EZsFJKAWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
	b=OsdcVyTL07sFHXNSCZrXtqPAPTpQG/IawFdmzT/judVTmSxG9nreM9hU5wUI2HPAEzgg
	 9jFJAiiI1ewdI2bKcHPlKBFcBSmvZS78Qd8gAT4DPVU50rynn2sbVaIDCfrfRU5OArdTW
	 fEd1CztRFOaduc3ZEBzZn7gIhknwlM+uKen1FaFN8FFNjxHjYmTiOsMqv3iIUzzasJHtp
	 Ceb7pkxtnSwmWwYvjTc84jG9Nx2SUlP5+9VAO17oZoEZKsBUWYldQiDhcl3J78i4EWstC
	 YufiNGw6se/qT+rkUv/qtwS/90Ylwv+i7ZDJ8Bvas5r+M9diAxTxpZU9mcH5uUWv2Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hv/pub8L";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A8C606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A8C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hv/pub8L
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8ocbu3215756
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=; b=KGpKj+loEElJQSeD
	W0WyPJ6UK/kc3/KSy1Xd0IgY7HV+5L4NN6D8bkdk7CgY4e/06Pwri8kWZdLL0/2W
	PO1nEwrEdlKBi1wnxGGK0KRGAzMOGb0+i1BUmmJIpi9imonZmnhCre8QglySjfR7
	YGc/zxqimMFuse/67bGskhaq1X4KDyHfVY7pCKe9VcGCF/x5YU4tbZfS5kmbXAM6
	l3sQkpYw4A7IyIM84ciMH+wrItXICw9NdhePv/s5Q2i3mffIwq7TeG5mO20h4h92
	qLiwlisD3Y+uPYerI8KBTuCW9/hQ6dRdqqr6EgYPY6hydQikRWr1eb4TgFFzV1p2
	R/AUfQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtedb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:23:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eafd730b4so670031cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326601; x=1797931401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=Hv/pub8LVTAkKq7D7F74B7J5FSbIM8ZWNmiWzIs/xJwUlSgw66GMJBRdbRSZc4uFKu
         Bb1cqFyLOCM0Lqc8Vxgk+RRCNvvCN/Yq7SLVEEm8T0pu1RPU8uN5i9D8s1VDkC97U8Mv
         W1a4PST3i1X4yjkVxKfSC7ZahZbFWE8pktHMYmq3yMKPdtchW7lrSemzbktna1F22zRz
         UpnqvVGN+oHLKXpxE+JlJQXYIqMM8N4VuqPPzYiVqhR7Ooat/gQErKv9jq+ptmPtNalY
         VEAle3wGASG6aEDa4DugCwHIL2iLppuefurMHjaH6JD3EHpUyoHX02MfqhPxUKAY1caw
         44hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326601; x=1797931401;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=KmeedYFrzburj5cVYr2IDIvIUIbm5cHHJ+xGVKCYV3vn0XQ8+a6w7diKXRVwnmF88i
         33EMNnnOSP2mQvYr59QRYAB4tPKwIlQYiMbqq7+rQ8LgKiHm9uRxrJDqlfs+5pzeXzWH
         tWJgbgdBqPlhxD/So/8fas6ZMTLLvk6gz/YKWuFqh0zks4cw7tXzaNKLFSaUqbKfISTr
         gclkmz+MyrnUBtuq6Pu1TTDh5wY3M9I7Gzow8gp8Em52Nf8OAHn/axQHEBrKoMZIrAVx
         hHFkKfLlUvEwKdMrcJD9iunDmcMt6JGPq01WKh3Gm+76uOp6Kq2GXdh9Cltu59iW9QvL
         J+IQ==
X-Forwarded-Encrypted: i=1; AL+hErEeoisidDTIm+BlX10JPGSc/QSh2vumufHFCUtNcCV/XY2LRvOdkPG5OTJ+MbyIAWQdS/xN28nLidsnL6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l320tvIUVP842OZZdVL42s7bvE5VsxapJXfMLuNcoNCzVrOPN
	WpOO6Y1VHl88Q2QAf6fokIHFH2goUzuvYmg4ejL+3QIEoCKLlYAhV/hCY5aJwwTNAP0mkRowE5J
	vvgOzrVDN8ZsZZUHt3zCav+LWgbWwryCUr9WooW/SAXxfPj6l/LSJTC/rhqFH3eJyvxo=
X-Gm-Gg: AZFdTZeFvwStj1Hb/ovx+CAXjX5XkCkREL53fwlMEkFiRSVBZ/UwwuppxSPoqzDeipu
	U/2Gje5PjxTvCHiMQUiFI3o1Uk4UzAT5ZlhcbGNQj9UOj8cl0QAUUdTKm2Mb0NELNj4dP+JBbm1
	R7CLqyGYGJiuwXULFyQswiBXhrC8MiCejQddXt8SiD6iVzQEmTMhAsQmdc0GYeV0paJrlSATYkV
	2v95qGWKJDwO1GzFpzR3x/CINESR3XtMj5lJt9MCundmfUhrjQYafpPAkKL7pgiwZ3Cu695DOlj
	7jYtekXSDp11hpQiRhMaicmUxiMFCqzK0FjwBw4k1Osw1Y+3vrdTxVsX6fLh3mTF+F88haCYzg5
	tc8N6tUzvSKz+GP1uyGZkfdeuTlc33G2kj31+/WxOi0Ct9Q2gKb2Srl/cD3Zi2cd9tF4Leqc=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30376181cf.5.1797326600788;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30375781cf.5.1797326600227;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892d14sm36801866b.55.2026.12.15.01.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:23:19 -0800 (PST)
Message-ID: <f955a731-45e4-4bb8-8fb3-2ec5b04e676a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:23:17 +0100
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
Subject: Re: [PATCH 06/10] arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable
 fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX6F9WRBUTCDKf
 xZ0QHHU6zbQLTVNdrQRCN0ogZEOA/VCoeWw48+/y9ursghn8kChdIIvMSpWsmj7MxB57rWm9cA4
 iL4xxOID8ozIgbkRk/smLRxgDdl5+Ow=
X-Proofpoint-ORIG-GUID: 5aAy4w9tmJsWLqoVJFmiGTp0IRslTBxW
X-Proofpoint-GUID: 5aAy4w9tmJsWLqoVJFmiGTp0IRslTBxW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX02LR4gXWIRp1
 6Gy6ALFvPcsPtdY6bwYAgnj0CZLFNEhxrEqx8hcTbf066LV49E5ryG0pkFvB0rJwHuQpqQmkyHI
 KOT8ZfkqKrJ4/iuHdbpyZv4D+P7DGCu6neveHZBgfrfot71d6VfpRAuduCcACyiTmYF+g4FTb9K
 jYFXySvljT6IKzbc5/zsIAh9DJv3seEwZ6z0VTwvWtNR1SN0UF/KQIQ/qJZurGoWcv23S2772E1
 kinQ0IDQeYFu8fUGde6KP1FMTvuSxsDEA1YDm4uYWFfyDGYQvi/YqE7bbB2Hxfc2V/zkIIkn38A
 zbySwHbbSYcw+Y5dpl7dcB8uD3CWh0M1sBh7U8wDAfOrwhDJkqOf4ZdyLq8H5yGkX24kYnRo9iP
 hTWOjvKFpzHkO/PwQ9/E7aUKeMZa8R+aZ8cIm4urhFCtBYvH//fFeFy6Ms0/EZSeZ1/eopxYiVB
 FyREDXKWcaCyMZQIwfw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210709 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=69U_lPUpYA5-crLnOr4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Xiaomi Pocophone F1 (beryllium),
> configure parallel SMB current sensing, and populate charge termination
> current and JEITA temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
