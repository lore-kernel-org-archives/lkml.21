Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630438;
	b=WIZw1/0jnjtpOVt3N0Fe2RceQtHvOX2eXvgh6BRp20fo4o37KTPE9kcFn/KQOkEKhTrL
	 JTq2Uez499ncRLN6lbKA/dHWjcbv3xKLGDwDF5dSGnotvSClNHCYkL9o2yrRGyQ5cGWb3
	 S3phkOoObW8WPVhV7P8vwHypaLjQ5A2OHSj/vKBo7fScxNkt1hDgcdIPsKVktIQfbwl5T
	 Tb3UpwWSomS1gN9IIfb65fABFSajsZCA1DDD1EVLw993sO6xBym8nz05YKqq0QhVPLdfM
	 AgPr/0+fX84M82KKbeTkPkdvmRNM/4XULIP2iCOxiJZVfZ3pll/yDSImzFIfKgF9j7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=;
	b=M/FC7vZKqL+2m2H7o8mv2y/14eeglvivd4ifnP9IuiOtah8ykS5pzCbichvjbgjPblR3
	 4x+F31nw5MCLQhaeYO0h0f6KUcAHt0+Hj190xf4udCStDbzGluNTWVgGPbHNDdQOO2R2U
	 B4ROD7L+ZBG+qR67GWd9FucBj68mGDkBl6r2k6UGyfqGDYt4NeOj29LfwZebdBYJ1AKoH
	 YBVzVVyVu+ArrXlFlkY6yaw0UkNWr5A/hw89l2AwnxJF6KRcbShZkn2Nymo45lmlxHODr
	 CNtEAG+PRZCzPgd2WTgzAqi5lmfcS7aQFJbE71X/ou8zVTqmRRdZQH8zpduWOjKQgSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YkiMJNFR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i+yUlZEB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED0E606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED0E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YkiMJNFR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i+yUlZEB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kR1J333850
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 08:00:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=; b=YkiMJNFRKhs//YRA
	NVHfl1Bmz6Qzx+Hlnu07caYkj45A5fqxXEA0eYi84rh3S+KlXTNJ/SjkxWMwBHgc
	IPZ3kr9+anUCfl6fTiPZzJz7pUSIwKEj5Xb8Bp0fMs0hQ73WWwXTzd00SXwp0OnE
	RyY+n8dlnobz9aNXWtD+Q0c08qugUC9QLGL8e93p3hWWTW0uzRS/fRIZ8HzODpae
	15ku937vew4BhEnTLUU+FU2QGxQAzEveZi4GlI2l49RDwvYvj5uFXzQN9V96cAco
	7R+O89+swxkAWKsdwvWqr3ZF4jQuyK67NaduTPw1yJSIvHkU0MoR82JBiyVxujFE
	gKyvMg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gf0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:00:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04053e460so29032855ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630436; x=1797235236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=;
        b=i+yUlZEBMLlT+UDuxi9RpF/YppF6jyS42aIe/zXYuWO6tns6IAwZieHpNq0o7lUy4U
         zgnqiDBBpLDvFWCgOPkrI1tuE/eYd3r4V27H2JT3uZb8SR/nmbgnDt4+3hPkhq9dxXSg
         qCjzlsXFLTqZOna5qnPHJb+vA+oHdC46CSXm0MFTpc9EKt5BKU9Gq5fGXvOBwGPozojy
         izT+EeEw1WAxabU+dAiTCiZn2rmV6Fwe++3l9v7nVxaee5jPLVjwrHGw1HDygkWUnWmQ
         zelB9ia7KEHGifvxnLC9PzRFM7AQuO3dwYEgxkd1MeiDT04zUP+Q/Zdh2sw8eqmtHgKL
         AZZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630436; x=1797235236;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=;
        b=mZmvnam6BxTTH5anJGwGLjOr3RQGvKZ1keuOwDwc8fYLDlD9HRfOaQBRF22EpfdJ9V
         X7jjgHk33RMRCwAQ/pPjPktynCaj6j2VB2T3ugeoLRw0sY+WnRJgxEiOAe7K3yqScCWN
         uW3+1oO74ID8qswxUQdeMkSFKGQDCwe6n5ZKNOob1BfjxmqPqduTbVnafRG+WB5mzuz6
         9lZXz88dWZ24bVlcX+63Nahpk/ayiNI39VXeXSkxXzQX2ur1u5Ep0Qi0p67klvL35G1f
         +32USSozb2Y3796UOT9AFXVxYlPhwNmKv5p4vM3yI9G7cFoN8b11dF1qaHjKQHhRBOPT
         cvLg==
X-Forwarded-Encrypted: i=1; AL+hErG8SVTfvAv8gwwOoHkg37AIwwPUiJk7tf7uiiKF8N7PkqoQFcM5FGszfWTQprEYNJdTNxg89PTN+IiXemo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+eTh45A5Rl5OA4UoGaF7qmF2G6xrw7m19c4AhcrBlEb4nDUoI
	uwYgw5rHb7/VQbS+UUMHAEdOMGTC+VrN/nvd1+TfSfzL/id8gbBiyEjeLSv9EnCibmeYHM0lFC9
	1h677QmkCx+QQTZ2uH4lFKQkNanYos0zvjR+eOD9VmAC79BaHTVlowCk/Ok/pQ6g/sKM=
X-Gm-Gg: AZFdTZdYhpnXUHeeen9qC5WxyAZ/WcuHERgTqg6KFjWCQdXg/FOUQV8ol4+oMeowc83
	8Cmd6vbCRxATVQIg8ZOp/Ptgccx/BSq36kTgSZVUE2g9cfzlw+sP55B4FCnjAJNGtPJ+5N021M/
	hi2qw2tLhnXUgriKVudZWFP1+fm1UwOf/YwWaKtO+lr/uen2IQ1y+FCv80ZoRYJqPd+i2P/WZV8
	OcbS3OVHPcuXcpGzrggUTTZ2X0pbIIImg6aoMYzaATN2emKfG9RGq/l3wiDVQe6C5pf90tOYX9i
	T4hD8AQiwGYuabsUIkauVZhmPJuH2hqkcYKwCG9NDIzPb9VMk1ttDKebrb80GofsxzrKpiElFp1
	FUqRs3InzcrCZbVeaT/mSAbvQP+5yPXWfWzBIjmnyDNYz/BuEqr6Mu1kdY4Z+U/vLMW2Ng/AzlZ
	iZ4VA=
X-Received: by 2002:a17:902:e844:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f1b9ffe454mr98599635ad.5.1796630435042;
        Mon, 07 Dec 2026 00:00:35 -0800 (PST)
X-Received: by 2002:a17:902:e844:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f1b9ffe454mr98599375ad.5.1796630434439;
        Mon, 07 Dec 2026 00:00:34 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm43519425ad.62.2026.12.07.00.00.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:00:34 -0800 (PST)
Message-ID: <46cf4201-3be1-498d-ac20-97861fab5168@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:30:29 +0530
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
Subject: Re: [PATCH v2 07/13] media: iris: support read-only controls
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-7-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-7-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXzUbq/Mjs7UOd
 MV4gtLbDwMB0L6rIPgDUxhxQtPl2T8wpiXXf92pfOmTCNgw3e3KT190QJLcTnb/hJABkf7s1bMC
 wp3suqNeWxognsYcqxYAOLWJNHvIZp4B9IZAL2PsPvRno2aMfL2R2g7NchkYBr4s7POJyl1snMV
 B1q0DO1mlQl9+HU59gJgx58vh1XjNCbkv85AP4/TxHdNioxWtvlhealhhYE1AWiUDw+0VZuwm6p
 /yT9bHid5KzYitbIxyuvxM8LlcBMh/+AX5oUAKnwSw5vdJjpstv4soOf4BtvHtOxiV+jtqYUGmq
 Fg5F2sVVQhG7n1uwLeVkR0GFDhQb8tWcm7Iln5+aFQ4A0wsS5hXJ/VhknmLHqH5DVhiDLxmMod6
 ErTHzO/iwawyG3RlDHb3kbs02+POoaBjdBPfcPea6yQiURywq6bx9oh0gQlpNlcRu+WTUxj/XQC
 LU4/qG3cF130oOrQwoQ==
X-Proofpoint-ORIG-GUID: dypU3JN9B_lD9Eise5LZAUCr7aWU9w5D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX+BFG4mYSfaXK
 C/4C8D7DF9s8voTKAVJ5D2AS0OXRSc64mxS9IDGV3jzXloxcbuYdVM+kBP5BkPo4ZvBhtvaCLJJ
 XZlxFHO216SKj3Bo7efb2+VRpM6rzyY=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b1667a4 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=T4tYPzcr2Ve8-DVbrlEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: dypU3JN9B_lD9Eise5LZAUCr7aWU9w5D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> Some decoder controls describe the bitstream rather than configure the
> decoder, for example the profile and level of the stream being decoded.
> Userspace cannot meaningfully set them, and the driver needs to update
> them from the parameters reported by the firmware.
> 
> Add a CAP_FLAG_READ_ONLY capability flag that marks the V4L2 control
> read-only. The V4L2 core already rejects writes from userspace to such
> controls, so the only updates reaching the s_ctrl handler come from the
> driver itself: store the value without the streaming-state checks that
> apply to client-set controls, and without marking it as set by the client.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c           | 8 ++++++++
>  drivers/media/platform/qcom/iris/iris_platform_common.h | 1 +
>  2 files changed, 9 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index 4f2633bbb49f..f1903e028ea8 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -331,6 +331,11 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
>  	if (!iris_valid_cap_id(cap_id))
>  		return -EINVAL;
>  
> +	if (ctrl->flags & V4L2_CTRL_FLAG_READ_ONLY) {
> +		inst->fw_caps[cap_id].value = ctrl->val;
> +		return 0;
> +	}
> +
>  	q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
>  	if (vb2_is_streaming(q) &&
>  	    (!(inst->fw_caps[cap_id].flags & CAP_FLAG_DYNAMIC_ALLOWED)))
> @@ -406,6 +411,9 @@ int iris_ctrls_init(struct iris_inst *inst)
>  			goto error;
>  		}
>  
> +		if (cap[idx].flags & CAP_FLAG_READ_ONLY)
> +			ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
> +
>  		ctrl_idx++;
>  	}
>  
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 30cfa3d793b2..47bca539d50d 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -223,6 +223,7 @@ enum platform_inst_fw_cap_flags {
>  	CAP_FLAG_CLIENT_SET		= BIT(4),
>  	CAP_FLAG_BITMASK		= BIT(5),
>  	CAP_FLAG_VOLATILE		= BIT(6),
> +	CAP_FLAG_READ_ONLY		= BIT(7),
>  };
>  
>  struct platform_inst_fw_cap {
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
