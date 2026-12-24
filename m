Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104793;
	b=mFLRQSeVv+jR0+H5NEdYm0jgMNwAitXjm6T+W/HmyT2fUcjMVN/Uw92Q2EUWE7L9e9wS
	 4wUB6Yp1WdbQEHWm637FWNlgosvrk5rZXtso2bzO4Ei94O6Qq8rk4ux48E34Gu1KkkIyR
	 jHeAumQoCFsjNqFza7nYfD6jZs9vvDeT0rGjs43NuJxXotQutT51gefIDhL2J/FMBY/e8
	 TC+5B6JLrA9r2dJLlQmAf4w7RFwWmlAVzSiFOdE/Hb6+ohWnHSa/YMSDYGT/qLB2l5Gks
	 HVRf2LfsqCBF2MFRSf4IGr++81J624JmdBds5wP/JPMT0gRwuOrbwZfSOR8tiYMnBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F0dkwFg/IW31oHg0i6Ue3814wp7wSJD69eXVVYrYqj8=;
	b=wUFFqEo2f+w+tkynU38md0vV0dOYmvfi3zJmjHXRIrW93h0m21rS6dbPBNk2z9V0aPRU
	 e4vzQsp8qeB5MIbDLzjrmblkn95z6gdhyJqDPOVar6SFtmkpq82hjzQn6LxzBEnDgKQCp
	 wnCUVX9X7QVJtP+ctfXsA+BPZuWcJm93UTJRBAq18L2t17pChSaZCWXlBeUfZAQo+AcJ6
	 CoOw31spC6/6vlXFH+DHJLdxQWg3ScG1A8mtOCscRjSCFv9ONvWptE53CenDx5IuzRVFE
	 ocLNGQGrpMVCMgMBxo+ZFbXRJU1Bp10feKhpY//dRMgZNyShP75eZFiODjoVArGMj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7fS8xQr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsLOEku+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BEA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7fS8xQr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsLOEku+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93fjF143086
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:33:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F0dkwFg/IW31oHg0i6Ue3814wp7wSJD69eXVVYrYqj8=; b=C7fS8xQrdQGs8Bne
	iJwBWDH0yeHD1SXzZMjC8fZPALheYwG8vDydqYapqasdIWx21kR6ctaPIlxo9H0h
	kgwGRhLhgtZ1VNPG3CdV7c1gbZlt/vKrrnwqP7SqPunHQFioeOB4m/nTwQUaW+CJ
	USyjKw3B/RaOCFGad3osNoXdhv7MjHXQLsHZs1+RX70B1Wh/y27oW5DEIpbaBn+y
	HwISHELgFJk8kv+tpDF1eWWFQ4zxao576kxOkQQE6QHb7Om5TL+7EUcosL8CjuP1
	C7N1DxWkUzA+KXm9tUUQkZywpWnFkiANajPls08Lhz0bE1+3KWPIcRAT+N4mdvG7
	DpV3Wg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2j6d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:33:11 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so24469635ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798104790; x=1798709590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F0dkwFg/IW31oHg0i6Ue3814wp7wSJD69eXVVYrYqj8=;
        b=gsLOEku+xVbqRRIoBCZQBQfSD+xxYgzMRsQQvGjxCCVN6iao3azl/mylb/x3+GCDqZ
         qUmv4fq8T8iyWDTuQhA95CzLw+EbamR7aR3gNFArowOFwpdf7O3uwxvj7uvELdHFz3H5
         K5gyxualKvUiEPG+BiPYtormgjxKs1x0AyJSiu+1/BnaKD3WIm9UMbQtrQdyjjf729CR
         6v3zyDbsQ+2302oZ1ARC/39PU/2544N9P57UY9GKp1DWFMbHDZOBlJ+nw++W/BoDimuQ
         95WNZT6hOsA9WyxVQtYAp2SsGCZqpul2Zv9RuMUcETs82GGOqhOrbBXIO/s9QB3CSFCH
         GMDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104790; x=1798709590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F0dkwFg/IW31oHg0i6Ue3814wp7wSJD69eXVVYrYqj8=;
        b=LI2Lz7Xyk6e0GPkvjoSle5xtfEWXN5D1iFAmaYeBJ6CZDesZwKm1gVkP9eJEWaJ2X+
         hrI5q5vFnCet6y8RO4ten55H6PAQe5oxQvDFbbvhp+QHv/kLJmurYITTSM11vGLXm9qm
         ItGUsljwvixOIN7pnNO9m0VZnLlCV1Hvk7N9eTUyHGdC5+J1iQrrh/YoqOpVNcZyBWAP
         XPmiu8XXHtLV0Z8EE+hNZritMerE0b1UDGts7dOTNjbVQd+cd7tBjOmFaFMuVkdw/m0p
         FHc+lKoInniL3OL/s6jsQzJb5OahPxTQU3bOVIB4X/jXV96j2SQFtmup+RHZsCcjKiwe
         zF2g==
X-Gm-Message-State: AB4q+uF04PNsVAcl4o/Brm8P8+tybQsGhE4VElhQUGpGx3+2aHZuekDE
	KrI2chEuh3AQ4j/x8FxlQMkJDiXU+5SJYZnpojSvpv/z5Wl5qF9lOuu4R7Rgv78bbYAAPHCE+8M
	FuWxR2vADFmq8YLtbPljHVy0rWaLrEowx1sZiJW4PdyCNYyAoV286Hyd5iRsaj61vu4g=
X-Gm-Gg: AZFdTZf73WkgRFAUofKbC3Naja1sqtk/0VQKgnZnqL7Y7fU3aEf55IHlEsbiBHqAuan
	ByPJmq0t+VZXEnbgd59ZnvebOcYJMJZ0iZoaULFtbgfZBgvj870NOnBXxp/psM/XSdPaAfJ2oqN
	7K4VK9Xq7Kl9OytlJ/drB5EAildvLpXrBOP/XrB9ft0DQNlZrCauuZXxzBnC1moTFn/fRH+rDAW
	3+/9B+VjtW729RNR6fN+55dXsO+go0PQvUR2qAeJnuAo9wvs7L/UIW1TS7dBYUMP8jYw0iT06zh
	SEBcAKF+HbV8n8vl54kaEEII+hMDt41hP0LoktXz27THi0lyZAuSFJxEh3Y2BnR98ii1ufrO4pK
	nwauh11k8LKHUPZc0opC2CkbJ6+R+8fJyqZmFMtdojMmRxUMikKuMFVOipuUJGDjJBbTwvtbxFS
	GsE0CMpPazqPRz
X-Received: by 2002:a17:903:234e:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f7723f3afemr66009315ad.71.1798104790046;
        Thu, 24 Dec 2026 01:33:10 -0800 (PST)
X-Received: by 2002:a17:903:234e:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f7723f3afemr66009015ad.71.1798104789467;
        Thu, 24 Dec 2026 01:33:09 -0800 (PST)
Received: from [192.168.0.6] ([183.82.187.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm41734685ad.33.2026.12.24.01.33.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:33:09 -0800 (PST)
Message-ID: <bc5a282d-eeec-4ed0-ae86-6ba66bfd8a6f@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:03:04 +0530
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
Subject: Re: [PATCH] media: venus: drop platforms handled by the iris driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfXztLhwTIebz8g
 ppApjOE5+KFVzeTwOPV1kskPxCeaa3NZ2hHFyEI0ySrc/rU9ebcsdLRGaQLKVslZTvnSVfdEjgh
 PR9ZnDAUx+ja7CbGXd7E5yt/bH/MvXGJVnUOuEHUpBKX6Oy3S83HaSC66gx+ymYUpy67Pzq6/lG
 1NuQTS2k0qn2aQNtom4UBGFDRNx1yjph9Q5mudL0lXPu8fksUkiYp/Dl+xvMGEfVCnU7Uiravci
 3OmQQT61th5HdHmLIL6FECpfdUCUoQ6zry2Q4utOUU0GcUgEwcfIf3nXidMJlHLx3kouGxTnyj7
 k6tmF4Ot56FryawmNobDxwEiCDKH9pw4wqWrFpK3clUeP4gfVsSp5lA///LM6j+aEIozNJ41u7l
 HpZgNexRVWvlVBDKhOJ+ojn5xkAVph4UByQli/1bRnzJUMD1vpSKzfr4GmYGTGWNsZ2swzN1d25
 KvFJgqXuVWhosV0B5hQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfX4Kew2PM4C9lq
 B+cgx2JU0WdzVXwayKI2Idd58KdqPUr/9I8uzQ0r4TI2UrvhTow3+yZvdNDstS6GuajEZPWENkO
 N3WFoa3ZGkUmt8UgjsntZae5FPchnPU=
X-Proofpoint-GUID: R0hODZi-VfVTjNQ2VPqOQuFVADWzMItB
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2ce6d7 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Kw8OHdQ2vmpEK0yXMDyT3g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=bYSQy1lsrtOVeKe_M48A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: R0hODZi-VfVTjNQ2VPqOQuFVADWzMItB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240037

On 12/18/2026 5:33 AM, Dmitry Baryshkov wrote:
> SM8250 and SC7280 (Iris 2.x, HFI 6xx) and QCM2290 (AR50_LITE) are
> supported by the iris driver, the venus driver binds to them only if
> iris is disabled. Keeping them in venus means keeping a large set of
> special cases for the HFI 6xx and AR50_LITE cores, which are not used
> by any other platform: separate register layouts and reset sequences,
> platform buffer size calculations, UBWC configuration and the minimum
> firmware version check.
> 
> Complete the migration and drop support for these platforms from the
> venus driver together with the code that only they used.
> 
> The constant quality bitrate mode goes away too. The quality value was
> passed using the HEIC frame quality property, which only HFI 6xx knew
> about. On other HFI versions selecting CQ with a non-zero quality made
> the encoder fail to start with -EINVAL.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/venus/Makefile         |    3 +-
>  drivers/media/platform/qcom/venus/core.c           |  220 +---
>  drivers/media/platform/qcom/venus/core.h           |   49 -
>  drivers/media/platform/qcom/venus/firmware.c       |   74 +-
>  drivers/media/platform/qcom/venus/firmware.h       |    2 -
>  drivers/media/platform/qcom/venus/helpers.c        |  104 +-
>  drivers/media/platform/qcom/venus/helpers.h        |    1 -
>  drivers/media/platform/qcom/venus/hfi.h            |    1 -
>  drivers/media/platform/qcom/venus/hfi_cmds.c       |   67 +-
>  drivers/media/platform/qcom/venus/hfi_cmds.h       |    1 -
>  drivers/media/platform/qcom/venus/hfi_helper.h     |   50 +-
>  drivers/media/platform/qcom/venus/hfi_msgs.c       |   18 +-
>  drivers/media/platform/qcom/venus/hfi_plat_bufs.h  |   41 -
>  .../media/platform/qcom/venus/hfi_plat_bufs_v6.c   | 1334 --------------------
>  drivers/media/platform/qcom/venus/hfi_platform.c   |    2 -
>  drivers/media/platform/qcom/venus/hfi_platform.h   |    4 -
>  .../media/platform/qcom/venus/hfi_platform_v4.c    |  140 +-
>  .../media/platform/qcom/venus/hfi_platform_v6.c    |  347 -----
>  drivers/media/platform/qcom/venus/hfi_venus.c      |  123 +-
>  drivers/media/platform/qcom/venus/hfi_venus_io.h   |   40 -
>  drivers/media/platform/qcom/venus/pm_helpers.c     |   25 -
>  drivers/media/platform/qcom/venus/vdec.c           |   70 +-
>  drivers/media/platform/qcom/venus/venc.c           |   15 +-
>  drivers/media/platform/qcom/venus/venc_ctrls.c     |   11 +-
>  24 files changed, 61 insertions(+), 2681 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/venus/Makefile b/drivers/media/platform/qcom/venus/Makefile
> index 91ee6be10292..ea532fbd7db5 100644
> --- a/drivers/media/platform/qcom/venus/Makefile
> +++ b/drivers/media/platform/qcom/venus/Makefile
> @@ -4,8 +4,7 @@
>  venus-core-objs += core.o helpers.o firmware.o \
>  		   hfi_venus.o hfi_msgs.o hfi_cmds.o hfi.o \
>  		   hfi_parser.o pm_helpers.o dbgfs.o \
> -		   hfi_platform.o hfi_platform_v4.o \
> -		   hfi_platform_v6.o hfi_plat_bufs_v6.o \
> +		   hfi_platform.o hfi_platform_v4.o
>  
>  venus-dec-objs += vdec.o vdec_ctrls.o
>  venus-enc-objs += venc.o venc_ctrls.o
>  MODULE_DEVICE_TABLE(of, venus_dt_match);
> diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
> index 59eee3dd9e06..d57d4a00f1fd 100644
> --- a/drivers/media/platform/qcom/venus/helpers.c
> +++ b/drivers/media/platform/qcom/venus/helpers.c
> @@ -329,24 +329,13 @@ static const unsigned int intbuf_types_4xx[] = {
>  	HFI_BUFFER_INTERNAL_PERSIST_1,
>  };
>  
> -static const unsigned int intbuf_types_6xx[] = {
> -	HFI_BUFFER_INTERNAL_SCRATCH(HFI_VERSION_6XX),
> -	HFI_BUFFER_INTERNAL_SCRATCH_1(HFI_VERSION_6XX),
> -	HFI_BUFFER_INTERNAL_SCRATCH_2(HFI_VERSION_6XX),
> -	HFI_BUFFER_INTERNAL_PERSIST,
> -	HFI_BUFFER_INTERNAL_PERSIST_1,
> -};
> -
>  int venus_helper_intbufs_alloc(struct venus_inst *inst)
>  {
>  	const unsigned int *intbuf;
>  	size_t arr_sz, i;
>  	int ret;
>  
> -	if (IS_V6(inst->core)) {
> -		arr_sz = ARRAY_SIZE(intbuf_types_6xx);
> -		intbuf = intbuf_types_6xx;
> -	} else if (IS_V4(inst->core)) {
> +	if (IS_V4(inst->core)) {
>  		arr_sz = ARRAY_SIZE(intbuf_types_4xx);
>  		intbuf = intbuf_types_4xx;
>  	} else {
> @@ -544,7 +533,7 @@ static bool is_dynamic_bufmode(struct venus_inst *inst)
>  	 * v4 doesn't send BUFFER_ALLOC_MODE_SUPPORTED property and supports
>  	 * dynamic buffer mode by default for HFI_BUFFER_OUTPUT/OUTPUT2.
>  	 */
> -	if (IS_V4(core) || IS_V6(core))
> +	if (IS_V4(core))
>  		return true;
>  
>  	caps = venus_caps_by_codec(core, inst->hfi_codec, inst->session_type);
> @@ -616,75 +605,16 @@ static u32 to_hfi_raw_fmt(u32 v4l2_fmt)
>  	return 0;
>  }
>  
> -static int platform_get_bufreq(struct venus_inst *inst, u32 buftype,
> -			       struct hfi_buffer_requirements *req)
> -{
> -	enum hfi_version version = inst->core->res->hfi_version;
> -	const struct hfi_platform *hfi_plat;
> -	struct hfi_plat_buffers_params params;
> -	bool is_dec = inst->session_type == VIDC_SESSION_TYPE_DEC;
> -	struct venc_controls *enc_ctr = &inst->controls.enc;
> -
> -	hfi_plat = hfi_platform_get(version);
> -
> -	if (!hfi_plat || !hfi_plat->bufreq)
> -		return -EINVAL;
> -
> -	params.version = version;
> -	params.num_vpp_pipes = inst->core->res->num_vpp_pipes;
> -
> -	if (is_dec) {
> -		params.width = inst->width;
> -		params.height = inst->height;
> -		params.out_width = inst->out_width;
> -		params.out_height = inst->out_height;
> -		params.codec = inst->fmt_out->pixfmt;
> -		params.hfi_color_fmt = to_hfi_raw_fmt(inst->fmt_cap->pixfmt);
> -		params.dec.max_mbs_per_frame = mbs_per_frame_max(inst);
> -		params.dec.buffer_size_limit = 0;
> -		params.dec.is_secondary_output =
> -			inst->opb_buftype == HFI_BUFFER_OUTPUT2;
> -		if (params.dec.is_secondary_output)
> -			params.hfi_dpb_color_fmt = inst->dpb_fmt;
> -		params.dec.is_interlaced =
> -			inst->pic_struct != HFI_INTERLACE_FRAME_PROGRESSIVE;
> -	} else {
> -		params.width = inst->out_width;
> -		params.height = inst->out_height;
> -		params.codec = inst->fmt_cap->pixfmt;
> -		params.hfi_color_fmt = to_hfi_raw_fmt(inst->fmt_out->pixfmt);
> -		params.enc.work_mode = VIDC_WORK_MODE_2;
> -		params.enc.rc_type = HFI_RATE_CONTROL_OFF;
> -		if (enc_ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CQ)
> -			params.enc.rc_type = HFI_RATE_CONTROL_CQ;
> -		params.enc.num_b_frames = enc_ctr->num_b_frames;
> -		params.enc.is_tenbit = inst->bit_depth == VIDC_BITDEPTH_10;
> -	}
> -
> -	return hfi_plat->bufreq(&params, inst->session_type, buftype, req);
> -}
> -
>  int venus_helper_get_bufreq(struct venus_inst *inst, u32 type,
>  			    struct hfi_buffer_requirements *req)
>  {
>  	u32 ptype = HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS;
> -	enum hfi_version ver = inst->core->res->hfi_version;
>  	union hfi_get_property hprop;
>  	unsigned int i;
>  	int ret;
>  
>  	memset(req, 0, sizeof(*req));
>  
> -	if (type == HFI_BUFFER_OUTPUT || type == HFI_BUFFER_OUTPUT2)
> -		hfi_bufreq_set_count_min(req, ver, inst->fw_min_cnt);
> -
> -	ret = platform_get_bufreq(inst, type, req);

After this, hfi_bufreq_set_count_min(), hfi_bufreq_set_hold_count(),
mbs_per_frame_max(), HFI_PROPERTY_SYS_UBWC_CONFIG and
WRAPPER_INTR_MASK_A2HCPU_MASK have no users left. They can be dropped too.

> -	if (!ret) {
> -		if (type == HFI_BUFFER_OUTPUT || type == HFI_BUFFER_OUTPUT2)
> -			inst->fw_min_cnt = hfi_bufreq_get_count_min(req, ver);
> -		return 0;
> -	}
> -
>  	ret = hfi_session_get_property(inst, ptype, &hprop);
>  	if (ret)
>  		return ret;

> diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
> index 3c7c24dd7159..506866627f7b 100644
> --- a/drivers/media/platform/qcom/venus/venc.c
> +++ b/drivers/media/platform/qcom/venus/venc.c
> @@ -827,24 +827,12 @@ static int venc_set_properties(struct venus_inst *inst)
>  	else if (ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CBR)
>  		rate_control = ctr->frame_skip_mode ? HFI_RATE_CONTROL_CBR_VFR :
>  						      HFI_RATE_CONTROL_CBR_CFR;
> -	else if (ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CQ)
> -		rate_control = HFI_RATE_CONTROL_CQ;

With quality 0, CQ was still sent to firmware on HFI 1xx/3xx/4xx, so
this removes CQ from SDM845, SC7180 and older too. Could this be a
separate patch?

>  
>  	ptype = HFI_PROPERTY_PARAM_VENC_RATE_CONTROL;
>  	ret = hfi_session_set_property(inst, ptype, &rate_control);
>  	if (ret)
>  		return ret;
>  


-- 
Best regards,
Gourav

