Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037199;
	b=TduDBosLsgU+wnko6zk04+MQfy4MWxIRLMkZg7J1DgEpwglIJ85G125x2fAe4YdO4qX2
	 Pu9ik2GGj7fCN/3XTyy1s3o7hvi2ZdGnyrfZdP2J2aGpQMDuzYfaoxu64BbstqUaBjoIH
	 SisPOOlbqZz2DVaAciIbGq4/o2lPwIJ9ZX6DcLQ5ioxacf+rCar8JoS+QGPI7rNYxaChY
	 fUNqEXIkpJKk+vJ69wgwjpygM+oaoYJQl+M4a2Hdd3WzrdehDNcBUUDxtKTU7GDCHbESf
	 z35fUJDP0vS4XllgaEcj7Y+QCUhgqumufuN3vDDqcUQwQ/ozIYMIChwyG+IU1UNFuYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
	b=m3mw43Rmfa+UoOtp3gVT/PBWwncDPviqN1+wqmle/6BGFzzMoQ8FLFHRjtTVLwVEaxWf
	 jGz1VzY68Sn8zxwKdv04iomAcUMtVx/2pT67suub7oQHFpNW+o3aMnoN7xbEC93kQ5SzF
	 W2168ctv9cbPE4//55QTxCa9WTe55NPpcap7Oulweg3uPfg7WbTCSgVSVjNd+UvTtnSa3
	 A5eDGZs8qtkIiOul4KO/2TPT6bKJG501yFKz3nnfsFYP4DS+jHkjNDsF55x+QtUNwmy6P
	 zMABGM4t75mvtSXnafWCYAr1WnX6Q36xQQg3AE1TEfdcKcR8BsqA+35sK2CJB9aC3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIHWKlHS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fz0x6Ynl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A99606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A99606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIHWKlHS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fz0x6Ynl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3jrv1431405
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:13:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=; b=gIHWKlHSFc4DjnPA
	/Ya+yvD3E6++B/yrSWZuB273YlTiMGvkq/0RCp8jwEAfLrWQvnjFFOoIRjkUEqkl
	k51Djk6oQWKZBeE4xdcwrK2VPBZsxWycuauUj7AfInDKSqU4ScaP5Cwlqmv1u1+7
	cDcNdcN/dWW8cp8aCgz6XSq8oelYoSr/+7rwFyornjAKYsm1+WiQVKw8Zx19+yzy
	f9fZWtfnbLuyl3z7CqsfdV4TZkjyr47JLcyrpeZcAP8TEmjvTwl2aht+r/M7d0Gn
	yLjN7eHdlVoRW/zHGCL1B8Y1mF6Rmzf3/yAyjnoCfRyPtxuTB2CC2K5T/lLQSK4r
	Nud5DQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dr8ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:13:18 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9212f132d16so12054026d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037197; x=1796641997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
        b=fz0x6YnlT1aZw9zpgN3x4Pr6BrM1nxQHVmFxyGEUpVgONsmeUsx71fwQcrCOV3P3QX
         R5PPEFniUmixoWUnZbHdy/WJEz5t1Z9/hlb73MY2703acMCblvbnm8clB+HJ9UUGBYRO
         EfYqZuw6YDa4xzDHdrhuvwEY87c8eaC73LJv5D5GHA7NDOFDgAt0nE/dr5+XZ4yk7+cr
         u/t7Vbx8HiX7kL8GfrU01VlPFmUry8YoTyYYSTVTYbngb4kk2ry4GIR57ZGQ2oOdFtKT
         U/RTZYZOIVOVOLYRnqqzG8teixJMYyc4CXH4hlHysCp3tNU0BlKR9MagXeLEY2ibpE2T
         PLXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037197; x=1796641997;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
        b=iLMQOitKr9PZGnkioivFESL5zEOcjGEcqcdI+P9bla+Fg8Uwhw7ZXtro8N4P0Abjg3
         HWNOO+d7PrCYXa6ltG2smu5LKU0DrnQda3BRwagtG1guvCmggveIqmq0hyexE2fjzEz7
         Z2RE4/8hz6uyMj841sa1KnbJshnYm2vGzRu4M7XqMXEcTDt5mf4BtBhF3ush6dHP3drE
         Cu06gIg/ud0IfrFe0jy2mVsjuLpMZkbH7Cw56RlpI5Okf4FlEgmaM15w7yhfVnJoQCsv
         ulxgFAevv7Q4sSRvxlWSOgpdVBiwSE3ToRr/AAt5fmNiHmG1NKQZmrozNnnBVh7NpUqn
         40Mg==
X-Forwarded-Encrypted: i=1; AL+hErGEXmy1iw4759KZyUa+5VKQBJiyKnni0hM3dV+tYXhVQAxbi8yxwE4X32e21KW+Vri/9OOxK3lif/JpQP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6fSrZCnxhMrBGmg+grLWumzBQVtbQN28l+1TJtEELGZMpxaXl
	plsm2DaujNa2ybDaSSv0j9ZE9ksAPSKKJZfgOnLWitUho6BMrbpqk4/aiOObSBus3vLERqkYupi
	H0ro5VKC66zuXFCCkkQHnXsckaf0tiYPkd1/9bcM6oyVXF3Ftzid9vJQxnntkUFniwEQ=
X-Gm-Gg: AZFdTZdb9wRRWXXsVpWzS8yF6rVkAXk4GugYr0zWRqbkV5o+1fNGEu1NjnUCqdXfEBy
	gm4KHqOJMND/f2/lktVJk9KEkLaFlb2l7L1WhGEuGP0vdXJo2UjoEy95wbHRKs9mhrKc9+S1pZA
	8+yfYcMJyfQ7Pagj09htjAD/J/hksOp27u4YwM02Vt102wTXJjUagXgzMzxk/wMqYLCbFDDlRbB
	1xXJgvF04hLQVtGsr3mQ/WgjV555z0JNs5TLE6ABJv6fX4wGEMGl1QUGhKSBseT4dFFPjIOysf8
	lJPc7bvEnRFNrgMWDc8cgvD0NdY+B5QlfGIRTXqTHpx31BuRp4EBkQUV/QEfZAM+pxMYDyiejZg
	ZsuiaH8Fi676eg6WPptf25NZ4WAlG9TktfWy8gCFt15SGKIjLJ5RzpvpaboabebvXaaQc8l4=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5567797185a.0.1796037197589;
        Mon, 30 Nov 2026 03:13:17 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5567791785a.0.1796037196973;
        Mon, 30 Nov 2026 03:13:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm1116015866b.50.2026.11.30.03.13.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:13:16 -0800 (PST)
Message-ID: <c3acd30f-8b9c-4145-aa27-6c65f02751f8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:13:13 +0100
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
Subject: Re: [PATCH] drm/msm/a6xx: fix error unwind in a6xx_gmu_wrapper_init()
To: Elkin Cruz <elkin@google.com>, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, irogers@google.com
References: <20261120192446.2874087-1-elkin@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120192446.2874087-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: t39LMXb45tAEen9NHJt0f5wbrcwg2Uox
X-Proofpoint-GUID: t39LMXb45tAEen9NHJt0f5wbrcwg2Uox
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX6iLUQa/j4WOP
 cnHSoXxykooteRt2tANT3/aRhtja3O0MYuyAfZMll6GqLzK6yk3lmvGNTqBRzSQy8z2jxzYbARc
 GASMNL8cVmq0FdIkL52CzIjoUzz4hIczGVQkm49ozs4tXfLjLLucOkZIir64AINTx/TugJlhP1u
 wMYQRhua/HV66DRzNUiYeR+sK6kIu6RIMckQWpMxn32UPrcnk5vXDD6gCVYZPhVR/3jlAT2nVhB
 2M7oFULqSeotKVMw/3g3qpF4d9InmTU1fHYThPbNWCOzwgOpzhHUuinPYxNgX/g3dFrb3taRVcT
 63SCvOIGj1nOtthhoW1Ml1eiVZ7AgtJ0JWFn3pv04cfkuB/KFp3O4a4hmc+F6wircaCgnUmM+qj
 C0fTqj1ifZ73JiqNElplkm5isLZiVR79oP/KIcsITAsS34Zy3MIc3zJkyGRwwkXN+OhPbhapEYN
 iRANo6/YtdOvtgWQIkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX5hHaZ4X15hIz
 i+J9BYVIU2n7+cHE9DYBHwdLj7NaKbszOWwCn8JL89dqHwHfIrkjaCRTK4AWKkegSE9+JaW5SQ6
 hRK4cfbwmZDVcorlnHNG/OL0pothtMc=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d5a4e cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=WsYem2OSDvz5zNrDN4YA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/20/26 8:24 PM, Elkin Cruz wrote:
> a6xx_gmu_wrapper_init() has three error-unwind bugs when initialization
> fails before gmu->initialized = true:
> 1) When a6xx_gmu_get_mmio() returns an ERR_PTR, goto err_mmio passes
> the error pointer directly to iounmap(gmu->mmio). Jump to err_clk
> instead.
> 2) When dev_pm_domain_attach_by_name(gmu->dev, "gx") returns an ERR_PTR
> (such as -EPROBE_DEFER), goto err_mmio skips detach_cxpd, leaking the
> attached gmu->cxpd domain and its runtime PM device link. Jump to
> detach_cxpd instead.
> 3) err_clk: drops the gmu->dev reference without calling
> pm_runtime_disable(gmu->dev) to balance pm_runtime_enable(gmu->dev),
> causing an unbalanced pm_runtime_enable() warning on the surviving
> GMU platform device across -EPROBE_DEFER retries. Call
> pm_runtime_disable(gmu->dev) at err_clk: before put_device(gmu->dev).
> 
> Fixes: 5a903a44a984 ("drm/msm/a6xx: Introduce GMU wrapper support")
> Fixes: 15cc59ac954e ("drm/msm/a6xx: Add support for Adreno 612")
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
