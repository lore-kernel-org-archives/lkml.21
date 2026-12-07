Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648906;
	b=tymhBhEZWdPwWnCIgQqxtb8k4EONTX9UIGkzYWznDC6S1uep4FnM+9lR4QwepcDcxySR
	 GOIVpfPAV8S9/YhU14VlYGkenMkvhVmtAxzKILrDotYZ70lOGPnJCKsvKOZIddVOMu/m7
	 Cp/cAHPQCHnHR9l1t+unUudpzTTqcfizNYwnyrIZlZuizU7glZjZ1I5hwoK1zL3DdlXnt
	 9Ljx9ohhbLOwwnEXXBGhfuH6GtIR0ThuSCGF4+MPO+8MRnwPZv7TV21qJVS3rN03AWkLO
	 yAJJLAWVXO4O8syMAaBS/MrbahkSXEItsWfz6jAdtJhdJ7N8JLipvIzogYXM3M8hU2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
	b=ul2oPaIZyR/FIz0mKZc/IntCyR93yVbnx2EvF79M/CN4748fGCFqsQG5HOZSgjFrSGTV
	 31nJREL5FJYX6TsyNoZnpnPieS4hrIvgjccKT78ApxC8Pd22Sn2EwBTAkhQSEZIBjuMei
	 vcwfxh7F76BbEPuV/FPvEwyEkI+vv1b0f72Ce7CW+A6UpM+1AvbBAjSUwU07KTy6eXSIj
	 nMQJ7ZyT4em93HTR8UnZLSBYRy1zvy18bxTuHZbMgbLclI0L94QjYhYOfUcTNuUEdcb5l
	 71thAR2PFNeqP83dnGT2Z2UXiWsBzqITW4yMWzx1nj4Fj0mLyRFyYGRVFg63fS1BNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E58606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E58606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ArsmF3839887
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:08:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=; b=XwL3A2gI/+4QDB2/
	WlC4k/+wbvm4TwgVjQvkkQtnlN+sNw6RrdNjsTwiQc2ZWdKMZ8C1xIBWRVNHaO+N
	2IFvzy228xx8XJJ+wLTcJFKLvzfXn7uZMk/kBT9VYtHHcPC6Bx764DmSOahEz7d2
	l/49jI6FeJLwfc5owD5sYGttJQPz3CXqEz39hZK4jJtS5FpmU40Ef7YX50lr0WEw
	pUvVh9+y3NWN4qRsv+2/deXJ23hz5wkq7a9/4TCdv2Vud1Zl8D2RMkDGK2ijL0Sb
	s6V+ue6zA8vB7hagLnsl5gcnuVsdKGmvKvqG/QITThrAZPUcgZ7qdOP8two9nyLY
	8rr8tw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8fe9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:08:25 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9906ce36960so47553241.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648903; x=1797253703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=ChGAIGDEzlLq0TBxmFrs3cMVd6bcDGwpIX7du5XSJlaym/lf1sIIEvUIMAyGwoNhI3
         tDKHdy+zinOcLy8m9hL0u68k2vxX3ylbUuqXQCU2kTnBBfHzDV9QLKjDmWOiyHWaoWGV
         CiVYGe8etpvNUpH5ZvE88Dczq3rly7zkAu8Yg/IK6f7R5UyP+tsdkzvGuZV+Fz6dp8S5
         sIizHGPQkbOMBfViORZZR1xNQcTJwpwb1CLKwRpHCwcqNSIes3gN+H7VL1bpVuCMcqML
         bFWX6nHkpGccR+iOj74cSYOegTyhb1RgZqN6eHWCM7iSSHuM0910WsuumHKExAaW79JP
         HWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648903; x=1797253703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=wjjIKpGALJ0JVTgdqDRQh2syttskqwhamkR3N0OzIQtiU0GIrOfARz8KafHH7bNi6n
         X9QLp4OUOZ+qUMf+8tG3tm/HSwuA1FEoamraPczeg6NOuf8xei7H2vlLyDxYGBt1c3Qu
         bZlK3V0oMq5U24B1eMtzUWwlf9fsDU8uY4LdRONqp1lDbnUPc4bwjHaZ5IuksWshmuHR
         1SA61TzNOqWjqL/PJxO22BrZdQ+8ta6Z/gvKYC3P8C6MMds0ImISl5J1HMtSCr1Mmniq
         wPyzYIH/NprAc0O4lrdLVj2qVKS+4kf3mOQd5Ap4h7GDtHtQ/0OWcWfC1mlltgVxpmeI
         6Kag==
X-Forwarded-Encrypted: i=1; AL+hErEk5ssApmdCjQPs33N5u+sEadA6RIHUIKTpuPyMOaIC3gZetfQr91ufQeAGmbzVfsrqKdsSwhf6oe/0jJY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+wf02andmX2/5Nyi1rjImgxcMIUCLEm/agoHssxZJoHe3nqud
	t6S0kBEcM4sBriUGCN7Xsk6NFm3oVIgvNJqyqbNQiB7IbQhLGWKF+6jBxouHipG3cWnfc3SyVn2
	XYLGN+YsvI0eaWWgjrn24nKaGZ3ZJxxt50whpv/0986F8aY063NjtTx9HQ0euwWMc2u4=
X-Gm-Gg: AZFdTZfJwS8hBsXUJlmPRJPYS+LHNHQ2EMznw7Gl+YS4FUABDlvbxG/JwoE80yAvlDU
	ne+EPcLRW7e8kSarHxFXLQ/TuIY9PrLZFGUgCcS/bNAZhi7O0ooNVat8F2Gf2oBuqnezMsC7mic
	fO11ouXILq/S66AWq1TUu32Y/th6SmIFc7wXixUd50Fc2n5fKMVJ5LRbe7uyE4WzUZrcHwlB1vU
	TCbYsXAfrRQau0rb7DpwGp6MSvw3ZIJCacjyAuVOj9rfJOsnJHPq0v1Q3U2uWAx01jdNv7mqs/B
	/+oyFaqbqoNBGGdQSSuzAbOXfjC8y78mifrM0lZu0wj2okQOM7eaKDxl+mjOsl6Alf2DS0Yvo6Q
	PlAgjIHYjgykd0MdPzhLJjLvnTfdHuyL/ylIbIGGcTtm5Km54OB04e3DU6WGYH5cA0kqAvg==
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484882e0c.1.1796648903498;
        Mon, 07 Dec 2026 05:08:23 -0800 (PST)
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484840e0c.1.1796648902994;
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5271778b86sm342506766b.58.2026.12.07.05.08.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Message-ID: <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:08:19 +0100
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
Subject: Re: [PATCH 02/16] net: ipa: refactor GSI code
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, Vladimir Lypak <vladimir.lypak@gmail.com>,
        Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfXxNCqU84rnlZ2
 kzKbG89dP8tEXrEGQqVyC/bUMuBKXBdoqrFmOaXD1XUKNFDtsGaDgQetEJXA/QZkLI8NcX5vNbg
 jYRqb8ZZ+rXVlsbqKEAiZQGUSOdAIOwINUKywnBaN1YClsy/4iWf5JiH4ULsPA8w5RP6n3r0voT
 L9CmeJE1oNR/Id3NWwFOYhfuURIFCm61YoLLq6BIoUvhiOwuUqNuZov/NO15Asc/RReNm6OUlIg
 hD9uX70iSsZxW3uJNMC9ZSq7h/tc07/NVmgbXxZ+M/38LrPHrBwdJM0xg/HZSE1CsnkmddPfO7k
 A/lbaasgnIM8GcVEqICJVnfYekKiD9CQuyXK04RLIdzqQ+KEQK4ImPLgAV7Jm0U/bvM1ez1LHqQ
 nko9UCUvsA/S2ga/AwkNqN7kTfNLTe6RfVUjxvj1JiWiXsjXnJIrjvoAvi/mvQWk6hqdO026CO6
 7S6J31m+gR2E+pzKNvQ==
X-Proofpoint-ORIG-GUID: R-KEZQzOIrAR1TfIFakI4j2SZHaWtmvj
X-Proofpoint-GUID: R-KEZQzOIrAR1TfIFakI4j2SZHaWtmvj
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16afc9 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=Om024kZWvubvkG7QvgIA:9
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX2zFt2U59iA+1
 FtrpM95JBWH0qRCwurcxTSAVK7EFmHkbb/07WVRF3bjLWtLYUL919KgdtCJKAH6QZ9JH7bBBc3K
 by622bPiMETwTrlck/0wylZgogrn6nM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  drivers/net/ipa/Makefile                           |   2 +-
>  drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>  drivers/net/ipa/gsi_reg.c                          |  12 +-
>  drivers/net/ipa/gsi_reg.h                          |   8 +-
>  drivers/net/ipa/ipa.h                              |   6 +-
>  drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>  drivers/net/ipa/ipa_cmd.h                          |  20 +-
>  drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>  .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>  drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>  drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>  drivers/net/ipa/ipa_gsi.c                          |  18 +-
>  drivers/net/ipa/ipa_gsi.h                          |  12 +-
>  drivers/net/ipa/ipa_main.c                         |  16 +-
>  drivers/net/ipa/ipa_mem.c                          |  14 +-
>  drivers/net/ipa/ipa_power.c                        |   4 +-
>  drivers/net/ipa/ipa_table.c                        |  28 +-
>  drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>  drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>  19 files changed, 632 insertions(+), 503 deletions(-)

A 1000+ lines of diff with no commit message doesn't spark
confidence. Please describe follow the obligatory:

https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore

and if possible, split up this commit into smaller, more
digestible chunks

Konrad
