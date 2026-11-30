Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045586;
	b=kmZsIpmNmYhZFz6ijySWeH6fLKu94jIuhsEH8fHIHHeD28B7CUf8LUfC/KHkPulHdvWn
	 VRkaDXhZzTVrzpfaO+yEbVPr2JFtecTH5XOA//qly3TvDH0AOPmZpNJ9K3vKW+NWOekAf
	 /v1Yz5jp7ld6V7ipHEdexHE19CstJPKnaydyNeKUTqi0s6kD1MUcJ14b9wRjetI1XF1aA
	 j+KcwKy46VehsszMBHM2pYFczE/JS53EpWbA1FQLYnnGmswQBD5xtGrwHk/Yj41LCyEBC
	 M8uUh1E/VPCkfpBrMMn2z9hThJCvkNCIZjifdZolfplln6gxf44YwLIGbtZzduqD0Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S9Bl+Ode1DF00huxtVDvcxzcHNkZPQu3y0cxLKEhE2c=;
	b=bJmRuae/YwnU+hD2J7E4oLadkGxvgUgzyroOr/xrqUoyh733WlEEzHXCtx46Yr2F/86w
	 YJcSgnljU1HfffkoRuaO+KYH/Luuy1Sjhsd+EDhhjh2Q+8MmuWC8C4z/JWDO4rzJpxw0N
	 fPaDqb2I/TyNr3t8o9NYxFmn+km22Hab3I4TPoiaNjgE5Q1ec738AuChsmKQTKR0Th/ma
	 MPPgLT4on7y9PfNE7Mt78aXSoaKuMTrTJj4CJBupxHLqw+zFw16jOUJ1upytU6rkL0lh3
	 Zkvl24dabGRZrnkkYeoggunj2rdGsHAVVXqP8xX18CFJykDnydBwwTi72Ma7W7OpESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKZYQRyL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMGPAR3r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40940606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40940606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKZYQRyL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMGPAR3r
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8MDJ2486221
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:33:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S9Bl+Ode1DF00huxtVDvcxzcHNkZPQu3y0cxLKEhE2c=; b=mKZYQRyLn8edBF+f
	YVEbZPUinYxes+qZPTpUwDh1vhRYc2soJj4ePSObckHvDqNOQqlUQqNsyRtbP6nW
	bZ0PmO7k/cbBjcWABQlByqX3RwP0m1yU2P6oc1X2WmIfaRg8/qQlzFdzc7zgKQ9O
	Cpbnj9cEdLZTYyFJ5iq2YofOxf7bPw31t2YRmkLHZNtNFiIlpBAbc/7535T6HD4p
	LMQm5ZR1i5Zd5FsZpj50mRp2B9WEbKgLN/UFDuMgd6f+W+uRf8ynQCLA3IRbe406
	dZ/jTbb+WUzy48zGK5tcWjWCDzXaEpm2nywLhgmzo9mRDi3Djut9eaDIl61li5/R
	GcW+yA==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hhxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:33:03 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4a78d710886so1611635fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045583; x=1796650383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9Bl+Ode1DF00huxtVDvcxzcHNkZPQu3y0cxLKEhE2c=;
        b=MMGPAR3rsFkVdvaAEn4kMJv007XNc++tlIS7EQ2eCqwAqBQZPavaYgE8JXMu2B9wDF
         QE6HpCi93dL28/somuClrDNbss8QFzhoSIPpU8Uhgt1MfIzl9lZcFi546NQAUrKEno2a
         ShmeCwpHWtDbAJXKYWa7fHbm1ZOE1zm9qB1F42wrAS+pqYP7tsD02J6xCSdLOtC05DdY
         lE+WqcAWnaggUxpqFNTLU73TKDJoPT+3APyXWOvQm7pGiZ+GfSw3UCYx5jyIfet5J9qq
         W7pWOunjtndu4SZAHKKvJaVFBjWyFtkQQqQgg9jvFd8iF147Qv6iUdznX8UW1H07vXS/
         rGBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045583; x=1796650383;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9Bl+Ode1DF00huxtVDvcxzcHNkZPQu3y0cxLKEhE2c=;
        b=kcgbdXIpEug9hBx0Wh07kXjdOhaU4HG/SgPAFg8jFkPCOb377omuwr4r9exzJCVkHY
         z9PSukSxExpWgxlO0u36K7pSeXI+/jxqZb1+JwKveGOsN0SsGJmAboHLv8AGKsx4NhK4
         lLWbMxGjn8s75lN9tLtf2eQX0xlpvopoaweYROBHPE2+jUkpwBMPXfELVz1EV8WYB4r9
         j6Ps8Egh0ZrHuALlv/P8aBpTFsfSg91i04+fg+D6UK/gMAetz+8kAwmSy+Qr+uQVhvBa
         ygX8Zbw9gq3Z2lp+TLGt9binQdDEwH/k6/8hjp1ry0vJI/kq704TN+QJEZAV9CjcIbrq
         ZUeA==
X-Forwarded-Encrypted: i=1; AL+hErGqk/TU+mXX77tK5Cg+zsx1YyibYJioF7ujgBDkopE9n/Q2vy/K/EXUSVIwXIViwiT2om9Xq9NvkvlUfIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nuuukzo9kCKggJVMmR6WXqNXBmIRasEMOIM9ZE2VeWnE3pm5e
	GsTEZaliF3gb/19aPwI1Pd49b7DM3N/1gM5kPehJX/llPZTgohSYXsYx63iHP79tCVJ3QuIDqVA
	LSPQgwWk0ZkAwiVHm8qJolHwTA7uhw1whi+cjzBf8Ilf5O39NpQJtFVSWNksPeiOA7xM=
X-Gm-Gg: AZFdTZeXg6q1GY83ytp1O5c+ztGcw4fitC08gklGdjmebsdvPqO1WPMx1l/ixZvDyM9
	7SYRFa8V15+4CmPHNMX8txYWP9wr0mbvZzcxE6eLpV5kZ7pZTtQxQHAgWrk9pZFAh8nDQruiDny
	fAlrkGrf3jvKjtv1wXs5ApHLgK6O2uR24q2soSss5BEJlKgYoMFuNDAB+kYdHcaoI79+esRQvIh
	0K2UUO+jZZVA04ne7SneYkPTAcraZ1T2ze6+OiMKK3oyuQJt2rfUJchnFtKkHMGHJHY6cK8HYTQ
	t7x8AFwc2S2/rV/ENPVzFx1Sni4sVxZbLShbaCGUfcvDrfp2xgTmFgwSh2WB6o7SpnRHrHNmYRd
	6vXqyo1Nq8SVPxNTLTOE084vTLiJvCN5A+WaLm0ztRMlQYzq3Q/Xukx3bIxLMPJ0ksTKVmxU=
X-Received: by 2002:a05:6830:6e10:b0:862:b558:4c04 with SMTP id 46e09a7af769-86314fe3616mr47159072a34.0.1796045582683;
        Mon, 30 Nov 2026 05:33:02 -0800 (PST)
X-Received: by 2002:a05:6830:6e10:b0:862:b558:4c04 with SMTP id 46e09a7af769-86314fe3616mr47159029a34.0.1796045582273;
        Mon, 30 Nov 2026 05:33:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1155512066b.11.2026.11.30.05.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:33:01 -0800 (PST)
Message-ID: <88f4e071-0ffd-49b2-8326-5a64aeec8947@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:32:59 +0100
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
Subject: Re: [PATCH] regulator: qcom-refgen: select the MMIO regmap backend
To: Pengpeng Hou <hppiscas@163.com>, lgirdwood@gmail.com
Cc: broonie@kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261130131710.81970-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130131710.81970-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 8riorbD6Rv_0lmcCv1toU3iXdmC8D8wr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX+cZwoQwW4ues
 cXQZNOXYwjc1IxRSp9+3ptQn7BcsRJv7CodLDbPw9QBmCbKE73yaub4cIr9kSCNujGczH+HfIqc
 A6mg1qxBpmi12N0fHMurGhtsU6/2Lsw=
X-Proofpoint-GUID: 8riorbD6Rv_0lmcCv1toU3iXdmC8D8wr
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d7b0f cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=81n0RDKEhK3WceDd460A:9 a=QEXdDO2ut3YA:10 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX/lrEOCmbnsIn
 ddsqs4LLwCVsf8ua9Mi9h8hGxwbAYQVRiN6gU+k22gof4+n8Lm7qKZJdR0CdeFMmk0mHRdFm+DR
 RNc/x2Wk4LtZ24MJPz1hRRVaqrC6wwQZNiSbw7jLHQgdKxpXZuLaGSOhgayG7q9a/+Zp9GC9Xd+
 sBZHGksKeHjAxUGrVr+L0ZsnzfSVGk9+Hfejpv9zDzUCteHCGTJOa1B+vdt63xUVLjq2ZGDdtrE
 wWupudHpSkdO3ZP0++rHV1TkiWU3APlUDmytHfuCiY+jPm7BXUGAbhrOFkZ8mBHM4qYYqR2QCDH
 2Qq1RypnGUmUnnsjHWKpdlT8TmF/mhlIygrQFfRfI66Hu89XTge9aGYY4OBptsBZovxOCgc8TuN
 lGtP3rHHIVJpSSjuB0hsFQ406LxQDjaC58GlKnfkRAxPPYcORou7YhENOGGx1yS92n4w1GgZtdU
 GS976j+XEI4581TzLTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On 11/30/26 2:17 PM, Pengpeng Hou wrote:
> The REFGEN regulator driver creates an MMIO regmap but depends only
> on the regmap core. That core dependency does not provide the MMIO
> backend, so the driver can be selected with REGMAP_MMIO disabled and
> fail to link.
> 
> Replace the dependency on REGMAP with a selection of REGMAP_MMIO.
> The backend enables the core; retaining the old dependency while
> selecting the backend would introduce a recursive configuration
> dependency.

I don't think that's quite true

Konrad
