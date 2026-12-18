Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585342;
	b=G6Mz4r3TfU7t6G6dM/NfM2Pz+JsDrF7YZfcnsCowIvSct91lP7+tvBs077Fsg02KJ2YQ
	 DQhWSEH2ek88T5KD6/BIJGsjrJOwO3wXr8P5c11rULxI6CW0X/X8CJw4DImFdvEBUHAf0
	 Th5ed+FIl1TgXrDH7RQmL5urHAlqCFYKM0MJgEK4eULAhUzQ6f5SXdpd86HlZgMcYYzTc
	 Zx//ZBKXfbfevYZOhWEELLWlnbx6r1+xTlWQ7BMqibY8n8xV2uAPq4FX/tPDyePlMcQTs
	 ylv4aVkaOx6kvEoy+RYck2xMKL99IsjHvK0n1yt1BOjOXnz9TymyvkEihT/EXsORdsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=;
	b=1E1V8Uq1FghLB/Pp9ZKwB7QgxxRDrfb3gAP7/ucf2iQ7PJjNYxzvfoMOl00DRVyn6D10
	 4u5POI1WPFtRg1Ffw9X2Q23rNtbfWqPQe6887Z8S7zCe/bLqa4YNNmEhcdC4bSuQmrzvN
	 C4yylOcOjWXWdb7M/o9ECsoYlk9cRYndJXQxb1Es/gMcMVTigKHnjeBSRd3D3HUuzt+aC
	 D+hFacUXsTZlK3D+oPiJtPD5HOh7+stOYxKxlQyiDOmOOYGK3AwMtuQ7ZxtYy+VGg51sg
	 Czc5LlczAxibHRNWO9kARB+1MMqtngOTIZC5QfyRcVPN0A1SKkSL7Gm3rKjsIG0qWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akxO118T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fv48u9/g";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63890606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63890606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akxO118T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fv48u9/g
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pr3f4064045
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=; b=akxO118T/TEKasLM
	tScq3L9+xw+jqwHx64EnTgSti4RrlZLLJlgSzJzP/v9YpzPMkgjP7wOQOkqimmX8
	YY4ThjP2HEI43cDeB4diUnTjkpzwo1MEWajnJfJgrINpPhdVCWDXCpDl05pZ+P/w
	SKMW+tYP9TlVgC84Ms3XHqMOxQyAEV5YpjoGteafXfxJzajq4pFfEjhH5m9tLKKf
	eYd1Xl/3H/LsHPlXwyjDKxTpOS20zVAkNEG+XtW5jrftXBk9HVFbjKJ8GB7Sg3Gc
	Sb0wQLg6C8J+m2ZJcK1BNkJ7Cf1Edopr5mqrapBV5bKTtIcu2kMuKcoQBEOLOwK8
	jtVJsA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp960j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:15:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95041ca2e02so147283685a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585339; x=1798190139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=;
        b=fv48u9/ggLZ42PIkEMKr5ZXNXDegE99lbzNTynTQXE3lIthQca3jl/edkbIeyE7J95
         Uz4SvjRMscWNMzeCdSbFupECWDZTzG5BORXL8OWQxV29FpaG/rY2KEu+QuDQy0TJrRAX
         qijsJtS/LdSoVWS2LYkXqAtqrqv1JkckH6Nnj9yuJ1hY93v/BZBm2z1eB5rZRvDyrd7q
         C66HiR6xu413xb8kETtqSKjK8R9HKEfaNQj9zUXGlm9W8mK+b494WtZ5bCnKMW0rmPSF
         NA1+hCg3X1m85UbdOFAaTteBuHDJrO7UP5UmQb1lulXRAAl3K4I/JSjvA4MGe1in38VZ
         DFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585339; x=1798190139;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=;
        b=i8Uw2R12XN+3lH6tipuOtEOIEUXXcdXTkZiYCAz7BkdEDg6plrpUhXsswh2GinVmcu
         owB1CBgSxMgXcFn2oy20nY4qs3Sdt0hw0k23JikYH1KNvByuUVi/qc5HGG/LNvpDYSOm
         tIYmR73IBZEtbOLaHSom7UE1F+2G/NB3tOG7UOAg8d1gqgbsf+I0m3GOqechBhC/EsSb
         UsvkzabxDplIq4EynMerbQEbC+hHF5k49SO99yJt+ktmN6+bs+MlFeWZ0rUYg63KPz9F
         k1JlHRk4tTpEvCzMTkG3198vxGQWVO/ZYgoCF35tQ93fpuV8TqXUfzRShzvzm46sOxA9
         AfKQ==
X-Forwarded-Encrypted: i=1; AL+hErE5fJVqxusxp0DcCJmEGnO+G/wFiYnl4j1wyeffChIfSVFdg0HmCbC1Ad8F3+9GlZu0Sk/cJATP262EEO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgjg8bE1mGPK6KbXDbdl9maGcg0P17E5xIVRdR83813O1cg3Bf
	umx8NLoYUR1PGMJkDZpvVpI4npPUK82jHdQZ+7qY6CcCLlOMPfb3kCmF5A0fnV33b7+FpGhKj4O
	0xJfshKRsgJgQLM2R+vbbv9AJThkVIgIdos0FV97r3SRfOP1cm1gixBT8AhyPV3om7W8=
X-Gm-Gg: AZFdTZdhmlGwzBdh4atDks6wqT8tMYQN+46w1a3tQ8srEuT0dM57oBkw9VgjLdL5rZa
	bwBpZu0s24rru4+8IMEm801k+NHwFjZNWPOChEY6QMmPBSbUnTf2ErB8u2SzcBZEDnfwdCHjesK
	gRdnurgjqQiPdOw/0GLQ2BChHD3Q1MRkvP9j0M2mD0mQC3oY4yipMWPUMmUjitPXh8XSStvC66G
	l22eAWvkY1v7tXkOm0u80ovcEbYdJNIchJBRJgR80rzdA3WKJYIh7kX0uL7c98HOwpeUXfD9cfa
	IoH65eyYmu4DipndqKJozUzZU7E6bWBKBfYwYT1+oChuoGdl3XiS9sLFAs6J9KJJryPn0VHQ7+B
	4CR3uk51A7lFJW+wPCKL65rtr8FX5bOa2KcHlfcNMlBlEAVpvkkoq1S2jruKwYF617PdElKBMip
	juuMdQH8bLD2mWTKXhL2r+3O5N
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id af79cd13be357-94f0f233d2emr908605785a.5.1797585339528;
        Fri, 18 Dec 2026 01:15:39 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id af79cd13be357-94f0f233d2emr908602185a.5.1797585338932;
        Fri, 18 Dec 2026 01:15:38 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c6e710desm29581466b.81.2026.12.18.01.15.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:15:37 -0800 (PST)
Message-ID: <099d01c5-23f6-498a-84b2-4e2992935c27@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:15:34 +0200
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
Subject: Re: [PATCH 0/2] interconnect: core: Add an optional commit callback
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX+LwAeQZSV+ZC
 hMuaO6FBFxRUsQy0yr5uFGvS0EYLbQoWXV2q4g9FQ4liWEo23vwB/Vv7JkmKYIcNp2RzmJtA246
 aMOxoQKXJWZhfFmxjGADcvI8GuqGQFg=
X-Proofpoint-GUID: ctyCBmXgZlKqvuH3g4-zOz-vmYD0Ejce
X-Proofpoint-ORIG-GUID: ctyCBmXgZlKqvuH3g4-zOz-vmYD0Ejce
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24f9bc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=rrvpFksajBFMGxuNnpIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXyf1MzgK/IQMk
 9Gln6pXXbhv1+bV1s2bzH5uQ2Zg3tpW6f8uzqK0or6Nmbr1UW6AKPe5O/gmBq1VW/vzWTgnOE6h
 GiIxamdt7/RzBB0F7WwAQ4oKfYVNCr/3ez5URDIQLTx/3rsJSLjIOXL56I8cT8JvvdF3jwQCZXO
 CXEWA+HX0mD4jTZdb77VLqPHoz5ugJhGKWksXgXwNkEhoUnVXAThBo3wjo140LuWU3OEGmwns9z
 juZowoOIJAmJ1AIE0Im3vsHqtcNix0gjbJGfgdlfJYAYNN26nnTghLVH+Cn0PKIUpAaqtTFeDsW
 SYkYjGZ8Z5D5cwDdB0HKeKj7OEM+JDXy8G+vtwEQwEp8m93H3hSGc81rtzf1BDt0qSjvQZh+0F5
 CMZ8nb8nqZPXc/uU7HIwvOMNXg8DfDGicjGcJzblh1ysPDYHx2WjcUo6wYknqNHw4jCtx1rSUAC
 QgWio06EeoIszCqmNng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

Hi Atanas, Thanks for the series,

On 12/15/2026 11:36 AM, Atanas Filipov wrote:
> Some interconnect providers scale clocks or power rails to follow the
> bandwidth votes. Today they can do this only from set(), which is
> called with icc_bw_lock held. This lock may be taken during memory
> reclaim, so a call into the clk or OPP framework from set() is not
> safe.
> 
> This series lets a provider split the work in two steps. set() still
> records the new state under icc_bw_lock. A new optional commit()
> callback applies it later, without icc_bw_lock held. Providers without
> commit() work as before.

I want to add as of today there are providers calling clock API's
from set_bw which means that they also need to switch to this model.

Apart from that i think that the documentation and guidelines in
icc framework documentation shall be updated to say what can be
called in set_bw call.

One example is icc_rpm when qc->bus_clk is used. Other are all
icc-clk providers. 
So it will be good to have follow up fixes for those providers once
this functionality land.

~Gjorgji

> 
> Patch 1 adds commit() and the locking around it.
> Patch 2 lets a provider with commit() leave set() unset.
> 
> Validation:
> - Built for arm64 with W=1 and sparse, each patch on its own.
> - Tested on RB5 (SM8250) and RB3 Gen2 (QCS6490) with lockdep enabled.
>   The test used a provider with commit() and no set(), together with
>   the other interconnect providers of these boards. Camera and JPEG
>   tests and an interconnect stress test passed. Lockdep did not report
>   any problem.
> 
> Atanas Filipov (2):
>   interconnect: core: Add an optional commit callback
>   interconnect: core: Make set() optional for providers with commit()
> 
>  drivers/interconnect/core.c           | 98 +++++++++++++++++++++++++--
>  include/linux/interconnect-provider.h | 11 ++-
>  2 files changed, 103 insertions(+), 6 deletions(-)
> 
> 
> base-commit: 0caf783ff13f7742f816097f9beab830026a5983

