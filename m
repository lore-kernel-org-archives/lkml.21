Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045641;
	b=rhXWL/Orp4XnR8WUgF+Z7C3pTVw2deT7AgC/pC5Cww3FF6KZJlFh/zX61RdEyR/X7/Fl
	 l/UEYdcH+RNXfdkXnuGNorgAIMjxTyMiUAa082G0SdNGReCXhq/CKCdTTEp5omhzJRnr3
	 tyf/C/mYojE76H3z1u8oHyGBkuRe8IIJVLn44dn8ufxRT4ZFvPBjHGcn9K3qX6B5S8mub
	 VxNlaAKPgLKSdrDimsPdBgVcryqwk6CTlcgcUmAE3gPAVfRmC70XEP2O67bZp6AJKIWar
	 A1D4WgDi5yCsSkVqFW9DF0Ta7aFWB6+xTmBDizZowju3BlaXonaw5mkFAbdWkMG4hGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WHZCl2iS2SYpDFrB9qeQduPNpm6GSLh17ixqhCH67pY=;
	b=mHkDva67628kFxJC66OO4ifS0WWGijXTqVyVsUDPcqAIf5oS6aRxBCgSoLG+//RUUg5n
	 OOByVNfgBUcJhPFyg7JaVoH3f6MgGeYTNX2rtSuB2adSRAe5APPLwb2d4wyj85PrQVb6O
	 n9Kjjf8Ylwi38FNQoxmwrNefK/T+cTVaC8gF7l35AyI68vsiB6gkLhQl5OtBdyw+JrZbN
	 cWMN8AWmgwIQak7Cr9b7d0j///qDvE2A6rBcfkL+s7nqRAgTifgsJTxWwzdjYLFe/KM21
	 AT0GXzCPTlsAH3VgnnsW/61aM1IxsW8wmV4RwGlImFlhLYjmCNNYrjClckcNU+M6BbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmkYaSyb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Is0JkE2U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767C9606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmkYaSyb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Is0JkE2U
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8LeG3501014
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WHZCl2iS2SYpDFrB9qeQduPNpm6GSLh17ixqhCH67pY=; b=DmkYaSyb0umCSGY+
	AUrqKD5IfmM2NOrOBn4SBz6f5kCEA9PBNZD8vtY3BDKwbAzLQ2VyrszeCwo/iEJR
	1L+JbrBIxurO9XaRqO4MPPtZ/ljllLFecc8QsxVtG7GSaVT9cp35ISK/rMKO9DxQ
	oX1/WwxPVRd1uiqL3J8qMXdjH/SPvgm1yTh0xQcyBKR2y+3cGQyNlseBQDKPQxKa
	ARegrrbOfeiAg53fbh0EOeLDEl3SC3ziTYalQ1k41xfa1TA720is+vyoRgn9sL/b
	gxseF7Sk/NLi9W+B2s8jYu142yKWnB/kxMBiJL+lQKUHaiYxoerPvXB0PJr94+Je
	qLwGzQ==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphw4g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:33:52 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-716edfadfecso256254eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045632; x=1796650432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHZCl2iS2SYpDFrB9qeQduPNpm6GSLh17ixqhCH67pY=;
        b=Is0JkE2ULm10bdYBXaxJ3tVoLQTLzxsrwdd5XAvyVzAJKzO1dWGwebw+1FmsiXzigd
         RK8bkzhvSco2R/iJGPb3ZzPIt+1KwJMnkNSVj9FWbBYj0oIvcfu3bXD1B3b+GaoaqftN
         tg6hkj+e44FOvZmc311Y7q1NXrwponEkM+Xex2GyjbOvBmGdeaofwyRfYvn5KyCYX7OQ
         tDh6AVJ7VOi2GZ7pOKn+wADu/VFyiH77F3OX/UgSq5p8vQUQAiFySZ7eznZzrOl0Xyqh
         eo4/Qy0XqJiUqq/rAXZZ2bJzZaPvE7fqMKhccmK4qFMgfnEGqFFY/K9hlxZYowhhuDDW
         32Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045632; x=1796650432;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHZCl2iS2SYpDFrB9qeQduPNpm6GSLh17ixqhCH67pY=;
        b=JiFUHiG05fFiHadOnoleEjIyg6oP0/Zpknx9HCk386ps+kWI4ipIJm/CO9/hOapoNH
         CxFv9X9mJ0j2TWcbxtTJoZCtFeM/stVnyU/qKbIuPiYucx2/SKdc2kgXzDMzwWuk9yli
         DYDWuS1pHpIzKDWP/k9MvEDwky93JF21T/V1Ru6bUF6Hun3NBsgsYjlMMf6rGBTyQfkZ
         /++p9eBdQ1LGdwYKNX2trpfi+WV+s1aKL3vk7k6uydIBTDlb0va/INCnKGEw6luYhUF9
         ExPCHWuj8sll+v1f8jFFzRyYLt8NTI613ezDJdNs7Ejuvyb33KglG4DCH+14tqMsitPu
         JPoQ==
X-Gm-Message-State: APuU4Z9fsppFRGFajjesI9UAoTtIHBgA5/uvbq9sGfneOpkGZD0f82lC
	5heghiNViF81DGKsTLkiFAvoofx+1Oy75lznIilB9b8466rfp0Bo0mOeR/bhdZjL8LVOiA9eyL7
	cqjhYQrWz6E2i5ogtqg0dSwp+eyHF0xZdCfrhbfBm0yoZjO6xcKTTv4YloURcYgiv+Qv1CcZi7A
	E=
X-Gm-Gg: AZFdTZcvaHWcPavCAMm8rkrHxwSuZlWh3MUxPFAAeKBBZi9x2e6LjrAMhGA40n68lZR
	n2G5xApB6QJ5/p7tFaDggQtcHlRW2YxRFLiOIH7We5GDyDg9RXQ9B51fc3j9m6/NALZIVEVD0ZU
	9VyuVCDKTx85b93VAQLlAQuzK0SkhCXLiwKl6UjfLywmXC6NJbl+S8KS902LkZA5RpvZZURmF/3
	6v6F/mresP1ic/uWYURZCzgJ/VxiVBdG4mKKyc+eiAyCHRVVzSTXuUESwDHnsRC2c4KcGAg8DkY
	M4iG00n+aRSaQN6SFKJbOkdK5+d5Vj/86K0ejP+tVKLaprwlKi7dgCFXkvbjtQY630I0yQI9F+p
	Oi1ktBHKXy0p6G1XCTtLaydubQpnaUUm4Zm7yc+0pdyGm3zcHDeeCUoRo8QGMpo9xgpcHSnk=
X-Received: by 2002:a05:6820:c0db:10b0:6d9:f62c:2698 with SMTP id 006d021491bc7-71b392f5007mr30183503eaf.1.1796045631903;
        Mon, 30 Nov 2026 05:33:51 -0800 (PST)
X-Received: by 2002:a05:6820:c0db:10b0:6d9:f62c:2698 with SMTP id 006d021491bc7-71b392f5007mr30183448eaf.1.1796045631369;
        Mon, 30 Nov 2026 05:33:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad026a4sm1177078566b.2.2026.11.30.05.33.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:33:50 -0800 (PST)
Message-ID: <1543bcaa-7744-4d05-b3f5-b6011caa1108@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:33:48 +0100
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
Subject: Re: [PATCH] reset: qcom-pdc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, p.zabel@pengutronix.de
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261130132005.82681-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130132005.82681-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Ix4QWntIV6wJz0l9aOmLlh8AkkQo3J2k
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d7b40 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX7GK+g1IN27Ja
 7UJV8cW/9svaKetw/21HG4J+Ls3a+0Tlt9ptBuUjxZ3dIt1SJAOi38/rLfy7CzQT5/HPeUSUtEF
 I3K1t/EBVv89JixVS9s/03ricGhvk/w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX4dXP0GcnSCHy
 5yYDVogCrTVhCVzM82Wk5JB2fCxZghDUccP4p8/xT1PQ8Y7C0OpLic9PcpWGmR2pCxFFiLick5k
 8aIh9nShFnCsx+HkAddQ51qfaPcmmZTpMPpknrQXzfhlDdppSjhr4cqgYaCnNI8s3lIWnf15hgY
 FU5pohAh+5v9dTOM6jBNABUU7mUPiWxK7mj8oobQ/4StB3QBhm6C31PRcXUCQ7JXaMMuxn1ZGqf
 l2kBBpK7a6civg2mw4Yz7K2DDx6coLlAmdNQNKH2EdwvjISCdCC1LLwipaVzGPO0jmNXMb/5d/x
 G9OaV03rUUkkI+KxXEWVqxvQeU2BFbOZ1r3SHz/yyeJlPgswp0yy1JXcFzD29subjK4Fnr/3ovK
 4OLf2PvAcjXk6bLaC8oyLxODRZDlC+Bbqh4ijOZq1oYT1Z5+0t4KX8oWaucTJKv1zaUJEiTHLqK
 9na+cWwshX/t/mS5U7Q==
X-Proofpoint-GUID: Ix4QWntIV6wJz0l9aOmLlh8AkkQo3J2k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On 11/30/26 2:20 PM, Pengpeng Hou wrote:
> reset-qcom-pdc.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but RESET_QCOM_PDC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: eea2926b0a39 ("reset: qcom: PDC Global (Power Domain Controller) reset controller")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
