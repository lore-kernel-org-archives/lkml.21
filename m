Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430149;
	b=yyGNk5puUBSPXZjWbzR3FoiJXMLACUeEwEVXivAXC0y34SKAoDRob6yQbp5OynJQCXyd
	 PXiGxfOvRn3LwR8fSEpvB8OSU8LHaHNR+0Bh6dAqY6n6ERXWYo3XDteNtbgQo0ifdtGGM
	 3p9LxCUgeucIYqdpLGu+YKiSu2pVOLvbgT+Yr/Qye5rpdkOBgRUZbZsAto+NZRJlxx7Wb
	 aj6auGp7T6U2gC6yDR8j4JBIysf4FzNxhVIr7NcKl4rg01G+qOqD61f31VwpBjYg6aj0R
	 TCmvnfGlnpj01NkVdfvYA8BFzm2/is9Efp9ZnSWkMprAtEC/ve+SZnjSdsC76P18rqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=;
	b=x23Sl57tBXsgS9mCPVRqpH0rLx7/heausk/WfbuYaCd/QVLW9h9WJabb16Nuoy/JNnci
	 BAuQlpFoP76NxGReaBI0O92YIJ7+fOPT2XbW9pmMXJpV9ltBp3A11PtpwLeVWgxshJXu0
	 jIKzUzyMJ9bjP+bNlTcsCCT+RIsSAXDFsgH4yl2GGmRoJearJBMKZb4d48td7wlKnx6OP
	 8Zrg1OFkVtVdFeuBtFw6shFWXK8o3QVNCOb8rWiBpg0sAbGRQfl6DZve/57PC+oHZShQ+
	 aR2KdDddSwkqb6AANVi4mrbYFlsuHKFEVS51vhO3u97FTGBODP8HzEhmQDvezLWh2mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhPmp9uy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFavf9s5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFD9606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFD9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhPmp9uy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFavf9s5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEkN3909879
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:09:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=; b=dhPmp9uy3ktIxvyi
	n4h+P04HqQnCqp5tqttSDtJeYeUa/SA5y38rI0hSE/EbLEFEOhRXPJkQLND8bap3
	4EXphuZoRGP8gDJtvRJFaxlu8fhcYBGRA4FKJn7tip/9FARC3jmOqVqMzqFBQfCD
	6ytLI3St+DLLEb1xeA7RVQyKV1aH6SJjyZVDFjIBKPyGh+qDgcH+4hRUM+E9eCTY
	F35qdnYbxP6pYXVBaKuNSu5JDSjpqjqXK8c+fGtVn/dn6HiowM6FLPs5IWK0ZBw9
	W+gnAC++Vpa+ABjsd0bqiKKOlj/isoMK0pfWs0KAdHzU1Sl95twZv0PqTG8g8DXP
	KZ+N4A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh32rm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:09:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso98444137.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430147; x=1798034947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=;
        b=YFavf9s54paSsQQu8TTHiK+LzQQxnjBHQId4aZrawZsioxijOKKPVwOFxUXBPKIo5X
         StHjZ3kFfW4X039cqil/uf2zLrZvrEVThefCDOGhVHRAUYm+cXmSGAGHqPfsEN+sCnVM
         iDZqECh8VCdhwNC+bu+w4VNvfJQVkEwOQIylWAQeah/OUHqww3usjNeJY/lSk3hfv+Eh
         CbWoABFeQ4Uf3B5ONHuUr79DJdssfzdoLwPbIfi0R3XK/mWuSTt/qhX98jxutn3eZhii
         jWg5zojI7d3C8I1T4gloJdCThJLiZgPoOWdxvUN/txC9vbBBih9I0+XIQAISWE0va+Sp
         6zyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430147; x=1798034947;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=;
        b=CMtlUQCPcQWAHoe/j4kYCgV0NqM6OI8PhaqUWdO7B9LHDTz2thkOs5XUzc/cf8GM/M
         XbE73HlgBMayn88rvCZ7SLzgQNTvUlwTr9tDlOfSq3A2Od+PpOkMIEPO+RkRY/mTdRh8
         BRHUbLY+8jn8zOc9oVVxwGwYctM0IHm6uXL5R0fIKHjb7O7x0q7Lg3SNpFx4+EQpCCyn
         0KZYTbLUwbealWdbOl27dMzpix9i3wGPDPBudhUZLyR2xkyDie0YDc98a7D1H+b7DQVs
         ZBw1AZwJY0Zk/72gNSldyDbcjSUjN6RIynzTPQHx/qHH6WMH+Jwel+WJUf97F9HhJ+dn
         kWRA==
X-Forwarded-Encrypted: i=1; AL+hErHqph2i6dFALn3N2aFKzmmumGdfvV6p6NJR2rJFc8akrzY+LgbINiT+6P7SkQDThkwELKMVLUulpEwMgyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ5yHST/gcVIZeNV4czl1R5VYnQWKxNqGql1uURkaEKynrqSBD
	zH6Z1kEVNgh9ZHt6RilCbjIldEo3iBu4dQha0kWxhxLKv5fv12Z9c6nsmRLLKu2lDYmR7oTD7Ln
	CqLcJq3JPz1Lbz6hNNu9jKb431kyPpn47aknBe0DwaFpvvabOW0NMpufkUERka9JBlmM=
X-Gm-Gg: AZFdTZddQWsQHt5MW+B4TnoJx8vwcLeAGwLqD9EKCouK45FZZ15zpC0bvpjio/e8+b9
	M/+iCYYw5HfqVUfNTGI4YxWF25b/J7l9Z/SnR9JadhRXMl32zDz90LoG5Y2Ik8mzpgdHgGIWo1x
	grClZpVFHOkB1kTLxIPc35VU3bBFQOWG2KSmYaQYMGZvQg9hsguuRbj8OtmeCDLiColfIn16L21
	I/3pVPXYxMIKAjtejwa5K0egxf2M26mX1CDfF1FhJ6+Hf+HJPk/1OuZHho5rGePMgFpfv5h+KN+
	QkwOHbVOOJQBzwyjkpglX9wNazkOsme4e8qV9AZVw2zCcJEC2zxXzYExwO4m9soT3MCpM7ohuh/
	jSYxpnsrUwO5flgb3V0lMHys6VZUlvI7YXPU9RnWZxoQ6GnejKA9sMRU1cJlFSPvEaHf4qx3vCH
	r/AprLaw==
X-Received: by 2002:a05:6102:6101:20b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dbd026f7a4mr1263744137.3.1797430146758;
        Wed, 16 Dec 2026 06:09:06 -0800 (PST)
X-Received: by 2002:a05:6102:6101:20b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dbd026f7a4mr1263689137.3.1797430146332;
        Wed, 16 Dec 2026 06:09:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f25c9sm1226854e87.15.2026.12.16.06.09.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:09:02 -0800 (PST)
Message-ID: <8534b8e7-b367-44dd-b995-79a5950a9bd1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:08:59 +0100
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
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: qcom: Add Talos Lyra EVK board
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-1-73d768714a5a@oss.qualcomm.com>
 <179560833166.84329.10422429006005959147.b4-reply@b4>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179560833166.84329.10422429006005959147.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: D_xP3jZLL_jWLVxsNZxmAx5HjTcHalTU
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229b83 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=u3LO9fmnpe0YNiSmUE8A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: D_xP3jZLL_jWLVxsNZxmAx5HjTcHalTU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfX6u9/Vd6mDGKt
 BWIh7RsIgNqfpPhc3sinVfxpq6lXteh9ICcwZ0ZhZPYoV8zbJm60jZYfQwxPE6gaxVEeHEVCt/j
 9OYkx0L9XbEY+5/H8ZS9wtUl0OrZ2ck=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfX7dEIJGYKLt9a
 Wl9TfAnFsPtnvmgxfKZXC6i9wmuByTck/Qj2AFAgPGvnWEN2xbD1KvDvqtvLAHHKltF+PjT9W3x
 p3bSXSYUN99NfFLOYPSx/CKstsch4A/9bau8eOFszyT/HdRa47vzPqVOW3O3hobQ55LFtXesX6O
 LYUEOGHoD0RENJDpAUg3X95Vbq5VboeqIypEZTTO+6+ZaHr0T/PSbLiSPSR+Qn2+VApUQHeyx6y
 PfcuxXMygczErwYOV+22iB3CfKirhIAPWZ54OINedNW+4KsNkpRpOrp2xL2vDdGGF+tkUGSVE6Z
 DKFQaFihJtecKbW8eLeJnRGhU42vJnYZXojws+obm/BoevGZhr+4bMW3b64y+yqviGr0IJipCK+
 cHtmeXWJElFXSASOy5guv2IAMNhWQw4MXJPh7r0QIWKwQb3VIfiD/zCtlSnk9YaAOomZmieHqoo
 2cB4UW/IWD6jnsUIFZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160056

On 11/25/26 1:05 PM, Krzysztof Kozlowski wrote:
> On 2026-11-25 12:42 +0530, Ruchira Revdekar wrote:
>> From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
>>
>> Add the qcom,talos-lyra-evk compatible string for the Talos Lyra EVK
>> board. The Talos Lyra EVK pairs the Talos Lyra SoM with a carrier board.
>> The SoM uses the same QCS615/SM6150 SoC as the existing Talos EVK, so
>> qcom,talos-lyra-evk is grouped under the existing talos-evk block rather
>> than introducing a SoM-specific compatible.
> 
> Your commit msg seems to be the same (so nothing got updated) thus you
> have the same comments from Sashiko...

In case this wasn't clear, your patchset is not going to
move forward if you don't address Krzysztof's concern

Konrad
