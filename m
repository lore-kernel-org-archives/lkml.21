Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032160;
	b=JEGCImga3mRiOEy5UfsUwI/8R00xPNh6kbq+BiMKlZMfQYATMfUr8aVJtzAZ8VhWEA2b
	 37RpV5rRlqMb2nTDO51XV3GJ1zkTVEnw85DL3+RzeTme0tMIDEWD1BTHNYAVYv3KG4CbU
	 ChAm+AKt8tsHN/kOZst9n7VjmDyfloUynUmd9l4R+jSdaXVa4jfgX4tNrhDXrlKm38w22
	 wZ+U+A8Dgll023lsq1vhQgyR4Qt9bwNttblplFhL0HECJ9UTq9FAPuwUyifGSYPZ77O6S
	 bnpGjYOYMVuvugyEdcVlaGhzQvBexmVAKVF1xJNsJPBS0fAZFlOUAL4bWvfKKX3vSnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
	b=31kOZhvfWvRb3DMmCPh+jjbyAWjObzuP6xoCb4VbyYPV7E68pCzYRL71Wiw4xTZWDNIw
	 pvnWqW/LeFu8fVysHD3jxl9vF4hlFYC+qIo5NVi2+HffzKQtI3yeGKmOpw73SMJp44VCP
	 QGLQzwTXU40mn6Yv7BqsWc2iyukx3YvmkaO84bwXR1ojVmbWmCgsuYcGQam77p2OHMytd
	 LO0wdgg48Zr6BH7vReeKbZCmDW5BXgHZoWX0KzBr2w6a2CDXLI4cMlI9bGbuR5PfN+BrY
	 S0QpNRCta9XwKH6xU8SmU2Fmr11OheJiFw4EmVkJJfNjuNnNGa3eWE95zQ5QsiqL6Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMtTuz0P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3FbhVkI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42506606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42506606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMtTuz0P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3FbhVkI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V6FQ1866227
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=; b=IMtTuz0PuZC1KaNm
	8lOf0zX6y/JWH90j5uuKqElfr0bgKQsZ9wBsNmmujd8oPXUGBnt+PZ+9w/+0MA3l
	FKCtil5DK/FLKyawDMoOZvzJ8BLPPGU9nT1Rlf/vq1EWFFuaGZrWHECwr6rliZVO
	Y87mreHpPhdfMJ1dLDf7Db3FdDBiyKlh3VHHVx454jjr02Q3w1+wYJR9RwrxKS8w
	MLrTtCmttKxHOggUE4mGMk7YAgzJn+mT/kmBjua9rAdnwEqUVlgtReDPHYe4txc6
	FZB9VmFwfLkTGPx35yA4DgjwHNhBn0KT8xMqqlQ+rI9zuyqNBiHg6WAMGa6UFfqV
	NH9esw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dq79-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:18 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94964828890so94776785a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032158; x=1796636958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=b3FbhVkIeS3SmFEJxjeSdlxTjMz4AC2JQhTlsysYczkV8hHmrp6eKstje7uygsQ41W
         2L2ncYtAHphQmPnzv9XjeQYr0LDAwCSz/V8iX3ReZm8Iy4ZeYJU1JecIdtQufptp3mWt
         DukGE0IplMhlbiDRk5Oz4sFmC7nCAkeaLwGn7VYNrtwt7CGTf6J5nd1kGRTz3GPH6r47
         rRlmxaMPDJWNljX6woV8n6Vqy8ftiRPeU42K4guogZImIyIXQ/wMD66hj1j7N14ypiYJ
         lQLooBaS+iYOm/lGArU/HXEhveFhwlo2MBmq+C3lhivMuwPfXXlNDFDdYQlJyjF07Wn6
         bnvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032158; x=1796636958;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=OMxKeN/zjVoNjjwA4O1megDBcTyC+ORH7VGoL+dWfBKN5sWashQsA4rhREJlKGQ6ci
         2MDVcJtBqn+R2q+UvhbYOWf99NcNr8N2VBNUdW8g0ndAjXUpTSR0o/j07DTE+7Lrxa7C
         nh4I5EtY5mN7sWchFEth8KnA+ZI21yyA24tnXk/j50zKjULrKj9YhPS7aJWdZT3nMpZL
         YoVjz+EqipWEPKdNFpAdv7eZfPVwGIfz0eTeaQd5PiWCAjuUSSQ4n+3TWmOYADcdD6sf
         vbyikpj8/0caOvN44ZzmLh9aI7dGOw9JeHCs5TuXJvw9Okm/SFDw7Co8rB1OQGR1thm3
         6IKQ==
X-Forwarded-Encrypted: i=1; AL+hErGnjjWd6oa2oKgSMGbKmuo4SROfi75DNyQchngZeXIN/C7QEMnBiIuvz6P6pH5A3pabPISG0dQ4yiK9NpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UTWnzYRxOlpi+5E28j5m/Uw3V7uf/XyI+Q8XfUz/LOuC0qtlY
	JjdyOqywcuKUdRcRlrwWYSBWaRCcYenQSZzrWNW3lTLPbXjZTJPqJnMTaD3eT9+ZsxiBy2VaQ1D
	E0wtZLUzy0V5l+e14Bq4VpYivSoGyhXQfq9GmSuSJTvOEA0L6FBaJvrZfoHwKMRypt84=
X-Gm-Gg: AZFdTZeb2dhPC2DSTkxd6x1aWBNOszlQF4KZL1l49PMHQuxX2g2fNGQFuyWNS1MvBQc
	hR2/YYFkzN0bJPSdtYvgpIsEDKfTCoTflmLj2DKIQPDJuo8aNoJoi1gkK/rSPxCxn6PJqrvyXrE
	BMDEZJghGdQ03JXm/EjINHwG9Fkhv5NKrwRCCP1HrkbQ9qFACCeQUBmE6OphWcI4NvLjXUSb5L6
	6R3rCAgNNVPULOjXMggYjOGqjOEs8LSww60YTQi3PPLvOabKeEVyd8/Hdxr5IQ/OcUbOqUD1eya
	Et/olNh2/esKUQjSSINiGvHgghp5iYrF2m8M7BANy1BKA1ctmHkfOi+Ysx1OneeXM9JCwe4tsMJ
	FSbiovyO/m4MdwRZwwaYcitGo7yqw8TOsdeUTMEnRnpFUFnFaPoZw9XvqnRZx80GuD/gHjJ4=
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366362885a.2.1796032157785;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366360085a.2.1796032157376;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:16 -0800 (PST)
Message-ID: <1d0a932f-8f7c-4b45-961a-49fcd6ffa5ad@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:15 +0100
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
Subject: Re: [PATCH RESEND v4 05/20] arm64: dts: qcom: monaco: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -zFwqVGc3VO-oHHI8pDEudqHI9kHP7T_
X-Proofpoint-GUID: -zFwqVGc3VO-oHHI8pDEudqHI9kHP7T_
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d469e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=qhVLKEijZB0Jjr3FI-kA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX652gLKxW+fDj
 CaSs2X+jEHOcZQunCDbrDBB4B/DdYFe9NMa3VXi+2zoMkcOVoLDFgQ+nRmMAmjk8mPk9pGMWh9M
 0N4wepTIDl6QadWcRX6ConOQ1dYTBbA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX6WsexaMk/5eD
 m1k2VIXBk1UwxB1spSAZLTmZhZ5bOXDAHPHwYjkmOY17yrct5j81A220iav0fTu5MqK7Rc8SdD/
 ZZYCsQuj0qCylgWctdN7hWoQndZbmF5uKAAw+sl6A2C/8v0JIoPryvyrpa92B4/oUIYCv6JEMX2
 Vo78adpxCXMlRZNnS2RLPHYUTo1DXMAvc/4jQTIeYAcYp+gKkbekL4jVtHCpZQ5448WGPPEvpza
 g34/YkWvS+Mqg2UgW9c04JOhm++Mw/p5gemAyGDxaJu6cLapqX2lSBGu3+AdxtIYQiSMstnstou
 6neHiDAav+maGKjQdXR/XlE75YarMkVT+EIS4sYwh8p6NsCQWNcK7hm5zb19LBlz7v1yqY2fvX6
 yI/eyAo1VcDt01DknX5zoMvrQ/RBq0wC6y/2+zAeAMeRIU7KkBB5Q5MJx5fxeopz6ZcgBUr0FbZ
 gEor7sbWPpind7Wnybg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
