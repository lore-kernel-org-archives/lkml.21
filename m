Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346983;
	b=lEi1ycjgisilmkhWEc2Y/2zaAAghq9hbDpbX2fFPrnWh2AsdKjv/SMZnBlVxn0XWF4y2
	 /eW0TGcFTUEVqvxxdGKJg6uHKhsLNw7MNkOMRKCCT9cv+t6DLAR3fUh/Uz7/odW6nbL48
	 YTD+MAIqCVjSo/IaRWI4k6TYmYJhABOpAUtU6o34cQepGAzXA6FdUkfoqSwmatwQ5fkOm
	 YnLaZZuzDKqJRIMTpkhOrBSkaba92yW5+G4NV+Q48GbN4Fod2f9BIBVcZ3CTnrY2+EWip
	 KUq9XzKelmbc6kjjX9xtIgqYqTHFdOZGACsuhv8ee+8RX1pWd6oFaxfmHZ5fAh+Rmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
	b=BonGxCR5BimKuF3ZIg/NwAmgrHXisS3To8XOIG2ALkT82JD2kcVZLlD69SkVdOUwWtDB
	 RdHWR1p5cHPXEaXAbEz4Cg+jnNivqHv7s0G2/Xeo9yNPPAHrnwTAwYQCXpxNt0hGH0mGx
	 JW1NoAlltqOCr7ZwBehyFqZqGoaOt9jZ2UiyRC9zmTwcc9GptgaptjjVwrUEh3RBDRhr0
	 6YuqU+EnvZIUQoJiwgfGzFrdQSUcgrOx8aY7ylSmFym5LYE0A3pmxQpSrisyLb0NLc1t+
	 O9FbWQvxn8b0985yRmPnaKymCp4QsRNsJpULJoX3mzTiOfBfGK4E0Fe8DNFNjJU70aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8q5++13;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cU8SDqrO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F088D606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F088D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8q5++13;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cU8SDqrO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1p5i469213
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=; b=j8q5++1379I6sIpi
	rbBm646YYAsIoT4lCZtFtKxK76Fgjj/YN90DYbe14VbuRVBVpXdkeLmZUsQJ9V5Z
	acU1bDaRj8X/5Q+hB7A0H73TKGT2ZnW5DLguwQHa1DXApgR+XbKDkTmDnWVb6klI
	2f3/+maqZ+/ta4NSb0OTrm1Ed204B8PF6nE7FCToOmXubsnj2GXlAwVY95KcAD/f
	L+LCRFCCNDUmbG5sLkt6IkwvIsjJTn7QPhrdQ8V5y75RpoRAbu6HdLXCoxMjVvxq
	0x6sFXy83ihhERq6hVXUK0h0I6FHFzMdzdtbWsTWMTqDaPUREAiGwRFvTXPz53Tf
	WQYhGQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsyps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:03:01 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so911648b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346981; x=1797951781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
        b=cU8SDqrOuycm3VRqSh1dJH6u5u5IL4bMhkSv8JXTD4RU2Q6cUXb7VZRmCF6l82zcu8
         NXIWSgXqt5DGh8B5g+cyx/oCv8NEPSGpHySvJgxzCwe+NtymjbVXxAQiuT4ssTxQb26K
         2Urhqh+yxg3RxaKKok/W4H/pLZw1707DwyvLodcq7qMjQB1xNuK9iky79UjlW9ysmvHs
         NhcG6QaF0DWs2aDCNQrRrxdBOz2EmvpqWYyB/D+hk4uiK11XB2XanaMJwpLaETkvqjRW
         QhhL8aUPFlsj9Gi8mqsUGUFLLwh6Hqye1FTDgP54RNmW8QRn5pGX7Vly9DXe5I00smhU
         egBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346981; x=1797951781;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
        b=rSE+97G71UPckbQu6Gz5pDvyLRWOuGQRi0pgdIwjuk3+BQY+KGoszHQJ3SZ+oPd/MS
         TWc+UUoEvJpsGxjPEDcPbjYaBF2c7iZZYs+6HKozZiBHnkK5KKj6Uu1lfZNQRNnPUm+I
         dBXbfxGwEf9162bESzDj4CFBh0GKzh9Q6UYTJ5pww6FufQbvOCLke8Hq3E6zrraN4rXM
         mmkSOVhJZ++bxFuDVSmTeb33SN9ZN07FpqCNJSsMDKXyjahzkPc3pGFRat7/Da9A588/
         Dwcr/Is7b9WUQy/UhgOEJePebT6u1nd50iDyESjrYlFrubHfthOreTfyrYvMGHvXbQQy
         rK4g==
X-Forwarded-Encrypted: i=1; AL+hErF5OTsVqRNUeIIYuQWvss4j2Ln1zPbzWtcGZmCykBt4z+XQ6iezNXxP1drtFfFMAGlsHFQuDyJ2NREbrmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBQrcC48e8RwrP12zHJmnuasTsxjiZ3MHwedZCqrEOKsK3vamc
	2d2WWNpScT/bD6IzBqsG2n24APB7kUtpoWH3xNJv74pVIYNEmneOuV3wLMy2QZjSmJBQnsf96/J
	TpUZw0xcIgUXeV6kY/zUsyXhi2t4o4MsIFgRWL8DHwhcTn3NzkvhOVn3V3Q33rQ/zPuc=
X-Gm-Gg: AZFdTZeN6DY8rrPNhlH2+eu+oh1n0fuQuW5AZwDXxhhYWG4IgT2pVAlNZN027O1H1vr
	HoW7VyguA9F+1wsLeUpYUKz/ObHfpM97BJjyzYJRmj65/RJeiZVzqTESFYZF+Dg1Raqn0O66r8P
	pALEFo8uffYfkl8C8V4RpiWEB1y+bNB3GovfmgQ77QzhO+FWCoFKiRfUehDgA1iocJ2AbPxF6Xs
	5KpAieH8ojVDBO2PAG4RLguMi/t7K2GE0NUbc63o6XkFSm3A1twPMU07OsJkRTCWwvS6SgCbs5J
	xUIjmeywb2AYhZ9Xmay7PDaitCYVhWkulCM2q9xCCrWISJvSLeBGR4AHEtJ1LcwvR2z7iYPYVYq
	W7c9e4GqSACKvrvHBwg6+9aVmtGm8jd1a840GDhxIfYKlfQtTByLRDjo4PpCc+3WJQDt8vtLAI9
	H8eQLVAA==
X-Received: by 2002:a05:6a00:1d8e:b0:8b7:a925:6f with SMTP id d2e1a72fcca58-8ef3c886104mr1743274b3a.15.1797346979544;
        Tue, 15 Dec 2026 07:02:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1d8e:b0:8b7:a925:6f with SMTP id d2e1a72fcca58-8ef3c886104mr1743163b3a.15.1797346977111;
        Tue, 15 Dec 2026 07:02:57 -0800 (PST)
Received: from [10.218.37.21] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f03e7d273esm221175b3a.52.2026.12.15.07.02.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:02:56 -0800 (PST)
Message-ID: <029226b5-2df3-4b77-81da-0ee5aefdab3d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:32:51 +0530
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Wau29hcwefdFIq5sV2vhZjJxpJKq9UV4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX01Y0NK44FhaF
 30VzQmyqb8btFzNi9ZPudlN56cphpicM6zPi5rb8oo3R9ocsd18LADWvcb8x1Ug1dPAT96nFFS+
 a4gQWRLAYBA7ofgdWYq2Mp5m/gYgAwQ=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2156a6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KEZy3PHDGEmtLbLSZy4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX62+OkWXJXeCd
 DNj52/WF8MRe1l4l1Y+0U3cx3GVD9UQD7JENY4e+3PmLJBWeWa1UAwkZXmCp39xwqAVT/IvIEaX
 cC5U2lmvwe2W+eEd7uydvie8uBPoDEb7Qegn+IVQZOhHqpu1LEz1jCDrua/gvpq8L/fzL9CKRzq
 xbJbVMpWaLTMI8x99E90LjguyLITUWbFTm5TnHmLFeIyimFq+Lmy1VavBzoY47m/QpaIjz6reXF
 hHd0PWUET47b/UlBTblp4oc5KIBUBVMozaia7QaEVufP245454FNX8yypDaD4hYpQZ+9KkH8aig
 ftuMNTF+IGHCGadz2lCOrYQ00P3JTGcdsOCmFYJCTH4el/ao/NMR9vIlRF012GWeq4FbnQ/y0QY
 +2wuL9XTcFKEnYDiYeNg2y3qxCWbl2sJ7j+KlAUbUyLpUzyhNHB0k/wB4OlZlsqN6VsNV+XaxQQ
 V3WrM2FlzJK6CP0YRKA==
X-Proofpoint-ORIG-GUID: Wau29hcwefdFIq5sV2vhZjJxpJKq9UV4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059

Hi Abel,


On 12/14/2026 6:20 PM, Abel Vesa wrote:
> On 26-12-11 19:48:46, Manaf Meethalavalappu Pallikunhi wrote:
>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>> and Electrical Limits) hardware, which provides power monitoring and
>> limiting capabilities for various power domains in Qualcomm SoCs.
>>
>> The SPEL hardware enables:
>> - Real-time energy consumption monitoring across multiple power domains
>> - Hardware-enforced power limits with configurable time windows
>> - Support for up to 4 power limits (PL1-PL4) per domain
>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through standard sysfs interfaces. This allows userspace
>> applications and thermal management daemons to monitor energy consumption
>> and configure power limits for optimal power/performance balance.
>>
>> This series is based on top of the powercap hierarchy patchset [1], which
>> is already part of linux-next.
>>
>> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> Tested on Lenovo ThinkPad T14s Gen 7 (X2 Elite, Mahua, 22A8S0070W), v7.4-rc6 based, SPEL as
> module. All 13 zones register and read fine; cl2/nsp/mdm/dgpu read 0 as expected on Mahua.
> 
> Same wlan observation as Troels/Daniel, idle, Wi-Fi associated @5.5 GHz (10x 1 s averages):
> 
> ┌──────┬───────┬─────────┐
> │      │ AC    │ battery │
> ├──────┼───────┼─────────┤
> │ sys  │ 9.7 W │ 6.7 W   │
> ├──────┼───────┼─────────┤
> │ soc  │ 2.2 W │ 1.4 W   │
> ├──────┼───────┼─────────┤
> │ wlan │ 5.0 W │ 3.4 W   │
> └──────┴───────┴─────────┘
> 
> On battery, qcom-battmgr power_now reports 5.8–6.1 W for the whole laptop (display included),
> which is less than SPEL's sys alone, so the wlan (and sys) energy looks overestimated rather
> than real WCN785x consumption.
> 
> Also: max_energy_range_uj reads -1 on all zones, and reading wlan's constraint_0_power_limit_uw
> returns -ENODATA.

Thanks for testing it, looks like these issues are in older version of 
series. It is already fixed in V5.

Thanks,
Manaf

> 
> Tested-by: Abel Vesa abel.vesa@oss.qualcomm.com # ThinkPad T14s Gen 7

