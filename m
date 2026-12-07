Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641522;
	b=XHcynYfQTcRmJrbS/Bl9J7W+fYcXD6EqM51WIVjSy8d0G0lh3fTjxondLfeQ/CL1pJsZ
	 tuuigFiZgTnJmwXDyxR8QAZTU0hgTra3EF/QZoIYphuwn5TqtHHnT45NFLt8QWAnKOO25
	 j/FABDcTEu2v1F7OJFWQ4F5GvruCWYtFOR7jChEVgk5A5tuFJoB87us1y0TXhoYGH5GDM
	 6Hh3Jodrk9gJbPfcO5BNuO0tz0VXmXtHCXsdBfV/0OsxH7uCqCH0gB1G1xrIkWxFjzIf1
	 nUTyr1zcHFujy6tzTEsoBRNg7Ob45s+HizJLOhnVdP+qg1B6U4fPTbF3vH3QkMwnF6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=;
	b=MiL8r9wLR98pjwGvKEgGDIWgF8K42IZVcRFTqxrSNmsgoUbqvZ6HPdLX/C613C3p3o0R
	 liATo570AL0E5hUFjxRysgrOfPkUqdjiYSJ+HCMzlC6R0bIOHI3Kb0BTReLoIUM9nX5mg
	 sIUPgng9qgNH996lUd+zLzxt/REkRr8wdfrUmm9UYc8pzYeauClp+bLTA5h6HnqY//QO2
	 HUpXmmHSkiv0DkL57PfyTlzJgM0Kes88U4vyqqtFBvIWNkqaNQNUfnEU8hDH8Bvm862UF
	 AE4T3vWXwJ/bK1wIHCpg9bPbWJrGL1GbkiJRBXTeLJgd4Le0fnJyxK7X26y9DOEDymw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sc9FC8VJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIu0VCN0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06E4606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sc9FC8VJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIu0VCN0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQA4D4162329
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 11:05:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=; b=Sc9FC8VJ7VpdSeGo
	Yg9VV6hWEKXW2c4g1spDwCuoibYFM18uc7L7OoHA3G6rV7g2NLHahUIjnw2vD/3T
	1gCr/Ik+nU1injZ8KeSgHLePcayqgvECgWJqVxRHTPoC3WsE3dSKDy/v10i08Jya
	O6YoPHfUjOoojZY1G2wIedXpPLcOlXkhXuRUYrYHf88z6sQ55mp1oM4UiQX0Ovxj
	4dX2xSuuvfRBSAZcDFPoHYh7OMpjk5L+C8uVqZRSlzBs1nRQdv/LyiepLmI/RtF9
	9GMpxUunsq0zwO6ErUD1G+usfJVMg4Idfh/u8BQgv+ZiJ5UjqRioPkMgvQBtGn8/
	1bJNRg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt076n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:05:20 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso3219588a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641520; x=1797246320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=;
        b=FIu0VCN0cX7EPkFuJ0BWKji4o4a42KFgxecIcZjpJhqdVumg5irN94AdDNRmnaEzB5
         e98IEQSvLasfk2bZi9ZXjk/YYpEdN2jJLGgxvgcjzbMSD6HBiXVEBbZJpQJVYSJ2BAMO
         Ig+v01lXk5p+D/cSbuESA5bN9QTOCZGnp7rh7rFAQlIDGVJVIdsqa5EGkaB/zSUxdRpk
         baylFPWbhKVPzGfF7GTd6qqyoifs+9rOB+tT1xQ4Bgb70iDylfBliVFSDBW50d2lz5rv
         oWPjTY/k9P+BfazG8chdjUQ5REzdNZ/dMQcYkAipkuIUZqkJQxosqBZRan2J2g9YvXA7
         e8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641520; x=1797246320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=;
        b=HcJ5edBZMJ17daxtcPuxTc8m+TdBIavt3ks1BR5CPMcr5l4w8fPQbs8G6SoKmzzUcC
         U5oQe6uroaeEp1TwSaMGDnrhD1y/MGyZtp+dasxyf0NPDJdbtuQh7pXV8pOKGFiSmSIC
         Iu4r9m3QaJC8sCgLNh+xCe1LFxhh8PGwbPaPuyio02Ypmy9MUMANyzkxSV43nqWxK1H0
         JWNaAbHoPr9b78WpI9U44Z1FzjHNHzVkonIUfLyNP+p5uOfN4xL2gShtc5DZpvhDI5ls
         YQOMRTzyAk2z62vRfcFVCO0R7rStX3lfDMFUh5uqZvINueMGlO3YMJQnUf+gY6I6U/Ev
         cycQ==
X-Forwarded-Encrypted: i=1; AL+hErECViZkWH9ameRPakpvc2C7qibgohpRlqTc/GdQVr7JiWa5jsX1N2Q0BKhjoA0lUIuS+m8ZrG140/xZUw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5eItOgGRtSsUZzvvuXcjCM25ds3zJt4NmXD1zOZ9A0qvjirFo
	ajsQuJ6wiR4kbyNDnwjYTWzSIpBjnFNgtwS6XRUpyf9jTPrcV9WGGDWLCwwqi75G/liNxEVpsGJ
	i272gyMSCM6PpNkVofCNrVrrQOtbFajUqNqz3i7HTszp+Srq+RsqeowWJFySBlJStEneJRY8mOH
	zJFw==
X-Gm-Gg: AZFdTZdf4YqT0ujKjJ7vD25sYkvwwvA3OWBuZVCF/Ga5YSuVNZP08IJ0GY+z89YkC7Q
	gpOtehS+Afzcj3oP/VqxJaoaTGW87jSWHo1lnnjfg9+t5ouic7woZTr0VOS/ht2ggizBqp2pNjP
	JEM4UyIkZbaNmXRC+LnheWND2z2pxQvGyJH6M+JC7OGV7fDzQlKnx4ayFplocD3clAwar0lV2tJ
	v6D2F590FushUh/i+wJnXKOQobUMVux7HAu5Lmsry5qA+UeTl+wXk9wVwcqHadh38S+5Ai5JCCM
	v2N2yXsWSpZiCj6XAjD/NDpVDsWbNNBUOK6N7gJUb3ykLpQc9qKveDmbpI4ZvnfXpJFZ5adhQjH
	g0+vr+c28nAVRl6EU/Z3EclvwrOdREHRuQwgrthXJJOAEmbpCytLwTdZuHYNQVUoXvoQFPW+elj
	CXAho=
X-Received: by 2002:a17:90b:1809:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3b5e06781b8mr9484672a91.35.1796641519592;
        Mon, 07 Dec 2026 03:05:19 -0800 (PST)
X-Received: by 2002:a17:90b:1809:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3b5e06781b8mr9484636a91.35.1796641519137;
        Mon, 07 Dec 2026 03:05:19 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm22164432a91.6.2026.12.07.03.05.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:05:18 -0800 (PST)
Message-ID: <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:35:13 +0530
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
 <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX22Sw1vkx6MOh
 JoPg/cauTUsag/u0kIdJEWPbdKTtd9HAW05cQfUAw2kohORB4Zb6Rnk9ciPOGsaVtTYwyH+Xpu/
 xSVWYkEagx2427P/BVE93AU20oJiOHc=
X-Proofpoint-GUID: e-tcDnOMmNcPP5858HtKIFhS4qLF94gg
X-Proofpoint-ORIG-GUID: e-tcDnOMmNcPP5858HtKIFhS4qLF94gg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX28bjKuxTVuCE
 DFe9KfVpeL3JwxfwxeeD1BC1GZQVW0u9BlwTagXp8PGi7EWyW36I8rbK9PckjTSHoZIO8y0Qh5S
 /RYI9SWymw1KOGqf3xNSZktI5BVUIDH8cSwF9DbAIvyGRVXvmhdaPfOG7CHkmXeLKgpF3kNlAcg
 X+bhHKz/DCW1tJbPd4lcMI2UyDA/6dFE00kiLVOCwJhlQyrRskeLi0sEWasuszVJqsd+L4ghDlS
 4x6WDGoxKnqNqDUWIZSqMvyV6NUg1cf9r21wE0pJ+cPjif7VdeTny/loLNoetrvLKFBPnkzz+t5
 Q929Ym7iKiVHj2UwJmaLi9AuwxeRCkXCWvpDeIWp17g/fk2YeR9jANaGcsW7pQtFGRSJthVzCCJ
 oR67P16OlhyyJ5jw8suCtTigfDoro0FbvFIpZHmziW/6ED3AFF/NcTT4Xx/Gh+n3Yy12mQFTtw+
 kjTY//fn/+qoV3m2uVw==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b1692f0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=PK66LPlzr0EqA1_EtBMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

On 12/7/2026 4:14 PM, Konrad Dybcio wrote:
> On 12/3/26 3:53 PM, Anurag Pateriya wrote:
>> ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
>> Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
>> describe the firmware streams of these remote processors as well, just
>> like the ADSP, CDSPs and SoCCP already covered by the overlay.
>>
>> Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
>> apps_smmu_0.
>>
>> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
>> ---
> 
> Why is patch 2 a fix to patch 1???
> 
> Konrad

Patch 2 isn't a fix to patch 1.
Patch 1 had already received Reviewed-By.
Since the adsp1 and adsp2 is enabled now,
I added those as a seperate patch instead modifying the earlier one.

Thanks,
Anurag
