Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62D8606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62D8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXUA7Wp4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeCDZiQz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kThg607793
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 07:25:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8OtS4mpt2xUUnTQgV1yWNDlAHUGnG4zCvYiA86/8d5s=; b=SXUA7Wp40RCr3yv7
	wFXjyt/dXfyH83fHbdb9rAZbPOvSaVeEWhKpj8gKwra2c3BOnoWE65khhFEPmY/Q
	hIwRIzqZG2EENwm9+FITIB0vAXBkm3WDrh5xg99OH4hEky3DIRazMX/ANp+N9tr3
	KcMWo8s8WGZTW33QqK4/uqZAsQry1LCMxsHqBA8tPBe5+uXe4lmVlR4XhHWw3Bjj
	Vs9Z6WvBeCP73gsoPrw6gFCmiE5rs3wS4bYbn/CWrzW0Hoj4zocoq6ESkcXPOZf3
	TEjjReku3/yY8edjubbVHLtP6YJyZwwWti9POiIsBTL6NtYa2JTf18HNXYORO+0E
	HE1zMA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjds7u1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:25:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso12266764a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796282703; x=1796887503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8OtS4mpt2xUUnTQgV1yWNDlAHUGnG4zCvYiA86/8d5s=;
        b=IeCDZiQzWEmAmf27XZIm9cALiPByteaI5D3PQga4fB3jyGNH7AaZ6EKF1UGSt4ncOg
         DRRcL8clUHeDc75qZ9Ha4WeIjOVSBCrF6A4+C1u8aZqv8HpaUnoXSIybh1CO8C+EMaTn
         FeAtLH0lsLhpp+piyqoPLSz0fVxa3q71PLxCqVRgTeN9FSiC31nkSHxjVmMsGK1fKGCs
         zd+tGs2Z/VqiO1javrQr1BFBvkI9cKOxHj3OwJBlOQjsZGvc9++j8mRmJQ/ffFPFCvNG
         dxU1hrxy1HuEPQFvrJWCItf+NvjAe5G4IQcXvRrLm7BrfqLAhKBh5k1Pno4QJCWl+1P5
         TpDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282703; x=1796887503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8OtS4mpt2xUUnTQgV1yWNDlAHUGnG4zCvYiA86/8d5s=;
        b=1nmEivlJ+nj8g8C9GsjAcqQtt+CzbAa4iGRwjLWRl+jwT7xmRQeQzYQNf+VMBW4h1r
         i8KYuSh11zH6b8a1V7QnE3sB2UJOu0ogIJFOdQHvGNoM/CZq8of4RV9Uov/LDTfVUbWp
         GQ56MvZpo4mnJX6zgMFZaq4yZeZ4VpYUwWaTlNQwHxnpfWzBQekC4ToCJjGGT3IyJNls
         OJZjssozbTseiXBBX1Z5K8DGFvMXIeWkCkUyTrsj8Dz7CISPWP69/on23yZ1JhZ+OUSb
         Fm01HjhSDVxxC4BYgBHUHd6nnqb81yBW03Webz52z+C2ZT8waBE7gopnUbLL2Psn2AsN
         1sqA==
X-Forwarded-Encrypted: i=1; AL+hErHCQk6eo8s3ZQDX8qtQmMA1GVCyJ2PEM+/I77uHniZa0D8/BPdARGPbu52A16frlyWoBEYNrxg8AsakBis=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xns/xXJulcKrCPMSRSqsSn8nj62zhM1FA7hTcQ0YSjexPk3JM
	hK3BX/MkkvZlI2jmgyt+EbKf0xbE0v7QxkPlyUN33Lkke8xi/+I/hKYpW3Qa9KDykTH3HWj4jyW
	a/gr2lYfbKOqLS2twQBavJCKP17a22xAiuVd9WGHqrptCuERpP9Y1Wl3AHkquw3XMnic=
X-Gm-Gg: AZFdTZcrZ9jqn0GQH/o8JgeM0z7vO+ZB4NJUajl0YN2E+9rtgLbYJS6Fka9+0P0Qa7B
	vDRBabiq8T+0aUxcvdLKdegXMckfNnpBJemI7UgXDhf8c6ePjlM0Csg/dzeaF83ic3eU8iMOtlN
	WsCMzMkcJAW2A54QYaPPnRTDF3C1p1MgPY9VLweV1B4ALkknpBmi513qBw1MTiAqkGwUihsWtbP
	Jm/tmMp1ejBegksfViAGwGAD23Gy0+bFNNIZEv12mI/AqxyO4Hp48/tte1vuk9pNJ+tdbXKt22n
	X7KHc0pfptFb3KYXbZy5S2Xe7JTWGaizBO64hmb3I5rNEk3WX6/5Gs7LZHF7PNtL29AFq7SM8Ax
	ygHVM6c8hIgSiDcl5hRS+R7KIzrp2RPsk0BE6c6sLVATPMg6UDtl9VpPTLN7eHkTW4nA4/B77kL
	IaxYY=
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr38713801a91.40.1796282703286;
        Wed, 02 Dec 2026 23:25:03 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr38713787a91.40.1796282702765;
        Wed, 02 Dec 2026 23:25:02 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm2903758a91.10.2026.12.02.23.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:25:02 -0800 (PST)
Message-ID: <3244ebab-fc08-4dff-a3f1-07a8ef21f7f5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:54:58 +0530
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
Subject: Re: [PATCH] media: iris: fix ltr count rc_type validity check in gen2
To: Wangao Wang <wangao.wang@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261029-gen2_ltr_fix-v1-1-6d5518d59b9c@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261029-gen2_ltr_fix-v1-1-6d5518d59b9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PrhYWp73lrWB1EvY4wFcs4LL8ZpzKCHm
X-Proofpoint-GUID: PrhYWp73lrWB1EvY4wFcs4LL8ZpzKCHm
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b111950 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=1iADyuvmqGcoUNTKeQ0A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX5UrM8ZsNBeIs
 DpEQ/tHxAJUvM7/3lIW8Y4CY/bW2q0j16wsjJ7eI50qsW/c4/2a8pJh6kFgRe6DKNhkOUp7bUIH
 MVN0UuZwzRcxFWAzWcOPslJ5kTgv+Ss=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfXzGkHq1bU+EPG
 HUQSPuwfOTS7161lCsmCq2oIKcBNyA/O1B6BRD7IbW8CJw88zj5MyUYCUScFxhbNlWQd+C3iyKX
 u3EQQ0QI4MEDMOBg7AFKiyejTXMx5lFUFkZ4O/U4wY1n9N6JkUO1oqG/a+n3jrwJRLRG2kMl7CT
 sL7+e9LYnv/lDyn/6OXDVt2qbgulHpMoDyMX0dWyWrYEMIZml9rDiSPquWVh19lObxIw9Y9Dc8X
 hZWXtB1DylZ4RSJXIJwRCOvmCAJis5vmm1/+13fSqm7wnFJqhWax/nkbRE9TN9CfI8rZUc5OHon
 1jtmC74ylzZYANUIIzxYko0kjkOTGRSKusjERA/zykqx3aMFKmkkTiOhlReydjG5vCubZhqrQuV
 rErPnC9SRPKjF2Shemz2HFKCoHpWcAnir1n7avJrimHpRByifwNK3EzbspKZWKTpYyw2jF1kqur
 ++MmI2/qI/m6I25RWFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030029

On 10/29/2026 8:42 AM, Wangao Wang wrote:
> The condition was inverted: CBR_VFR, CBR_CFR and RC_OFF are the valid
> rc_types for LTR, so reject anything that does NOT match these types.
> 
> Fixes: 6870381285b8 ("media: qcom: iris: Add Long-Term Reference support for encoder")
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index 4f2633bbb49f81f080ffbe91569d38e954ad15a1..2fd5cec16faebeabe69b836679db8cdbf89b4fac 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -1279,9 +1279,9 @@ int iris_set_ltr_count_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_ty
>  	if (!ltr_count)
>  		return -EINVAL;
>  
> -	if (inst->hfi_rc_type == HFI_RC_CBR_VFR ||
> -	    inst->hfi_rc_type == HFI_RC_CBR_CFR ||
> -	    inst->hfi_rc_type == HFI_RC_OFF) {
> +	if (inst->hfi_rc_type != HFI_RC_CBR_VFR &&
> +	    inst->hfi_rc_type != HFI_RC_CBR_CFR &&
> +	    inst->hfi_rc_type != HFI_RC_OFF) {
>  		inst->fw_caps[LTR_COUNT].value = 0;
>  		return -EINVAL;
>  	}
> 
> ---
> base-commit: 6d0933ae9d46674a6ea63a87e9e9ab4e662670c9
> change-id: 20261029-gen2_ltr_fix-0a9b18cbe94c
> 
> Best regards,

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
