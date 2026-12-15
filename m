Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350508;
	b=UZNidXNr6LhXW4a4z2rEWvz35k7gFHqigybiqIbHwSTx8zekHyhk6oO4+GDouCQ/Y+Ux
	 3EO73mOiosTio9KN8IVo1ejqHK9FihtIHlSEuSshw0uo4vde24lNVFgLb0IIdfU4CQgGE
	 rVVkYTXiwxfbYMKylH+TbbjckKrDPz7xVkai7NSOicJiivY9SZxw+1TZgP2d2XGvSd6kP
	 kV1XmBt2ho27+KIS7480Pt6s5NNSNbtP2UbJ143H367zv4s+H6yzpd0/34JAJbj6cwMMq
	 9ipLwguFMnE/6dq0gu5fa3iHW8+Lu/mqk4H/lchSabbYPoZLmTZJmRegj2ZYnq/USDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=;
	b=5skLfbOwjhtPzACHvzQdDVDRw4IQCNDbg2AzClLwtnI+xPV2hIRAxrbcMEtJ1TIgXOVj
	 kLSfa3wM64LqSF2JH7wY2Ttf6CSj9qRwvcnz9tCcxex0qUCjAbvs6DcEi+CDyodDNvyNf
	 yqfRm7ILkTSzAvkFwOYKqPKYtIHtPiyUbQ65Vnor8AlB4hzvOcku4UTPcWMEiQJxWRaQZ
	 AB/t90pO+UORa1qJe5IXaWJhNG5MoWRIWehu2HdEfUyOtGc3w+rtJBf7H9QZJWuA7IqAW
	 JmeM5YQWCj8vUD3tkzc1WkKBFQN4oPv5SpuyTNQpuZsdpFKIr83WXe6vyAFpACZW67Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhPMNAyd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckxZhDYL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B31606A692
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B31606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhPMNAyd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckxZhDYL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1poH469212
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:01:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=; b=OhPMNAydN+M94RrV
	EZnhRf5huNc4zj0m/ZpWILV0IOXDTrzmcATAgtgmGckD2aKmtX9MQYXXSEvbto1i
	FhDI2dBy5ANtZVarDSundevgPfKg3Vv4SdnblE8Vb+glr6o9xgSgFLc2whMLIeOG
	qWp04bbfzq5athxMinbBnEHr3+fbuarK/qaS0naruGzFuuIDtCmpBuwrVVRN+lq7
	eqxIMLl4deT7eNvqaitYWp/J85wm34sQRxe+uGnYRVoZtpdldYZbiGDmzu3PlgXv
	jeGTVejhTg///nqIVB5Po4mMnd8wP7Yu1ZPqc7SAy+dLD8uX07Rb1CkBSn0HXU7s
	dj0j2g==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt95y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:01:44 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-865d811c888so158948a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350504; x=1797955304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=;
        b=ckxZhDYLOo5z43wun6nC3LCXV7B8TnHguSmQ8tHOaf0LA1cnc8yEtPwCfNEf10HL6r
         jaugfJTRubbT1CC3IdQIoEER7AfhybQQKR7RbKOL0fPhYbdEWg5Puw/z0Qhi/Jj+kxPH
         KTGBph4o1CVluy7AdkbVZtvL+QSxhBNNhPl5UnZoDBEzZ4A5VPdfxJ1dfv0eJ2Acl4su
         RIvSao3GaHtpUvykRjRM+MFaefv40Orbs6HDJzj2U0jDdoyLT8rN2oihbup+mB1brSr1
         nTkb97cPbThnvBs0oGoVw0SRIPHuQz+uJ5tdlrhvk9w/FmHqAGWYTFTMjQsdW816tcWu
         Dl3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350504; x=1797955304;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=;
        b=XLHqmworauS0SYvc5GQR+Du8DVV4/kWCAFc7Y+nzZAXvOrWvT7YcuZNLMZJmIpOPrI
         u1RJ8OEAX0lhuV40vJH3lNAAdLxh7jei/DTWEQjpxlMx/PD5c4ezdrYtq9E4Nsg3Kr4f
         VM0YHuvtcJcG/VQ/2PtCycA4/nCC9nrpxbWhQh3pzgpNqlCGDMGw8fuPtPDqsj1+uH4Q
         2c2At9QY/jTV059Bh30lO6t/bdqtivt8/MbPzmJCYeGxLeuYn/5dRWAJcP4qBEhiOuOx
         dbUZhE/wpDnpgYPN1m9AoDyF3LX2qBIiDPdv++2KOID8af1fo+NFdBo4Yg/tPA3XgxZ5
         GSqA==
X-Forwarded-Encrypted: i=1; AL+hErGptYobS5zPUGu26cUTJmle862UDSOe7HokOWypzM7rSrbZ22It++1rwWpsctmlHWDJnRy2ti88I5QleFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCpf/EzxDqw0xRpdfhVvo7PQ/2iJi1r9wKOSrKv+jB3IIRC4eo
	Pld5+L5bj2Liwj2QSUg+2525M6mW0n4RWF26VdDcmMbPEk1G5Hj5lS1twyEjGLiSVm4tlOxts9z
	BCjSlbTcw7R4yw5UQdFLllDr5LZeaHZGDl0uc2OAhXFoPJD+yMl13P4cdc45YgfkPeSI=
X-Gm-Gg: AZFdTZcWU9nO8+WDLIrFt7SWpnb4JytAS3EWqgXFC2Yn3bE/ny2stCUaUv+KJVRXYyw
	aczPO466Ci4FMzb9axk7PNBXAqstDx+LEDtvkOc33OMOwXrT/f5mxVsbk17VqTGZ7ft4E+2CvzM
	4XvqYweu2QRQUcW0spDO6odEuAWN6TLsvffiH7B4zOkwkbdoTuzIUGNLN7242kY052SMxRCbED0
	yjpprKflg1D+AV3Ncc09BeKtil/o4EDibwl6XEdSev9ikAcfi30WOqAdDTBFZJx5QB3AijFJMn1
	TpX5FkGV39MTWM8cQc67sH+CtF/Ps6FaNf4V+guvunLT0yVgegS780RMKOmMGnZvb2Aep4ebXDt
	5i89+5hLXp2Ud9fOx/e93/NjeSGNOH+nqNyIv954RQkpsRTWmqKrljBLpfMFVIOqEoGPix6g=
X-Received: by 2002:a05:6820:4d54:b0:71a:e6d2:1e80 with SMTP id 006d021491bc7-71dfa11e16emr2495502eaf.2.1797350504094;
        Tue, 15 Dec 2026 08:01:44 -0800 (PST)
X-Received: by 2002:a05:6820:4d54:b0:71a:e6d2:1e80 with SMTP id 006d021491bc7-71dfa11e16emr2495437eaf.2.1797350503320;
        Tue, 15 Dec 2026 08:01:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm831191a12.34.2026.12.15.08.01.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:01:42 -0800 (PST)
Message-ID: <589d8791-4e48-4299-a9ad-0f16d7b5c867@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:01:38 +0100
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
Subject: Re: [PATCH v2] drm/msm/a6xx: Create preemption counter record
To: Connor Abbott <cwabbott0@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sharat Masetty <smasetty@codeaurora.org>,
        Antonino Maniscalco <antomani103@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
 <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
 <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: UQ6AWu1X1s1pWJjMYltUH4Jxz6GFZbqO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX7VFkweO0Vnaa
 gB1UTjkpBqsZx9ikRdEuVk425ybthhB96NjVzYVNFKeYsO6FZdLLVDXrUv9lIcUFtYoIun8gFDP
 Wu5IYtV5OLdjcRQeG33Tu9Nk0tBHnuc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b216468 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=kiGxK6nOR8XbVlsaaRQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfXwU88nci6RY93
 Th64a98uJKUvqrhnWjI8OWRklfiYXknPk7o4polz6xie6kdjEgnSE25s+84L6xMjnMKPtwV8aOR
 p61KlcI6x0UuE2FlDfb1e6Sw9i8E+TwDgFi5quPJBdx39K6Llgf+aXxxRiHxfpGgJW3MNYtKJYQ
 PL1hPGpEQ1rA+jTnP0nLmiDyhMtqjUBoY0MItg8FHu0fHJoVc5E2dta/8kphLM32c2J+39k/DkE
 akyzoUxFNe7J/RWthaldkV+hsBO0/6ixiYAO8kU4wy9Z7NYczkFhkDHOzYcrPBpcisjbsjyMtEk
 UuhEQKLRojceqe6bjWzCrBj12RbAyNfndfLpFyVxerSNoUD4Qc6g9i6e0SIKvS/wfwzffhRzecT
 hbLFJRferPz10n/LHdved5v6FnplYz13BkKnIBNcltoLREj3vS/CXF/iq6xiG64izUpry2oj3fQ
 8aLHuIywIOOb/izbMrA==
X-Proofpoint-ORIG-GUID: UQ6AWu1X1s1pWJjMYltUH4Jxz6GFZbqO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150063

On 12/15/26 4:52 PM, Connor Abbott wrote:
> On Tue, Dec 15, 2026 at 4:02 AM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 12/10/26 3:58 PM, Connor Abbott wrote:
>>> When we initially brought up preemption, we thought we could skip this
>>> because we disabled save/restore of performance counters. However it
>>> turns out that the counter record is also used to save/restore
>>> RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Create
>>> the extra preemption record and set its address in CP_SET_PSEUDO_REG.
>>> This fixes save/restore of RBBM_PIPESTAT_* on preemption.
>>>
>>> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
>>> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
>>> ---
>>
>> [...]
>>
>>>       ptr = msm_gem_kernel_new(gpu->dev,
>>> -             PREEMPT_RECORD_SIZE(adreno_gpu),
>>> +             PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE,
>>
>> can/should this be a separate buffer?
>>
>> Konrad
> 
> It could, but I don't see why. We have to create and destroy it at the
> same time, and it needs the same flags, so it would be more code for
> no benefit.

Non-trivial sizes bring about non-trivial bugs.. Hopefully LLMs can
watch our hands there.

I don't _really_ mind either way

Konrad
