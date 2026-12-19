Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679574;
	b=KjU48E18S/OLYQ5fGthqsV+cpadmutB+JZMOUL0+xT1vwWwY2eZH6N/YkDEENZXjYs8I
	 ciUAijtJJF4j77nfVI3aTyQ7p9+MOblpNlVSNs0Xk2Ad7Ao8nUtlX+Dz61zV5kHvbHOmL
	 cv800CrtJFmcd8ZgWdwAb+HSyZ7VnXWfzRxo8mJlWXX0k0yT0s2MSPjGz+AcWA67wL+6C
	 YcprbFPxTLDPw95VTgMR+vxcKbjDSaStOHurJZYlrmwzQi4wufabAyEd7byjkOX4WfjsA
	 +Ie3HnoeJjRChl+oNADlQbEr6Br8ZK94pQYpQZGi0ytfewPxanUBtZdoiQmZniql8+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679574;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=;
	b=cOoMs5HeyNt2j2CRXWmzlh2IOR1HBC8jJOy92Wd9CrISsSVX7hQ4dFrcUFo3d4QEePjQ
	 LgFGDD6Rzda2JM6f3x/q/xPkj/BpfMFehQPxHEJssNKBUg2pJGJi2VOGUkDulhxittAdj
	 i7659S3jcp32qzNqP+eXbGPcJfGuqpQ7LPCkWPJpQWsmJpRriazwcn3mUBhgSc+D0y8cu
	 H5zW9FsqTXppuUlnsZQhPvgLdItN41igVowoUYp7VSoNMmlAalEi5Xyjeg51/tk/UfVWG
	 nPK0/ZZlxtksunh2BXddCWsba2qYByuW3kFZLhBEZUplsWt4H2hBZlAxnPp/ugN0hGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQIo9wZd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EIC/356E";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5127606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5127606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQIo9wZd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIC/356E
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tt5X3611367
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:26:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=; b=TQIo9wZd0BHZNVI/
	TAclIx8HxVrojlTcsjz0B+gRynaK5CtXHDPcdvCXE7dUUtj72cF4bPS47snxrQdb
	KC6Yc/J4EcXbGWrbUhNMeHF30qrdZiXCIGuG+8uQWzEal60Fnvg1p02a3XGlUXl+
	S2eQcQIV65gCaaf+AuZt+NNNv0Ux8wV4c9SzELA8OKnCCyalTiVl+p5K4Gf2ZtUF
	u7kAeEVhrm8f5jGnf2yvnaEDJAk+obs9Bd8iomsxDIBLo1w9IsjRA0CWunGZToh2
	CRHrBLnN054jBqPmka1L5MeBOzKQ457Onxl1TsUS+z1cQxkveuVDnezd7Lx47IGI
	dmLaBw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8gs00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:26:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so5476401cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679572; x=1798284372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=;
        b=EIC/356EcxNTyaxmUeClHRODLPbwCsfzL3VzkuRH7l6llYH+MrAL1gi4wBWW1q3BKM
         3R+4W4IS6Bjvx+/yyx7dXCd0ffu5hICKLGWm/LZTORsw16RmFj6XM2CvQ+r3zqq1AGeu
         Mlnrg/p4XTrDWA0l0UVcdpsSus7NRgHxLVWrjdqCa05Tvfu92Mo+QbsEUetpbaMcDI5o
         d92cArr3qul4m9gW0efteaG+vYPmSv8lHRPBZwqs3OCoepzPV6cTAV1uuCx9TEmAAckp
         m7ot8zC2htzaIgsjn2luH0s3h1SbgZD7MoEtJ1SXFSBXoGJgR8WbQU/C7BsN+WzoTzvi
         0vxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679572; x=1798284372;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=;
        b=ieRCsV6nTJp9NYAr4iKFdIA2544B9QFFn+rtEjxobb9c2MeMHUepdFPHxVBoGqV7Jj
         GIab34coakNpTLbqVSI+/5tvFYXv4agpe7LOlFHqdB2K3K2/kYby2k62Fc5A2Imqzc1F
         3SnHdIzlkjSliCejHhbjCnI8oaBT/hu97eT7UTmgzQaYiNFbWxXgXdhtE0WaeZpBCuSe
         uCCimFO+xxA3RbKqDQ3K4HLJj3sjVDcVjXtEegb0T/LVDSZ2OpqcnihEpJQyN5E1ik4d
         ouRW6WrOA/nimVMv7uzJgHdJOctlkrcYOF4idhq6RaRXfMB9yfitra0HjNi1aE16JB7B
         ajmw==
X-Forwarded-Encrypted: i=1; AL+hErH2EHRvxSO412NcIrOhcXIAxU68pt1coalHz+q3NSVZbD6nUEa66kJooD4tD61Sok5EQvFV+LTxxZECQY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC3pmalrOFI/EOjw+pmVGUoJYR3jCinX//aB6gnWTKkivCeGOw
	U4ZOeI6i7tGl+G1HLygK0IUHBZy3ZFyffQDm4qWZvwhH7wdhj9r0s17RODy0+vtbzOOwMXEzZbr
	cZ5Rq0JcsxNOFml9l2MxFMWsnz0tDlylsqLRrqhKfjV6mp/n38i5let9HWjioG1GY+i4=
X-Gm-Gg: AZFdTZfZTtbQegefPl2waf/cL7YXz0iMq9l/ZbEZkaturPCLKr0ZymcVS+ANKolyere
	WkPEVxPdWwxW5/km7AbGz+eavUTc1VC4bMURRToO905w7vJg8LZbmz4DdVBCZNb9r+A/xZhldYX
	/zwJxlD2N9obUE3ug270mlpRKuwvMYuZMNvnF/9ySUx9CfAE/bQ/KPvpeAY+hPBfIIH763EWYaz
	G0nlqtVxJ/iXT9x7MBgNNIfy/EwP+WuftNEomyNzf1LDfLiwafHt0iZ2gv63bWHG2qRYu4mkdTH
	0mI+i5WBSoMI78qISUI6xcBNVNI0qWZRww4UN693P5EgNgnLEJ9d5cDya/+97IdjKFhzC8sU5XZ
	UuZAC+P7/YiyW2OefX8Cljm8dk28bAvuNifvtNolcLco74EAmlMEFc2hBySTXV44cTQ22zSQXlf
	yik/ZPhg==
X-Received: by 2002:ac8:74ca:0:b0:560:6fd1:f760 with SMTP id d75a77b69052e-5606fd1fa1fmr7306551cf.0.1797679572040;
        Sat, 19 Dec 2026 03:26:12 -0800 (PST)
X-Received: by 2002:ac8:74ca:0:b0:560:6fd1:f760 with SMTP id d75a77b69052e-5606fd1fa1fmr7306261cf.0.1797679571600;
        Sat, 19 Dec 2026 03:26:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm33680366b.83.2026.12.19.03.26.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:26:09 -0800 (PST)
Message-ID: <4899914c-b057-48f2-bfd1-d8b805bcf431@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:26:06 +0100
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
Subject: Re: [PATCH v2 1/3] drm/msm/a3xx: report CP protected mode faults
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-a3xx-fix-me-v2-0-839408d293ed@oss.qualcomm.com>
 <20261127-a3xx-fix-me-v2-1-839408d293ed@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-a3xx-fix-me-v2-1-839408d293ed@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: TwUgYke4yZFNCl44EiFFY_ISIX_yzUI5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX+U7dIaSNinUh
 ffkjWEPE58IFfazZ6SrUA0k1/HH1CefZ36uWpogI/aod5XnnilX1C4VnltbQiqiETJYCKo52CVP
 kkgZHtiWM0qVN5BDDzlIYqnALVCudkA=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b2669d4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=u5LhaJVx1o9W8WnieZoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: TwUgYke4yZFNCl44EiFFY_ISIX_yzUI5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX6+zmy1FdWYap
 453TbgBl6ZSGL8u/uaXD7dF6Nru5nNmG1dlxkw0z13H+MWCgGOLAgn9B+jnKuuTc4JJStKOoWkk
 ItPbsQDsDMGI9PsKGKJxToPC75iF53ZLqGAavSvvDx4dwOr+ZOPye3ZTOsA4CI0mb971Izbj+cp
 PGkbLvGAUNy/LVdIgd6T5Re+UuK3TDDU3tD0Y+UygKRxRyfO/7FHHx37LQxsykbnZMmPL+iKcmp
 ZweB1WNp8FWwSMAAU4iDHNStsHF9DoHQLPe7dUlGHJ2wwKUQfhvCzwubvlGy09gTVRgMnXqTTU/
 Yxu9yOhBlTBjVe8o709j51KfsBI9QPJ72dqD7m3Z2kxzZmq6t7JP3GZv0JUebaaPnCenzX6qVCk
 SjLGxajsQMGihr1QwExEeIi4OBh6F0ULclJFxTfF+qxWf4c7JWcR6kW8q1eqBMvqilI/I7Hnan1
 WA+AN6Tlnl7OqtKh8dA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 11/27/26 9:15 PM, Dmitry Baryshkov wrote:
> a3xx_irq() acks every interrupt without looking at it, so a write to a
> protected register shows up only as a hangcheck timeout with no hint of
> which register was hit. Print the faulting address the way a4xx and a5xx
> already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
