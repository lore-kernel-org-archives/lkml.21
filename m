Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301428;
	b=IFMT/y3XsApPpnTaxl3Yh0T3zr3Fin4/JbAGshouPYFlnVfjyqGWQc4AAgVrN7v9UR/N
	 OdgNl4rbHClvp4LKH+5SQNWzQ6wqaZM+yRPWGp/fiY2fL8iwa6NkOlmqZiwTe/hoF0r9x
	 26V0V9R7PmaqCPdkbPJcWca5l0eNWgRM2T4rEQdLXOkTyJEQTXcNe3YxU0Mrl94Of/5Rj
	 Q9CRLwr/L2Q2WeznwluX+UIOd+p50VoUkG45gVtS1zEajg00Dn9ftE8jLEyiP+gNein5k
	 ExfSYAcc30Cz6J1DtnFL+F4yGU99nSGvk8BZYDgOTm6/SNEvkaSxatTdWcNQRyN/9pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301428;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
	b=HoL73ih+vfvvprUtyqIZOsO/f0wB9Qhus//aj14yc6TcaYT5mT7rrhSLEp7WOa48rUoQ
	 tiRACJQH2+ACxxifg5OQBCvlPvqiQKeMeYq0nfHn8byeRpwbMSJQxgcbXk/kKEgX0eGx2
	 eyR+QGGjdx5a8odIkOu1yirp+QtYuZtKJvfV3L9s4no+GB7rdkZki+KTV3KtkLFuYQYir
	 7Z6y05glskxOakGoAErwryeVsZktunNLW/yRqERFStOdGvpU5AKb0sx1AXiRi9lz5WxMG
	 6r9DsoA2Ty9ICPjqIPRGnHo4wwJbGrCuLFufFnrR1uPzxhXynHcK/V42uFw7zA2lc6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPCHnF+m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcqDW0WO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F67E606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F67E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPCHnF+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcqDW0WO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGC4k1683744
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:37:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=; b=SPCHnF+mYYJSzR0A
	HJO6EXsZGVGNuC3wHYwbQPuKul3FWVqEhVZrhYbx2Ce3RDGQ1azsk/dXiOvWqSZY
	Ms8JJjD2wr0yNKLeZqNqD8tGixPNJ1PcVqRbWvic3D6pH15tiYnHFZ3k6e5JUvim
	XCbF8L3aAYweUbjCENF00flHTnj+HnEBcGCtewpZj37O4PEav90dAYffs1UOBj9X
	Z6XPPh1PSvtnpfLuLlYpRkuzDgxcaCfnFHfcYUR9ft+TZTpwuOVPGkR3oJqLThCc
	ERsHTLANatXvZvxS2glzqf6KeZYgSKB/lPtOlHvzFwqVeyWA2142VkpiVcle00X9
	LtRZWA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durkfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:37:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496156f74fso187022785a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796301425; x=1796906225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
        b=EcqDW0WOV7d4Y9MbZMCxt9ZrWFUMcGTIWF0UfIpzVsZiPGir/2M2UnoB5sgv+eG8ih
         MYzRlfVU8Vpohr1A2Jt8/tAuLdisgW+wozJ8zEIFFj0wd9px/lI+sW0AO73BzLj8lT3c
         vKy+OYypyhGM6/+fkCBA89S3wf9ulsAZRAgTFugR3nrI66vOkb6272d47aQjYAnhH7vU
         w5l5cMcaxQoDhxj7w7EkwymzlaU73LGMfygEWc9QhlxzBqvFpHa85FwPxvCRAla0B+pA
         d+2s5Em9DR32rbE4Qa/pXOiBAa56fD5xdQqP6AOdy+eAbfbUcZPdbm0IGw+pQXFJIa4L
         lvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301425; x=1796906225;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
        b=ByvFNubNaVyoDiqThvFpEagwwbvK/ZPrVLOIuI646bQKQWoJnlkaXbX8WvaxQDDQ0H
         O1Vf4npeoCPHD00UQKN1z2PbX0da6LofLLtNhtPyMJQ1ybRe4kTPxWjSuDWKdZoGCMle
         yqmxpkLR4xtDv+ypQLwPNPiCx9IlJBjgrO8x9bnqlN2LLSI/6nLAFjnZUQ4X/zkqLD74
         NMJN/4iUKvVcON+yq7UYjxe67vXD2qNUFfCm935KDhf0jN2vrTh9vF+bZK7l9qvojuhK
         zXIiqa+EB1JKLVdxSjhbBXNjD54YA+2WZuK68VLce1cILwDq/RpLL7Mov/Q581YmCDjk
         r5sg==
X-Forwarded-Encrypted: i=1; AL+hErEMgmFrHrdqPV5wJG6XpB/XXvAaGH3OkEJyxA9ZimpLUliA23MrLvwdLliayYJE2Lqj2o7EHUnJxhnVEL4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Yi+c+BrwKsLD5ZtNKgfmcfr7qljwgokcStgmod0pUp37OpMje
	rs4jY0mdXRY+1uuAgup8xtI/YYsMOA2WMuzKmQJmQQEGdziRrI+oINX/kZLP21z/PDBHDB1SR5t
	UYqk/lYDKYeANahIt3S0rSax4y/L+GTlfD6RWpNRzRRV3mVZk6QBY9FlNfazyiJtnrKs=
X-Gm-Gg: AZFdTZcOxLkLjbpkdEbX3TffO8l0r7gBRKyLkONTt0oNSZPGTmidtv/S/l75ITtDliY
	1abQZRz5WK/ODYa7hQn0CqWyZOo18P2BT6HbYqiDJSxJm7wHlkyTAQoJNGCdZ/RF+6NJVt+j1ZS
	yr7RqhyT3lKVIHoqfi+uNnoxX25ZzfQ5xiOJvSsi2LjJlZNc90C0Alx+x8m+eqaZF866cwuBw9D
	cmFdeL9hsWCt4SiF0mB9qSYRTT3hzb9QczjCjAyy0cKcgyp5BRbmY1bZOqgfh0kRIR92K82VKe+
	rI0CaGjMPLlZzw4W4X5ao1kydoGKExM58aSDvEnQFrO+YFGXZMfoAvCM7aAN7yRHVbANUYiPRe6
	PwcuXCXM+hKvYXBTltA456ckXowbTllWarqZK4rX4QiZwkGXco9wpNyvQwp45WWq2bbeQbw==
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr313601785a.5.1796301425229;
        Thu, 03 Dec 2026 04:37:05 -0800 (PST)
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr313596885a.5.1796301424776;
        Thu, 03 Dec 2026 04:37:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae67bd3sm1444823066b.27.2026.12.03.04.37.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:37:04 -0800 (PST)
Message-ID: <d7ac05c5-2dfd-4181-8872-182a910ad368@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:37:01 +0100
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
Subject: Re: [PATCH net-next v2 2/3] net: ipa: add IPA v4.1 register
 definitions
To: robertijtsma@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JKy5wUU3FwXR1nlec9bfIdj6xpkK9TIB
X-Proofpoint-ORIG-GUID: JKy5wUU3FwXR1nlec9bfIdj6xpkK9TIB
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b116272 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=CJwFIsqYXYCRT-2xNzIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX2kFQdKP9BosB
 YquitgrdZq1tPzputMDT0LIXR4PWT33qWKmShbN0ZGraj7p3OW6W+gp3CsAGUEpBIr75/F9EfVT
 2oHdlSryR/hPSgeMi0mS4Qe2Yt82arcnMcJ5oA9/ktfrCNuhqFB7EY0LOyBnCJF+NIj5jC6ypKs
 lqyrCjWgFpAJICUHyBtxemY6ODUsExfF5t5RGtoAP/ddOuN9ULkl2gdaFVStya4v8HDBcoBvihH
 K0nbKBurIPMKd0Yd5e2U3cTr2qu1Xjv9LIxY7MpSfEwZmlcmKaQdZbVvygC1kFOQd0Mp0IykSM5
 ThTOsscFBCHTU/xwT6r62j12ZkDXr2EI45ONFrhkNMSKTy31jhqiOpH5T1IUXqpfprqg3DdvJkP
 KA6hmiwn9+FVGRyWiUizmnHgrPDnGZ4mkSmrN9d5/R/sqnZVgHIkw7egMmOX0VL8BP0D38ZNmpG
 4v/hwPTLh8Zl7fSz/GQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfXz60fGebNQ1sS
 gKCPtrKojjNezo3MXwTUEjZtvaQ567OIY7cJJorNwnaW5ehlCrr3rqYzuqvEfKdPncSgMMk9k0Q
 iI+q6NJqz0BwpoWn5mYd7CeYf5UFXsE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030050

On 11/26/26 9:14 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the IPA v4.1 register table (ipa_regs_v4_1) and map IPA_VERSION_4_1
> to gsi_regs_v4_0 so SC8180X IPA v4.1 hardware can be driven by the
> Qualcomm IPA driver.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

FWIW I am by no means an expert, but I threw a clanker at this and the
downstream kernel source and it was happy.

Konrad
