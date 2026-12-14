Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252664;
	b=UythhDVcH8G7A1UHbM4QWxs19VcrRp9qyZv6IkU/gHQ8/Cuh1wa6Av0QyEDftDxg6Ukx
	 Na+Li42SGLV/X7HG6HpMP2U4n8sj31MIxvAaZsOaqJ33FYmOd6AsOaF3r89yoEOkdESmK
	 zPcNQaM3AqtRszZEt80n6dLoIuOtXHcsbvUsQyf2mjN9B8I2Jh3x5T/xEjnkPBulXtvqJ
	 bvFUKB5EpjHJkf8TiaBJn0YfAUYm1DL0lUJn5AtwbjFIfw+BrfBYUcEvk4JLd6w/Dgxu+
	 c4vAKhaeNbmTp5zI0p6JlZkle/ybxKjsymkVe5HsxsZQ2HgC+4HMF2y47to7V/zhScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=;
	b=a24a+nxazShRxeuYS7zQ+XhZLcoQbXNxzqZgRNt5ulQiqW3/icFBVa4xcr8DWEHACB2m
	 JIdnp0ZdSmIeJiRwr/jQ4vTPA/OatjwEffOl2lVueQK3/j7qwtxYYSjhPoPaBqPfphL8n
	 6TqOf/wM5e+tBQ/IiolYKR52+Se9oTHZQ/b1HG02rouil8MpypMNkPC6yDOdqV9FXDOIO
	 /bOXFsVmWq3dH4NHMpB6fQpJ/pxvyTjGa/CU48v4rt2EPNLrsrTDzoWGRWiAx1+28X8a0
	 HidsbVw0USU2xk6y+b+HI2qOBiQOAA5eeJSTh+MD9Fu6X1bYtwVqrz70aZH2wjOskEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6UWayha;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WklWMXgV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F88B606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F88B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6UWayha;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WklWMXgV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJ0Q1079065
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=; b=R6UWayha+zoEFmZ1
	g0NFrR2Z3cGc5zMwryiQ8NE/12n9snMK7lK3E9SmNzMhqX6yBBZbNcG1aphkr1BM
	TKZZC4weBelVKfi87TFcPetn7l4TyqSDjtZ2aFLsiLB1QbPFVpz6uAJ08dpR2WUZ
	WtYZibEQv7uyraCZUft/L19XAjhMh7QRjSUs0/x3YTSzV5fpE4jONDs/+1nFJCSd
	31nFam3+JjP9QnMovJacMoom21kbDpN8BuTaQzw2eHba7zeU0+B//P56q97y9NOU
	mqGqx3SsO2wi9wnRaReS9xs4zuhnXpVdEqe3MN4rMbMfFXRXcKQfZAXhFptpWy/U
	XD2duw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grbmf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:51:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363763b556so54933541cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252661; x=1797857461; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=;
        b=WklWMXgVvk6BVfZSMJObezZ5H0E4AyC7qx6V0DTsncTNHMvpOdp28MeaOvutddX3v9
         No5wOgUPE1fnowsaCUlN489DJ59omeN641q9y0YyYbR64YNlwdsgYhnqWXGN/vWwOwTv
         4ouWwQAA3AIOvrHqopN6HY/xTSHycyGnKCTEWpXT+RqQSF8HP5JH/nnq7s2RPNanUZd7
         6SeAeEqJZRFm2+wJSiq9t1xG8cxpo+2ULgXMGWLpGw9FWOhkBblS9pc1Sh55KMB46yd9
         sEqLL1uoM684a1UnbDrovlCLUCrDdxSDxL90guw++cTWZRER1AxTHjyWAdCpQJDr9O2u
         5ZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252661; x=1797857461;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=;
        b=WnDFd8FZFDe7IJKbkuCPoeZVK3N5wAGpUZWseWRbSaPomOutOjT5cNLUmssdAkzfuX
         /Ex7nfH6BsWbjoHeHNXPb1ycHHidOd/pJHF/A1AW4aFdpVuc4kOJH8M3ZvO7jxvwiVgh
         guWFQFrFWo6CmgQtohHBsq+7Q2NI3rXMA1fK35kZO8W9w5Jhdt3glnk9u62yH4PNnEVo
         X4QXpaEpwTblAyxfBA6aoohcd2pRDV0YbcVU3X/Dceuzuu0rBXdn0z2AjUyRWClvtCSc
         jJ0JOfIIFGhC7DcX1g9Q6Scolo7zCPH2tC2xGYAWKPUmBtyN60LEJ0tLeEyTldGQ2nou
         0O7w==
X-Forwarded-Encrypted: i=1; AL+hErGrUB6PEMlMb8RWkUIvOueiTUJbZbrlNtomf5HpKuGO0fnj6p4GM8tV7RbRc6hzI18O8zqVZHueMY+oVHY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HBaZw4B3o1/pFq0Tj9urMdnBp9A3Bc3DgQiX4LgUvT8rMA/jS
	fEKOfw2eVfBA5BaDGt6yltO0+on0G3+KhgsoztG1o26oFMDXclOF9xmuqA582qjrEF9yuFFLa1h
	90fhty22Xz7Bm5ISQ7fxxl2n+CjQDjlcP5tUkXQc8edEgbuds6QuHw6wHKZM1oqzlWZlUNKgg1b
	o=
X-Gm-Gg: AZFdTZeCgxMapUl0jtTNBUP3epA59DiWf9nXmV/qxMihFTkKdIiy1+pWE+tcQQOsH1V
	Kd9aeZValLfO+NU7kkYblDyTBeGCCLoF5tzHXlR2waHOQ9UxWhstQTKVC4/n+o8LxjdglW24ha9
	gj6fSqJcDzjYESVwlI8R2FcGZmTaXyMu+kNVEqXrjgzPOhDHoShQqmzqwzXj2u+YR+KfKgi8BA7
	yQ/84n7g7s2oM2cQZlQMseFHf5HQBTSxNWk9XV81tbOcp6I0fcJ6r2361ozWHD4nXctl30oChwh
	FfiDKzAeJh6z0iUcYcIDq6NC2LLqFRq20IrMcGcfJRb018MLgec26ovm6h+t0eoO5a6kuPY4lm0
	YHEIiKcAKB04keSlHuK8+T7v/ZavyQ/TRF8TE3VN1nSQBJUmNrULMKVZpprPqx7vC9zX8ofLx
X-Received: by 2002:ac8:6549:0:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55eab407379mr115708671cf.0.1797252660914;
        Mon, 14 Dec 2026 04:51:00 -0800 (PST)
X-Received: by 2002:ac8:6549:0:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55eab407379mr115707951cf.0.1797252660236;
        Mon, 14 Dec 2026 04:51:00 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm86495005e9.0.2026.12.14.04.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:50:59 -0800 (PST)
Date: Mon, 14 Dec 2026 14:50:57 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
Message-ID: <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX5ZZLGOeitMlu
 aJoEZsrWb1GJukDa/0ihiqoHGGYrCHahyqPKlRUynhIXuSrtSDt45DJ+PKh65uNhSMxBNok7QZl
 S+ggjkkkZugJVmURT/vwmg93R9OkiBDwl3E8Kp62uHRiS6iG3+quPvwB+qUeniq5R8hJgV68r+E
 owmMabM4ykktYUlE8tZ1GGy9WAETiPRD0spCRjF6Lcc7KiHQwNyYyyhWEanY50zSG4g3vtay+PN
 vxz7+Im7s7zaLswYyXNujgttdjztWPDvSLIz02qPm6g1frv/ILU77a+GiaUmedYIwKECaNNUNtO
 ChauoNAIhsgG/80tz5MQW3v7ZPP8dnkMw75gwcu0fjCe+3t2bjfJcH5IelwBIviH3ULDe9RuGnC
 Ac2m58cpf/8ykpwp5jzw2lUSljjdoKkPbrZA/cn0u061YxUPfImf7FYP8KEf7SS5ugqFZHbPcO+
 437VLZqz63UvAFGimuQ==
X-Proofpoint-GUID: S8uLYCgwvKgHmsORk3k1lTsBQk8b-eeN
X-Proofpoint-ORIG-GUID: S8uLYCgwvKgHmsORk3k1lTsBQk8b-eeN
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fe636 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZRyPzsjdNf8icVi3EJYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2/ng4dAOFNkk
 4AxFjAQLuSJ4Td9unGtI3TcA87zyxhFo2vjRYzEcq/Ax3cU3+/fMtp7yUql4Qr2oL2qYfH9kal2
 JVbCPyqyVfSP5Yl2VIDNQsLCqijBGMo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 26-12-11 19:48:46, Manaf Meethalavalappu Pallikunhi wrote:
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

Tested on Lenovo ThinkPad T14s Gen 7 (X2 Elite, Mahua, 22A8S0070W), v7.4-rc6 based, SPEL as
module. All 13 zones register and read fine; cl2/nsp/mdm/dgpu read 0 as expected on Mahua.

Same wlan observation as Troels/Daniel, idle, Wi-Fi associated @5.5 GHz (10x 1 s averages):

┌──────┬───────┬─────────┐
│      │ AC    │ battery │
├──────┼───────┼─────────┤
│ sys  │ 9.7 W │ 6.7 W   │
├──────┼───────┼─────────┤
│ soc  │ 2.2 W │ 1.4 W   │
├──────┼───────┼─────────┤
│ wlan │ 5.0 W │ 3.4 W   │
└──────┴───────┴─────────┘

On battery, qcom-battmgr power_now reports 5.8–6.1 W for the whole laptop (display included),
which is less than SPEL's sys alone, so the wlan (and sys) energy looks overestimated rather
than real WCN785x consumption.

Also: max_energy_range_uj reads -1 on all zones, and reading wlan's constraint_0_power_limit_uw
returns -ENODATA.

Tested-by: Abel Vesa abel.vesa@oss.qualcomm.com # ThinkPad T14s Gen 7
