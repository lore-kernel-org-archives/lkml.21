Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511445;
	b=U9JJ5vWaYIo7aFvSVLIm3bHkXz4cCnyOENWz7+2trBgZswXfWvsMY2JzlvGOJNqyvqEj
	 pcKgGlPH5ey6984qy++Vwe/gcu1xR7TWDclD7gQDBI3PoxV8Fws3iNmSfw7Kl42riiZCN
	 IZQjzQsN4hSqcvVpkqUr+vs65/IP00WiWdCeZth6w8t4EFklfTsCvkivOCeRAJTs4jgTz
	 QOV56426sr8HBZyfpN5zuMCKOS5AejnlJh6xhoXFJiycl9a4/GjMxzu3pUW2cT/ZFM2eb
	 ytNoAwyy35jzdmT2G/Jsl8m5V3OGRe/rKdaRrOTuDJn3/hR+dhv8jFWELuRcr/WmMCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
	b=j2W2rUPoHnivOOQoPL1S8071Xgz4s5hMYzO6iG5IJGPs/p1DmBlVP/wr2anBxl3oHJ8I
	 FQtwelcWUh17aB9i5cp1rqPTzoJVKIjdUhIL8EBanAcS3VF82EagRaA2phQiNxFdQmXia
	 1ZJMjHaJOWwMU+9GPlOjHIAW3RzlrKwLAcwv6qcjVRYsxCXYYJoaN/Q+vJDPGmeIt5GEO
	 vY7WbcPZY4YTrA9WOo7Nc3CBYC5zQjM76X+s4gEonULYXh/1NZiCfTe9Wd/X9QbeSl8bh
	 dOKRBaNqqlI5j+oX57xNq7wJyB+e70bUB4pq42xzcd8Tl2y7aAhRvsvKyAj5Eptsp1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCntLBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rl6Ys96W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D2A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCntLBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rl6Ys96W
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT0BBho1527920
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:30:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=; b=DDCntLBHm/TJqxXJ
	e//pHhuQjGwx33RlSn3wzOUCTrqmrKUHNkcl638erynitDVYE1AqJ/2y5WJkfeaZ
	BsC5861OYjJDTuVOn7RoRYlOIEzr/lK+9XLy/+w2MKGXrKZY8FYV+FrHEX1Sdv0O
	6qDD74Fyz2DhRpOtAzQ6kZlM/L57wYL+HyosuI7V/ik5dleDvLSy+hZSDWrlQFZy
	CLlTgb2z/h5rrGFqMVCyi0QlpPF4jqbwdG6Iq2RtjGftzNYqvF9NC1I8kZvWUMtC
	17Xl9JQ2G7YoK/qaeW9nMNKMUoxr8qTJRro0okbCXQFOKP1GFN/6M0gSrOEFUZpV
	hE+udg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn2awg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:30:43 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1b324c797so3580142a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798511442; x=1799116242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
        b=Rl6Ys96WcHcWfqL3mQA6DtAr3zALuOd1fXHsOG3m9JvJWny265WJHJJdJ73w4R62Bv
         p8F0eMWZc4SZ41TtaPGQTsTewsrFTrn6QX3iy+2UhCJX9tgpwA5A++Jfsz3YYGe6aEaz
         LYDSUNfY8/4ECRNeenzYUzXTPxa8nVez4qlfUXWwBlOlAEBheQMNfxUNKmfACdRiEElI
         3z2ccqaSV3dG/HWr6RsmG24uQtKuALiP3w1gGzdbKThQvp9sa0DNhdZ6C+4r7ddo8uDr
         0ry8aPOCr8uB43McDSb+/fEKEE/zRN2Me3Z13oSFXqUMFP0Y54qzJE2Wp1I6OV6HeiPp
         57Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798511442; x=1799116242;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
        b=yKbIM0Wi18n+4XmRIjN3kZJ2AzA7z0w+5v54ITlkZk9KYH2ASqrKaLw5k4cVfCtgb9
         p5isYcT3nRgihFVvZk4nrmN+X7kjmELh2QCsnlcOWokAMFWeuR8xkaq+493aG7P6FS3m
         wXxqX3CIzX+bNchKDGzFCzKp9gKsfV8xUm8lG4omf3VOx/zpmGA+MKLSBmGU5ULPfHz/
         42M7KMRLcQpLuKaG7kkZA3iKW0wMh3G0ZBguU/Q1W4kFTYefMNKA1h11odVihc2o+aII
         Z1iOQV6ZME/OcRtcNKllpNFEa80/4dAbxSq9XzMUlHn9aYRQyDGdcQwEr36lUnVHi9pd
         3GcA==
X-Forwarded-Encrypted: i=1; AL+hErFw6mJR7xTEDJKY1Xd5plSJ7eIl9AqnydlNVO/bHYT0qVUL48dCCLteMYlRwy2ScrjNkKsZ5TNt7V3G6bc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSNQBZagEDK9jEulXT3bKKtcqx1p0qDA+GQ1dK74hDnk+t7bv4
	vcHtRufSXoKy6qdUoMEZp6xDNm01kpFCU3IiRfCSRO1XcDN/diTP15Svje6fUwIil4yJW6vtHWJ
	p1UfkdxJTq6n7coMkJYT069LUozy/EuctZsn93iBzjLO35HfjDarF4BKGdEht7pA5QM4=
X-Gm-Gg: AZFdTZeSSPcqB/KbYb0P5R6S27kKmKpslBuB2D1RLiicGTTQLHypHi+nAKq8K3oyZjW
	kuoAkhpJ+ePiMPpwF0yLv8+SVsucxRg+nQgr+jmxPmOeFAjRcyiWg7gp1xZ9Z0CYKXWAdnTYn/+
	SVQ3HY2I7hVmRNFAsMTADcbWojbmYjx+rtW570hR5/nig4J6oFhoTgfWLE4oG6xiqa0LQElx5Nt
	iWgaucCPcrH9I4lwhAKS6/qsGFQKmmTv6satT5JDNxXLPrP7xzCA6H2Cc0TdA7P/ELwhSMepGuU
	op6WBeZUVNPe1LJciEXyu1oVfV/Z7gvbbww3juA7xL1NGkBCdYWmfc1iyhP13IHH/T/cbnELnLZ
	lX+lTkhVb9WInXihALs5wA11xzhoTZJ0C7VPzQlLbgkVE6kPlT8IauA38nlW87mEJuTZQb/59iZ
	arGA44lplb/5rm1tEgEU7qNK/xC3+E/C/uYepE6kl8bZHa2gA=
X-Received: by 2002:a05:6a20:e212:b0:42e:dfa2:5a54 with SMTP id adf61e73a8af0-430de6f3ebbmr18716257637.68.1798511442043;
        Mon, 28 Dec 2026 18:30:42 -0800 (PST)
X-Received: by 2002:a05:6a20:e212:b0:42e:dfa2:5a54 with SMTP id adf61e73a8af0-430de6f3ebbmr18716220637.68.1798511441533;
        Mon, 28 Dec 2026 18:30:41 -0800 (PST)
Received: from [10.133.33.50] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4761c4dbesm5601255a12.5.2026.12.28.18.30.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 18:30:41 -0800 (PST)
Message-ID: <edf6f499-da44-4722-94e7-372418261cbb@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 10:30:31 +0800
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
 <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
 <20261228-fragrant-lizard-of-fury-4dad21@quoll>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261228-fragrant-lizard-of-fury-4dad21@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZU2GtMKzQk0xS3BXq-tKdjq3sMZFXOAp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAwOSBTYWx0ZWRfX5oaN/XB3Z5Q+
 +Mv6AxX1BxM8B61e/xDiPRkkWiBgIsdiHbqDsionqgs4grn7ietJFjQaNO1Y/sBarpw8SUQll+m
 31+nmkQeHg2Mcz3/xT3q7fYxS8wVn8s=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b331b53 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=4FAHaYSrOYc_Wla5-7AA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: ZU2GtMKzQk0xS3BXq-tKdjq3sMZFXOAp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAwOSBTYWx0ZWRfX0+0HY40z6gg+
 5axW+vTZXZHPItPiX64JsTLgiQOc7ZML8ejoVGdVKbgtRoVWY8hWOyRJ2/Z3EAEQhNryALsV/X5
 kYI4f22jyv+TNgJXx3776gS2lwl+FCBaHTNSJqJ3faSXLyy2gIiMTweojj7IaHY84d/Gh7wnyIa
 C0y5WYf6g3HbzuRdyJHg0aw73jMlCTCTgsLCEO5iNpc3kTdlk0fdEDM+dFXmaozRxeRu2Fup+At
 gdNwucKn761gBnVbP03vxb5YMO8uwGJFJTdutBx0FOzJ0joqLwvfzam9n6qMkVogGiv61K5scOL
 2Vlu7R0RnB6GeJP3hfmr4PeWMzTuGRThE2t3uL7yg1YxtmnlMu1t2kOYVK4gqFJ9yZwWI3SLBUV
 wmRcChUJIeXN6o0aqf906yFGVVqloWLwhXf93iCNSIDPrtEyRouSOzjWFK/qJc2E4XwefjM9qWg
 lounS7sHerQLewXPfqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290009



On 12/28/2026 6:30 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 06:19:32PM +0800, Yin Li wrote:
>> Hi Krzysztof, Rob
>>
>> The link I provided previously points to an internal archive that is
>> not publicly accessible. For reference, here is Rob's earlier comment:
>>
>>> You should move the L2 cache node to the top-level, define a specific
>>> compatible for it, and keep the MSC under it.
>>>
>>> The bindings were designed without any actual h/w with MPAM hence why
>>> they are not upstream. We can still adjust them as necessary.
>>>
>>> Rob
>>
>>
>>
>>>>
>>>> On Nord, each L2 cache has a single MSC and no separate MMIO window
>>>> of its own, so the parent and child reg properties in v6 do describe
>>>> the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
>>>> the CMN-700 system-level cache is split into slices, one per HN-F, and
>>>> each HN-F has its own independently programmed MPAM registers. This
>>>> illustrates the value of the parent-child model: when several MSCs
>>>> serve one logical cache, each child can describe its own register
>>>> window, while the parent identifies the cache they all serve.
>>>
>>> But you do not have this case. I do not understand how other device with
>>> different hardware and  programming interface is a reason for this binding.
>>
>> yes, the CMN-700 example wasn't a good one.
>>
>> The cache node has no address space of its own because it is a cache
>> topology node, not an MMIO device. It describes the cache hierarchy
>> through properties such as cache-level and cache-size, and is referenced
>> by CPUs through next-level-cache phandles.
>>
>> This node already existed in nord.dtsi before this series, without a
>> reg property:
>>
>>      l2_0: l2-cache {
>>              compatible = "cache";
>>              cache-level = <2>;
>>              cache-unified;
>>      };
>>
>> Therefore, the parent-child relationship here represents an association
>> between the cache and the MSC controlling it.
>>
>>
>> Based on the discussion, I see three possible DT representations:
>>
>> (a) MSC as a child of the cache node (Rob's suggestion). The cache
>>      node has no reg property and uses ranges for address translation,
>>      while the MSC child holds the MMIO reg. However, this introduces
>>      a parent node without its own address space, as you pointed out.
> 
> Sure, let's go with this one, but I do not understand how "This node
> already existed" argument is related. You have no cache@19870000 in
> nord.dtsi, have you?
> 

Hi Krzysztof,

Thanks, let's go with (a).

You're right, my earlier statement about the existing cache node was
not precise. There was no cache@19870000 in nord.dtsi before; the
existing L2 cache nodes were named l2-cache and located under their
respective CPU nodes. Moving them to the top level changes the
existing DTSI structure.

> So anyway you will need to change existing DTSI in incompatible way, but
> I acccept reasoning that MSC has separate function from cache, thus is
> distinctive device.
> 

For v7, I'll also keep the MSC as a distinct child node under the cache,
as in v6, drop reg from the cache node, and leave the MSC as the only
node with an MMIO reg. The cache node will provide address translation
through ranges. I'll update the binding accordingly.

Thanks,
Yin

> Best regards,
> Krzysztof
> 

-- 
Thx and BRs,
Yin

