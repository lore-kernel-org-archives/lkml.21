Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947658;
	b=fmh7vCtU2Xlk2QDloC4YdJp8HG9W5BW/gJkWUvtp8BHFcdyColE5/4FiHmC238tDnNqf
	 gW3vL43Us1xZm3AhSI+XqtrRQSCnrnPYP1diK54590URNY32LPlaFvbwsL4rpWNyQkSXY
	 hnjshYGYHuYITP3te4OjFVvkanYPzEp+YtfPIBbuipUM6qeJLxiK+yzU8lL81Ua/uQnXD
	 nmz5ryhrVGGJiQPR1pAKwVBY6WmR8L9bxcneYrEglYujMcrYLB0GUUWJH5b6O4OIxWsig
	 /sZ9zWVkrj++i9DIMuVHMQKKwbwoaeJXvpKv/aJricpRXjnAK4Xq772DAWbP3NbIYtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tPokz5k3xNcKLl1f7RAprw05Qr6XIr9W9ZSAdWnLqOw=;
	b=UvspKYMc3gXI29mZhlUTD62q+BmfUUanOyhWT1jRkBPPXd9qLkhsXhWoxghVge91/s0o
	 1HigTZe6kkiXskqwsU2H9fH2iXEFK711CL2CurEezKMhHjHAlMa7WLhMj3GJ6HhxAnFXP
	 lcopVIPqNk8Km8/Dyb6RJj2cgf6UK27uuAmsP3BrD7NiuvtErWWBgMexBYC+AwSXN+N0G
	 XJqkA1MY26jAeBbAdu30V4cqUhnotNUOuFuMbq1bUifneYc+QQzylstesWchcb7chHPm6
	 KBTyaCH+3gYJPaQUFqX6F61OV2MdQLETvFd/nud7HWoq51M0EPLNQkc/jljKcxsIpHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="i/cIpS9c";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jty6I76/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73379606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73379606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i/cIpS9c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jty6I76/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtR3P1376124
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tPokz5k3xNcKLl1f7RAprw05Qr6XIr9W9ZSAdWnLqOw=; b=i/cIpS9cXdpuHOEK
	pKy61O6Q3KtwHxnoXxP8TbyCrpCJ+xSuUHI/jYoqCqu2T7MRA3SZRXJYOpy2IRKf
	KS4pb4UFMVsIKsEOCSSSx8gR0xX/P/7YsZtHA+4m/yunaz8xdzajfeXA8aSOjHr1
	8uk1B4lCJwkoHMSSUzzUcXRd0CJ+rhvHKPV8++VWo6x+2sT3hG/ovtkZP0U1/HGf
	59YRCxxNyzuFvMcBU2qWN8wp2HyTML1PkB2HQ/HcF6K6mmQ65uYLaLsBxcSZleyy
	YI1Foa2qrv21p5XFYBB5IjmLkljq0gU0VuWw63Pc3+xLvH+wuqn5Gwr0K+xktOjt
	AbRl8A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0jhw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:36 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33bf1d17dfeso27699eec.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947655; x=1797552455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPokz5k3xNcKLl1f7RAprw05Qr6XIr9W9ZSAdWnLqOw=;
        b=jty6I76/qz3yEynFAA8Oap+bD5lbZTjiuSyFzB3ED5LmK/ABlV65xQbb/IVIBLuo+y
         +hv8MmZjbJy5/gwb58wZjE81a7rr7A1ELz5aAXqPAYuOZIw/F4+tsL1d0fadyZTEweX2
         gkSDn26uobkfayQFc+qZnDZA3SfH2nkZ+li7jFxOa0XBe+DG+HcyBTvhSz6XSZJoUXJM
         hVpDAASQkewc498IVC5st/1BiQQA4YFSWqkOIpca+0CJakxoZYdT6+lyNeday7WLURTD
         6l1KU3UiK9JGLPkq5SWXE6X9S22veBIIH1wO6uiX5/QYdcs7Rhe85DiXy61hAXN3kCwW
         fjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947655; x=1797552455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPokz5k3xNcKLl1f7RAprw05Qr6XIr9W9ZSAdWnLqOw=;
        b=f4ggZ7k5HcLzXV6Z8+ljN7/c8pLks1dZC9OrBDwtoN6RMunlfmACOkvxQDOgq5F0LZ
         7AHEVMNiY9J91+cc+17EdPamZ4p/IYwO3VkCX7ALhEr5ML7uD7Fe/VaHguiY/Iine4ny
         KWZO7LC3NqLHNUV3902hZct+ErJmk/tMcCCQNxReQ/SQ1GjdovFJki79bhIAWvDyrI4A
         gn/ll7bM/rHjrG5rxBCz4+M96MbNdjrvq2AIhVPWkxsPM0/RFkyVxHT6jqoVOekjDe2S
         FwG00QeBznJQwSstpgBkzTAahNvC3/wa60hutwOgPg1Pc6AFm5ef2iiZ/gaHJ5CSc5mN
         JIKw==
X-Forwarded-Encrypted: i=1; AL+hErHKLLTLh5gAL+fumCwCHzdmXnpSuAZR++3mbHGjiAUn6HlSxsuQRXEcb5QJt1fapRLyfhNxMUySV/7BGb4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HPz1oWuGlXDhjBYbwcQuhIAK6cnWl59Hkbo3fHYEdPC/XsqNW
	LQykIg2FdAqbyGbuU04udGz7yYgSehAE/tBL/BV7SIuRhW7BcG8tBsuWOLdZnEtZuVLTdoDEBcu
	MaKofv7NHBhom/RMoJ8ARkiMxbzgXbnyVaMIyLER46+AoIDc4/lI2I+aFfjsJQYnKrRs=
X-Gm-Gg: AZFdTZd5/u1+QCmfhC8we4c9jT3Tr9NGYdZuPaJhJoEx/TrOdLKanDk5squK09vNlDK
	66eTRCuEQcub414JBuZ/Z5jmDcjcLlfOQnsiXWdMBHMnfEhXGN7M8aZKxQ/kLBc8btKAMbpvESH
	WjiCYtq5PEykTZ3Cx4z0cp5bdhJl+DklWVxMKuPsmH58uZGJ27M7/WZujoKL2cWVt2wzZ3D8Cks
	2Wt+2+gQDTvwnwwnTkVCHmpM12mXWSTXf9TBhDiyEvBMcwvge1shkZdGy3Jvq1xmbaj71C+P3Wt
	Mc9n9s80m2WrMeV5/gBfMd8b4xiuJuqUmu2qNgJVjAdFHyuLM1H8Ije09FhFW98nyu7JcDW4Vim
	ebmoJmiZqYm/MekOqh3rXDAhULQ4I9/iXEzopPODICArfbcAknv2OqglLaEZlIdaekYLvontskY
	xe7YySI+PWavJii4pLsNYYwSf7Zo4h33UTeKI=
X-Received: by 2002:a05:7022:b19d:20b0:1b5:d170:5f20 with SMTP id a92af1059eb24-1b614d60f7amr1670181c88.1.1796947655052;
        Thu, 10 Dec 2026 16:07:35 -0800 (PST)
X-Received: by 2002:a05:7022:b19d:20b0:1b5:d170:5f20 with SMTP id a92af1059eb24-1b614d60f7amr1670130c88.1.1796947654306;
        Thu, 10 Dec 2026 16:07:34 -0800 (PST)
Received: from [10.110.98.17] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6168e1a41sm1158849c88.12.2026.12.10.16.07.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:07:33 -0800 (PST)
Message-ID: <3616ba38-54d0-4c2d-a975-0e1c0a55920c@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:07:32 -0800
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
Subject: Re: [PATCH 4/4] media: iris: Drop duplicate defines
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-4-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-4-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX9aWtPcbOdclN
 idHIN1MhWOQaIGfeWtIakYtIVCU6+sgXamWWuyWu1mD2e3Mfnvk7Ff8zo79a4u5FPqEexemplzW
 DFgY02sdREXtDeoc0Ek16Jfe5/f/8rCjzZiOJkTGzQ4GJ6z9eNAjIpnjMa8xDqtyrQtwGQs66wh
 eSMwgzrbA6r2CdVCeLq16sCEj4d+ykJnh1VhZQhHUKJB7xkr1L0dqsP3WPPnZVV7iUDU9QCNxB/
 FuIway4TT17DUTAcDioaxjXcfjrMsiZMPBBLCWMH02U96LVupv5GLjmm63jauM11zv4h+DHP82d
 v82nTKQTdStUsisPkiXFwxJXkzvQPbdpz5SbcJidqnMXGS/GoOow3cKR9/3K0WIqrZN6Wh+BSH6
 Q/A7LcihuJhFrCS2RVXDzIFHkarvjLkxPfvRWgTTAsd8iREkIqGX3tGogKZdl2ZiKhvoCTiavfi
 qXWVvrd9mkuLBQokE3A==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b3ec8 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=F9aFJd5Hp-XY8Rb1-mIA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: XkJUg9kubmH17Cbr4nlBDSDXh2TNncRq
X-Proofpoint-GUID: XkJUg9kubmH17Cbr4nlBDSDXh2TNncRq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX5N+utASxnUif
 PG27g11t90NNTsUSqiBzL9OmpNu16RAc5DztYqCxrdcxMM3jbyzu2mgTcs2QYH7YskmPJN73QAb
 aVQ/wO6ALpNSB1DemlDm+iPz/ZGYllE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000


On 12/3/2026 2:22 AM, Gourav Kumar wrote:
> Several defines are defined twice with the same value, either within
> iris_vpu_buffer.h or again in iris_buffer.c, which already includes that
> header.
>
> Remove the second definitions. No functional change.
>
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_buffer.c     | 3 ---
>   drivers/media/platform/qcom/iris/iris_vpu_buffer.h | 6 ------
>   2 files changed, 9 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
> index eb8de60c1177f..5801679bb07eb 100644
> --- a/drivers/media/platform/qcom/iris/iris_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_buffer.c
> @@ -12,8 +12,6 @@
>   #include "iris_vpu_buffer.h"
>   
>   #define PIXELS_4K 4096
> -#define MAX_WIDTH 4096
> -#define MAX_HEIGHT 2304
>   #define Y_STRIDE_ALIGN 128
>   #define Y_STRIDE_ALIGN_P010 256
>   #define UV_STRIDE_ALIGN 128
> @@ -24,7 +22,6 @@
>   #define UV_SCANLINE_ALIGN_QC08C 32
>   #define META_STRIDE_ALIGNED 64
>   #define META_SCANLINE_ALIGNED 16
> -#define NUM_MBS_4K (DIV_ROUND_UP(MAX_WIDTH, 16) * DIV_ROUND_UP(MAX_HEIGHT, 16))
>   
>   /*
>    * NV12:
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> index 2085e316a6bd8..404e1b1c89263 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> @@ -106,7 +106,6 @@ struct iris_inst;
>   #define MAX_PE_NBR_DATA_LCU16_LINE_BUFFER_SIZE 96
>   #define MAX_PE_NBR_DATA_LCU32_LINE_BUFFER_SIZE 192
>   
> -#define MAX_FE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE	64
>   #define MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE	16
>   #define MAX_PE_NBR_DATA_LCU64_LINE_BUFFER_SIZE	384
>   #define MAX_PE_NBR_DATA_LCU64_LINE_BUFFER_SIZE_AR50LT	176
> @@ -117,8 +116,6 @@ struct iris_inst;
>   #define AV1D_LCU_MAX_SIZE_PELS 128
>   #define AV1D_LCU_MIN_SIZE_PELS 64
>   #define AV1D_MAX_TILE_COLS     64
> -#define MAX_PE_NBR_DATA_LCU32_LINE_BUFFER_SIZE 192
> -#define MAX_PE_NBR_DATA_LCU16_LINE_BUFFER_SIZE 96
>   #define AV1D_NUM_HW_PIC_BUF    16
>   #define AV1D_NUM_FRAME_HEADERS 16
>   #define SIZE_AV1D_SEQUENCE_HEADER 768
> @@ -155,9 +152,6 @@ struct iris_inst;
>   #define BITS_PER_PIX                   16
>   #define NUM_LINES_LUMA                 10
>   #define NUM_LINES_CHROMA               6
> -#define AV1D_LCU_MAX_SIZE_PELS         128
> -#define AV1D_LCU_MIN_SIZE_PELS         64
> -#define AV1D_MAX_TILE_COLS             64
>   #define BITS_PER_CTRL_PACK             128
>   #define NUM_CTRL_PACK_LCU              10
>   
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
