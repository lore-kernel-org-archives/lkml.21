Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325368;
	b=haVCopBU697SbdCAZtKkX2KcO/iXKTit3RRTUa8XhAQNaY9tzN+48osJtARPViMGL9R8
	 LKz20riXNgGyQrmaesqEemKWfn9+sRvCV295hF1WqCOrChyPN7YR76peUmxtDAK+3GHj5
	 e5FGUysc4HanWs/g8qDcMP2xkMX9e034Qroqir/dMt/LF//yb9wY+Pp3ke4VMMT8isvpt
	 PD+t3423b1E4NC62xFvFOIwvXwm4WRIfeVtSVxmHZdn3MuJ1JXzi3P6s6LhDI8KY/Bpr7
	 8Lk1m9VrGUfj5YEVoRfmoZLhaB/r7Dengz9hkbwOU+jbW3O03Ht0i35XAodi6meb5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325368;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=;
	b=J/BMjx5hpTf1I4T7UUW03+KXHGXKzR3y0AS1hq/VIYDWUNUm+h82632JxoBM4HEj1U8v
	 E4Y/UfIwhe3V/bgzLMd4Um7PBwrnvrd1TktKBAdSU/Rrz2GBIKQevgnzOEM8k8aRmzzH7
	 DA/VzMxF1bcsSr8vkODFhRtEPWspIqcrZS8qenE0mJbL8wUuQNDUSWtco2t7ETvcp0Kb2
	 HjhvukDMdWyaM6C65lG589uuyBVs0gG4FCm75LePd+pUlYCmB63bJsCzOG3X1eGpTY7Kg
	 +yUuQyUifg5e5Hoh5TGzVUoFCLCqA5AR+n8tcbyno777bdU3L9vwTTfb6RSP+81JJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIYcA6N2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ak1UuFyF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247D1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 247D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIYcA6N2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ak1UuFyF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2Z12433872
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:02:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=; b=SIYcA6N2oi1kdiIW
	CaSIsW5w+GooEGrNZ9mDbz9Ey5A1FJbeVt/t+TEVXZsp5q5sIS23QA/evb2/AhX2
	g/c7sKGq+vwF5l5vyIN+D+XOOC7USRqC9uQ9MqbRg+3KstOtJC34cqdOrt8Ib84I
	+vl7F4iaPjnDro+gcwqcUyEY0gC36xcm/Ld1vteuaOZPjgrtcT6eXjMe4z3Fa/Vq
	nGI2CAJor1ne7y2mwbRUm3QjXQ9V39igFrntslp3Lz/jdhHf/mkkrUVE8RjnOefr
	H3Y1iglYmFoA5K5WYcs5zjf/o5qZzH5h8Lj/BFIbUlrfBwzRUNHP8XGeKcghlcez
	Ez065g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0cdf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:02:47 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc2c798d76so10165137.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325366; x=1797930166; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=;
        b=ak1UuFyFfMGZUUPL9mJ/sCOYJziDesDSmgX87+kemQ+HL6MavmIywy/MTMfqN39kCp
         qVJTm+E7lndemsMjrx8vx6o0lAk+uUJBFRiDP+I+g/zbjaTr/8wWd2yuyuVbwuC25J7y
         Na0b4Amrx7hxwNTf1M4c5dxsUrS6asA9j8+T8FkNzjyvjXkrYZSzU55DFpQ5ycrDowEc
         MXYUdedhOmm0C0H2Ond/MOnfwOXwITCG7xkoahnFyNNyO4GmMbEsHhZogeQ4Jv92zGIx
         P1Y6Xr9fTd5elKPxl2U8ZnsIYZopuYf/pSeHAkBEzamm6HrT7zdqUVuGMx2FG8JVCzh3
         z8DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325366; x=1797930166;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=;
        b=SQbf9NVdTBitIXTIQv/hHA+63NHzyox4O43O9/NDAiqXGfnWn5tg7jUZfjjBDw0DdA
         fSEoaP1EQEfVACMLKzAUv2/pY3gYrotY/sy1DSnDph2TbicGb63HJfIdj66ejEIAOkuH
         21dFVYcURef9eXS6JcfpSZKIwpQW7EOWsWl5WeW3MzwLzHv+j6WTD/eYI6CTi5a4TJgL
         U3XR+dvm9SeXXDjkVWWgq9/z2FWiBKcGxFQ1wcx+uLyWkwlSt4zSewNFvFs1K07FQ8ys
         Af2M+UnSLmSAvmKXrPnRVMiltSWww9j4mAGtFCfLB8B4aMGkoQFG/qInrg8fL87ZupcC
         P17w==
X-Forwarded-Encrypted: i=1; AL+hErGYd1yV1UheHLUguFap0ucB2URWFc8rwCWXlMUwnulDxgk9WMpThCa06gitMNN8W6L1YsIZMDQ/TMOHDjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqBrO1gQQ69CD67U9oVdPCfTtRlMHDVTzzMRBJHNhpVQbCCbDi
	EIf5Vua958hKwhHdGTGVwKqSF9a/Cx8x/NOtr04A+lmm9huXV/cZ4ZFCSk7b49RYdqlva5Ba7XP
	lmpx1bw2eWoIbYsriFUcr3Lw2PZTij+yD2v6zjDK+gXw8BDXlWKiEzUFDUCoLteCdwY8=
X-Gm-Gg: AZFdTZeNLpVK1Ke5Mw1AqfmSpWmXjVaJJdnnG5SV0Tf6tPCJ+g1gFcZSc7O/3hoko8d
	xiXZwNHIcetm51w8rV56Iz4hYZNh3dnUnYvqJ60pq0BE+Sp4moS32hWXwC/DVpb7NJpqrqm4Rme
	ssoT2lDlktoy1F+2W/B3OOYljX2qEy82K8wUI+7pbh84z5dqNGgy74QjEFU9wtrNC2A7Ox1d7Ry
	zT0oymj8E7SvCI9UAssPgi3/ry8OmO3ajZWMslbrTWJrtNeviXHPptui6pn+nEywhy0j3qn8Y5s
	gJxKJUD5Yl8G6dvmrLoa3FAsnsjO/trcxmhEuTz5nuEFmsHvrtrM1OM19p84msn6pQec/W6FTdn
	rXoldDYwBj81durlGEd3zxeS1IDSg4ipSP9TYIhl8RzUok8tUA+jYeMjq8Z9nqzfx17FJwDA=
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1a17904e1mr456621e0c.4.1797325366089;
        Tue, 15 Dec 2026 01:02:46 -0800 (PST)
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1a17904e1mr456588e0c.4.1797325365479;
        Tue, 15 Dec 2026 01:02:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f89aasm34644966b.18.2026.12.15.01.02.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:02:44 -0800 (PST)
Message-ID: <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:02:42 +0100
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
To: Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sharat Masetty <smasetty@codeaurora.org>,
        Antonino Maniscalco <antomani103@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX52SciTg8brfw
 GqAQhGoMsf9NDWIPiWe58KaiwHztsdBqi3mg2zg+grKgRXb/NHHJ+1kWHH/Pp01+n6SZmy7kxpj
 QhMKKGRFFr1+2hhpo57aj59a/szomXQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b210237 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=nxc2Yfz6bPE9dFclU54A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: H6eyUH0IRgdfQAlffw_07lOryB4n4zuk
X-Proofpoint-GUID: H6eyUH0IRgdfQAlffw_07lOryB4n4zuk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfXwMLkN2bDT2ee
 FysUBGBWq9nF2jEWlBWxvqSWqe9ZTSoLSqp5kjT0sDnYYgryjwfhLomDVarMzGLJsQeiOVYoDNF
 JVf+C4AeFaxokRuBfypuz8r2qeifh7K/IQuzJodCZ1tJFFBGewLR9GQnHK3Aohcgs9qaVcCyQJT
 xLpNQ7Tw6KYvaC+u9TnsLINgduLkki91pVOZ+Zigpk5Aa7HoVqU3Su1EeJjESEYPgJrRhiE/QHP
 EA9nxyqBxnI9wEKbDfPnkMq6sgCQmIaaYDm7PBQ+HV1lAnG7V2u8OH+JOzXC2ItqPiUSr2cXPeQ
 BoDcIvJj0hpKhZY3e4n+YUzXCb3VXd936PjDAd6/9Y009BJU5VU8cnWLZOCn9fnvVEXHJsklXLn
 s2iCKqk6KGlHxWO8jHaxBK0Vcu7KiTo7UXmcyxyoNBRrYKjUNCNIJv+1KISCcDqElkPNuu3lwUV
 kf68nx3aGX7L6cMHghw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150035

On 12/10/26 3:58 PM, Connor Abbott wrote:
> When we initially brought up preemption, we thought we could skip this
> because we disabled save/restore of performance counters. However it
> turns out that the counter record is also used to save/restore
> RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Create
> the extra preemption record and set its address in CP_SET_PSEUDO_REG.
> This fixes save/restore of RBBM_PIPESTAT_* on preemption.
> 
> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> ---

[...]

>  	ptr = msm_gem_kernel_new(gpu->dev,
> -		PREEMPT_RECORD_SIZE(adreno_gpu),
> +		PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE,

can/should this be a separate buffer?

Konrad
