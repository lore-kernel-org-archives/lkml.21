Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812760;
	b=sKe4aZcDclgp73Q73CILmRdnttiFfGTsY1IgqUys0ASskExKHpwXL1+m4pUuUDmtEMNn
	 ZFDUqbaWrN10pILBs1M+FLlRAdAJ3MeXCb2Pw03OPY4odtcgOqCenbGJw2v9gpnfYMy2R
	 4Hp77GM+YrzP/diVtKGcAWruXIMfkTke3szn/agmCzIFYeEhBTAl2lynCKAAicUGRwQTQ
	 p6Ec94oB0Aa8AWkn5TQRkWw0LHfsOGU3ElWx2YXZmdsoAC+byieb8cPqalr7J/p3IWa7B
	 xAXzKxJf45IPntuzPk6iOYHmIulgmMAgMX7Q0/eUvCZe6alTSVUGvqSNPDTy5F18fkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
	b=JNOE2EO31bmZKfiMNvWMXnBnH6dvIEVkDUOBo8psgEPSyMfxzQOFT3meNBK8J5+06hqC
	 2ZgGVCaLiR8xp4B4cdaI0Zs7ij2cJtlwy9U6z/JMMp5yIH+stG6l32LRkmhtV3iJkVOfT
	 1HmuR0IzIIp83lijjwBVUrEKyy+mQtDNl9K215iNDidZzf5FYeDFAx/w7CApQKjRqv4OM
	 mf/xliCfrWsKSknlIRFl/iLKaPJMvAKQ6uPslMCQOG/A3j5sBdTNFN+oWd08B8iW9ls7U
	 pgJTS2RKJhGXnni9YNvN6FeSNK4mvn37VVm6+uh+xMeU5xgVNilJknoaAxCJtuHK8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UbYuKM/M";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqTo4z6w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF31606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF31606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UbYuKM/M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqTo4z6w
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASdN61407404
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:39:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=; b=UbYuKM/MfgFqrvkY
	UN8q3VYF9YGdN9ZyEiNFNqJ2+E4jKLcpLFyGKCq7INCg4s3kiXfZpcS4J5RFKpr4
	o0a+YuASoUGtpHWKSrx2eetOlcYcTIElSwwRGvzeGmfjqba2KcINwIuw+7Qka98f
	VPiq9gVUZe/VSdTUA1gzthZ3+mn5H8+UpSZo0sis7AW5vvV49UNyC7zGTbgooEsA
	JeZMZu8oQq7nBm+tyVZmgNWt9bJGhwskw1pVjy24U7ahx6qn5X+m+KisyM0Nci7Q
	TEgQtwE4jB14gzpREqSRw2QK+eKhKwv5ZWQnL+d88dBnrUzwV0u9RFrmfdGgxyWz
	heb2zA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresb08k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:39:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495e11a684so9259785a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812759; x=1797417559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
        b=hqTo4z6w5L/VEryn8Yn7v+mB3vfMxBE3D4GW70iWV+nEEPdddiGCC7/SE3zaOAAVss
         E92Yv7JEJYme1g+3IpF8R4EpCObJweroBBYdVRjTu+4o2Gku5HHth1oxNmDXUtc1xoYb
         OlNADAt7Rh4EoV13r+Pp2no+GaHx2jobPYYg85tmkfdGIQvA+onpMcebYbWMpuPbHwmQ
         Vv0V3kh7p9gmwOzS+yLBT3n2aaMyePnFLkOkagHSMPDIqWmI6uJWceL7KjrkwgPPI7Ej
         59b6zfMf7cFWdoMpfBmHZhzqyVBqJRnOXDPAX1Wy8uUL08DeqwKiME+4o/NKJdO7CjPx
         91PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812759; x=1797417559;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
        b=Re/sPCqIdsq7+fwvAewZZ0SIH8JgtNa0thfNBNAF0Aq4vpUY6/uD/ElVJUuFhcSayU
         SZ9D2tZ06O9kGi61CmHofb5yyN+jGkti6wuAloPPkyIg+7lggARouqscS105WZ3jNeQr
         M+GyoaRmwUBWAMm1enPki705RXHqudyMd5FfsXoyIqRJ6QXw/oBpDv9qgbGrJnW60GCN
         C+rucIegujrmKcAaOXt8+WFvnwzMv3canzDR/4IQfjsqPkI1PVq6QtDx/WbERVQJooZw
         +OzhbBJCmga+wIX2zNf0Vra69HoP+sGQF0omXFzrSYKnEd2w99pJ4gs/BpISnbBjVt5d
         Fm6A==
X-Forwarded-Encrypted: i=1; AL+hErGDFHrzBmMeXTYe3m+TjyW68G0xCHoZrJH1S10K/Eaf5qO+8a+5ZD2D7v4YpgWql6qN8KtKT4rruWZ6CxM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zZTdlo0QFeaM1+K4EPCjcAIJpjfc5Zp9PShgJuMkVnEsY2wAD
	Tt26tf0LL8FXutS4sI4E0uVaKDKO2kWt3PAAlspOYJCRQ/syLCxHJqO7rEtLowb+AgrVd1HAdVl
	BpyeuaJIJoh2+WY1fa3bG4GPPQNl9fGXgjqCTUxLE23LodjQlqVn1Slzg7vKD0k88v4E=
X-Gm-Gg: AZFdTZcjPy75LRroKVn2XMLjO+QJkV+iagtyKHIJC46iqQZ+rxg1MkJMg6y0YySUNxO
	yo07mZGAY0y55y2a8rvho5PFVgaR2Dg+yEQX+b5ERIYIFXEniIkSnUybqnJnH8a73ntRlKH7108
	pV1ntj3h28jdbnmox2rag43xfW0i0pTVj2wG4zhUND5OjpI+eDxoYknczmk6hzynbRTNcaG1tZx
	zmWmwSS0/2gVLqCrMoEuGnxs0rMqYAFv/nifE8ummrg7s7olK2orSjUtC0TD3BQbASUDPHvBuX7
	wrBQU7A8EEzX1Bv76LbA/9+ZPemie892djT5AKZjcPZDUgmJsCvBmHzWAGQ8kx7h0KKoopw7fhQ
	7a/Ig7JLMqiU65OiDImFKtiET0qF7+xMksfYER2yQipGHwk1h+0SvDlp5YOtulB6t23IFew==
X-Received: by 2002:a05:620a:8b04:b0:949:821d:98 with SMTP id af79cd13be357-94ac9481d78mr128996385a.4.1796812758689;
        Wed, 09 Dec 2026 02:39:18 -0800 (PST)
X-Received: by 2002:a05:620a:8b04:b0:949:821d:98 with SMTP id af79cd13be357-94ac9481d78mr128992985a.4.1796812758222;
        Wed, 09 Dec 2026 02:39:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66671583sm570189a12.32.2026.12.09.02.39.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:39:16 -0800 (PST)
Message-ID: <189b1f6b-f07b-4abb-bdcc-7f071b88e017@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:39:13 +0100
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
Subject: Re: [PATCH v10 00/31] drm/msm/dp: Add MST support for MSM chipsets
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX8+1rqh8rA725
 se+6x1tKnRJDCL4jFh3SZ0vAL6TufHdZ0e3vqV6BY6sv053N7Rh8MTpRY+zcyoVc990rig0ulQC
 XWN+nbhio3x+IBtHvVuRjKmUBKFNsIQ=
X-Proofpoint-ORIG-GUID: 71mT2OvmyGEJBoKGm37cr4OQV63V6EuS
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b192fd7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=fp1PWjoqImtvLkb4UGsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX9roDGXe6008z
 P8T+bRcVo6ikIh6s/qlDQ7puHoGB9sZXCOsENN0HYR+26Zn76hpBtTJQEvgmmSJn0hQ9cEeXc0r
 Gu1vjY+xzNfklxtO7+FD4yi/TnJwhv0ONLbkzmEGx2QdqQEuVWqex6B41jrmcOTf/GQvYfb2ZEV
 2Xh+c8P8XESHztsfM8GZhyyan7qxfjTAf6+fpannyD1RcgQKQ4JMEefhFKUNjaWTuaHbdm7UECg
 u+mX7hEuFyMU+dLP7ko8lDW/v9wnICPmdCe0EeK2sczJ4XQc2oYHz+A63LdciNA/daxuD5AxdMt
 aTIW7RILFnA22f+LHvBJLwm9gMdOK8ZyOdErdb+cuBFW9fOMiVMVwxVpSZGO0V0DHa0KSeKYIl4
 ezEhuGfGmAZIp74SdQLIE4xgaHVg0+x3Y0kcwWM9V63lf1BZnWrKHj1SePJoXYt26JrFMlgk4sb
 9VLsAwSzAfCy0TuuBiA==
X-Proofpoint-GUID: 71mT2OvmyGEJBoKGm37cr4OQV63V6EuS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

On 12/8/26 12:05 PM, Yongxing Mou wrote:
> Add support for Multi-stream transport for MSM chipsets that allow
> a single instance of DP controller to send multiple streams.
> 
> This series has been validated on sa8775p ride platform using multiple
> MST dongles and also daisy chain method on both DP0 and DP1 upto 1080P.
> 
> With 4x4K monitors, due to lack of layer mixers that combination will not
> work but this can be supported as well after some rework on the DPU side.
> 
> In addition, SST was re-validated with all these changes to ensure there
> were no regressions.
> 
> This series depends on Dmitry's "drm: handle IRQ_HPD events correctly"
> series [1], which adds the IRQ_HPD propagation infrastructure required
> for Type-C MST support.
> 
> Overall, the patch series has been organized in the following way:
> 
> 1) MST controller support (patches 01-07): low-level additions for
> multi-stream operation — ACT/VCPF packet transmission, payload slot
> allocation, and mainlink MST mode.
> 2) Driver refactors (patches 08-11): replace the power_on flag with a
> per-stream bitmask, factor out panel-accepting bridge helpers, and
> introduce link_ready for explicit link-level state tracking.

Patches 1-10 seem to be in msm-next now, good progress!

Konrad
