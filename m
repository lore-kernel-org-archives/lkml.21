Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967912;
	b=ERVygI0+0snzxbYAdYUhw9kzKN/dwszIwO+fOlV///GMXZRTAbkPXRvNYk0Bq8c2ezq0
	 HLe6yoaoYvO3mVAMGE8GsxoeZV7dIkYsy5FsGh1W8vavKrSlgKxiPfbNDgCvcw1BubQJt
	 35v8hUHBRG0U3MEQ/kRC2fbTrWRFTwio/2J+xHjxOc7vMzEYuATRUgyKq1VezZzOGpx7k
	 /Rs5vHzpVD74DTtyCqmhjP+qnz3Lesl61I0Dr6daJI2XbbKH5fmRhkGmxOdEdPYfCV+4o
	 RlB0NpHYEV2XI8JvJPBh2EmOvPtrA4FP84W1/T0Hvz7D0CP9z1BxM8uw4dm5ku9bTJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
	b=opeZk5voz1TnMFn1QOUSakHGxnSF2S5TCHNIK0QE1D3o2hdbQ8cVroi+QmqXHqqm0IR6
	 OxiI1Gac3f9LLQwkZRvtWCcgwVCretv0+VgobMBjrCL1mposVXPzup5TnqxWUyh6dd/Qp
	 G+lB/13pNMPlNXK2xbtvX8UbPWk5qmeHnLx058tiHfI2a6+cnjT12dc2CvibbqDpjCRPv
	 6OcMLBEb09x6qXMmWJoF2t9NyCedrbIQ0QNhYwUqbUZ5sokq82A/N0ONbCJCSmj92Vct4
	 n9v1JNl43DfLzJdvjTpoyBBV9AIKTEyXvs3qT71f83w/v+Q5HsZpLUzcr+st0ZQUqwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJiFVowU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UPi/HQvk";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34F8606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34F8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJiFVowU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPi/HQvk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uU8M2871639
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:45:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=; b=KJiFVowUPJtNLPZt
	1IcGb4dlDB4pstY3y7nJRm30ixKD/FaiaHz4BdLZl91Wt8em48X01Krf+3wvpLu4
	lU5gjBg4ghMNZpsfs9MhpUCtFK2dV2r4P2aeLtd+gszD3SmpafZf2+2OyTMbKUrM
	knYcVEXgYltztOicdmS1WA1qWhBhGywAKQiZY9hDLSfKxyYJQ4SVLrR636qFVGnB
	XVlRKweXihcDL/jMw+K8TBfiIdZi3GJegqV8GfwePwfqVQLk8SWwvBDcZU0KLs3I
	oh1lT2PKW4B4X9drRjwhYlUidnnVsB5HQ6xe+iLqEF3LkSPkHVDCHAL1CcC31OqI
	o4Xl4w==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb92ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:45:10 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso736296b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967910; x=1797572710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
        b=UPi/HQvkc1y8uHGIN5JHNpf1EG1+LAZ0mhUCA6PqM6mc6azhO7tbejV2DW0TlBF3lS
         SxGUhJVRxDROxRfkvwP1y3vEvad5VCAxGwzJjdc4L/NEsoQss2yzG+f2p+CCYBgB0x0W
         lWwslkqKd05xQpkOQciH6OHMFdkGUbaEaH3Py/Qtrlsecz71GZvUYBvwcxnTYAOCo457
         4rHr62BgZvOoPoJlnn7RtRFeHhB8DmPrLetmpF8+0HOtRy9hQnQ1POPV3+3yMnGbDj7j
         baTyGRe3tjA70xeAOBfjl1Jy0pdkaC9hNwYY3EsxgQVNHN6iRsiWo0Ahehqlm+Q2a3Jt
         Em/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967910; x=1797572710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
        b=kGT0Wy91toBUxEjR/oYWyZUzA821/e81e+TMNYy0ilgL88zqtzinobU/WnTTuHJ/rM
         1WLbqf+2v0MfOc3nztyGLNnSkpMLR5un81yHKTK/B9VGLbvfq+K4FnoaHVv9biKOGnmA
         GUkpmiRkd5+DhDUPcooR6xfWhA7PU7Kr4RQ5haod/qUBc/ZAP2/SJ3WRczIynBGlSqF0
         7xHkaz6jF+539Y3rs/Q34lFTeQllDssFwELtD3OagFmOM+9Aw8/nz0FvknaTtAWPRDj7
         qS4kl7TEKtjEcRcMbYiCBDkkyESfI/r8okFdBEgLkMPw7ImdK504NOYnx9b6YgO3fGdk
         cFsQ==
X-Forwarded-Encrypted: i=1; AL+hErHBRw0/LRaLCCELdqr5RKQsholv4lQJravK26cz+ZZiWHTsMiFBz3QIRwypYeoODiuevIoCxht3+3CChng=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QFnu5HBu1kW8EU7AcLoHwfST7NxgggensVj5B2utWTC5SrIdz
	fpd/VwGjqHIfqB9o4ED379a7aXbTaIh/X/sZiU4pRGrSOw7Z5oS8AE7KBBH8XYyKwTQ76mqa8RU
	GA6jFI+CibuFCA4nheKlDrauMdFuA9SwvAKgSme0kf5Ot5iHfyDo6K3fn1Ksz6C77xWM=
X-Gm-Gg: AZFdTZegiVcfDXTRAJiLmz39HdcX+Zp1MnalGYk6qV+lCnZL/1A2YTAf7ouKrrYgo0U
	X3+wEivtB1f3vqKgO5FVOb9oa8yAHhIIGYn9VCuXDvbbzurH6PhDK+ylNI/Yumhane1B1sw8PF2
	+jQdplYjyqqxYlVfjGYOZjFZeF206p0pcPspjMyesaBnSA3pqQjOZlMEdT4S+E55dwH1sqZh7ym
	sIPGYo40rHt6wLHopNH/DWUuwIXM7f12bKVnA04+KceDlI4zlVhcYN0IFwazdOWUjME+kdaJzL9
	vsQM2+CcsKN3//e285Mr4XanzzrP3a7MsP12O8Tq36SmQMapHK2Y4Jj926NUfKrK0KlGAbneRzt
	WLy416726Z5g3t5/AH3z8k3kMlJ6SG8SuIIqGKxWJpMgKBuFcDH/FMwyNfnQUooV+Z9//Baw+1m
	gL
X-Received: by 2002:a05:6a20:7d9f:b0:3fa:7d10:d1d0 with SMTP id adf61e73a8af0-41f3197d217mr1898761637.15.1796967910184;
        Thu, 10 Dec 2026 21:45:10 -0800 (PST)
X-Received: by 2002:a05:6a20:7d9f:b0:3fa:7d10:d1d0 with SMTP id adf61e73a8af0-41f3197d217mr1898725637.15.1796967909706;
        Thu, 10 Dec 2026 21:45:09 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c708d7sm675471a12.12.2026.12.10.21.45.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:45:09 -0800 (PST)
Message-ID: <3600159b-e043-45cb-a5de-8da7d6fecd06@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:15:02 +0530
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
Subject: Re: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DVN9Ej_NGWrCwuu6Lvg_8Ts9V1XEPeuL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMiBTYWx0ZWRfXzRjYstnSUggW
 dwwTgfxZkVFzSYqQhazn3WmJmaI3SHT5NvzloBriXRHiHZjQhu59P0eV3S//PHjlv/S+Hb1VPTg
 GAuaBIguclH9TDxrDtFcAGQG9UDu13J4kXyMwu5AKuuOG1Qqhnr/WgHoBntKRvdQ0OfGtiX2Zxj
 x4NAetwIib4avAmExcnkqUOuLqBffSz8gDz0JrhIzqXaKLY82sFKkVtPet3uoHL2vN+Pwr1gtVo
 gSBWs5zVX84XpdKQMq6ysyvjAwQAqM2wC3vGECBbebLz9p4ySfh1bYVJoEZzoeALVRxocJtrHOT
 9BcRC/AFzmheKk3gnkiwsYHaCSbS+qLCrMpHNzfL2vfUa01FfwMQyCWu+Gn/rkf6MLLfHq/1RGD
 RXJrvhWGeRIB8nYh455eATcPCAk61Ct2WI5kg53QpOLLmkxMgFVr8QP7YxZ9bVDyS12KVlLSaNf
 g9wfBzq+JqvBHw6gusA==
X-Proofpoint-GUID: DVN9Ej_NGWrCwuu6Lvg_8Ts9V1XEPeuL
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b8de7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=FNk1lXGqoG4URJTtXA4A:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMiBTYWx0ZWRfXypqLT0bx4SpL
 5YXD+ZGPkjRG93VnZb3YvZMxBMqJoDnWhIaJTqrBFOEsAnIPO4Dak6uUnLx+aNmSkLVe6JlrhVZ
 KstbzJHwPfI9zFjSOn6ypcY6KccZVD0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110022



On 10-12-2026 19:52, Tyler Baker wrote:
> On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
>> Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
>> This series adds Camera Subsystem (CAMSS) support for the Qualcomm
>> Hawi and Maili SoC's.
> Tested on the Maili MTP on next-20261202 with this series, the CSI-2
> PHY/CCI v6 series and the Maili camcc and CAMSS nodes from September
> updated to these bindings ("qcom,maili-camss" with the Hawi fallback).
> CAMSS probes with 5 CSID, 5 VFE, 3 TPG and CSIPHY2, and TPG0 -> CSID0 ->
> VFE0 RDI0 captures 1920x1080 SBGGR8 with the incrementing, alternating
> and colour bar patterns as expected. The CSIPHY and sensor path, the
> lite blocks and the CSID clock scaling were not exercised.
> 
> Is a respin of the Maili camcc and CAMSS DT planned on top of v6? The
> September version no longer matches these bindings (top region, node
> name, tpg and csiphy_rx names).

Thanks for testing the series.

Yes, a DT respin is planned. I will post it in the next few days and mark
the I2C/PHY and CAMSS series as dependencies.

It would be helpful if you could test the next DT version as well.
-- 
Regards,
Nihal Kumar Gupta

