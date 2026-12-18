Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583537;
	b=QdHr8u/z2RpHYZL8b/+mpSU+vaPU7QUYahhfepjP60wDaFkwiOm7/3Ez6e01EuL1i8MM
	 BBe1uZa8F8iL7yC7EurzWtr0HI3EgO8+WF1PQUqzp27JBji1O/G1eLFogFcdhLUEn630p
	 0toSgMLnZj+zMycO93b80NNXzAPfpdVr9jOtq78NngGyNJYsfouH/aofCSXX0hrh6H2n/
	 7MNmIqwdGsvkUJJZ9xw4GinGmJEGH8ItwocRq59k/SfEwAmMjEBu6KID3gF8axYNAE28P
	 Zy50uuTcwV5plxrl/e2FEKZ3LM6prh9pte5K05rXhejBGR1ylIRfXIQt2b6G3X7y49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xdOFYysqRhB5ZuIY8ED6ouR3r6d8hZzlk0THJMSPxh8=;
	b=0FaLqVM3bAzIcMyIvKNRZTU6Ry5l7uhkinQm62vq9w61m8bLp/3zczfhjyVy/ecoJVIn
	 ZFEeMasYOvojrQ9PsY0lcClqcSYEktt6GFLqEcMVux6jXSRHqcSDQNQ4I8yZ+HpA+3jtW
	 /QXymf+29qnNW4O30Pjad8zXZkbLG0U/XMENx/W6tOj2k4UoYzup8gy3z/teCdcdKc4de
	 F1/htrJufIDJ+szJd8fZ61BnQi0/K9QMOji3o9uVhECTEnPK6IcnPtenB5DFfj4jzGWuy
	 Lh6bEk9528xMCRVi5MVksuesqsEQJlHJSbLov3a2YyORT9mNcDtlx4HidUvlytPpDag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PZZjO8c8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ICG+/fjf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152F0606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152F0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PZZjO8c8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICG+/fjf
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PswN3125017
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:45:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=xdOFYysqRhB5ZuIY8ED6ouR3
	r6d8hZzlk0THJMSPxh8=; b=PZZjO8c8AoBbLsM2yT5PPIq41XAf8+esrR/p1njA
	oz/W8WuKmL7sRydRko7jPS8dWPgwhQD32e0OmGmnf6xJFhOV7Td/Jdnn5VLFvwOd
	fQydAcO65mw63WT+olFKDBbaxtejFEPKNSWvFOxSCA9gFeyQYZngEgD38wT5KH/k
	ywE7O27z9yfrhai6EpgEfwZzExBYxx478qKf429ULV1Dr02ej7EgHKmtmHbTeoOA
	4BczHZO2AW5isuSUwj1+gUwkNsXW9sN4gkmzLGUEp8KyKME7d9fdcbs4Puaj8hVS
	LeKa53A2tLSjvuN3a9xIXn9nZIq+XOpUq/rhEQQjgxJbQQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8j0n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:45:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so207048185a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583534; x=1798188334; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xdOFYysqRhB5ZuIY8ED6ouR3r6d8hZzlk0THJMSPxh8=;
        b=ICG+/fjf71MQhilpT9FGwUEea04rgFz4MI58fs8hAlSc44B13pMRWNgXhq2Zvv4ZBH
         GEYE7SflCyhDDATzM34BxiA//vdtM5J+i75RXP8G8AIZddZaVWHf5xfaAFKZbgoNx8BG
         QJHg467XJv9T2H5+PIkQpoYTFqk8jRZFscYlme9ZmBHDP1pRm6lNT2IEuKoHqPqM4Q/g
         HSguN/v/kZOOLc3nIL+XQ5ZjirpGwKiCNyMqovDCCdRsVjvm8gQgeW1erhMyOrLzykvQ
         AkekXhSirY4jUYu9WyuwPb+2xwtNtXGWp+LZ9U6rIkroXFDo97+spNw6xjFltY8qtuQD
         nICg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583534; x=1798188334;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xdOFYysqRhB5ZuIY8ED6ouR3r6d8hZzlk0THJMSPxh8=;
        b=eaHtsvjZvgF/RBkDeyu5oSrKHIbT+7UMh7L5bZ4xakEDUOMFN9dd3tYp97w5hv1kGz
         fLGYh9lzLcSAw2gxjCN74n+vTFW866+JjhlcPF0sTzHDhAw3lYrIdyWSik2CS9lvIOyw
         I8px47EakHGevtZCA9XboTjLuiCbxoLIbMHSYjOScucdy04d2lN5UKmGfcD7dGSV4jqm
         eC3yQGuZUWb87shDMiGrhChB0u75BeGY/EFwgtChA46nRJz2PUG0m6vWo0Rlrgw6zh2B
         Bokm3ARimwRb5Dk7jD7VYvdtX3YVXaquxk3Pk7Qum856wPslQcYzyop2xeNF+5Dd5WIo
         MNwA==
X-Forwarded-Encrypted: i=1; AL+hErHNYWPF1K3mHV5IKHxyIAJ3zbkXNm7Svq/eCbBYlMnUl9gQA/QrH6UP8M7pWJJmGiztqUOm0916mbe6/TA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxCLCpgYdh/nAEqYsXLMfM3ZwLmGRSUFHp0iajR0M2kQ2m/t2x
	HQaNj1bTWJXB5vGRU1/ZLJzq0tWW3aK1g4dfwGzfuS2BUazPGL15c/BoVuneYG1E5j0rc3aKNjk
	R31NiMuhEfjx9y0zmb7HtzMRs0YI+LDCrzizxZRMRUnVcnNetFSk3bex7lrbHTEOrCQ1y/CflDf
	8=
X-Gm-Gg: AZFdTZcmmQQIJu1RjoseByndHpO5NYlEmKUV4HM0KVxy/f2azyDaKPTzN29BL5oig9m
	sexavYPEYHW3l438hBN8dDZ5PNWQdJ1Lop9Q49l4t+Q2LxExhJ6xmwKj7p8iAAHRnWSJ/Zh4Jyp
	dgEQEGMCcjsDNn5YmKzlCrfCuYZJ0r47kkTC9FVLyfKPnN7lzZ8b9Vh0luNaqfkrOacCRUA4WBL
	ZxHN7HKZxD45k0G9CgU/SBqnPRMAczUiBjGdyZye4YdSr5GAo9/id+00fLBqR9WoauytoGORTtv
	TH+Hd2tiKzhzXUly/rmrT9gkox4JVkJIre3iWYEJjDzmN2RQWNa5KYEVefaYtA+2A3bxqWsK7Hm
	S77RVgDyIYa9D2O1Ktibx32z+qMOiWtBFhZh2Za4VFzGqPrpiuVnzu1fLOhkE2NIlqowmPeZBlN
	k=
X-Received: by 2002:a05:620a:410f:b0:94c:b39d:f711 with SMTP id af79cd13be357-94f11149e12mr930566985a.27.1797583534123;
        Fri, 18 Dec 2026 00:45:34 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:94c:b39d:f711 with SMTP id af79cd13be357-94f11149e12mr930562985a.27.1797583533546;
        Fri, 18 Dec 2026 00:45:33 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eade3d8b76sm15559394f8f.2.2026.12.18.00.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:45:32 -0800 (PST)
Date: Fri, 18 Dec 2026 10:45:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-kernel@vger.kernel.org,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: smem: map the RPM message RAM as Device memory
Message-ID: <3oe5t7urlxamsnj66jdsrqpihyu7dk3zldctrng66rgteoc65x@kcklavhutmpy>
References: <20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX6QUUwnuVFKbL
 fo5vqgtQmFQN/DDD5yH/msR7eaNprH5yGa6rDXNFr+WLRuM866JyXqt+faONt8LTZEr4U/yHKRX
 Yq1CD/Pg1/lN8BfQ6IUVMQKj3oVbcvJP8Nnfr1uPhZBakA+waiQFOzz8lFmxgc5Ljr9fh+DL9aC
 QKWFG++aVscGE95hZ4CyUiriWs5/QviA6iKk/Ib+7D4hbHOKLNEzF28UBc5yFXHq7E9YXvQa99A
 IVqpR/ti4UKAyChJof+nvL+rpUVUWxARpY1epaExVCvw5kCrDi3VaoKdPbLezZ8+m7vC0qwGyjs
 OVbiRWYrHC0ACDjOkcaDfAwSaokL8hSZrtZziRY2bdqFOv/qhAjtbU5YsC2m0aCvwxxTzEX6odg
 HVv6b6Ax+uSu084sNmDqbkzRaUMJyXLCZyNpALtTuN3nhpG6cK4UeWnmDE/azxajVS+n+Afzew+
 NEFWIuRR6YIgHXAq3pA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24f2af cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=Knk3v0qlAAAA:8 a=EUspDBNiAAAA:8 a=_KEQbTRoUv9WFLgnu0YA:9
 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: BVplIKBYIF-DKm_SluW1s3nfTppX9flP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX7OGH2EJ1xa3Z
 +96Vyp4iSdkiAuFuKp8/F5vJVC9gl2TWe5gd3fozA2vucTkJ39f5rHVhb0+shSVc7wmhYm3S7ff
 qf/kvnVzps7N4Ub6gCjA1ZFUWKMzXkU=
X-Proofpoint-GUID: BVplIKBYIF-DKm_SluW1s3nfTppX9flP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180034

On 26-12-18 08:20:01, Alexandre Rapaille wrote:
> The RPM message RAM (qcom,rpm-msg-ram) has been mapped write-combined
> like main SMEM since afd356dfb3a4. On msm8974 an APPS access to it can
> hang right after the RPM acks a request that woke it from sleep, and the
> SoC warm-resets through PS_HOLD without an oops.
> 
> Map it as Device memory, like glink-rpm, rpm-master-stats and the MPM
> irqchip already do. Main SMEM stays write-combined.
> 
> On a Fairphone 2 driving two RPM regulators back to back, linux-next
> reset within 3 minutes; with this patch it ran 13.6 h without a reset.
> 
> Fixes: afd356dfb3a4 ("soc: qcom: smem: Use write-combine remap for SMEM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
