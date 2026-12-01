Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133254;
	b=csWnuU2HiriGsRgVWxDdAypHk9egKmGiL6VRZRTTG5h0ycFY8JIHdCH12RUVIndj+955
	 yQP6x1C/c0RLpmPsLkCffy++CM9YroSDih6wGf7l5bV4hHtIQ4Yj7nmNbqRoNzRn5no6D
	 3vjjW3cSc2skqYZQw/TUnsVIcO1uJXPkRf2jKofY9kG9X2yDKM3MAbcoejebh0gyiqoKM
	 bX0MJBY8qMPFE/uwvv7RmsSWmqQlGBLs1zTOfxHrK1JX3o8ZjvsobhSf1u7SCpvX143X1
	 Lb76YOAynbtBVGqQmpbXUpcIQAWxnZIacbi8y3Wjhty2ffVrc80YK1k5JyMa+r8cDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
	b=DGh3hkFI5BlBrSUb8tuH+VQ8Y9W2oc5BanmY/boOoVlCfr9hjAJhs1HR5q3ovI5dlIrq
	 oaVi+Ql07P9hU1LJTfr089SBU8XsA365j5yMzIFqBkSQ8WX4z2R1jCO9nNkK3V88UuJU+
	 TEosB0/jwh3uuGQODPgzPv7+oEWtEB32RZoOBE3IIVA/1R/BULxzL4ciSuCdvhvTDYeGn
	 kgAZforiLxqQaiXHLqAZGjDrJ9T//IXXLexkYVgk0GqcP6l8LOQKC2e9ArtYg41Dqk3qD
	 dhB6qBaQjNVN5JXoAssp3HOswV8Bbf/VM33LI05yS1hjtFCAzkULrxdzDmXwL9dP/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBD4606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBD4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2Nne1444167
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=; b=o71rAHSckF2WRuki
	WgH/o+c8a1JavC9TQPzeW/DkGMt3t9LW6uo1iekUrK9C4XwNKz8LMk3sFG3uRhmu
	0r1kCdf7Y3uCuUXqbRLIXvEJ5fDdg6fwKVv9JG27tTV2EoFYE3IxfM83C1HMZNmH
	frn9DViAM4IZKokELcVET0Vuf68fXw1ZtjThyovUZlaAl4CEfTL7j6xqwUKfAjcz
	8yC30k8mDom9KdwjnEMNM5BrvGn+bjmuzD25MahcNvFTwxN9Yrpx60o2JtrZOrO+
	QZCAPL759gCZu4k+bQHy2K36qRrXkMQucBQs2aA3eqEp+0pqAx8aQmp6TkkIBeDr
	AMWBTQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg98xy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:54:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93edac5877bso160963285a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133252; x=1796738052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=cY7LzScsIDpNtNXF9B2f8TH7DZ3dFwOHC1V1lqM8E6u0O4ix6TkNjpgz8UnORYuHqz
         LjtB+KBtwc4dcwmNA4khKVF5B9WluAFfnnhU6Z/oOaw6zoCrZXTTtWyVBP7GkhD7xjG9
         CNz8sWZbFqNPCg6l5U/wUZ6XKMqzBLmkOgw2qWsYMkSN1Zy6juRGeial+9VSB45B/27j
         JvWU/d42iktg5cKJ9JfkWR5IsDPClAZYiFuftjsJHcmDCurNIiPTMTQtv7D3yzmwx0S8
         rTWo/Nh8Y3jBT6NJVqKCDuYyntJoYMVng0wPZl2wCN93Zj4MI6eiEFms/Gu4oZvS/6as
         6Qdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133252; x=1796738052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=in+gMX2AvF1CVjtF9mMIbjFQNGMUj1qadFuBZjZDlFEvJs8BQRPEXjxTf48mGJN0Pm
         jeOnzAfkdazVg8EmwTqBL7PbgflZT/XJ0UH9FsSg3uJmQvN603D2I4l53pBYeAKJpTaw
         UdriybTHqk7C+QIQ+YwPNGZO/2uWrrkqDjYZdoYnVVwmuJ+U63/BTeLq/Fj7LClP5P4F
         Rv8YRzKEsenUrKyTU0h1Phzb7Jd1C5jhcGgYjgmtj5X6AILnyBgop0ztKSwL1JYlzguM
         dYLqMpC/+nKMsuHcY013cU60fWe2bA5NkpybKuQc34bYX52cmlU5NhuuPxLdQuC85Qyw
         z2Fw==
X-Forwarded-Encrypted: i=1; AL+hErFNP4kgO2I/oRtbxZXtV8phJ+tk2YSJ6lTmT2/rIxcOOBPVH7ceVnCUTzfAd4m49cdwOMhoJis9I8Z+218=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qNDcM8D/88n5uIiL6v6Nf1YYLd0V+GlP58yRh1L3yNa9+8VSH
	yTxVU6qjnTfxxgu3W18Swmf4X1vXoEH7cOTYBEOUfyPQbwZFxdNUY0r0n9XtCpA46+OTXDIIq3z
	o1QjndrBmVEFiKciWODIImN90aVeM4ZFzpqoJT/gITzcPO0y/Hfi3c7otU+8qS2bVdbE=
X-Gm-Gg: AZFdTZegspBQOA2zdsPPE2j1sgigZ2ctBca+gA3Bd/k5iDxgrnJP8jEM3rlNHVHDAPq
	4nZjrs8OzkLWgrSxQJ+fdmolinOQDsTTX9mHJ5F3+QdX/jgHDE1dXkOTmjbU6sZdmXf8OPKZkhC
	+ameEDwDmxqFfS9bkoHPH9zLxcXFdVh7XUAQo4ES2PSX4yeVDaZ9WEq0irAAY04WjAmrrRkjKwT
	TGKEozRgULlBnNWAkXr+bu8Q3Q2txS0FrZ4bogkTF8JXhgU37yDncdA6Rzrxz40tZDXCjLW8Wxq
	SWsRoFjG2fpfeCnuxi2THvvSPPOe2Kxlxf9+l9nHmtKxpMHsKALmTKiMYvWLrMlsziyzgK8Horr
	IJ/nY88TYJPJHJvFzsvQCZhN8RWBRBwSvkN+cE0kfSqMu4T6HiZOuBd6DPwdCu5HaQ2PG3A==
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451534685a.0.1796133252174;
        Tue, 01 Dec 2026 05:54:12 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451529385a.0.1796133251674;
        Tue, 01 Dec 2026 05:54:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8dc60sm1246436366b.34.2026.12.01.05.54.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:54:10 -0800 (PST)
Message-ID: <20d3cba5-74b2-44d1-8465-eacac6096394@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:54:07 +0100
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
Subject: Re: [PATCH v17 0/8] Add initial support for Qualcomm SM7250 SoC
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Petr Vorel <pvorel@suse.cz>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: m3q4IvAq74dz_lSc-4bc67LCwwfLMJBf
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ed184 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Qef4VJCfpaz8FoOcX3kA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX7rAnOnnbmlGD
 IFNHBdNgXyXyHmqRrXxbmZIcm+5ei3cUoWQVPL9k8F9YoNbELkdhiyXp9wwO8XHXz7xs16QxzF5
 BI2pfgL2yc9pvNnwB/fO98+EPGxqAjsm3huUcUDAnnxG4/ril4tYPupBb5zts0i18BIyEgxur8N
 yj1Cn8pkTXXb18jeMhDT8wW3g7tAJwEVMK0XuyskGmcWji9ewUsGesyRS7NDiA+OdD/0328gEnV
 wlvyrtw8mp1570v9+sGOFLNqPbyeibsV9ERSbXnBF0qHQzYnADOGM70auK3bXuNOd7JWKCr35vG
 RylL3H5mbwU4/gMB4mUbHfteBlCjVSPvBwJQYrKiJ3nFRRXU8K2L0gF9PC3YEG/58mpUAppi7Ub
 fFq2A8DGZTCdNnQMotkyWWDra/DjOXL4jRYgXaUNn0dGZW3miK2m1whXHm7LjpwmSYHt6J1doSB
 2hkM6m07/yvkan0+liw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX53SNKYALYZ0D
 +CB/NlUBH1EEGg0IGoP6JXcDAc4gxCydQPgpgo4THKaRnWcbM3vnKNegauZ938lwyqwGCNoDoYY
 pJwnSA1rYuRCABIibN5r2RvTAtenNMc=
X-Proofpoint-GUID: m3q4IvAq74dz_lSc-4bc67LCwwfLMJBf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055

On 12/1/26 2:51 PM, Sreeshankar K wrote:
> This patchset introduces foundational upstream support for the Qualcomm SM7250
> SoC (internally codenamed Lito).
> 
> SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> and 6x Silver Cortex-A55) and Adreno 620 GPU.
> 
> This patchset is organized as follows:
>> Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
> RPMh clocks/power domains, GCC and cpufreq hardware).
>> Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
>> Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
> interrupt controllers, clock providers, power domains, and reserved memory.

Please slow down with the new revisions

Konrad
