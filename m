Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214533;
	b=Eu8lzBtf18THwviTTGfqv5bzBZwERxYRAtNHZXR0NTgute++RSzWIE4hpgipZVbw65Nt
	 DgUM/MZphZcb7Sd5oj7qAAiRKIhcMROHovDuBd8DDUUeurz+njn1wBTW8FAuKyYKps1Vy
	 1WeqWFGq78PjKeLeRQpXQ2WlSKDhVfHiXhfOmn+C4CzRxylcruv1biFM+lfrFqJDzemws
	 vMwjLe4CIqGnpRgoMDWFbwO0adpGy2+4nzBSY4DifGHTflQDMofIgsV/eFptjWLw5EEVY
	 I+mi9pKS38XINeUh7LLPEL7MQb6a4t32wnNNv6tZWZxOEbjBwAhDC+0d4SM93WmTRcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=;
	b=KWV1v22gHe3HLNFJNNAKWPP35sSEbhDczsqG4FjspF9DiSqyyrW3eL8c/BrmlqA0zUic
	 ZB29wIfv0Xb7AvMaJhFu/XIPCTRgl7JduFq9lfLx01eeYmdGfy/G4oVJnwsrQ7qCcP0Fd
	 sDB0qg3g12e14r9VEBn06pGsolVNipoCw0mXIlhY3EV7AIi3sr+gZpY7GeISjqw7I/RT1
	 id1yKEnMedk9Ow7dPSDFFfe1r1ZFD/F2UxDqEHh2lIDRAP7O0AxLXyK3QiQle7cSOs51Z
	 0lmqNPb0RsKV0VPQfbgfGbkXd6WnFCN2VxwijbuPrMbeKlDiT2c4vVHl8OuFfNseczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dm0J+yA+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V5AgX/vL";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E11B606A331
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E11B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dm0J+yA+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V5AgX/vL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BsQk32201527
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 12:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=; b=Dm0J+yA+ZuX/S2vT
	MwUUkUzQrcH/zq30bu8T1+uRdrmTIglspc0AeTImwHUisWnSKV5CUPTZsybjerru
	GSG2kJsDlwKO6DM7Ofz4u40PLYgX3fTlx1DhNRDXJQbVGEPdS/yZ2zBcbQYF2+0u
	z8TR8uSxewEPwfjpkfdhA91WvAeSwXXwYeuBpQrg6xZ6NPn3v3FFe+Uqk15Vp/+u
	M5+8bwhXUTBKbhFEW2o4uyaIgNk6IhVCSHxOo7w0joW7MoVxTXMzItdewxPeKpQY
	iUpDgklcxQFqVPXDsX55tvKRey4dapMw6MuftFdcWl88txpBJIaG11UQWt023MwF
	BPuSQA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jt9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:28:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93edac5877bso189619485a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214531; x=1796819331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=;
        b=V5AgX/vLAEp4KJnJ2yvnaRt+cu9jToxoY/WmNSR5e+ovRNhS74tUqYyy2QlWICKjVs
         EzdngbF9D7tigF/1Dnzq/WgOgh9F2OpzIOmYkuOib6YqnGXz6sqWsGYb1TiqpRZSlFfD
         DVM12J0WKhFbH9kDB6HwHShAvmtksCJwEG1QkegyEI5pbiV/r1jElmbkP9TsCaMrUyZI
         ro/DVn9j6u3sWI3yTi2QJZap+rmkUM7dgFjajCM9L0i9QN87nUdHHrZ+fDZjQgsIy0Dt
         1VOc34due3MmP9nloyFT3pw5e70z00fO4FsEEnyhRtD1S5Ti0WIKSENGzfVLk5wUELiq
         hhrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214531; x=1796819331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=;
        b=xojBzKKWFgqjbvRe5GxjAu7PoMiHrIRyykrqpQMMngphkAUHhiJnvE7Lb+ej5XKPb+
         5YOfuj65mYd0xlLDTkX2P8Skpr1mGQgmPLAcAn7F9jvmYCKtdrttzqrVXVlcx5R3L78e
         QRjYM5Tae7/4eNHKVYVeed0rLl4wGYT6rwHGMwu0S+d8+/EExJScA/FsWXz+CCH5urLu
         qwif4hXgstBhyiHCOlNDDbWIKHYSaxs5hpc2Viz7tHhaMd+Qlo7ElwQv9ADiDlWCRFKw
         hlpmfLwag+2jgsXam61LYJoEmoXVkHuiPdtKL4jkeRn/Nc6xDdRai0QEonwXYjhOaxYN
         SbDQ==
X-Forwarded-Encrypted: i=1; AL+hErFImXRHx4FSu2oBuw88o3MdfPHgfpAvXZ9VXyHZR9FMpr5njymSlcThJjPXv7aFTPWVAdRGXu+n1MySTTY=@vger.kernel.org
X-Gm-Message-State: APuU4Z94ITrGPYlKM2sEEVdzQEtEu621GAZIJXGIrUDK+hlFpua7fOML
	w3yVNq88/bgJKLupthx3yjTzt5dZMPF9UOBZIkooHXkhrDe3uxbjpmQaJhfnFGPSVL4fBRH+1yJ
	bPoL3b5ENvlJ6nz7Z6ahuki8Z9eGkEkB3nOntBz4yyIk62I/tId43TL2Yk0VUqWJTnoQ=
X-Gm-Gg: AZFdTZfv1MxgX5/yryqkY3F3SkKkeYaDBGf+23Rf5PsablVDpTZbqCBUFtMsNzlXCbD
	6uKCzvURZosjjQPRKj/fZykg6ayOcxlVgkuw80BrEcSvwC28QuEvj2m6QClSxGRY0RRfL0k+i96
	skYecfnAmtOb5sLltLrRgUH9fMyUKWaaXRWfNbRIQnUl7eOrQPdh3SlUUvlyFadnVOlKKRX5EIw
	eSuuW/FmgB0BcuA/FdPbRT8QsuYmaoyf6O47/PhaeILERw8okBodI6VRVxZOtvql1+sk6hZzP1C
	Ns/UKt3fmQFUxa4yTFVbByYraDdOhZ7koMDJsJ2Oh0iRKXcRiH1y7Z1BeuZaSZg1C20clmFNpXD
	clKyZXOBMA/KwgnuFi4K0CXp7JE4UCKYV9Msl4lNWm6Ody/ZR9wMmSvQR3KaOweQYSa+Y0w==
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7097826485a.6.1796214531417;
        Wed, 02 Dec 2026 04:28:51 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7097822785a.6.1796214530992;
        Wed, 02 Dec 2026 04:28:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1322536066b.67.2026.12.02.04.28.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:28:50 -0800 (PST)
Message-ID: <833f725f-d4f9-43a3-ae27-7b54620ee522@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:28:48 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: Add X1P64100 dtsi with fused-off cores
 removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b100f04 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=4QxeJVu0BzjhmkE5e1wA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: aZwevxOFyKoGmg6BNqYkRBJk-yXdhBlL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX9xgPgM2WFG8E
 umeN2njHSQVxZcV0+InUSdulD76lbqkiDZG6KmrK9Wyi4oPHp8pbnAA9+OWQOehyiWAtOK+27G+
 dr69RRUlTINSg8lmLwOwDPuSbDJITmE=
X-Proofpoint-ORIG-GUID: aZwevxOFyKoGmg6BNqYkRBJk-yXdhBlL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX8Q5vQeYz5ixW
 MZHdPMdF7jjwfZygiT+0G5kKlaYQJWDxx5J4VRfw4lCouo9XsfcEbrXp+PvW3uVCbvC1MLZd+LG
 eLObwk0SI+CU8MTDS4X588vhT6Xz42U3gsbLAY42iBHCFOY7PblPBzzMpxgIYMlHoLJWUE6I54p
 cz+YyICAH4SLQVqndSCdroSv8M2dB3hhBbAvwP/ZNImZc78kY/u2iplj0Eaq7yMbDh7nAWPMPoO
 ELwGnEHu4cvVoXz/JdQQ/DXkm1fJF0JAY3w3gBrfpgp6cwZh0ftxBoNdjJnBS2lrSpgLnCWIxFt
 Yp0gjXJwAkBt0YZv32//B7VsiboZLekT19Ri4ajp92Vmg+VJ3jnIjcOZVPwwX5jaw3f5yO+I+Nz
 ruwUVTUfS3hNTAI9LUkTAP4Tga+RDogQuLtEJXls+1wtRT6B+3Zl/y+++hVrfwlSUlskw/K4Jlp
 FYV/r2AqenFok0F5IEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020049

On 11/21/26 1:36 AM, Dale Whinham wrote:
> X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
> 2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
> marks these two GICC entries as disabled, and booting them via PSCI
> fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)

I wonder if it's always these specific cores that will
be fused off.. I would hope so..


> +++ b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
> @@ -0,0 +1,20 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
> + */
> +
> +/* X1P64100 is a binned hamoa with the last core of clusters 1 and 2 fused off */
> +#include "hamoa.dtsi"
> +
> +/delete-node/ &cpu7;
> +/delete-node/ &cpu11;
> +/delete-node/ &cpu_pd7;
> +/delete-node/ &cpu_pd11;
> +
> +&{/cpus/cpu-map/cluster1} {

Please always add labels to any nodes you need to edit
> +	/delete-node/ core3;

In this case you can add a label here, like cpu_map_cpu11

Konrad
