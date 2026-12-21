Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858738;
	b=4cSdULanu67F2j3iWS1nZ5edQYHr5MwQsWoYPSRu7cHfnRmxMk2tv6McBg90pP8P5fCK
	 aXBrNmW293MPVKv9mClJbiwVbAbP3wEnrJoEdwPH4tM7ZqTKgB5aTrITxqTgpcRsmBEui
	 pVmu7J9/I2U+czlBYjr3MNia9SR6Wmv1P15NdDkB1XmR44CIFgo6mcKahMEjo0n4Ots56
	 ik2euOpAF1wB/bARseop10bB0FdwxJcaxicXAOUj2lFVzrz0gQYar/wCfdyTqZaCld5h7
	 wvJFDhN5pCzshyFNp5poLBHD0ktDR3KYEBnZZgNTko/VB8bB+zoawZIgre+tpbHHyxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=;
	b=AaJjXxaVlCP9TYTpNeLe9fRG9/WhvsyXXDqkkNFx/ppjfhKdp+wqaH0iLgw+bk7nhd9P
	 O6WkwlcFoOSU9q3OJULu3NZqHOEiKrWKcOmw6sUeKMoelvq+8eIb0F9ERXNSFlo0WLsAK
	 D57mQcqqg42Xnh4Q8fTKQl3a2KMdP2TbTGWGmWoBYr9wMu7ezFI0QQ5n58npejGkeSQQm
	 ekk6/72flYflCD/VBI7n4a/BOWkmpR9JcMXn72k3nBbdQQiJC7BQr0wFxKBmWggPb6lPR
	 MG4XX5mbyRWEnIFHrnkJUgCscQ/p7QActb6wyVXCBtY4iK8URAqL89BpzyekNpWn4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S67n9iir;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JCmgFmXh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4C1606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB4C1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S67n9iir;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JCmgFmXh
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVC124068182
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:12:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=; b=S67n9iir13aD7Ss+
	P1U73+a7ZRF8ImW/MG8esxhaUSfU4hrn+/GfHzb6W5LPTt3InMWFWYo8kW6VWpQN
	lcVbOtpOhdCii7gUeZI+wXGPRTYQjUwvdIHncr/vcx8S9XAjUIUp0ERuAWvadYPp
	ocQsajySygR4QutiQEmSHZ2CBLTub0UNvuPZfNWICObaBY98Py4lA+Fz2LtTET/5
	bj/IkLfAxQoEoYiNCL4b4mocWPYWAXJrthYKXgUownVjEw7j9TvYe4aEeoSTW0jU
	gAmygrX1dj+LoOsgMQdmjgHwH23QOk2f3TwKfOGRMMHLn96sE5Sk98NWAsCwuWLF
	VO8xMQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sdnb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:12:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9533f80dad2so13581285a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858736; x=1798463536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=;
        b=JCmgFmXhQuNH17z6XH4TuzrYFgsDvU1TuLeZ5Q+y+I0oLz5nYJu1ahuSBeQIZ4V9lU
         KzmQUF2SloeDhNAacVX/l86MPWEV8M1ur9r+inNrvTkmTIdM1VKCsTwSMS7OOhLCLg+C
         v/jrPm3aJ44g5JvlzZBdufQmZW54x6GN6Ujdbsy2assYpcRcPeERpG46fHy8ZtHgbsZO
         tyUprUWfYpDE8W/KjrclG+pBr1KpbAncRSYLoqVA+8u9kmM3x/Jt0Bm5CvqDfbg4aqYB
         6ID39mvNC0U+qyRe82w/1oLp6YrV8GTSnzj9v3ByzyI2NbAxRrS9EvefBm/dV6UBESSn
         BDKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858736; x=1798463536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=;
        b=esibg1HCWPuwP1Hq18bE9+wzPWWdopMtKowrRUgudttQvF4OBDzARJSWgJQPLbLt6U
         pa+8/8Gy0eg5Xd24fm5qYF2EkAohuAGXyRAIfqXVWX7MlRuLIAhqrLKVYbhwky7jteRB
         HeFPYgKpKRByJAucQZOK9WJpR/8QatgtV79P4QK/SvI9zHeRTsqB865ECedZZR5CJTy7
         tfJD6sN3Gh4gaVqhUFLFN6AKlhW+YJGVe00rsWKThAyggdBxwX/FT1f7E0xrh8k9Ix4Z
         JeITAd3NLct0xMs7KHG2sU5v41WuJx9ITYoagLoSQZjIoRKTXS8/O52pkhjI2mV3oYDO
         5Rgw==
X-Forwarded-Encrypted: i=1; AL+hErFrNjrYUJEcSEiJDj2odCF5u9Ju5fPE4ruggG7FzdYnDJCmDshAgPQ15QRGfCnxxM4LzA25jH5Ka2vIrI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1QAE4EHiZUXoI1Llh3aF9eGwSqmG3IQamcZUhZfgsOYt5Ov4m
	0q3hTIR6DLaQlx89t7gv/hFypOOU7OQw+hJ0+pZ87qOxWpZByk2SufHS/y4d1n4IyYJpID3uBRy
	7yJuSwDa9hEqSgq+7MDHVb07ggPSKFe2uErSOIWpK8EJ556nDWa89ps5j4WhIBUBECFQ=
X-Gm-Gg: AZFdTZeMD1jNvMjdG8J8cTRZPW5CvwcztHN9iDAYWYhoNRDbXyHnBgZdYzCkiqp86IO
	8+/L3mI/PBjtGVDMsdlfpqBMZMe+aX6lq0lCuiz8duoX9hcLLLXJwATyll+f5fclWe/8lqflqct
	1opZ0/wk2PtBPHSp4/SssqOlIx5KlloGnScIZtlFqJkmloAbpwivOn4CapucoK4HjQCIFOBHEeF
	p49eKgz3Plz750znyj7u82CjTVqw9dmtlGnwbfJomZ8mKTOD3kSR4ITLNPPlXTbziG1cmsXKDU9
	2pXboT98rcDLqlSZO6tE8cxStBDjg3lcluO46m4PgPyPdrke0/jErF9MMydv97nnEEO1mDLUEbo
	1N9LXbnBcZdW/AHzL+tUoMyOvy8fdr0q3F6FNlElKs+XMesdKhMp7NMuclF9Tv9S+/UC9qTx5wA
	xg4aJAyQ==
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr25358785a.5.1797858735865;
        Mon, 21 Dec 2026 05:12:15 -0800 (PST)
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr25353285a.5.1797858735450;
        Mon, 21 Dec 2026 05:12:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cfb284ede9sm1136608a12.6.2026.12.21.05.12.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:12:13 -0800 (PST)
Message-ID: <bbe3d905-ea09-440f-87c0-234b3c2e20bd@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:12:11 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: Add OnePlus Pad 3
To: gollusciolorenzo@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-0-c98051420bc8@gmail.com>
 <20261217-arm64-dts-sm8750-oneplus-erhai-v3-2-c98051420bc8@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-2-c98051420bc8@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzmbyBxL0Mcvm
 UVpD31esV6R4UBjxlkXXr7fyIVBzBYnUVDz6AhK4Q8VqUzzcmBYjVOFaQVfOGufTwFXzYPHv6dv
 sjatIXZP58aLadUiKoaQ0ec6nBGALcU=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b2925b0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=aND_8AOnDNulRheZ-esA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: VNlsEMOw13ddRgmB8EF9CyNgvy1WZwmt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXxHdhYsPx1Xml
 WkqCsOhfaEwzTvpAbtCI3haUhLpDimXJ9XoAMgswb5g9RcKTvpfVZObTbCsv1/ZmNq3a+WbppgD
 o5Z1w/DEm8cQw5TwK2zLWfXruU7qk8vjVd6i3bMek30mcYTSPrgfKeZOimlIuhrg/dmXoJRlqFx
 neO+SnXYqtVuhPCgOd1c2+7wPsrjGcg6RjHF2+NzEakX/ZApItYbV5cOIREaYCpvBftFeFSg6Vq
 KkGvBl1X/ctCuGB6I+aeWQr722CURNYF0467ZrNKX+7luEU0NCDSus8N2PjSuLXQ4ryBI1L4m77
 lmi7FPtfUjku8S8UdjfwN/WKMocibJdbOBQcdL7TjcDNo2AXHSEcVw6GDc5i6wv9jrazVMH/ezt
 9V+g7aHMWaXo5P3OFoCcPByN1VyulENrkyfyYG8+0ncQMZYVFKV6cD70yIP9fQjmJTdFtcRLXjH
 tvwFUuIBu+Lr2EmU/7A==
X-Proofpoint-GUID: VNlsEMOw13ddRgmB8EF9CyNgvy1WZwmt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/17/26 12:52 AM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> Add initial Devicetree support for the OnePlus Pad 3 (codename erhai),
> a tablet based on the Qualcomm Snapdragon 8 Elite (SM8750) SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
