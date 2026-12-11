Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997984;
	b=v93vBehVx3vSv9hc9niU0kzuVHIAwef8/PC7gifF1J0ZwwmrlHyF5prScinTtqZbOv9l
	 gbas9DlL0HFPybB8ucRHuPtjdCCObTXf3u34BPxZaY8cNztfnGBO/5cEZYTR+SyyTNjbm
	 7pxtI1vfm4ArNa6/OAyxhc8Fb/Cl2PI8dEKpdzJV+NnkqpIzkWCtSsv99dcmk4632zV2E
	 Lwry7OPZplu1PdXVxFWMZII7A7FSoZLIumaMtQLxj+zeiv3BjeHnXMdmrpf3FmBCOzFud
	 OJJF3d6M5Ug2v/LO1u0UbKIwAcBpxd1P4L22jk4NRdXL/1cPqQy4oGVZw+7AKwUFvZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
	b=psAVEyCpgMeMKakmkw36hAKAf6B644bwJ0J1kXQLy4Lj6G6YS63kZLn8m3ZTdo3kA6de
	 e+jbfCRdawu2MOcrLfwuYdy9lXQFRf8UDEB9UZJWp0Wi+YLOr1xUR2XvZkoYA6vGBe3lj
	 lRUZ8ACF0Sn85+bChIz0tUlinS+/wxrl/JvvBRp/vf96TUwpnETSI1jJu/NxU2fsQZScr
	 R77V4SRn8sSw1Aa1CweWGeXO9nL7i/efm70TOeztIPQszYlLwMyXPvSx5f3fakAEDl8ZG
	 YwGdx4auLo7vNM9KUCu7gaHa4X2Yg+whwbyHl6lKQvUYAgIlSOk3h8OSOvvLQrE0h8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOE43qOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTGFuWUM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14C4606A69F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14C4606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOE43qOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTGFuWUM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqw3904771
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:06:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=; b=XOE43qOWSY2260nH
	nvF+P8U0oSDIzlNeJ8DKHb2OyeOHzA56AqnU68r3GToYriw4EXs4cKHNb20Z5KqY
	JFrrfOaG8OH5qXwMcZDl4WBbsHHN0dj2xe8/fSfFyZ//Lq967yu+n02hQUaH9LDp
	ANTcnlNCiZ4kouF1uIRxpUo43pUxZZ11j+DHSTpCaJDkIe8PfJ7WMXT15O9P0hPh
	nVKlLsmVbPwFe8shBG5rmMLq0/D5UiirqKz5yITmvZfrPL0iFwV+j0syqluc1VKV
	AGjQj6Zj/JccJAkC6StAZQV6kqq1OHk1JEN+EwYiaYuFc4e1KQk2Au0rFSB6LXyM
	0R/GJQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpapeu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:06:19 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b85f5db031so807125a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997978; x=1797602778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
        b=gTGFuWUMNoGzFVXP2m9/3573BhoKzVMx7Gc95YSRCY+ipYvSpXBcs8R0FlhVDxgQlV
         Y2PILhiKLQT8JHKN/QjCSc+9eDliHFdh07g+I6tOW/Tx7g6kLl5pq8etQ6H3BtxqWXPx
         aKEgfUS+wB/kY3cRQuvfkPg4l0amIlg28JhV+FD/Rkhw8uQEVJrixhaOQTWBtLJM0w8a
         kUGjp5T4lgwYrm7eA1TAu+G5T5llfEipPPFplKkM/hWCG0n2bmz2ztPmyGaLt5E4sVDh
         0U7Iw/U9AgreEaBKpTROvQeB86qXBU3LWPWClKAyyns7CYF8f5Tt+4q1B1GK/qy/t8Uo
         5dHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997978; x=1797602778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
        b=ILTOV2Xp2xKfRWeA/GJHCg+N/L3ZQRq3K7T4P4p8efufDbjC99tDU5zXtGuhkGbN2O
         9mrb2EdxusPwt2AwfB+HzGvntMBWTeyUMOIP3M0d1XSZR9UKHxTM9ohgvhYt/uE7QqX8
         TY8YIGmauLcMOlhOefEI76M5BXx0q/vlh+QnOIVarv9ODyYou7GK16O4S/N8bdjRg6iN
         YtZj0J/sdw5HB4HUZpnqtSTFvWO/CRtARfoWa/qvryjBcr6PUwri/C3KqhoUW2sjw2DR
         1ZBtBCCbaN/O7MeVreaHAZsYszxGRmpKHc6CeZD/+2wSFpM1NHheNwURe44GSVeddnXV
         9qxQ==
X-Forwarded-Encrypted: i=1; AL+hErFVhUX01nMWKgzo0CoVGMYTxdCpBHzw3E2IrlxX++jVGuObfuGYnECK/bLrt1T7t3UDsSGdeQ6EDT7az5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJDWrocsTw/WQtSfOEnMdGKxGx5Li7qzXiZAMnuI29BRZ8DemT
	fAEiHzuqaZZIbNji/R3FVsbu7N0sYI2wBL2tVX4p3jdsYxzaH0RIIMT6B5iy3IKQoGVx0BvhgIS
	kasV/Bi5UoIAw+irXy8pV6c71fy0QDXc1NUnfWpC4BBXU0BV/eA2HnnUMDuYK7/dIhbE=
X-Gm-Gg: AZFdTZcL0g0I1k5AHCAnHamvApj73GuAAyFvVtW1Yxcz8+lK6URsGJWem9HgT4BmSdr
	JRjXkajgxqwS+rkbZFx6sCOQcIsi7lq7XE/H38MAkRFsJciUSx4yBDnRbDNyu+Fw3R0wlhXMcz9
	zj01kivjs0Y4QTaqt56/o28NxgKsGFN7DjIBGuzYb2yQ/BG7ob09ITNl0UUTHGDSJs9sQv91I+b
	m08lESZyFq1hQlF2NwKJvBlSKGnnGoP+kt2atR8eErSGhrnkbz3WhMBdprJ8C5xjKT6AbbzgZPG
	koRymw9FLDP31l0Le/42MJewTLB2b5RW+QStz2r0vw22Dk3TUTBqFpoM03cl3Vj8fHy3+xU4Wf1
	ZCu2t8O9k+VRIDCROAeqc24lm0YDA3qxy0M7/fB/Ao+qyxs3ZOd0Mm803yfQND3nPSCNZLbM2dP
	ibWVcVh6c=
X-Received: by 2002:a17:90b:1dc6:b0:3ac:9d26:5532 with SMTP id 98e67ed59e1d1-3b8ba1c35dbmr2268334a91.3.1796997978229;
        Fri, 11 Dec 2026 06:06:18 -0800 (PST)
X-Received: by 2002:a17:90b:1dc6:b0:3ac:9d26:5532 with SMTP id 98e67ed59e1d1-3b8ba1c35dbmr2268301a91.3.1796997977590;
        Fri, 11 Dec 2026 06:06:17 -0800 (PST)
Received: from [10.92.195.53] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm3974413a91.1.2026.12.11.06.06.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:06:17 -0800 (PST)
Message-ID: <b8e7b590-1a9e-4f50-84f3-62565b7d3af0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:36:12 +0530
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
Subject: Re: [PATCH v4 2/3] powercap: qcom: Add SPEL powercap driver
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
 <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX+bKw1HYjJ2xD
 e70YiY4gx1yRQH03ix/qHs82vxaeUQB/YP7wU8hbC1NYr1Yx90dpnM+5QFRgJm0dps4i5i71o/x
 BHgXMFBCRN4u1dURi0PYlBcpz2AR/to=
X-Proofpoint-GUID: TeyixsoltRFImNO350CA34y3Ioe9jpMk
X-Proofpoint-ORIG-GUID: TeyixsoltRFImNO350CA34y3Ioe9jpMk
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c035b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=4ySCbDD2GaTZIS15sFEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5Y2NiDI9+zXt
 T0JaV/sXfNoRRbdF/T72YlzxJIWTiZNGYS4/VHGqE0oJpQgg6ec+/8Js4VTBqEfcgWlDu+Logmy
 EZZD9oM9FM1NkZOWlj+WEVKqYxKJLIKtr2P0dafQ+6wvC77rQIeYuOfW87T7/zIkWGeRSg6XfIe
 M3ODUfbAi17Wst2gG9JAKjZ1NZWMM48+US0xp9PpaZTVowKYh2s4gHkG4EQwsFS+5Z/wy2mATb3
 9WR6Ffk/gcuuLpyoHodH4JmpVHpVIBCJyrUMop4Kg7cA2Muc6GusDcs4gqax4gRtIxMbXT6393+
 M6q/bjSJyopXe5qcqSCnV0fNJTVYhBLfsP39Ptzt9J0WmkJH/zlhDy+tIN06A+ff0dPB9rkdYRq
 Ofj1wRkWxH8oajw6jfS7gwoEMdEPuHKKQAKIEuylKlqXu1ZruabVZ6oSwQCDr2W3TpepSb9utat
 w9eOxte10ejWo59rC7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

Hi Konrad,

On 12/9/2026 3:55 PM, Konrad Dybcio wrote:
> On 12/6/26 12:56 PM, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
>> based power monitoring and limiting capabilities for various power
>> domains including System, SoC, CPU clusters, GPU, and various other
>> subsystems.
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through powercap sysfs interfaces.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> ---
> 
> Sashiko has a number of comments
> 
> https://sashiko.dev/#/patchset/20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com
> 
> [...]
>> +static void spel_system_pm_freeze(struct spel_system *sp)
>> +{
>> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
>> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
>> +
>> +		if (zone)
>> +			spel_domain_pm_freeze(power_zone_to_spel_domain(zone));
>> +	}
>> +}
>> +
>> +static void spel_system_pm_restore(struct spel_system *sp)
>> +{
>> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
>> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
>> +
>> +		if (zone)
>> +			spel_domain_pm_restore(power_zone_to_spel_domain(zone));
>> +	}
>> +}
>> +
>> +static int spel_pm_freeze(struct device *dev)
>> +{
>> +	spel_system_pm_freeze(dev_get_drvdata(dev));
> 
> ??? please don't create single-use functions
> 

ACK

Thanks,
Manaf

> But more importantly, you had a driver that was stuck in review
> for a year, and you decided to increase the scope of it for no good
> reason, only delaying it further.. I don't think we want hibernation
> support until we get our feet under us
> 
> Konrad

