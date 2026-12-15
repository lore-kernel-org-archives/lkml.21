Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361199;
	b=LFMPzU8AoMXIE12xzOPUHh7Nm4ey2iIYsg5sBoUGDWbEUoYk8yiBwV+LTiMjeQ9B2pNC
	 ll0WmxPVfWRrVgU5lZqTXsWR/T3CqBwLecXdwDDiQDsiTxNMV7mCbjWfXhjdEmTyfSQrb
	 J3drUQzBNVSNXQrI/BKylwFls9G+RekgK23IHzBg2luY0JVG2pDmueC7ncUvHZyRMfyz3
	 sJd3rUAwtGB/DIA7G8AJ5aseRQaraKAEocvs/daorn2SWiEVU7LnfdYoyUoE1TQyxaA/i
	 gMEQOdrW+5zQ3LdVrHGnqxJI56MI2GaP0KMng9Nk08iST0O0AtF8RHWRK1xU6zspSqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
	b=YR7BsoLU9+ZM38KwGwCDXe5yyvgayos+gu6W70UfVAugo59mszVdWTwZDags3M+Qv1/E
	 SpcF5CcVTXkFug+hjd1mn9wduh2uZKfs2Hwl0qZC/7uy4pxre/uW7RbWmQ33ijouMTQc8
	 wCI5zOlsJ9HAeyeZzNKiDHlnX2eKFdOtVYflM1jowkwvGiGJp8pNP+rpzgU0Uw2XurQ+B
	 s+Ic6r63OtpkWBUWmu8MGByYeVSEEeRqnjyIGm59vn+ezHrMO6QUTDHTCuBXTzblu+IKt
	 hN9VQVwUQPl3i1XN6jjiG4TTsb36IfMAfImvoa76XMbP4/tWMn2ns+AK2HJuPB0G89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cKg+GyQ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPEyZ2DV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4EB606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cKg+GyQ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPEyZ2DV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwjj5604560
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:59:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=; b=cKg+GyQ2A9N4UFiW
	4lPYOJIPMPPcGh9vm9/qPwdqLwa12u+Fg1zh72yo27SQmj40SpnaAOyHocb2xv/m
	Avq60siCpgrUhXB3vzNAwSJbxfjigSRkyGWIHSFXyheJfwC7KwyMZEXmTXJA707C
	6QAMAtr2fr2Cg2S4Ts6TvWuUHlPI56ccqsYvpTYdmSiLG4qynG+dUOp3R0g3EM9c
	ffXqBqhSr9O74i+vtU42IRwg2YramoqBBInEcY9ciybT0hmN063WcJNVgTPdWq7N
	7hxr81Hu3xjit5l6l3+q70uux6lk1ofxxYASYOoT/8rLLaTdzCaaIl3BdaUMfu+r
	RcY16g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53xj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:59:57 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso13746391cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797361196; x=1797965996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
        b=JPEyZ2DV/hfIeVjZl64iZMiZZ0cFnuppQ75sH/ETYQBMabOcyBiW0duE0VqlSSbTFu
         ohAns0ehwqMm5aKg36DZ3LGsVzC+D3t1UzK9s2heUXrSoSVJGeI2N6E3Qmu38bwU+NLb
         fxluen8AZxGgWNlqi/+V8+vQSk5Q+kn3X0iBFXViWYS7DdFI/T8IsJmaFytJy0cAZgId
         GJOy5rd7dIJhJn6VGnGcVcdhtSBobOv47xAS5rKt/GT/G8403FBAOD4/xSXH0/aW9BDa
         BbUizwHqhZpaN+J5v6ctnFrTo3kGBpFsggkm5yFgj1MRNeCPLfZHUbQ60VoYOOmyKFhp
         HTFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361196; x=1797965996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
        b=G8im2hyocdfcyanLnoxLcniGTQzKXbw89NOw1I7GUM/S0cJIRqhocRk3H1kJNjIM0B
         zoyQ5QGfoq7o4m/juyZC/OOqTJjXCi+7gI252/26dIS1ACk4hfugK1O+xaRfaYoDQPqn
         cYjcSCMqoq5/C2/tBz94qk7sQ5C2SoBBYw+Qa9/NRxxZ+gFTHcwI1y/v9qt4KIKxjdKj
         E/eaNr7MpxNt4Sangue/YXcMY0ZsO4FphRuoxkhhjM3Z1SotYutawrCRC5PIeeykE8Er
         ImohCUkpN3eian2dkWZp+fVlMxYrlWC5JxMWweCBAKgD5m/XjHV5IKmM+deXSrC4hKKg
         x54A==
X-Forwarded-Encrypted: i=1; AL+hErE4cI4+lbGYdZ0omflbk3w7k91t01AurWorraaHAlYHqQCp50jR8YQ78a1utnbZfL1XpPiaFAQQNaha9Qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq/fExEc6KSvIcQQC0mnd+AXe/sc0z+LCvl+rk3AozOB/Y8lse
	0kFFLQAmGmGf09UCT3MXvquX/rI87djiDoW6ot9/vG34qZ6hSWEq3m6Zu2qbgb3TGrecF9Rk5Rv
	yVkg1yLHDwQk741lkjDtAk65tRkXzDj5sAW6QIEmwUztxTCo/YLg8l2JMFARbyxdCPK4=
X-Gm-Gg: AZFdTZe7/pKzg6CCx2gIxmshGh2l6n7WhPmc5sw90VRRBiEozM1hbjkKPr4uvBUrQnD
	Lrz2+07gnACGN8VYjz0zJjyMAhJE7d/L0M1/MNsRJGfaiixS37QDNIX34Ia/XbdXTn5WXbKrQ0j
	kSTGeTrOn3KiTYDAqg3E2TIw0jI9E0bspi/RKgEzshZ93kcq+ef6MNq2RcjA0mwQo54rjNzzR+h
	r/1m/8gSfg4hXtlY5ygml5+TfAkzUUHDb0fs4wUJ8fhVYMd4oyPtoTaBDJ4oJ9yFjM7pNadF+Bf
	5e/03jucuZ+mRrtzhHmufhbq6LzZtDHZB8W7BYFhmdSNpKwMald1rmfWXB4agegAzMgJCKJaktC
	2SlQ7AOVaR+0keCOTnmoxtcXllHaZmIy50x2pPk9KZ3WcvivvRcZedEkwY+Y751HgO9vHvwPEFq
	ohqCzqDaud9IsCVszLXjoLDgLJ4qNMrg==
X-Received: by 2002:a05:622a:d18:b0:55e:9e4f:d1c0 with SMTP id d75a77b69052e-5603dd193a4mr5018321cf.63.1797361196503;
        Tue, 15 Dec 2026 10:59:56 -0800 (PST)
X-Received: by 2002:a05:622a:d18:b0:55e:9e4f:d1c0 with SMTP id d75a77b69052e-5603dd193a4mr5017741cf.63.1797361195913;
        Tue, 15 Dec 2026 10:59:55 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm85005425e9.15.2026.12.15.10.59.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:59:55 -0800 (PST)
Message-ID: <b99d1650-b6e1-4550-907c-0bdef341b606@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:59:54 +0100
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
Subject: Re: [PATCH v6 0/3] Add Qualcomm SPEL powercap driver
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b218e2d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lP0EbZA4Ddx5CK89afcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX4I8SSCgEzdh7
 CJcxzXhK6ngbweEZ58JEmup5WmNLraFbHheADz6BquyE6XzasTkECSJBUhr9+CPeP6w/pzsAyrJ
 RQCbVq1MskV3YuaRO88F1qC9xENVdohU52KOoLpfAbfox0E+o7R3TvqGGYenEJ+X3SkhTAHzE2R
 g6AoF0j0YkPpXIQmRwnUjjD9USfw/c/cFmun7isg3GZXUTbg6Ko6yYVUOICN6pVdZ0JcHa51vp3
 4Mw+ipnx6NP/jJtZsYCyXpOwdF8/tXyZ7tRAv8x1DjSJL/MZ9spsmB/1bKJufBTlHdw/Lw1hUig
 56+eyBqcJanE2QZMYAwaYIzSMEWeHodijf8t9UQ7K0VPW5FmMdv1qdkZNHurNa3GPR6J3BMz8mS
 3bvwZvq6QEYaKgnOZcgEkTG9GI2neD9R2MDJR6suOdCtrxL9YLiKLgRNeGt4jvA3sNbRxh/GcF0
 0dmXjA/6SriNJnkgTkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0/juTFPBmZbe
 AxACRU1Dz0/pRpATud49HSpHm4V82lHZMoqae/A9G0Dir4fkjSJYP3FC+LuUz64p6vYHbzv3MhU
 UU0QANtK/l4ceLLTJjzhy8FLRovRanA=
X-Proofpoint-ORIG-GUID: CgVzB7cBglWeRxGKb6ue9xSid7PPg81D
X-Proofpoint-GUID: CgVzB7cBglWeRxGKb6ue9xSid7PPg81D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150075


Hi Rafael,

On 12/15/26 16:13, Manaf Meethalavalappu Pallikunhi wrote:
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
> ---

Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>

Would it be possible to take this series?

It has been tested on several platforms over the past few months.

I realize we are late in the development cycle, but this is a new driver 
targeting a limited subset of Qualcomm platforms (Glymur), for which 
upstream enablement is still ongoing. As such, its inclusion should not 
introduce any regressions on existing platforms.

Getting this series merged in the current cycle is important to us, as 
it is required for proper thermal management support on these platforms.

If you prefer, I can send you a pull request, but I would need to base 
it on your linux-pm/linux-next branch since the series depends on the 
powercap hierarchy creation API.
