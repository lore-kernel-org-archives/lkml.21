Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453187;
	b=cQxXv0UJNg9POrPVP8lvqFroiJzIYcieQZi/kVgYFpEzuUICkX/e4AM7Fa0cUapVQyRz
	 vprGgKs96KroP+cnlEEpKfi+yjTM3btPNYkDJoI9k1r4nrzu2XF6/d1Aforn9mDOFUGVd
	 vVTIxtMoZ67TqrSGmWHdaIanW7jzj3e9z5eH8yMsNjvoVMk6soQyDD7i1+UefHnQls9VO
	 TAXCdHS3oMOqtCMskQlLRGMWev2Pk2D69CxScu5dIq+VMa8OP5znYldsYA6thgq2tllKW
	 +dHvFkBItB3UqFS8zaQ+Ymx9lzsj7RMFrZ2WklviW+dpBeKzsH7erqeSKbtwTXRLakg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=;
	b=UVj3cSILRZTUN1ytqeMp4l2jqxpn0dsscmRSEQsNo+Du84bxp185fSaAYzeIWxs8Mgzb
	 T6kksiX3ZDB84tOmONgCTBwInc2YDj1qAL5YM36zNRbMwnIHz62UxScz702Rg1gwqhQJS
	 +22wbU9NB8M4V7rgJJaajlClqv95dJEkb+w3xnNxsDhnEc0VhXCbSSv7rGW5hKxrT6fsj
	 dZkcvSVIio4cwgLUSL14IumbmLSn7/RNmLp7zNMeT3qXiiCuzY77tX81b7ZAUKQChMkWL
	 8aAkgi+/AGHWSp1Bd3BflyS13aDxkzZVOCBfxKRsKfQJh3qh4o2PTPAh4Cos80LAUng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbJOgBjy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvsuK7cn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9161606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9161606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbJOgBjy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvsuK7cn
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pH462618338
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:19:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=; b=MbJOgBjyaHYxWK/4
	sbgZcUqmBCJQztVU3iwS2Ji1XKmFCUDCVUEldAnPWEemQRGitS7ToqNIecngzP8Q
	+1GyrWAeM3U/gzl+reiMg01C0j96rzsIwwt6CuLI12x7QF4T38VAggBgzY7tYM1W
	TdnU9O6dbBJLg1zLAU9ULqglc1DlTap7BxuXSkcWw0Rh5C6LQAZyVrwVnMU5f6zm
	Vt2bd0nGe1Q+4bxtYXR7hLGQAzXSWkudLm5KeStDsilCIZlrfeIBFxq6Hwnbi78x
	PHuQ8NtnpifhVFbu17Ij1pn+l8oPvEVauza0yElTsy9Bgu6v/HoDjsylTnOocYpp
	uOHqag==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vtkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:19:46 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f586c53ab6so52520985ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798453185; x=1799057985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=;
        b=gvsuK7cnBNms/RmW8QzIigiu6P0FPtmEkWl2IZzQyk0rCGm5/WT7ybUocC5llEeT1b
         2RHk8VKKZDErFx18pcVnsdO8Z5Bi1WwlAKb4dldRDvaj39WuKEZ5n1iVXtsYjAMkIUQt
         Aeq6TIUwhfRYxVDZ5TU+CqBpofIU6wJguojJdegQ1G6eogef6r3E3rpmwNM4B3KwQGrs
         tfw/LJDBC5f95Eu4wU0nmLnw5+wRmRW3idlQpoTnY5+gGPXNOVW9CTGyLtaYjbvRlyV9
         2SzkdrCA2dGE24Nptx642i2Ci9Nffyulg1Nx7UE9Ei7aoPLJbSu3HRiafL1LpZwNUzrG
         LEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453185; x=1799057985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=;
        b=eFqwiUBH4dShzfA0ojoHr9w1plW0fCh/YUTwUiQCLztCDGJvsuH/64n3Gzh6oDBoeM
         nzDCUaWEXghidr3F5OObr/YzNGm/fZCCOl6C0h8YXXu1GAMeYAgWzRro49Lzr9sbeHiJ
         tRP5H4r1RhwL9MO4wZhldb/Iz0wXQlEsXrpHXXlQ+ZUahhwumJdEOcZau1wxtENb0SCd
         GzwoNQ/4u7qW7fmXVkqL3pheiLKSY1ovNWaOiLIk6MgzZ8nXYQzrwmjGY0JTNiErvMX8
         LMAVOtC+KLMZupcwofOpwwrwnveNXYlx2FuZWUp41vUlo2T2muVyPKQgluo4/ngh7D/3
         6JRg==
X-Forwarded-Encrypted: i=1; AL+hErGrFIfGt4jGHJ/Xge6uItDB+Phpff40JCe9rswpBjMUIzsIjxzrp4AY5s9QFQBbzRBOg6H6BBWbQc1QNLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHfpBgwIba1iMW6pyiMa7EAwHujVeMDP4cixie+obLXcurtObc
	ytgdLKR+X04CxeQfB6UoO5GdTG/S4acU80UATiXUV5ffld4vqGHJazEdhwgROPlJSbJsGnkeYzp
	AlvGWqKiTamXrxLkjkRZShB7ArUnzYVgy1zNTTzyVFIEqI3ZnfGPTxqjokqHoJt1xibU=
X-Gm-Gg: AZFdTZc1HIOMjkO3gxD7IQ54UQ2g9zmPI4fELC4ZndckT/Ch1Y6ssChOwgLDoZeYW8X
	q3UEragDsUah8XUBoMpEc0pECHy8sgABqRWY+JWsE1edf6eKwLuNB/NhdB+uTfiK4v13+b/Dey0
	nN0av/nThodxeLEZswM2BE+bQh/bf8gOzMVcBHOY/nFXGCkGc683nDBrabyqBn1vT2EAsR7br7V
	3fCDalvvv1aXPu8MwN/KWu2kuEciLDwH+mtktdby0RO28b8xGj7WzmZ14A4ERE9klflo/HxC4eG
	d/XZfOOqUoLGk73AmBxeJ6dsJvVcTGVH9jddtY8sp+6s92qCffDKOkzKGUqOjfvSJoni7jCUH/F
	tXhMp7307BdzmnMTcjCBldXSMyqcfiXZNIdBcP+9fMZMIFiqCAREVydyCZUbnuyc4lbR70QgHah
	38EuMWbzFaplfCUw3s96rTEbaf+i6ltQ8KJA==
X-Received: by 2002:a17:902:ef49:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f77210f144mr137281555ad.19.1798453185356;
        Mon, 28 Dec 2026 02:19:45 -0800 (PST)
X-Received: by 2002:a17:902:ef49:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f77210f144mr137281165ad.19.1798453184854;
        Mon, 28 Dec 2026 02:19:44 -0800 (PST)
Received: from [10.133.33.50] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm163158215ad.38.2026.12.28.02.19.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:19:44 -0800 (PST)
Message-ID: <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 18:19:32 +0800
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
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
 <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
 <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
 <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
 <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b3237c2 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=r70AqEhSRyml7NpAEtoA:9 a=QEXdDO2ut3YA:10 a=s5zKW874KtQA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOSBTYWx0ZWRfXxjJGQmiR2hYM
 AsfeR+63AkHMzvgCoO6GHQdcrSX3wNUd92X3bQAXNnN7o2ADfWxnU3HOxXooKtwgyK9xRhoHlFq
 rY5yE1hjJjbfnFsQ29ThW81Y76aU+uGmDjtkiKwj7p4cjLX678iwnZzJ5QGyUqCM6nVzMa4h6oO
 MuXyOJ6GuQ7pNyqITiLkbvR8JGsperTVtGBV6D5kGMoHqQUrVFiR37btkVGBLlD6F26bv9QBDlk
 o3vU7Y/3m4WNutRAWAj9PxNB4ATeNwctbcNRLUuUZ29uW+JNfY3O70MToYAegSAd0SdEvxBzWQi
 tIvEFuvetbpGlmuEo8mVzoTLS5iqxsCLaeYSc9++/LTAA3zgeu56gZSB3jmQX9wf9efMMKvVQFz
 uDMg3o3Wb0A4YxNvHO4DMcwBu5r2c0xwDTLTD0K7S2QTmrJTJ0oENM2mhXkhafQuUPaR0Hg06xL
 rprJH4QodZ5WILK3mfg==
X-Proofpoint-GUID: iYnKQT4GawwkZ6VkacX13EW0pRCnNob3
X-Proofpoint-ORIG-GUID: iYnKQT4GawwkZ6VkacX13EW0pRCnNob3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOSBTYWx0ZWRfXxL5p3MqnslRn
 u8inDiEuTHLone8HkYrWF0+7RWFWXxbkbKbHO02+DbvbfkIc8eSS0csCj2U4o6TW5em3tK9GMHD
 XPsFHQHQWIMpdlmSYGVs5h/w5/f/R8g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280039



On 12/18/2026 12:58 PM, Krzysztof Kozlowski wrote:
> On 18/12/2026 03:32, Yin Li wrote:
>>
>>
>> On 12/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
>>> On 15/12/2026 08:03, Yin Li wrote:
>>>>>> +        msc@0 {
>>>>>> +            compatible = "arm,mpam-msc";
>>>>>> +            reg = <0x0 0x2000>;
>>>>>
>>>>> So the same address space as parent meaning it is not a separate device.
>>>>>
>>>>> No need for child node at all.
>>>>>
>>>>
>>>> Hi Krzysztof,
>>>>
>>>> On Nord, the MSC is a hardware sub-block of the L2 cache, and that
>>>> window contains only MSC registers.
>>>
>>> How exactly can it be sub-block, if parent has no address space, but
>>> child does?
>>>
>>
>> Hi Krzysztof, Rob
>>
>> Sorry for the slow reply. We've been discussing how best to describe
>> the L2 cache and its MSC in DT.
>>
>> This series supports both cache and memory-controller MSCs. For Nord,
>> the MSC is integrated into the L2 cache. Describing it as a child of
>> the cache makes it clear which cache it controls and distinguishes it
>> from a standalone memory-controller MSC. Combining the two into a
>> single node would no longer explicitly show that the MSC is a
>> sub-block of the L2 cache.
>>
>> In an earlier revision, we moved the MSC onto the MMIO bus and used an
>> arm,mpam-device phandle to reference the cache. Rob suggested moving the
>> L2 cache node to the root, giving it a specific compatible, and keeping
>> the MSC as its child. That's how we arrived at the current layout.
>>
>> http://shc-kerarch-hyd:8080/kernel_archive/CAL_JsqKqqL5e=6x55y6vvFX6fhEHoDQqCb0XSznzBzMUfuBLVw@mail.gmail.com/
> 
> That's some odd domain you use.
> 

Hi Krzysztof, Rob

The link I provided previously points to an internal archive that is
not publicly accessible. For reference, here is Rob's earlier comment:

 > You should move the L2 cache node to the top-level, define a specific
 > compatible for it, and keep the MSC under it.
 >
 > The bindings were designed without any actual h/w with MPAM hence why
 > they are not upstream. We can still adjust them as necessary.
 >
 > Rob



>>
>> On Nord, each L2 cache has a single MSC and no separate MMIO window
>> of its own, so the parent and child reg properties in v6 do describe
>> the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
>> the CMN-700 system-level cache is split into slices, one per HN-F, and
>> each HN-F has its own independently programmed MPAM registers. This
>> illustrates the value of the parent-child model: when several MSCs
>> serve one logical cache, each child can describe its own register
>> window, while the parent identifies the cache they all serve.
> 
> But you do not have this case. I do not understand how other device with
> different hardware and  programming interface is a reason for this binding.

yes, the CMN-700 example wasn't a good one.

The cache node has no address space of its own because it is a cache
topology node, not an MMIO device. It describes the cache hierarchy
through properties such as cache-level and cache-size, and is referenced
by CPUs through next-level-cache phandles.

This node already existed in nord.dtsi before this series, without a
reg property:

     l2_0: l2-cache {
             compatible = "cache";
             cache-level = <2>;
             cache-unified;
     };

Therefore, the parent-child relationship here represents an association
between the cache and the MSC controlling it.


Based on the discussion, I see three possible DT representations:

(a) MSC as a child of the cache node (Rob's suggestion). The cache
     node has no reg property and uses ranges for address translation,
     while the MSC child holds the MMIO reg. However, this introduces
     a parent node without its own address space, as you pointed out.

(b) MSC as a separate MMIO device with a phandle referencing the cache.
     This keeps the cache topology and MMIO device roles separate, but
     differs from Rob's earlier suggestion.

(c) A single node combining the cache topology and MSC register
     interface, as I understand your preference.

All three approaches are technically possible, but (a) follows Rob's
explicit suggestion, while (c) appears to be the preferred alternative
in the current review.

I would prefer to settle on one representation rather than continue
changing the DT layout between revisions.

Rob, Krzysztof, could you please confirm which representation you would
prefer? I will follow the agreed approach in v7.

Thanks,
Yin


>>
> Best regards,
> Krzysztof

-- 
Thx and BRs,
Yin

