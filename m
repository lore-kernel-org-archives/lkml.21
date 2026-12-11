Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947642;
	b=l3mEesa1t3SnDN8slKJKmeZwFJvr8TjCg8xg7CP5rxtWwjNVG6uKeSzBpjZ1itsOMfJF
	 kHWk33FFL0twFH15EsRZr7JfXz8znG417ePShGyb+rLr+zx8fVIg4FMMj0ty+GceIOiB5
	 R19srVP2MvFlKlb1ZbVE0KF5elrGg3IRVdGAn7rW1o7q56E7XwE341X0BBepVRJkcldON
	 5TxLnT7ewtWc4U6IAHmHZuwLYyZWTLzMxvDiUtX/bv9D4iw4MsHJnkjKXQF9m+0tM4kA0
	 eJ36FCljTG5iNH/2V9G6u3dT4MaHDtAJ2osCohJy9jZyPVvmjdmvNPqaUnhJRde8uyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=;
	b=YYwJ5cjNUjWBGkK/FneFWQ5WyAu4WSSdliFMBxG/a+jELWW6rGYsrROkA2cUKTNCu6Gp
	 sbsVxb+DI4jeDmDq9HsARDM6Wx6pnOLikBuyWDLrADp+ziZjw4RRVktls59FIUS249FNn
	 Li/BW0DubAcdnvKaN175ko0j+LZWqbgW0thnB9b1TMrIw8gSM4uz1WOT5YZJ7gggOYU8v
	 ZdRjRk0uqhXj58AYc5tUyamMmrzdJJxaokwxi28d+WyaWun7R8wzKNozOvIfE8sPzgrDz
	 rYh9tUOumUFoXy9CMxXNa5p3/L7H2PSBNwG8qqLmbhixvQZ+X5eg4ZrCMlemKGsN41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAm5Wplc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJDt8buS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BFC606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BFC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAm5Wplc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJDt8buS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB06ohB3930197
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=; b=KAm5WplcpwGVi+Iz
	R8NnW2KhfmXL5AdSwMCRdWpLzD8YYzkFbbDwbWtgulS3H8xp50sAlbNAmYKEk1RU
	8BJUMjsyvfBrOAzYpFDARpSIr5PQ3FJps2cjmLPIP0IOCkLorqdYbdBLwl3VOdZx
	OTHv0YUuy9RlkectttP8fs6B14Cty/Sr2hCc0d2MPACO2MaAD839S369nxMCWy86
	/0GKCbe7SyTZV6D55omMUZemzQfgnA5uesh+IRvArj006YdzAvU0HMtnPuzzM2+i
	Pos9TLkJPA7Ru88XTlYsDwXME3fWDM6oqihlI1+LNngfJcdmMHnSKOJ4Uz9MF8zH
	YQh+7w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp802u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:20 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f053ce0234so572585ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947640; x=1797552440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=;
        b=JJDt8buS02mlFdx0+v5T4kHC3ia3bng1WP6aPxCc8G5GKY271EP4fuB2yJR8DbAoHn
         iepNXbXT57Vi44rap36I2ou39OrVcRCqFy/4lISi6I3qpA0gLBCon5BQLRQNSiAxp0bZ
         3LJi0keQ32uJ1ZRf/heFTbs7Pvia/bS5WwVel5KPhy6wg9DurLVqUkBGjhqeY8nicPV/
         +EeFCRXK9UK64bsfQUX/kdJ+lu+nPhDqBCCu2lDN8KRkcj4/Ft8DaAUF94Fmq2ngqMc/
         jRYbe08Rpuv+jB9UE4TBGVMcAE75DaNv1l1jwW/Tf2nwp3Clw7rcnIItKdBO27gzYOPk
         0ZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947640; x=1797552440;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=;
        b=hr5iN5kM980dJo2DBSsPJEvRmI8kYuzioDRYaV4+1/UtGjdntLH/vIt8FOSUuCLlwQ
         7C4IfcuoKoz+jCrvTEeE+QoodyZ+VJCuPjWD6aaIFic6Z2Xi/aFXcYXy/PlZp6MT8RUc
         PvyY0zBDs4Rk+RIRsBxt4Pdlk+Vdg66mlzo2svucwAqsZ2kaZ1iUvKAeCoEkl3vJXbFx
         jMOYq16OLCQB9pSvF3xJeh+NgbE9NnLkDUPUASL4J04XGRZP108N4BQmFRdDAEt5ozOe
         F80xcvv5PeJAI8LRX74oJpaG1eLyH2qfqxSCErqPU1ZzDMWeM1dqYYUTvjYJC5BLxWEH
         kTlw==
X-Forwarded-Encrypted: i=1; AL+hErFEzhXmqU+FYhi0iyOThHbouu6b83TDx40xuwawAPNBrfnetnTvbVBtWoRAbOLRx0z07iWmwISCk2kjwok=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk1ATHUhFmWTkWFhYVS+Ji2cRcuERsklpP4PiOlWMsujFwXuKi
	OomVA2stiw89bn+651pP5oLsRyFwTNgog1cVodShNwnOloX4bSl+T05t+NVSIw37d62UvMTtmuG
	ESGJLdeHttmABPMSbZd4Dj3LfmC5pj8672qiZ4i8m35d4FSuwSIWXCOg5zubYurYts08=
X-Gm-Gg: AZFdTZd5s/3a7eBHLzFiu/+IZ7yd9eWjjF4UjAuBdTADgf4WHChHVtBTcv9dABTBIPI
	/wf5dDd7i4LOAWIwdGNxEU0JYQr1diNh0Kp+wVq7aoPmdQKW6/a6bIWCd3px7lsVokGF5Lp+eJV
	Gx6MDhlXL+Xd/RDFd6STnqe5bUUSIkOKE4r/aLRJwB97feOCRFHZSO4WMpDhlN2bMy7Bw3QN3bW
	LnkXS//+O/ZeG0EBsjjtaYmHnzeh4YILgcXmv9f1dGdLO1EHQlV4ANgMMO2ZHL9q26siRAfl028
	83wQYDL/a8mQAMnZKpfFDa1V0R9Elek9040UGYnKg0OZuyNSJo4IxjElluZDmMHuhtIroB4Ysry
	3EDOwbVOIggQ8KApbWvP4ae3LNtUrOZ3EF+p68b09IYUST9oUlZZrIW6XD1jLPjD+QxMuIePTAG
	BiclWmQ0jQkC6j5PJXzwhejTEXIvd9rlcuugM=
X-Received: by 2002:a17:903:11c3:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f47b5977f8mr16044865ad.1.1796947639617;
        Thu, 10 Dec 2026 16:07:19 -0800 (PST)
X-Received: by 2002:a17:903:11c3:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f47b5977f8mr16044195ad.1.1796947638966;
        Thu, 10 Dec 2026 16:07:18 -0800 (PST)
Received: from [10.110.98.17] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b670fsm3189955ad.70.2026.12.10.16.07.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:07:18 -0800 (PST)
Message-ID: <396b6b6d-ce98-40f6-9b7a-82961a113a60@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:07:16 -0800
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
Subject: Re: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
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
 <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX6Q0WrkJ/nkSv
 O56Emapoo/EUzbO37ZGSPXbVljvNixxTMhB9Soi8wt1OuRJYiiGYrOm079Z6j71lQDkiNobuQL9
 0N9R5ehnxu5CD8UkQvzHQhYuJnUUo5c=
X-Proofpoint-GUID: x4yYI5EbQVJdiBIjhvEHIfJW6rccdolo
X-Proofpoint-ORIG-GUID: x4yYI5EbQVJdiBIjhvEHIfJW6rccdolo
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1b3eb8 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XsAy3nO2LZ-rBIsHjW8A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXwmr9dB2313CM
 WgMRwqrOESlbM9cdM57lPowLIfg+uQsmniiIURp8r1TNQEaCeaTcQ7Hp/QShYyfKxqXpfG/3nlZ
 oOz8OU7GtT4pLqn9RRamTYweiRAuVcNywXLXzmfPxKVoS+SC+BbdNQ+a5sEY72xc0LV/ykzsizQ
 Uy8lwHq7E+SvBG7f9uRuLjTETP6AWGT6eBJkIrqlP3UEFKRc4INYIPSRKDRLz/ZpZ0TLduevHPC
 vVMF670E1x0eImSD28DYom4fHXfnfNB11bIR1wpFxeK44xVtXbZfBxgYw36CSoxrPSTtMR7EoMz
 tELvsoe1ZmsZShZsLnA0P5kg9g6BNxq+Rc44xxCAv3PtrBGkhCH82THUVHnFgcui/+wa9fRFj1F
 1gvD9ufH1bkmjM5DkFcRprbQJxqGk+fW/HF0YSLVaCwOso1Co3wxDrLhm9Zc1Eoch2e683y+ENW
 KrbNzriDW/nq7YPm1Eg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000


On 12/3/2026 2:22 AM, Gourav Kumar wrote:
> Creating the m2m device and context returns an ERR_PTR() carrying the
> reason for the failure, but open replaces it with -EINVAL. User space
> therefore cannot tell an out-of-memory condition from an invalid
> request, and may treat a transient failure as a programming error.
>
> Neither function returns NULL, so use IS_ERR() instead of
> IS_ERR_OR_NULL() and return the error from the pointer.
>
> Cc: stable@vger.kernel.org
> Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vidc.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index b99375d7138cf..e7e58790375f8 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -205,14 +205,14 @@ int iris_open(struct file *filp)
>   	iris_v4l2_fh_init(inst, filp);
>   
>   	inst->m2m_dev = v4l2_m2m_init(&iris_m2m_ops);
> -	if (IS_ERR_OR_NULL(inst->m2m_dev)) {
> -		ret = -EINVAL;
> +	if (IS_ERR(inst->m2m_dev)) {
> +		ret = PTR_ERR(inst->m2m_dev);
>   		goto fail_v4l2_fh_deinit;
>   	}
>   
>   	inst->m2m_ctx = v4l2_m2m_ctx_init(inst->m2m_dev, inst, iris_m2m_queue_init);
> -	if (IS_ERR_OR_NULL(inst->m2m_ctx)) {
> -		ret = -EINVAL;
> +	if (IS_ERR(inst->m2m_ctx)) {
> +		ret = PTR_ERR(inst->m2m_ctx);
>   		goto fail_m2m_release;
>   	}
>   
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
