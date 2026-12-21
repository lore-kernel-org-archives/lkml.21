Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845657;
	b=yRVOhPMG2Fj1xpiqEDA2E8MWyyIpMSEITSgt2jIHa8nXgHr6IQAkb3n/tjFSKcD3tPK0
	 GMR18sC7Sm2/+J5TDUCfC5DBMMmO9kX3d1+cMS9vNd7euVWGtX2KKupzyayvqTX513cQp
	 rQs7WBPXBm1ILjOPBPlGqIEXLCl7bS7fhaTJAXOlrcrjQ9uKtLRR5IKQO7AI5b/n1XfnW
	 8G9pyRCF1RjkTpr2cVb6WCNfeoklJdDfyC5he0NdErKrxkVJ/eu7T+lhV9BqrJoQjYQoW
	 choy1ltK8heXWeUsc5e5YaCWDXXzA14kyA5g13QDRj8oW/yiAWk6sTqj/BvAKiTdH6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=;
	b=IQhwwiWUo5NGp48pGSkOlN+coPlAXjzv7SPsQKc9nKhrpW/UYMgrHfK6sgmvQ5KRst/L
	 ArS7swPyyW65UpHQ5f5UVzJLlrG1Lc/DqrugEBWcQv5KV57Sa3yZ+DnT4yiogwE7cQk9U
	 AmITMNseWMcdx5AFFfuGcgLHkjnkLRNtrvCU83tBv1/1VBim68STlIMKkH5aPauiHppkw
	 Njyb4q3ulvLB4E+AJbrbyiugjGga3UiTsIm/UHut+XWanwGJMGeYg5GkJnxMQLXBMgrjy
	 EV3xxSU0Efm0UfceLYA9u2YAShgUqW2y/X2dAYAD183Y3yTBYp3dPGuItceqIBiqt+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPub21AJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SsBv75mB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DB1606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPub21AJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SsBv75mB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pCNp1846844
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=; b=RPub21AJhs3XImRZ
	p41GwgI1y32H1OvAzuQ35ZfZoJxaa1u/tBblaXHSAk7ixku1TuC88AmGMs8FTFuZ
	nJa/xgSM6q7o48WaJjA5+l5kgHU3+KIhtY66Wg2h5GVu3eegyuRxB62TqMcJ45R3
	SLHZMfszWM2MN/q5SkcTOnlGtrLJ84PrE3pyJtmZuDfsjStRTmQ7urJtBW7qOGyQ
	S8+YMPTJlL9B8W6+9+1rkhNUSyfUp+L2vdoL6EiML4PU/2XpbrNEZelmDpH4Ngbh
	3loSTSuLY9dZqj0WcXabzK/OXLd6eKxr2ekR6KHy10xwobkQkJhea7T2e9wQgVAc
	de8a/A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8ks8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:34:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56075ab7cdbso4149741cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845655; x=1798450455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=;
        b=SsBv75mBXJUXF61rvbjn8aCM3phwVKA/XAah/L3bhFKPBNGXFmMdAdc6yiegZeEGf8
         WFuQiEA7Heh3lVKD9G8Pat1B/PSr1I5OCTm9O+ufMS3KYT1OH3OzOew0VVevaMlDS5YT
         W7MgQDEQRLIUPgWU4WFLa+TuMhIJUPdvV9SB108yZRe7rruJhO3Mirxtsc7yluA5dQDL
         52pfTe7TIe1dwwPly3JSBQ6sWVuvjfIhiWaTvSVnMdwUVRs+8OCcZRzr0IPkuVjqYcK6
         sMi6bjDkm4bjMopiDMXVXAMZ0Tqjc+kxmPVn1sJLDruc/3Obco9ZJKsZXEard+ltGpkI
         Ecpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845655; x=1798450455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=;
        b=fgBAVsh0dHCYVQaH3GQVqggFP+02ZcI7/UlFijdqiFpg63cL9JJOxYdjTdlLARanjX
         3yX/eKEmjNfqxHBW6H4rDhN7QjJTuQNFLL5mXFUn9JZEQg+j1F1bdMHDD16iRcwDXVwm
         IU+RKptHcI6UvC5U75eRP5QgO39kRrc4FvH0EwhnvWJbzKFOj/rVoJRTKgdHm7ny1wOZ
         sktzpTt/Swc3tscr8cRTlqyQoa1iQdCfbzesdYR9L/mAZ8bX/M8zpi94AS38V4i8HL9e
         e8QZRjJvA08e8+7SEMRMCYTF7whR5R/ysOcKYtNHbD605fWwbWZJx6f6TWYxL9Rb1CYH
         b/wA==
X-Forwarded-Encrypted: i=1; AL+hErEYN78MacgPFXf6+2RY0fvRsOsT5AR2xoej7ewgJOseNK7JM9kOd34GZsC6oxJi0z1zS6rgfb6wmSyakxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVMw4gBF0tl3Gn+TnmeZh8zqNqiBaLEKsnnCW0LVyVvkdTbs60
	KvK92tOpzQxW1Z2gqRwsleWybbUlTfKVC7RRTIgE49ytl4DBdbhl6qJCOMLwaIpcCVdjqUb4g8v
	fbY7ck4FnxrXRvNL1gul+UpX29iQkMxFpPoMTLT6OoMoZOjHe4jo6cP1xzXbyxwAQBn8=
X-Gm-Gg: AZFdTZd0AOxz6+NRgv2RitP30cJkq0aoC64zTmHjjOcGVSq3c76UQNkmTVfo9zsOARZ
	XDkNuGvl5LZt+ZWscdRbNJGcay3/qldRpp8NL7fSFKhg3s2kdeGqr69GbPfqmZyaLELXtWmaE8P
	fD2P7DEaENAy/XwkC0Yr7h1RWHsaOcxpPltm9C/6bqbzg2UCs9fjsSx+R2zu/XGJ6/SbeVVQXd2
	hmYphbFV8apaXWT7SO/mLjf/NfLFo/iUhlwGrOdYpXiAb4Iykd8eODVs43vySELmv+eFJO0fSw/
	g8XmCH/LYROcB786hbtcWeh52vpnogjhw5wKCHaQI62C5FM1CtchAOipRrL96y7U5CTqNUxAveM
	Gd3XADQKjZ91uLgmFyLNjx7uP0fM60hVxciEf+BVS9i+P5nYXP9wcI62tx1IRhNR+NsCiz+Fc5j
	gSSvRK4w==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr52846681cf.5.1797845655030;
        Mon, 21 Dec 2026 01:34:15 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr52846361cf.5.1797845654557;
        Mon, 21 Dec 2026 01:34:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm163076766b.73.2026.12.21.01.34.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:34:13 -0800 (PST)
Message-ID: <003c4781-71c2-42c8-83ad-bc44b864d369@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:34:12 +0100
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
Subject: Re: [PATCH v2] ARM: dts: qcom: msm8974-hammerhead: Link the fuel
 gauge to its charger
To: emcp@enser.io, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221-b4-hammerhead-gauge-supply-v2-1-6dd427d1acd4@enser.io>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-b4-hammerhead-gauge-supply-v2-1-6dd427d1acd4@enser.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8TPs81JesT9z
 eGrpadncJ5X65KHFytMm0a89BxS27QbJoHbqh/VDyo7mhUQMIL1aaGEudnDNGjiVlt+iRHnuUqR
 4cY/NZH0JOyfUDeWkrO1TXRtYmYwUj0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX5czHeX6PuTBp
 e10vSXuSZ9242fILnlZ0eQLHMytpflsey1m4HjcP6w3G/iFPdnge4Q31EDEJsEskX+IP1KjiEwZ
 yFDV4mQB4RGE3GYz+PvxmEWHGqbfN9SKqrhrHOXkoZejAgvoZfseBxjt1I+Ftr55eM+swMRpPZ6
 5PJrQEdJzimOuuAOqZ38vxnilsbdXGXQgMg3CkkHGjMhit9QaexuMdUF5saGajY2x6Q5RFxUmc5
 rp78Mt78f9fhbyYCH8ffgjLsvI+cbZtxdD81zR40+OS3wbVkWH0SvAODHY9/fsNukGV6snhqzpA
 k5efnWiS2CNt4deoaHPDNxj8UaTfXBITbyMTfiq1mAAZOXd10rm6eglpmPWVr5PMNx8M99GKAt0
 zz9ARJQxRlpW3+LZLEk59/Iv5V61saSJ6OQBq0Hk2OlSFZtniEftvSKqDpY9U6C5RHYpX50q+Vu
 pVhBqrrox5dHB+qT8yA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28f297 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KWQafdZA6I-zbl-kF60A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: ypF2nGTRe4gY4dNGxIw_WrTtqvyxbEUq
X-Proofpoint-GUID: ypF2nGTRe4gY4dNGxIw_WrTtqvyxbEUq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 8:48 AM, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The max17048 driver takes the battery status from the power supply
> that feeds the gauge, but the gauge node does not name one, so the
> status reads Unknown whatever the charger is doing. Point it at the
> bq24192 charger with power-supplies.
> 
> The driver passes its fwnode to the power supply core, and so finds the
> supplier, only since commit d7dc0a8b2467 ("power: supply: max17040:
> pass the device fwnode to the power supply core"). Before that commit
> the property has no effect.
> 
> Tested on a Nexus 5 running a 6.16-based kernel with that commit
> applied: with a charger attached the battery status reads Charging, as
> the charger's does.
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

Same as the other patch

Konrad
