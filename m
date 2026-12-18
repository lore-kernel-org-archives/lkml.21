Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588872;
	b=stdvXbUQ5gV92PfrSODZXLPtqzqIp6wjNaqkdJdaAa/xsCoVgRo1qSIG49cAqXZYSnVC
	 dtmWgfaZ7fnWAwisT49sOyh7l12XfpSDxaJ0h0CJFcAbNzjJVlGmyB5DxZvqEMPSuggJ1
	 oDD4mQXmxgez4d4zFX47DMkEnW9r7/AJDwFeLGee6le7sHERJRXDtNUS6ivUxXU2DIMtT
	 /r4j2lN+PMAhUNP3uQlQ7MPGdX4OnU5ggM+moRD3GjMcHeQcfXX29BMv6efAPCMx7HFvL
	 iLI04nGYP52s0dC/NWAEZr5p1diTJv+6SnaCpUqNnBVlvrpVG2dKsV6qZr5i2ET9Dtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
	b=YzoZziJ2umFacvNKzE0IAvVEGmgP9O8SUqw18byrOdmHOz/MuX3B/r1j/Qp467GxzT7C
	 yh6m4v0qeV15JJfN0RDg1AQPxGpCi/ekcLafVxdfoUpN9gRjBO+RVib4bWUdZMYNvb7OE
	 vlSHARVmMAlL9QooesQvFm35cGrGdHqE+eQ6cPFzHJCwFBHwxRt3vGPAibD7rRfattKcL
	 mqKwO1pFmSkOQ48vBEz7E6qrGKtYUBIuHnXNOW0bzPELkDsRL9WT2YqeLO7Rj5rJxl/HV
	 ji2Vfsmv2EkkUbHtyjjID7/hnoh+m26H5CnSQnHVqXfHqo7W1zEzMVPFPt3pGC3jBbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhT2h4Mr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NG/JTX+6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD87C606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD87C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhT2h4Mr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NG/JTX+6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qek93767978
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:14:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=; b=LhT2h4MrqmbHyVie
	hQtr/u9IMmQCcLyhKu1fNm45DaU6Ju4r2cimZE+XtywJx5iVnRQ7DPXL770oJhbb
	CeVE/N55zY9T8ethneBvHsxJYUD/lsmAGrFLB8k20ZPwG3xJp/X3tHeCz8wDz2RT
	AUGnM7qihUUIwnXc80zQTQv7pBOeHsStumWMM5W0+tC+cbljYehNW9CQymYSZs8K
	Kg40B0Zp8GMSoqipqZZxTkTAmDwfUeS8QjMwctkGXHeb2UG5rn1s9cYZNBgPd/Lz
	rBN+QZvUKaESv7bpaI2ljiZTTn2mDnqapMUrllGnuvBf3BVlWcvvrW2I203XidTD
	2c8HgQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v805-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:14:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1743439a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588870; x=1798193670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
        b=NG/JTX+6cE/TsxVwzoSEfJyIb1YwMpA/M4ZKbRBBkELY0zlL9BJMaxGKeYNvcOHlsY
         1wyJm/vxQQKyPgR76hIfUVwS4SN8baaeAOoxVh2obIYI8pX6Dh7CnqW+/vWv0kPqQlWC
         g6J5A9AV8IUwDx4eCF2KD/xRzCZcMYSdlffDFgz4xH20wCH//btJ1mNRHXOwkH6L0tJQ
         qtXY7u2LIvHMEgDEOKQCOmKv9vnOOoyNj/li37RfoTHBLez7xOOsuyLcW+N5R5qeBR7v
         a3aUEQZD2t8PJy6Rx1Fr7WIW9l5H+kqXM5uLiQ7iKsiIv8Hh9dYrPb0P4ApJP9USChjL
         RXUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588870; x=1798193670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
        b=gCM/J6wbPYPfPBcYKNheWb2DZc0XtE3Yli+8DLKJte7qfFdgQRjPOYSL/MJtlT63NV
         5zb0062PqiwboHBnBMvBqz7athrRUqZRLdzmDMY7MiwatjV6C+T5YgV3oPwPHHE+enyP
         eb/mSMyErk8eU+Wn3F2knGkNMhxQypfoVcdrz1zi9OhT5rDg4P9yIXuKoGGVGeamDMyK
         QC2raRQq8ne4IFefOBMNk2cpIbkRBeL1UplOgnvB6mC03Fr3+/Rhpi3UbKzRG3uwMzKT
         cyD+ZauWwvdJNM7922ALYKLWraoRLnG/oYwJbOFgiV2I7AJjXn0uKJLhp/cIz1lwWSo7
         6XSA==
X-Forwarded-Encrypted: i=1; AL+hErFzztCamZhW2T86mByo3zoIQQCBt194pzN0fOCqeFnbvmAI1zlRFA6YfSiQQLP2aOny/sEVwCLUck1jxMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU6ABqCOmePXE7N27IpEJvsJGysad66UAIq0k7UWLRCtuwQfiK
	ldM8loApY3a6ZtbO9S/MMOS7xCaeFeNnXmcuHC4wwcB9LA86DM9Hoqe2gzz12ANh7dtBgZ6TIX5
	p1BOxLp+tg2+yNOnfYhynvHYE799onDLOdLCu7plvjediSYHf1AyJJmHWS4n/xfKPYZ0=
X-Gm-Gg: AZFdTZcGczhZ+VTiK2lSkB8sGd14BqTH9ja1fvhEeDCx3//xRCyxA+NPHu+RUwdNnBe
	q9+6/GFuY4pZ0CcifYUHUEpF3Q9bQuiw8a3TOSIjhGZRmZ/0mV+3DFiWdjKhaMqx6MZMQqVONPO
	hcd35NopdvZdhWj1nqDYhZWgUiQUURrQH3fj3x1eN5p2UesaAtrdMAGQZiv85mLYKzEOW0vRK5s
	PkCtW9aFWjj1Rmmdz1Pwgkd8W2JOr7JLsPHpUzqBX1HdRnHsJdHXviaWge/aqkfEJW9296t6daL
	5tpl97NedzgR3YRbDo1ETsYRdC2lqu8ZULTV2onWlZJZvMw1upwqh/4ZLDXga0RpIW2U8RuOfID
	f2RliEiXTWqko7rUJ4oAulJutWU/162oNLfsZlIdAwCflgkkLU+74FcYInNQmnFaw9drwAuWiVj
	WytXKTNCBWuGw=
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b97023caecmr4102968a91.35.1797588870218;
        Fri, 18 Dec 2026 02:14:30 -0800 (PST)
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b97023caecmr4102955a91.35.1797588869761;
        Fri, 18 Dec 2026 02:14:29 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm21504027a91.0.2026.12.18.02.14.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:14:29 -0800 (PST)
Message-ID: <78a41b0c-6cfa-4384-b2c8-86c77ab0c46f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:44:18 +0530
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
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
 <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: sKRwtYkJfZ-p8u6KZ_hV_n7ZN8scwhk9
X-Proofpoint-GUID: sKRwtYkJfZ-p8u6KZ_hV_n7ZN8scwhk9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX5S9AxCQXBG6d
 bFMQTPCcRE7hMM/sldxGNBB3YiLo+BR90Y/Qf2BvjxPLk9yUpjPa7oZQ4DnaPghi5VHfX7iiKEC
 cI/l4PMNTyT1nn9j1gOScMjnDpg1Vwyrr35dlRx4P/YJQ0JEEQWw1Gg2ybviHKqEHJ6YunizJ56
 5mYkLVPRKrFa+rU7iwBXr/sSn+PWuL+ujoEShue+tNjg43z9T46sphbCu0QH9H7nN0MivcOsBe4
 yllvgdAdVfE1EkR7gGc3M98il5xhv6DWqi/EVDfrLBzmAytcn+PB6xnkUEjgj+ExgIjrnz1iQsq
 Wh84F56PJ/58OQUuZTM2u2S8FEAc002fIsdBUGYYrVwubPFJ1TodQvoch2qXoKHAGeOf7bpirhh
 5CkZ1v144GPGmjWjmILu/fr5FuWEZZOyQzQRitBmre2V7ylPdRp2PvOxvxGrisl98Rzaqk45Gx9
 Aow22MfohAml5MGBLiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX09wH19wzJAGc
 73CmFEGu9/cn3jM6zozzJLFKpC6S33jQBnnlANo35E0J5wRvpFTJsyEBFlrK7wp5K5tzkizJQF2
 Dq+82sKXevbeQUk72hqmSW8dSmBiOfc=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250787 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=oLb3PQInjMZhCtYDMWEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040



On 12/16/2026 2:37 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
>> On 26-12-15 19:00:36, Akhil P Oommen wrote:
>>> From: Taniya Das <taniya.das@oss.qualcomm.com>
>>>
>>> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
>>> Kaanapali fallback compatible so the node is bound only by the
>>> Hawi-specific driver descriptor.
>>>
>>> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>
> 
> Commimt msg is not sufficient to justify broken bisectability and users
> of the DTS (including CURRENT user, so the branch where this is going to
> be applied). Please do not accept such compatible renames with such poor
> explanations.
> 
I will update the commit message to explain better.

-- 
Thanks,
Taniya Das

