Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600278;
	b=mjNuiOus4VzjkHanH1oGbjpLtJeNH+6oPormNPGkqcDczSIx9fN5oYBppYcrur02jI+1
	 EvU8W1LQzI0TnGL/DKnbXZrZRKrznVfWBtl9+E2hKhVwPGIYxFz+O3RM2/8QAVjH7Nluk
	 R/CIONru4/gniQlCtNEdOwrBAAHS1BXWZIvNLBws7X8XnqAX72jr7bR/17nK+tIVbCs7s
	 ygFK1rrbsRnun0jiOXuURLUA4FApF5OKdZbmt763Iay+CFt7cfyBsBWY8yQDAHYum1szT
	 hgfNIsNHUzeEzYmKFSmW+x03KLbS9KwI9MAq1QaHBnCaZ/7z4sfKYlH4EF8x3bwq4EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=11osHV47/6NqIAYRPKWmv8lojj+EAf4P16+tysI0ul8=;
	b=yQnfuYwFRTtzRx1DpP60TOef+F8T67fEIyVbK9vBBFng2OCact7ACxLltWhbZlfpAcoX
	 ECYUuL0DFdcHIDhj/BefrlUPLS3ipecnU7/10utaDk+Aq2VHseF82C/ffcWSb0vmsyK2P
	 HcX8oWoIWt/cozvDhnPWzArMjalTiMnvWKlb5BCPosm1k15p0HePzZ9l4vRfKoKZxeah3
	 8vmKsmqxGvyRLA7oCyyISSR7K019BRWaSaA1poSEoKOPDVQ8TmWmY1IyRQz+Ws37pkDIP
	 8Z02d00RSlUaVh8l2CzCpOK8WkvL2WAcFsTZi596QzX7ISGSyLf4q1g7wlstg0wrtIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqfIxMNu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IPHrMdn/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D340D606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D340D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqfIxMNu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPHrMdn/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1EE1084150
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:24:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	11osHV47/6NqIAYRPKWmv8lojj+EAf4P16+tysI0ul8=; b=BqfIxMNudmXe73aD
	WLzGgcE7bg8KzZUZquJh/rx/8JZyJfMxSMz8o3IeIKIr2djkHDMzhHcIzQZ4QY/b
	tQ8XaGNrzao1ZMesqq1NlHjMMhdOIdtX6BnWC+YXpwK6/b+NW38nIOW9iBn9MTiu
	OnRVMgEumyUbQ4aclTgjr5aS87TlvsOZQrM6ETGimIxQ9RZPNm2xe6ndGqJ32+8O
	6/dqc/MZatQsbF5pql1cgzJnsuriB42+YjWJfju2xvIunsJudH66yybmmJJtqCuZ
	WQzwOlt5yEbAP0lNH/lilbMi0B3X2T8OklvWj3abVkYrWW2rEWfsyYQ69IE712FU
	/QJtxA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbvux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:24:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso20630265ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600275; x=1798205075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11osHV47/6NqIAYRPKWmv8lojj+EAf4P16+tysI0ul8=;
        b=IPHrMdn/jjZcV9/dLKIiAcx9Mv+4F+UoXzELzR5WPw7aH77Nb5w2VR9ome5Xil3B9P
         K2BUS6Y+wZNZVcacBTBJPm7XkOBVGL0fNpHH05Q3aGJKUNu3cptmhv6I7W9Oe8F0yDeY
         pt5tH7AfmgXaAkmiz9THJufNQvnfoMGpGSTIq7g9cWHchoWxZf8bqukv2IAKY7h1TMLf
         hSQQJAyJlzDeOEesGEKEOyco6tyxW2a4X+1fPcY9Z5uN4JHFILyQednD1GoDApHuDVGf
         TELtprU85jmbCoYIvoVe1nno8H0leOSay3fVsPIm9kHvkWSV2cBEhObUOX9X3hN63K2Q
         fljg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600275; x=1798205075;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11osHV47/6NqIAYRPKWmv8lojj+EAf4P16+tysI0ul8=;
        b=X1vUjv2pkEb6nNdtaWfbi/1GKMRwNCEvZf8dRxngfvKlk7ceQWdxArN6THbRtVdgt4
         jFS8D1n6nvXE2gBLKPj19iV6Fv13jf4WW7TG7i7+8N6Xv+t8y6dgHbPUkfdOKOx078+z
         AHN6RfisRXL8KGwzHrvrepCgp8I8ygCfXMZlKFYFL1S+GIIw8bJzxPVuOxlGiprthReP
         c9d7uPLUMMCZh4/W06gRVQ8oxp8Y2bAXEZjIFuCP0/PINN7oHLiOkHag3IukJsChR03/
         4Kdi6oknsbO60AtbP0O/wSynILLkSJwyiZyt68vFwHwC+6066ycyIxK4CfqlXyUsZ1nH
         CmKg==
X-Forwarded-Encrypted: i=1; AL+hErEy/CieDs8l9yE2VbCrOv1QLPCgw2Iz4K1qqJV3WXFtnLFFTp/vn2xCMFDbBBMwFjjhthopj2vWjpjq10Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkakih1q0E8SuDYlzUF9xvsNFuJIRKdVJ6lr/BJxkS4z9I1xlW
	U2u4V7cW1mjxYF4SN1v+Yz/eo5iw8E1yUyQmIIRm7t4HsZw/fY1gReqrtjcB3rscI4enbnbVy0a
	gn0unhrYLjijdhcm0gsKTlbgvlhxOilPvpCGxpUM/oY44iXOpxT1MoYbMbnkJ7+aemgg=
X-Gm-Gg: AZFdTZdRj5f8rX60RpzFGcsHOa3Aaq98g7qO6W9i76/syeqNJb/OEHOLiM/XNIKcoLC
	dBgn6ccbxk5iOG/LLM4xtfq32uqjyoTRiB1rXVlUaX435fnKJ6eKxN8nTnzPhxhWw+/zTXfzlb/
	OI1ExmnUQPL8EmhLNzypa5NenHYXfgYyV0ystChGCoX9Jr9Z0lVglpMaz6YiS2nhLFhwPYCmTUG
	jRqeT7yp/2V7QCrz4XBwrnCl1h1VUAOucTowFYWgdqC42YVJoNctGkZ+rjVeWiUJqz6k/vRgJp6
	Lkixbd60atms18N9SufWM/5ic6kbnr8jSxmbKPG50NytbGsMY5rHDhH0vvAaenDKNnPA3sYeQKu
	7oU3VCUk41g1po1i+L8ULhoE3glKYOSVGr5m+/dOhYxWsH8TCDesmG8UX3EoA8u0C1UnyvnN8Rh
	GKtg3RBC/XoU2arA==
X-Received: by 2002:a17:903:3904:b0:2ef:f61c:f72 with SMTP id d9443c01a7336-2f548fe6bfamr43468045ad.72.1797600274504;
        Fri, 18 Dec 2026 05:24:34 -0800 (PST)
X-Received: by 2002:a17:903:3904:b0:2ef:f61c:f72 with SMTP id d9443c01a7336-2f548fe6bfamr43467625ad.72.1797600273934;
        Fri, 18 Dec 2026 05:24:33 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e39sm98038545ad.23.2026.12.18.05.24.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:24:33 -0800 (PST)
Message-ID: <2122d896-bc66-4957-872f-caa8ad2b455d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:54:27 +0530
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
Subject: Re: [PATCH v3 08/15] media: iris: add VP8 decode support on Gen1
 firmware
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
 <20261213-iris-vp8-v3-8-5ad9bb1e08a8@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-8-5ad9bb1e08a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX4Xcy9LJAH8dO
 1WA867WEyKbUfy31gxfR1A+QL7XQvSrvU6pxGZH8FiVeCvTGtY0/167vtGPB6rhkGkAiS40ZMdr
 E6bmAOcBEBbMdsvY7KQ0kfh7zEWLH6KB60kRvmBLcxLEAEK/Efvo5wbXxV17YWBuwMQEO+oMPp3
 xr/odaiwlbMrcYbwx2Miz4FLwQselIy9+JHGG3IZGv50O4KtQGjKjvfW4o3titPjhU54s26q+CO
 n+fbUZS35raW9PuIzqcUadRS0t0qdjJTtYT75kRHxf3ebAAkI3uj0MMpgTmb4dL2pE7x94sFVvS
 cixgFY0C+XPeYz0GWk4rP+85mNqV1ikGoVLKH5tv/r4+NoYZAi0fAmVgicQAJrON83R68f6KAdN
 eKtAWo03oY5S+85FoVBrvZrAan+1Y2XhKGnrUvqooG5Yxzyjn8HAzZOW55ODMGscV8fnp04vNjH
 1VaGdQcRSrqSr/IrFgw==
X-Proofpoint-ORIG-GUID: FvdD2VnrqaaZdPLMeAtlBj1thDzJ64c6
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b253413 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=EX1PVT3NHuVfgy2sjlYA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX4AYQeP01s7T9
 cM6UARravIcLAjf8o76TK5431N5K4W7a4qh6Thdl05hCl0nhgfPZZixuTBD00nRqNSnZ15O0dGk
 Z2vk7JGNweoeizgMhuyr5knV5V7qTzo=
X-Proofpoint-GUID: FvdD2VnrqaaZdPLMeAtlBj1thDzJ64c6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053

On 12/13/2026 7:24 AM, Dmitry Baryshkov wrote:
> The Gen1 firmware supports decoding VP8, but the iris driver never
> advertised or wired up the codec.
> 
> Add the VP8 HFI codec code, map V4L2_PIX_FMT_VP8 to it in the Gen1
> session open path, and compute the VP8 internal buffer sizes (bin,
> collocated motion vector, line and probability-table persist buffers,
> which reuse the shared VPX helpers). Advertise the codec through the
> Gen1 decode format list.
> 
> Register the VP8 profile menu control read-only and fill it in from the
> profile the firmware reports with the sequence change.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c      |  4 ++
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 22 ++++++-
>  .../platform/qcom/iris/iris_hfi_gen1_command.c     |  3 +
>  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  6 ++
>  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 36 ++++++++++++
>  .../platform/qcom/iris/iris_platform_common.h      |  1 +
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 67 ++++++++++++++++++++++
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  3 +
>  8 files changed, 140 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index f1903e028ea8..9c787339c710 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -29,6 +29,8 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
>  		return PROFILE_HEVC;
>  	case V4L2_CID_MPEG_VIDEO_VP9_PROFILE:
>  		return PROFILE_VP9;
> +	case V4L2_CID_MPEG_VIDEO_VP8_PROFILE:
> +		return PROFILE_VP8;
>  	case V4L2_CID_MPEG_VIDEO_H264_LEVEL:
>  		return LEVEL_H264;
>  	case V4L2_CID_MPEG_VIDEO_HEVC_LEVEL:
> @@ -180,6 +182,8 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
>  		return V4L2_CID_MPEG_VIDEO_HEVC_PROFILE;
>  	case PROFILE_VP9:
>  		return V4L2_CID_MPEG_VIDEO_VP9_PROFILE;
> +	case PROFILE_VP8:
> +		return V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
>  	case LEVEL_H264:
>  		return V4L2_CID_MPEG_VIDEO_H264_LEVEL;
>  	case LEVEL_HEVC:
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 4b38af68625e..178de720246b 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -30,6 +30,17 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
>  		.hfi_id = HFI_PROPERTY_PARAM_WORK_MODE,
>  		.set = iris_set_stage,
>  	},
> +	{
> +		.cap_id = PROFILE_VP8,
> +		.min = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
> +		.max = V4L2_MPEG_VIDEO_VP8_PROFILE_3,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_2) |
> +				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_3),
> +		.value = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
>  };
>  
>  static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
> @@ -425,6 +436,13 @@ static const u32 iris_hfi_gen1_dec_fmts[] = {
>  	V4L2_PIX_FMT_H264,
>  	V4L2_PIX_FMT_HEVC,
>  	V4L2_PIX_FMT_VP9,
> +	V4L2_PIX_FMT_VP8,
> +};
> +
> +static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
> +	V4L2_PIX_FMT_H264,
> +	V4L2_PIX_FMT_HEVC,
> +	V4L2_PIX_FMT_VP9,
>  };
>  
>  const struct iris_firmware_data iris_hfi_gen1_data = {
> @@ -842,8 +860,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
>  	.inst_fw_caps_enc = inst_fw_cap_gen1_ar50lt_enc,
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen1_ar50lt_enc),
>  
> -	.dec_fmts = iris_hfi_gen1_dec_fmts,
> -	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
> +	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
> +	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8250_vdec_input_config_param_default,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> index ba0be31efa00..1f210a9a9a99 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> @@ -105,6 +105,9 @@ static int iris_hfi_gen1_session_open(struct iris_inst *inst)
>  	case V4L2_PIX_FMT_HEVC:
>  		codec = HFI_VIDEO_CODEC_HEVC;
>  		break;
> +	case V4L2_PIX_FMT_VP8:
> +		codec = HFI_VIDEO_CODEC_VP8;
> +		break;
>  	case V4L2_PIX_FMT_VP9:
>  		codec = HFI_VIDEO_CODEC_VP9;
>  		break;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> index 699f22cc7255..07d128fe96ee 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> @@ -14,6 +14,7 @@
>  #define HFI_SESSION_TYPE_DEC				2
>  
>  #define HFI_VIDEO_CODEC_H264				0x00000002
> +#define HFI_VIDEO_CODEC_VP8				0x00001000
>  #define HFI_VIDEO_CODEC_HEVC				0x00002000
>  #define HFI_VIDEO_CODEC_VP9				0x00004000
>  
> @@ -61,6 +62,11 @@
>  #define HFI_HEVC_LEVEL_61				0x00000800
>  #define HFI_HEVC_LEVEL_62				0x00001000
>  
> +#define HFI_VPX_LEVEL_VERSION_0				0x00000001
> +#define HFI_VPX_LEVEL_VERSION_1				0x00000002
> +#define HFI_VPX_LEVEL_VERSION_2				0x00000004
> +#define HFI_VPX_LEVEL_VERSION_3				0x00000008
> +
>  #define HFI_ERR_NONE					0x0
>  
>  #define HFI_CMD_SYS_INIT				0x10001
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index a1167ce524ff..88d625589eab 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -12,6 +12,41 @@
>  #include "iris_vdec.h"
>  #include "iris_vpu_buffer.h"
>  
> +static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
> +					       u32 hfi_profile, u32 hfi_level)
> +{
> +	struct v4l2_ctrl *ctrl;
> +	u32 profile_id = 0;
> +	int profile = -1;
> +
> +	switch (inst->codec) {
> +	case V4L2_PIX_FMT_VP8:
> +		/* the firmware reports the VP8 version as the level */
> +		profile_id = V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
> +		switch (hfi_level) {
> +		case HFI_VPX_LEVEL_VERSION_0:
> +			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_0;
> +			break;
> +		case HFI_VPX_LEVEL_VERSION_1:
> +			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_1;
> +			break;
> +		case HFI_VPX_LEVEL_VERSION_2:
> +			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_2;
> +			break;
> +		case HFI_VPX_LEVEL_VERSION_3:
> +			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_3;
> +			break;
> +		}
> +		break;
> +	default:
> +		return;
> +	}
> +
> +	ctrl = v4l2_ctrl_find(&inst->ctrl_handler, profile_id);
> +	if (ctrl && profile >= 0)
> +		v4l2_ctrl_s_ctrl(ctrl, profile);
> +}
> +
>  static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  					      struct hfi_msg_event_notify_pkt *pkt)
>  {
> @@ -161,6 +196,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	if (ctrl)
>  		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
>  
> +	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
>  
>  	if (event.bit_depth || !event.pic_struct) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 47bca539d50d..13f94af2a9d9 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -131,6 +131,7 @@ enum platform_inst_fw_cap_type {
>  	PROFILE_H264 = 1,
>  	PROFILE_HEVC,
>  	PROFILE_VP9,
> +	PROFILE_VP8,
>  	LEVEL_H264,
>  	LEVEL_HEVC,
>  	LEVEL_VP9,
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index a8170e5fa9e6..8d5692c82afb 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -293,6 +293,11 @@ static u32 hfi_buffer_persist_vp9d(void)
>  		HDR10_HIST_EXTRADATA_SIZE;
>  }
>  
> +static u32 hfi_buffer_persist_vp8d(void)
> +{
> +	return ALIGN(VP8_NUM_PROBABILITY_TABLE_BUF * VP8_PROB_TABLE_SIZE, DMA_ALIGNMENT);
> +}
> +
>  static u32 hfi_buffer_persist_vp9d_ar50lt(void)
>  {
>  	return ALIGN(VP9_NUM_PROBABILITY_TABLE_BUF * VP9_PROB_TABLE_SIZE, DMA_ALIGNMENT) +
> @@ -715,6 +720,60 @@ u32 hfi_buffer_line_vp9d(u32 frame_width, u32 frame_height, u32 _yuv_bufcount_mi
>  	return _lb_size + vpss_lb_size + 4096;
>  }
>  
> +static inline
> +u32 size_vp8d_lb_fe_top_data(u32 frame_width, u32 frame_height)
> +{
> +	return (ALIGN(frame_width, 16) + 8) * 10 * 2;
> +}
> +
> +static inline
> +u32 size_vp8d_lb_pe_top_data(u32 frame_width, u32 frame_height)
> +{
> +	return (ALIGN(frame_width, 16) >> 4) * 64;
> +}
> +
> +static inline
> +u32 size_vp8d_lb_vsp_top(u32 frame_width, u32 frame_height)
> +{
> +	return ((ALIGN(frame_width, 16) >> 4) * 64 / 2) + 256;
> +}
> +
> +static inline
> +u32 hfi_iris_vp8d_lb_size(u32 frame_width, u32 frame_height, u32 num_vpp_pipes)
> +{
> +	return ALIGN(size_vpxd_lb_fe_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
> +		num_vpp_pipes +
> +		ALIGN(size_vpxd_lb_se_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
> +		num_vpp_pipes +
> +		ALIGN(size_vp8d_lb_vsp_top(frame_width, frame_height), DMA_ALIGNMENT) +
> +		ALIGN(size_vpxd_lb_fe_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
> +		2 * ALIGN(size_vpxd_lb_recon_dma_metadata_wr(frame_width, frame_height),
> +			  DMA_ALIGNMENT) +
> +		ALIGN(size_vpxd_lb_se_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
> +		ALIGN(size_vp8d_lb_pe_top_data(frame_width, frame_height), DMA_ALIGNMENT) +
> +		ALIGN(size_vp8d_lb_fe_top_data(frame_width, frame_height), DMA_ALIGNMENT);
> +}
> +
> +static inline
> +u32 hfi_buffer_line_vp8d(u32 frame_width, u32 frame_height, bool is_opb, u32 num_vpp_pipes)
> +{
> +	u32 vpss_lb_size = 0;
> +	u32 _lb_size;
> +
> +	_lb_size = hfi_iris_vp8d_lb_size(frame_width, frame_height, num_vpp_pipes);
> +
> +	if (is_opb)
> +		vpss_lb_size = size_vpss_lb(frame_width, frame_height);
> +
> +	return _lb_size + vpss_lb_size;
> +}
> +
> +static inline
> +u32 hfi_iris_vp8d_comv_size(u32 frame_width, u32 frame_height)
> +{
> +	return DIV_ROUND_UP(frame_width, 16) * DIV_ROUND_UP(frame_height, 16) * 8 * 2;
> +}
> +
>  static u32 hfi_buffer_line_h264d(u32 frame_width, u32 frame_height,
>  				 bool is_opb, u32 num_vpp_pipes)
>  {
> @@ -943,6 +1002,8 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
>  		return hfi_buffer_bin_h265d(width, height, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_VP9)
>  		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
> +	else if (inst->codec == V4L2_PIX_FMT_VP8)
> +		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_AV1)
>  		return hfi_buffer_bin_av1d(width, height, num_vpp_pipes);
>  
> @@ -976,6 +1037,8 @@ static u32 iris_vpu_dec_comv_size(struct iris_inst *inst)
>  		return hfi_buffer_comv_h264d(width, height, num_comv);
>  	else if (inst->codec == V4L2_PIX_FMT_HEVC)
>  		return hfi_buffer_comv_h265d(width, height, num_comv);
> +	else if (inst->codec == V4L2_PIX_FMT_VP8)
> +		return hfi_iris_vp8d_comv_size(width, height);
>  
>  	return 0;
>  }
> @@ -1014,6 +1077,8 @@ static u32 iris_vpu_dec_persist_size(struct iris_inst *inst)
>  		return hfi_buffer_persist_h265d(0);
>  	else if (inst->codec == V4L2_PIX_FMT_VP9)
>  		return hfi_buffer_persist_vp9d();
> +	else if (inst->codec == V4L2_PIX_FMT_VP8)
> +		return hfi_buffer_persist_vp8d();
>  	else if (inst->codec == V4L2_PIX_FMT_AV1) {
>  		caps = inst->core->iris_platform_data->inst_caps;
>  		if (inst->fw_caps[DRAP].value)
> @@ -1094,6 +1159,8 @@ static u32 iris_vpu_dec_line_size(struct iris_inst *inst)
>  	else if (inst->codec == V4L2_PIX_FMT_VP9)
>  		return hfi_buffer_line_vp9d(width, height, out_min_count, is_opb,
>  			num_vpp_pipes);
> +	else if (inst->codec == V4L2_PIX_FMT_VP8)
> +		return hfi_buffer_line_vp8d(width, height, is_opb, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_AV1)
>  		return hfi_buffer_line_av1d(width, height, is_opb, num_vpp_pipes);
>  
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> index 2085e316a6bd..684b459c0cad 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> @@ -66,6 +66,9 @@ struct iris_inst;
>  #define MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE_AR50LT (32 / 8)
>  #define VP9_UDC_HEADER_BUF_SIZE	(3 * 128)
>  
> +#define VP8_NUM_PROBABILITY_TABLE_BUF (5 + 1)
> +#define VP8_PROB_TABLE_SIZE (3840)
> +
>  #define SIZE_SEI_USERDATA			4096
>  #define SIZE_DOLBY_RPU_METADATA (41 * 1024)
>  #define H264_CABAC_HDR_RATIO_HD_TOT	1
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
