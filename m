Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108058;
	b=e2fdK5M5wu3UlOHTH6eFhOUmh276PgIdHJEaYvuC8s2dvFzHeFwUyk1YO+geQBDFM/IK
	 G0U9EyA5cwFWoHxR6kFWTYcWOFEI52YcoCxRQ7R6fmu2AbhVc4mm0wfbKhiQl1UiMVfOJ
	 nHejQm4eRzNRAK57jlDDZA4mrWS0IrFjnAM5kGo58rK5kpMfCDOIHE/MaNK3rrMgRY2bi
	 vQmiDV5K3BdxWXBnVg16aevptMiRDYjzmuzyOHVp0lw14Fz+UDGhtjNANOeyy5+VwWe+X
	 HUC6p6stoce34x/s/ISjfApJMNy22e0uArlPY+vUzz+mjXcQidwGh7aI7Dnp8jwM+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XoJl7C0e+awMhVFSM/5EhT+78+oLOmE1KYE22dM8xrg=;
	b=150qB9q/RTr2qoCHmxMHTh5cvzMk0TlmSJwr3JJ2q2UkMw2xE2/63c8Cyyonfp9jiZVg
	 7+7IRMqTP3iRURJNuXaI16YoHvYyz1N6M10c/bUbw8Q+URYbWYCT3Nrggyu6ZoHMZ9GcG
	 n2ui1frXTTb4qJXoAvZFzlmJ4m8Suxbh6OQZSQF5Ehq+QdCHABVCBA+fTnOtrnAnXIeQX
	 GdfogYlxx6unp4FMRnsvBfbSBBRaSJm0EXYtShsa77KTC/pkVV4JSzXMmQZa3B5e/jFQh
	 yxlHe3be1IfshlZKmFwos7GIkMxuKa/l+k6sCdSYLf0uzD/4LwXHnqxeliLbC+XU2Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cXjaf5bQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzNTw74A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC88606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC88606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cXjaf5bQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzNTw74A
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LAhO024670
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 06:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XoJl7C0e+awMhVFSM/5EhT+78+oLOmE1KYE22dM8xrg=; b=cXjaf5bQ6VpG5Xay
	klqZ1Yri489NAMl30ynKanUX6evUlfjztSgEFH9/iSVqeKqWsY4x/CA5c7wvHguX
	O4YgK5tHm1uJSg90HfbHs3jjFnGm0jwVGMDuwQoXZzR7YkA61jX5kzwPLu/VQewC
	3eFCRpudMWKQMkQZ69yLo2tfb98KFmDHvEhM850v9nfwJUWInpKdiRJb9fPGLfGw
	dk9rtJEgmcEFT3iCE1dkbfFGEQ3FQ8HwIXh8lEi0fQmGPmeAPhCpARc/NQ5F3A3l
	QkM91PiLAe9PN9WMarycMIIIP5zgApls2UU1XEucev5IwwaKAuzfuh+pvPQz99ml
	1HRPAQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt58j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:54:12 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdec55db650so2374959a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108051; x=1796712851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XoJl7C0e+awMhVFSM/5EhT+78+oLOmE1KYE22dM8xrg=;
        b=CzNTw74A7MEfdjCK1MhQ0hyVGSDRFmi4Zy+/YinsD7k5eH/AkvWodJIxMPp7O42w6N
         R8cP7zhO9Gqv+E3yGDjBQ/b/iIJXT1B56igiaEAXPDx+GiC/F1DcSr0r2lFFgb9Meztg
         B7n6hY6I+NlP5AsP1qmVtdVtuIg6W5Qf//6SUo/bC6cMlv08zLnksdK2vORVofFbuO9s
         26u6sdcOieuzIwFKM4BG86JnJ8pxmmBw58cqdcbm4WAcm8BO0/rrjszveCEyOe+WxLWr
         ujLcrVatCzphWAZAxxkddv1rF2BNE2X8/cW7VEPdJcH8PL4K9kW0pLVVTOc8g+Wj4m4I
         ZegA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108051; x=1796712851;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XoJl7C0e+awMhVFSM/5EhT+78+oLOmE1KYE22dM8xrg=;
        b=zoAIodC8o3FSzoxb3Zmhox25why71lKblIdDtfTX1XUY1deOChSLEaDV/MLr6FKNxu
         nJJ6mBhs6wCoYQXQq+W9qa4SldOkZTr0uCQNjjk6NFyGX6wU5NlawMf+YsbPxjpobQTU
         wCcEEmC/fgpTocDXvhLF+w2yvewlWSN1D9quy8X+/gYwoq9sXMFrqxadcvMYlTxt58vD
         I276D5EU+3dWgo0a71PYoII4Ci+RWdmo2iS2memhdGhoScz1ErXfa9klGzrHCnx3Kpxv
         sxwElV753k1++BSlXFBY+fS/EfyKfU1Le+aMR3IB6ckkppBauikNPPIyyJKWJgMlG8g9
         pIkw==
X-Forwarded-Encrypted: i=1; AL+hErH3v6Aia5tDtpdeURG+O8wyh1sL8ERtWLs5ZflXSgeYpQor2f9HU+8Bq2r8HGDhMNPvBVaQtBBl+Dd6rGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8v1OBJyd219m/h5GrMO1TJCdxK8Njr6TSGTzwUI1wK4uMcIuRq
	KXikjVDm/2w19AENF+h2WAyPtqbWuAI96ukGsFC3Fy83EoM1Dd+o/rRdjf2A84cTGhecC4BlQUC
	/YzXAwJwdd1ocBwmkFnSh6ZYcrhD0P1XPAmVGFow5AZ/OwY9vTyPJoPDm/+Iof98h2Mo=
X-Gm-Gg: AZFdTZcKCNQF7+EEIlSwqKBNfIdJTy0Quw7HnsJNwv7Rp8UElGbeAuI5Xu9vutkjelp
	D/mjWyeeJlR27spGiCI9U1DCdtDdOb4Ru6xGCGY4ixf7bvjoBuEOhpA8CcVrY1mV9FPHrOTQeQy
	/92YitL0PcVpCMqvNNqCEHSCrpcYa4I42LlgGTL3s3mKIQ7Y3olw1lxN9e9KiqAY8rOaU8axwOJ
	rDgGIrsppYxXjxaUwnfsABUPuG5It93X84pbv6VbK1dALcx12gYp81qsCRJ1QTGrltBRIwhUeet
	/YajaPcAY3EzakPGEWpNUNG51ACMyBQYGe0s+ZLdswqTlNq1COlOMkqpEKfxc2kbr6RX6RqSkU3
	vlJB4EiZ9Cpl72BuHO9HCQtW73R8VMp0uFso8w7CDYVA+R+M4yf1y4ET+lmTOCLTORXbKCvW7VA
	==
X-Received: by 2002:a05:6a21:a0c9:b0:3e2:a0a4:8ab2 with SMTP id adf61e73a8af0-40148fc2c09mr32479390637.2.1796108051197;
        Mon, 30 Nov 2026 22:54:11 -0800 (PST)
X-Received: by 2002:a05:6a21:a0c9:b0:3e2:a0a4:8ab2 with SMTP id adf61e73a8af0-40148fc2c09mr32479367637.2.1796108050729;
        Mon, 30 Nov 2026 22:54:10 -0800 (PST)
Received: from [10.218.32.149] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm18496326a12.24.2026.11.30.22.54.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 22:54:10 -0800 (PST)
Message-ID: <3baccc3d-5e52-43e1-b249-e5cca3abb7b7@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:24:04 +0530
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
Subject: Re: [PATCH v4 0/5] ASoC: qcom: Shikra machine driver and DT binding
 support
To: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
Content-Language: en-US
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXyEwqDcesuJZ+
 XxiFl3tSUBKPiGErLjqM3Nf+ldyGiPrTK2dytnxwfiH95/N2HUd7n0tB3n/N+UKtHbGwda4VZIB
 I0l3iRlTmtpTdhAWm4TEd/+0obiULCmKCHeYNgiqRj83sZtJHiRtVDfviZ110hWkF29d2AbQDaU
 yr6rnwNOtqKvfb6FH/UrlUJwHRG6FaF2FD4U7XyIibJo/bZIOTn58mWwjc1woda8q22FRtHwQes
 VyBQKtwASXEUegw5Nxb8cXuPRqHwVTrAF6svogHYMZL0w4i7iBTvkt2gv67la9MuUubXvXOn7PI
 EaEsihdEZ2PvOeikNyVxbpuF53Z+u6WeK+JWZFqxUouwrw3PpysUIgUh3zUL3BkxFsWQ/soLqMr
 JQN0PLjH6fwjTRXkPjolwIcQtuJ7nd4236AOlbXShDuqlaPaT4+Ukxy42rDGKCsQ2rnNZ5Axyzn
 dbhYYFRxb0JpHNkWt4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX4Mq4fycAxi3Y
 mEPntZIckGX1l5CE90NjHrfFoVlGnNyv7n10KdcGDjy8ESDrqepMqeVhv5tngcZbAN4MKgL8tUW
 sDHfOyqj20dJdBn+WVyx1Y6ZuhVlFA0=
X-Proofpoint-GUID: fSlgt70fFMoGj15XwaS_5Zmr4WO10hEp
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e6f14 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=iox4zFpeAAAA:8 a=DlPa_M-zDYLJx1rv4vkA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=FO4_E8m0qiDe52t0p3_H:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: fSlgt70fFMoGj15XwaS_5Zmr4WO10hEp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027



On 12/1/2026 3:00 AM, Mohammad Rafi Shaik wrote:
> This series adds Qualcomm Shikra sound-card variant support in DT
> bindings and in the sc8280xp machine driver.
> 
> Shikra EVK variants use different audio components and processing
> architectures:
> - CQM/CQS use an I2S-based path with WSA885x amplifiers and
>    PM4125 + Rouleur codec components.
> - CQS uses modem-DSP based audio processing.
> - IQS uses a third-party MAX98091 codec with modem-DSP support.
> 
> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

Thanks for the Patch.
Tested on shikra-cqm-evk board, Working as expected.

LGTM,
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

> ---
> Changes in v4:
> - Fixed the issues reported on Sashiko.
> - Dropped the codec_link_be_ops flag.
> - Link to v3: https://patch.msgid.link/20261123-shikra-machine-v3-0-e5d074264428@oss.qualcomm.com
> 
> Changes in v3:
> - Fixed the dummy codec backend ops issue reported by Prasad.
> - Fixed the issues reported on Sashiko.
> - Reused the existing DAPM widgets.
> - Link to v2: https://lore.kernel.org/all/20260910-shikra-machine-v2-v2-0-9bf6bad589d8@oss.qualcomm.com/
> 
> Changes in v2:
> - Split the single machine-driver patch into four separate patches
>    as requested by Srinivas and Dmitry:
>    - Patch 2/5: extend hw_params for QAIF MI2S/TDM DAI ranges,
>      add cpu_dai_fmt, VA_CODEC_DMA_TX_1 and be_ops filter changes
>    - Patch 3/5: CQM variant support
>    - Patch 4/5: CQS variant support
>    - Patch 5/5: IQS variant support
> - Carry forward Reviewed-by from Krzysztof on the DT binding patch
> - Use correct struct type (qcom_snd_soc_common) for all priv_data
> - Link to v1: https://lore.kernel.org/all/20260611112946.954172-1-ajay.nandam@oss.qualcomm.com/
> 
> To: Srinivas Kandagatla <srini@kernel.org>
> To: Liam Girdwood <lgirdwood@gmail.com>
> To: Mark Brown <broonie@kernel.org>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Jaroslav Kysela <perex@perex.cz>
> To: Takashi Iwai <tiwai@suse.com>
> Cc: linux-sound@vger.kernel.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> 
> ---
> Ajay Kumar Nandam (5):
>        ASoC: dt-bindings: qcom,sm8250: add Shikra sound card compatibles
>        ASoC: qcom: sc8280xp: add backend handling for Shikra sound cards
>        ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible support
>        ASoC: qcom: sc8280xp: Add shikra-cqs-evk compatible support
>        ASoC: qcom: sc8280xp: Add shikra-iqs-evk compatible support
> 
>   .../devicetree/bindings/sound/qcom,sm8250.yaml     |  3 +
>   sound/soc/qcom/common.c                            |  1 +
>   sound/soc/qcom/sc8280xp.c                          | 76 +++++++++++++++++++++-
>   sound/soc/qcom/sdw.c                               |  1 +
>   4 files changed, 78 insertions(+), 3 deletions(-)
> ---
> base-commit: 8cb402ec2c746f32b17e1aab14e900e7e45cb025
> change-id: 20261123-shikra-machine-dc95e3c86af3
> 
> Best regards,
> --
> Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
> 
> 

