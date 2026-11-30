Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028572;
	b=dzkcWsghkVf7EmnYmHjOpU5TKxr4uY4hUX/6npTlJg/mGcHkciWQ5PaUeGcPaByVC/v7
	 jErwgdiTz5dDnb6/dmDkCvBIkwUGZ5U/vz2hKS8ZWoIMKG5Th3Isg6SlY+7sGkWv9omxd
	 DIvvWMxJFSqp/2KL/dbR5jMe2c1uIq/8lCQlDiTlsNHRLZVoz7g4c+QFXlilpm1ZmPZq/
	 Ob1DJ5ZorjBxP4lLo/Y4EyQDNwAoMOQfeifePKRV67b/m73hVBW45fBgsJzx5AM5PHqNZ
	 KYUkoGv16oeMdB4+Xl8wxm1BXV2sX7peyC5YM7y1ldpzGCkrTcyc4lzC140mqisZjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=;
	b=x5mCwb82SWeFQeqn8LQ1N92xkpUZOK0Jzwn0m5UCk/QAqo3rpVnRBiFkavlaeUtqEodG
	 Ev0cJ2GnrVhhzWKViH+2zt3WtmHH5QceogO+vQg1qFEWI1K2JEP+PDcsC1hVvjey3rPnf
	 xAGGvpDb88zQz7VtaurQwPR1Igaw6Fd0ZolQ+BYx/pO+BxxVrdM/uhH9j51MLO3oO8kV1
	 zBhA9/hBTBMJxXlk69llAuC6NOavaqMU9yPqZhSfr2m7Kwld3B0wfeWVX422LC7fgMbzQ
	 yqDkX79vIYgrXqJ/0SpLeWhmtPEZg4kjT67Kg5P3Qrsv+aODCag7+lLeLedt/SuBigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JwTbRCDo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xowi3+XN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C319606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C319606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JwTbRCDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xowi3+XN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7Dmcb265338
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=; b=JwTbRCDoFCSv/sYg
	dSDa7Pbwq4S3t0iDKoCn3te1VOtIBm0L1Z5yhvKgCaOEs2tMFlcVX5OAFEAIBpd+
	heqfoOy43DozYm00EHmwcjthfvoOa1D4l8uddTLzzBiTEStHqBDVZezTpzP8hSpM
	xOSwwNbK30YH14WuUT8TI2xGsctdCiZHQdhThmN64+tNLOGoOUdA2dRRBoiAmtD2
	Z6cMCkRw0KfvMhY+OZmWf9leaVsDW0M8SJo50vMBOszUq8T8CcpDjUhiCDLaTOcY
	Ph2gqs/fqhoItmQolUu+SbYiKuuGYWG7BTk6Ka+rzoz1nq3XU0erF8Wo2RwKJF4S
	P07qDQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgbw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:49:31 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so15020741cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028570; x=1796633370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=;
        b=Xowi3+XN/zd9Jf35hrALUuJ1X/Z0Zdc4LUkxOkmPS0lI9u2RhoRh1ezCG/6nTUXZku
         uEQ3iXFPsqapKGCZvvlKsWSRnxwrFH4KeaZGE8ck41DoJACwxUvS4EM8N6gWYvOqjaWq
         Egkk8Nb/0+lWk7VBmgTwntIfHfm+5Wpd9TRMwA7gm1M8f8LtH93Zsvw18BYquvePaY2w
         DCgP9sxGwCo6ppCK78aUH8HKvzr8b2ck4WZcM3igMyp4FDnxNKHo8UIC79XBX/9DIMlT
         TOfSlmhCMjGlc99t/OSoeKgswcYj7/yIxV9cSP3k5z3LYc/h1ez0PZOMt3GZFoxCGTVB
         oesw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028570; x=1796633370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=;
        b=bFpzi4eaeZ0HxYiag05McGpQJgugq17KruSoIGtKEqssbhJTVMzl1E7p3+u8kt8GrV
         BycqXTDFfWEnqWE4v2EjEoYa/PY/3R1GIR4SUa7dQ08gUwDmMYW3LLDVbsOadTvxI0JV
         cw0dhgFRZPuitx5+CVzNYyI1468Rm1eRiCVSeDN5gNHi16aDvfoAoZqLIlyJQYirDWIo
         e2FRzMnvhCIua79A9TF6UMljaLtkLmxilgmjOuXSvOKL5Pwp41BOvYk5v6sSUDAu3Iwe
         U5DYaGL6gldzwAaSw8ZmET8L5C8P5EXt0FCnM7aDlRP2xMjuUIbUyyR6WHBG9T7ZtA4N
         o4yw==
X-Forwarded-Encrypted: i=1; AL+hErEz2+/6lmlvIVo0OMIkphSp9Xewjsddx5Uf7rnVritIXQxeShfHIYdB+Vhu8BmTmT3G1/Ol5xmoKZYOodU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mn/sw701FjYUIlsX7oEmF101RP4jPKnEsHw7ob4V+VL0q9g8z
	LuUZEaWcJ/d9M3U+I+FbN/4LK9YFzUQ7mNNVl0dhjqbR1k3Mus94add/O5+ENu1vCmfN73TjeRq
	gcVQMDiA8w4GcKGsp7f3UtzCZlb+jbpWKv9JuhedqQtlxQfPrBPsuewMR7Di6u9iKLAM=
X-Gm-Gg: AZFdTZf+vF2bp5iArtPoiIqnXNpbm2qs7ztJV1B6XBAcSAcZQzGYUmOHmt7DxQLq6s5
	oxpw2Vy3TrPza2shUJQ8UZVDffchYQaJ2tXiSkOGO4zzKNi+91mPdD8toF/cgE4SqueORQQagjN
	AsKp65pkHTdCefNo/CZctsdc5mCvWRFWoKzAkKtNkdJe1CuZjPQTzeUPSdlW8kX/hS1PQHNg8I4
	JpbTmi2AVXZEKwDpNpcAJtHuw0UfPFsISLjUQwwmGkNAt4DdCfq4Q/FnCaJG+9+QhPnUsLB10cC
	klDg1lbeiZ0eRWFQms7LML5Y95r0NeJjbLwjz+VZZEeQ1xNenXY22SiXFyryGchmzwbSWlclZ/k
	nqQ/HgBkx+o/SN46Gm2Z90dhuXPTrOH99wi3mGAxzZS5uliwcaeggYAVWx7DlbCtQSiLQR0o=
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5369674785a.6.1796028570214;
        Mon, 30 Nov 2026 00:49:30 -0800 (PST)
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5369670985a.6.1796028569640;
        Mon, 30 Nov 2026 00:49:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1113437866b.61.2026.11.30.00.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:49:28 -0800 (PST)
Message-ID: <98ac4871-bc81-4261-8d02-62c9677d9362@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:49:25 +0100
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
Subject: Re: [PATCH v4 10/14] drm/msm: tear down only a successfully
 initialised KMS
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Archit Taneja <architt@codeaurora.org>,
        Kalyan Thota <quic_kalyant@quicinc.com>,
        Vinod Polimera <quic_vpolimer@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
 <20261127-msm-kms-destroy-fixes-v4-10-242b0a3f8e47@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-10-242b0a3f8e47@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX68J0/oJvSguk
 iGOV8ZRbFKQKU4ngj2xrGTp2TdRCPSuaVJCOeWadpMwgLWhbqZn9P8BSgVYWEGI1ONhPn1a61Ut
 i9Xwe42H+6YdrfudXIhxe9d22WD3lo3t1YQzD3D+Px3d5wZLYzUD+QMzwVCqNbAO6N7kohtfoLa
 7SrS09HqzK5tOPJRgY092OLLM2wCRQM0Z65DXab2qACNQ/GTqrJYZ34s7a+CDccO7/rBO0DQeG5
 dwUzd20l4B9XrWn4JSO5DoqTJnF2kz45Yzr7mWmrIOtgg+0/eMfsOSpOldD8TePOrdijYPp5tto
 3KWUoYifPzaToD5XiDSrkTJhNUM5nFijYCyMm4JrjVrrMKyc/QIdLajQ6FcQOO0/zL/bdj8aj+9
 CDPuqa2zWrNd6/UQmCAsxcbj976t5OC+rAzHFSwbrisZeAeLeeXjdwQHxeoqewVAM/km4e4XFDl
 db5a9riQ/hFpLaOrIVg==
X-Proofpoint-ORIG-GUID: KxkwRYFRd9Xz6P7mk_drTh-gzICN8Tyn
X-Proofpoint-GUID: KxkwRYFRd9Xz6P7mk_drTh-gzICN8Tyn
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d389b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=I9VZCSH8xwIcZDvztvsA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX42tS/RGrptP1
 g8RBs+gpBgoYm1QC844UtC6p+VwMJaiJqdCIAX2R+eiOdCYjBY35msQRVfYNFFLHFE5ZaGl+g7v
 RC/5j1zzroL5j9XXJoJSUTukvIhzkU0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300034

On 11/27/26 8:44 PM, Dmitry Baryshkov wrote:
> All the kms drivers now undo their own failures in kms_init() and have
> folded their hardware setup into it.
> 
> Drop ->hw_init(), call ->destroy() only for a KMS which was initialised
> successfully, and remove the flag which let the drivers opt in to that
> one at a time, as well as the handling of a half torn down KMS in
> msm_kms_destroy().
> 
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
