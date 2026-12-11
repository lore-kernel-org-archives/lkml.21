Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947626;
	b=MEy/t4Dd0QrNavsW9aB0mxeSWWTAe1gjO6ANUrVjpVCLzL/dasCU3fXCqeFh28VVT+jW
	 HZi3PUW0SQA7iwdYa3Zt0i+RZYzfdNmHwgTgwY3wb5/V3dHiIg+Xg5TDHJWKgzFUTTiLt
	 2HPFVdMRaWruiqGF0Z+Nco2MpJQ8uuZPTbm/jMQVHe7+oN/gJV0En4HC+2KyB3ZPIQ/3O
	 YWCkYWqNLjSjsmHKDTJPBoKoF7w2PzXUQKyiOsHfG5L+1u+Hzdu6+iPYtu5QmfFMr9wzC
	 JrX+JTnJvBOV2SpMMYc8sH3y159UppAUueNlkPnfk/GXPXqonhgbFYWqfMkkO1SdYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=;
	b=q6n31XMDvhGL2Ja9KPPmiIsRdhAeCCUn5ECf9oqqlb3eRHMfh3GnsqzSUA12FT77Vl8R
	 IUQSwo8tb5ifBsTW87WP+XGxnaVWH+rPfL8MiI+3Xyi9m69NocSUTf+0EF4o67BOlG2dP
	 oXNNu2LP9XXg6P/mWc1qIO2NKGHrRruj9RshdIzygEQN6eaaKhV7QRBO5nztX2NiB2jY5
	 FfWPW8Yko5pfyw84NJi4W7BXThtwSDco3/5YVcyJNy7/M3Uo7pPb5uwqaC0/Bgq4Qg3je
	 VA42in8XKJG2G4Eo78xKPIbhCLeHTuU7ljcXpYxbYWl0FCO2uXdhVOJNW/L5S9iy5wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8AlDN+d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKXENR1c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9C3606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9C3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8AlDN+d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKXENR1c
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BANcR012175003
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=; b=f8AlDN+dCBEVGLWW
	w3bPkMC4YetvYOjEIXcyGMkp/CnsSetQas4HLUeoc1PWeUhCrH0mmdVSICp7njmR
	1VtKKWnWb22l4wv09sivzQ5eWUnCyWB0HoS6GM5rM0rBX9SW0GBGT9ZyiMRi0a8P
	7re84veyD4Ww4EA3fGkmnis5dldzcmWaGlCs8XSTNSP7s4nxnlMIO3LwdkG+9HfJ
	gtgCYtcRTCPCd1SE/9G5e/fJ8lLVOt9VcyehG971GyZLjogurgvhQAMjMgs+HoLN
	P3b2n/Z2kTLEoIMCfVBP0y/3N2NRar5nPnerZchs9+NU4tIqkGUvuad4QZQ56q0k
	CFUKNg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb82e3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:05 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-339628f2bbaso26302eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947624; x=1797552424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=;
        b=SKXENR1cfcVyqM3peBlZ6+kwoZQMd91Qp51+m6uDeKkNubDrQM/9rPfbfprXTd/Qzs
         gQUujaaZLk9BFNHvYEab8nUi4Ujg+iVHVBspFcvvWNZQxrBq7zxXP22sC8Z9nghSgM+F
         R6b8KGibYNgVRnDeWZaqVWljn7VU0WLVMgPQPqu9zpN7H3Azh9IgSj8lVY/B+NbkueqP
         C+G23sRmRwWirMt/rHVCCiJUbMTErIrwK3gXRnPCXUou3MLTT69GGRydwA6+PCCu6Y17
         1KWIH/W17KjBvqLtIGBjobRPbC55RNikb7VAad8ExfOnjZJDhz5jmpwAiwgbL01RVVH9
         etfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947624; x=1797552424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=;
        b=aLuJJ1jsvz33jQsARlWOZZthDdOBttug0xaAzObirCC4N8vkubGpobg4bI1ULr8cGx
         gF3WNuGpsltbt4JvXet/RVauIPeYXX8n2ZXiE2q7xcvyNOMX4rpV903hmVLh+1juvD+p
         v5OBuvorz36ioLbt1eknsZYb0yqsBFZiIbDzd+DvKhAOj274OZhjQ8Ku58GnzeJZvRRU
         ZUjAg+eCD56mDb+3vGA0iMKBs8AoneOGUzpu736e+Y6qn1jmEm5b+HWgIj5Rg5Im5Zyu
         Nu2mjXq2G4mF6yYspd+myLna81cCCyeyq8muqgbRdAGLomwegLSKH/qlgDbYFrKTbF/L
         hYMw==
X-Forwarded-Encrypted: i=1; AL+hErFZZpHo1EKeDCZL+Mwnr3iqXVoEYMit3PjGeULTRqDJfFDpOB2E1KmHowMtzMhK7eC1nsr0f5+SIv80QM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNMw6uwLFABJ+ccYCqFzEHSmJFbSKCecjUsaFIOsfR+E1ij6XU
	MaPKS9EMWMV+iV/HNBxSTDWrBQtQ4uLFkTrHizbo66WOQNho0WFz6/0djqj1SpofwJ5gyR0JnH9
	HZseuYZn4AMjAQikiniigP1Ugk5BgxcKfNQIk14pZ4OSPOH+Vm+CVKrPxGy+6gWsORbI=
X-Gm-Gg: AZFdTZerq68Odj/YycYc1Qg503oXlNqmoZPaYGACj4PjbhEZ/K9lvsbkEHecc2f09ob
	RzQp1VEdZUGa2+nCQW5jJSc7RDJhN4IEeouMphldKMt1Q0YjYjWRJKLcopExrc0tqHoFRnMz1mh
	SsiZyUOws8vjIRkh7EIIJ1Qv51YoQxfKIYYgQU+4/0gUNvr18Pak6PJANj9SyudhlnB7QJ0QzjQ
	imheMfax/9PN0YbDPeo5JFHncOLPnzlTaMVc7879QMF60365o0RslEHEndJMSd9HgSpSidMiSkT
	aC+N2gdeO6eONGx/WGHgr9ZuJb8tLpkcWCGOvCorqifHX//zkEpV8XgWVXY1ki2EWTEfCKbTZSj
	TG8kms7W7nOSaJuKuj+txbGBzqU2k9CEEwhBsDF1Y5Az/2MnYTsizhCpDxmWQSQQlieyvPUU1hK
	4G8Su+lFcC6LwbMxGZSWgb0x2iZfPrGnQLaLI=
X-Received: by 2002:a05:7301:144c:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389e35d0af1mr974342eec.1.1796947624244;
        Thu, 10 Dec 2026 16:07:04 -0800 (PST)
X-Received: by 2002:a05:7301:144c:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389e35d0af1mr974300eec.1.1796947623668;
        Thu, 10 Dec 2026 16:07:03 -0800 (PST)
Received: from [10.110.98.17] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e44bb067sm1225614eec.3.2026.12.10.16.07.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:07:03 -0800 (PST)
Message-ID: <d09221e9-9190-48f5-b1cb-4fecd3028113@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:07:02 -0800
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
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
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: D8Q-FrypoSOk0Oj_VfKs4h7clR1KnSvr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXw4qGFfaimwED
 G9IRewWCsYLVkaixFE/+BnCdKIDwjqt6jLTXCFlyrVqOAI3sDATPJtOM9j7JWAgiE/y/CGdqTYH
 /S8Y8E9kYqAHq3swF7rD3dl0IjIEHV1dn2X0H4Nyed7EMtB3mrF26CPHSLdjOpZPF9ZIB8SaE6H
 PO1iD2kb+NLmsXj0PHqSTxqseBMXpknRTiSHhPwL2KSZWfyxneJ1Cc3ZjZUWcxTbhvWwDFIKmep
 xG+uk+GIj+XXqHuXiPE5WSZ6XnyOP1fXYCi8XF1Xky14Gktgw9w8tzvX5D7A7DvDqqgMaDA88KB
 QsTMiXrnaITZgpyTQNIEUu3/DxNiWFIr3sSZOwCRwKYZcFpzrPaNnkwDktPx5ccFNtI6UgSlnGx
 DlKOUEaSBs7CSX1GmzhThP+5gGnQBsD2tjLmeP40GffYqFxgQk+LcwR2yTVy8prXTbR/AlKCn/3
 Uv/tjVazzaYHWBA47nA==
X-Proofpoint-GUID: D8Q-FrypoSOk0Oj_VfKs4h7clR1KnSvr
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b3ea9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ybSM81NQoQgaoyN03VQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX4b2JO4cWNwLQ
 I1GFxJFQJsM8jj9P/uumhqTJiGmAxoBOwzpA1EcEGXQhyOl7Pm1flcn7yyYlD492nuSDZhxsADd
 o0s8ij4/I9/3K/ew2S8MFtq5mvP2dmA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000


On 12/3/2026 2:22 AM, Gourav Kumar wrote:
> The decoder instance init uses the format structures right after
> allocating them, without checking for NULL, so a failed allocation
> crashes when a decoder node is opened. The open error paths also leak
> memory. If the instance init fails after the formats were allocated,
> they are not freed. If adding the session fails, the control handler is
> not freed.
>
> Return -ENOMEM when an allocation fails and free the control handler
> and the formats on the error paths, in reverse order of setup. As open
> now frees the formats, drop the free from the encoder instance init so
> they are freed only once.
>
> Cc: stable@vger.kernel.org
> Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
> Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
> Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
>   drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
>   drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
>   3 files changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 0dd33ff447bb0..2c7d173ebd0b8 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
>   
>   	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>   	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
> +		return -ENOMEM;
>   
>   	inst->fw_min_count = 0;
>   
> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
> index 2f2c56bf9122c..0be34d63ea022 100644
> --- a/drivers/media/platform/qcom/iris/iris_venc.c
> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
> @@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
>   
>   	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>   	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> -	if (!inst->fmt_src || !inst->fmt_dst) {
> -		kfree(inst->fmt_src);
> -		kfree(inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
>   		return -ENOMEM;
> -	}
>   
>   	f = inst->fmt_dst;
>   	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index 05aab6e3005d5..b99375d7138cf 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -221,20 +221,21 @@ int iris_open(struct file *filp)
>   	else if (inst->domain == ENCODER)
>   		ret = iris_venc_inst_init(inst);
>   	if (ret)
> -		goto fail_m2m_ctx_release;
> +		goto fail_free_fmt;
>   
>   	ret = iris_add_session(inst);
>   	if (ret)
> -		goto fail_inst_deinit;
> +		goto fail_free_ctrls;
>   
>   	inst->fh.m2m_ctx = inst->m2m_ctx;
>   
>   	return 0;
>   
> -fail_inst_deinit:
> +fail_free_ctrls:
> +	v4l2_ctrl_handler_free(&inst->ctrl_handler);
> +fail_free_fmt:
>   	kfree(inst->fmt_src);
>   	kfree(inst->fmt_dst);
> -fail_m2m_ctx_release:
>   	v4l2_m2m_ctx_release(inst->m2m_ctx);
>   fail_m2m_release:
>   	v4l2_m2m_release(inst->m2m_dev);
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
