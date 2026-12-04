Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371201;
	b=DU5rhsuHM3VV72e/1zyYzX89HNc6TGoJS40HbgGh/LFfezUsNyh8q5RBUXRDR2Vuan10
	 mWjh8cGnPt7b9EPagiOXmuqkKpIpEH0PFlOF75YdhcoluFcphoY21cuOYm1vjSwuYmBWG
	 tI+PT13PiKMmRFG1vwmCImitCRurE8fmBrqFRQZ63HE0Ees1txpgYWvCS1iDnU4dAq4tV
	 4d/EJ/gfhvSBhLOePTqRPGfWIf5Ol7HnjZ47HbYahdGVq037yMOjNCGF57LIARD1bb0mC
	 vaGydcTivIJk40bVvUl7jj5NaFORoQormuEdWtw0bbv3vuyD5IHd3JDQ84BvLDTp8ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sa5M36zDX8lfOcTYkiHczaZCj7weNqWpsfpuC/WGyh0=;
	b=yliq2L64aZ/4Gh0rCX7unpFlDvajpJvUJS74H4cKf0R655SSTnssFdejJqCmXOgyOADm
	 p5NW+SLSIrHGtuPOCNTVexEGH/VV8OAVKfKa5EKGwhueiCMYJOoWyff7iXyNQb7gJLIot
	 n9nojQeHZJ+kldk72183qsIvhn3HUFraOH2/P25DwWDqAQrbP7NaimH8XRRhbGgGHGtb9
	 ulMyf+YzOQ8tzysYy73z2cOh+OIgEqnlrG0F9mTXO63sBtnEjgBJfe4WjJd7Wpmc70s76
	 NRryzd8UNlfauNCBQWlPmcab82EW7kFIvUsOmOqqVagbi/jwTckvkuIq0LziL0cQ3rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DELQNx0i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DIYXPsr4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5341606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5341606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DELQNx0i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DIYXPsr4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GKTK2075681
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 07:59:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sa5M36zDX8lfOcTYkiHczaZCj7weNqWpsfpuC/WGyh0=; b=DELQNx0iRU03me0p
	6LJxE2SWefGdigEPGbRTjhFIZlEVIv+I8ghug6qiY19QMB6WniuyrOBT1mggJNBW
	N+QVAEw4YpWND8X9LAB6v81VCSJA9Zdgo8kqpC4udFHtTbcDT8ws65AkLyT+xPCQ
	/KGp1/oJMSPP2GXe5HL2GLz6HtaWuF2qxkWXSTd51g+7ChvwxeCuTbCFuNW9yQRq
	AVjp7V1pEcQnl/4btfAQyHW9Kxl1CuwypZh474oFdKevYDbLBiX1UQXHVVp27cYr
	7qdQT+74uT4D3xeaY86YWWe9clGjs20WO+wjmz4MQDazfvKIHTUiPqNmSreufrvW
	LBFEaQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qgfws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:59:59 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ec691518so1516943137.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796371196; x=1796975996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sa5M36zDX8lfOcTYkiHczaZCj7weNqWpsfpuC/WGyh0=;
        b=DIYXPsr4cDaMMlONzCfpK+QwCTxNhCn/BjdH0PeLPRgglUTH8bMsZsnCiF8a6fTrZ0
         QdaPL3G5Ivavr4M/Y13fAy6AcJodlWttBdBhMzTlTRJ4ELrjHBEc5yftm3oWmeQnbVnr
         wL41Q62wu+vDPB+nJ5lC539NuQz/yhkDhoUOi1BSk9Edrb/uDDmQ9RWe0FG2siajK/dB
         uKfLhuI+jgmj9nAJr98yYDOKBrM06Sp5OBOnOhVL2EqH8yrT/HT5Blt079bHj6cWFTxa
         bxvQr0K7m1uBYzSyCrUUEPn1isBiQkCUD2sVma8ph/Wg3mbSnVUgGbSA12XSoSQJhpFp
         5nvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371196; x=1796975996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sa5M36zDX8lfOcTYkiHczaZCj7weNqWpsfpuC/WGyh0=;
        b=a5btFDhiTG2e6rYdgFg+fHvgL6WIfg6lGdFebIhHXv09xdl/SN8J0Zrm3oXflussa7
         zLs6AGZ7gvrGl0aNaUfKo6MNug2+VqsUhiaHXpidCJorhjSvqcEpYwTOcDdDGpFVAFC8
         9YUX4U9SPrJHMCyLm3fxz7hcge1HBV7SxryYQFYkmGZOWB7Sj+K3oeet16cqSeWM6Cr8
         86rI73I35jFHuki8Wl44JGzLhfHOJm6+gkt2RzG299VXACcymz7eCioGKtpuoX99lREm
         +eE/B2Th4T5bC5426RKtApI6WRux7WZNx+2LJVoXjAtYPbVUD+5xksyHVlZio7oYe9ZX
         iX6Q==
X-Forwarded-Encrypted: i=1; AL+hErG5xN6taeDVFVcvu9SiIbTtRa5zq1si5rVg44Rt/fUCjhgKCwkBtbOXsTxSNBsEkqWqUeR6hcaGKBwAhu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H0PU4Tb5BX+w+mGiZIvfynWUWkAsdGtS19aC9Sq6lbwXW+rAA
	h72D6PihTf1Wr0bUC239fD2WF/ifQv9kIQY5bI3ikr0mtmV70GDnF0NgvG0TsGpGJPxPNbCuo3m
	0LpcnEmvkIZbRdZ5kp69CbvBJ0oZ22EybgZG2ty+V2HYiUy4dWgVSECfltEj2fzF5iO4=
X-Gm-Gg: AZFdTZcFi+x9JVoRnSyfZy3E8fMxbqYaqwYGsyIJqxzqrlHUYemAXut2EyuBHIVx1KR
	XrEXsGPE9xa0prnvVvaNbH1HC9lXwDt2wncpSNRUerjCsSHgJzqKFgBsn51j9xJbhRJphH9riyK
	5E84g6pYt0ETswwXGmIhRjbAjWDRBU2gTV8vE5gXioQyWSRVDrWe6Qrlj7QnadMTRHki0a5LhEP
	MtRkzzfRZvoefDoNNHAClDKqHAgaw+u2FX3+gYPD6lPWJr31Km5qqMyrqevue8Hf+jFNz0nPZ8f
	bsN1jhHBfp1KVBfUP9c0wZfx6U5eFo4mGzwgrdhiqq8I1EvRsx8hsUbz5RV0XEbALGiCSHb2PTj
	kS0qWIdBZouYgA4WDCDZHBq3P3JXSmhmcvS4QNrvF5zG7Gv6EjatZsaueyG+ScT+gy/THMzs8VQ
	rtkizYeOoo7VSF
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr2467451137.45.1796371195728;
        Thu, 03 Dec 2026 23:59:55 -0800 (PST)
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr2467442137.45.1796371195252;
        Thu, 03 Dec 2026 23:59:55 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm4026777f8f.41.2026.12.03.23.59.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:59:54 -0800 (PST)
Message-ID: <a709655a-4cca-4478-9c79-ec4acf836c2a@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:59:53 +0200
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
Subject: Re: [PATCH v4 08/14] media: qcom: camss: Timestamp buffers at start
 of frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b1272ff cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=C1iuyIOyw383eEmvdYgA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX36sAt2OyT7/D
 2aoAXa6kUy5FsjQT1anPBEodaZ1EykwnRAuLpkwZg0M9ErXhbk4rnVUcOQWK0FTLXSxVUpyU2k1
 /6bCTXxr1TblavUmrcjpoMkwNzpDxqg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX8KaXUylcAqi5
 WDBpXyLEctPTWW47EnEZCqK0hlz3pT+T/qeQP3HITKM49GmX2D85aXTcvUlUnfLVWpZBncIKJbX
 tc8iWXOxvDW4ADtmSGEKm6QB4xcGWAzNB4NfvIytjpWcsBDECIHNlBZOsQGve8RLioTx5YfgVri
 +xnJVTaEXVIMHDZP5WZAJe64/rB25s8H6fqrsaHcO6LXrPbSS6LlnjzsxUYkmMBvUmny3+ZLM4W
 4GFkRvckQOxBHjsrZQrSoZPF0DSaQNu7ivHgBBseuy4YfcTfNcoUhdKHTdNAx2b6mcGcEQst8+F
 bC9lzu0+tPJdIHGGL+5a9+hfG/ts9fEvdo4C7dFB1ZGzAGiJtGDOlj4CmSBrlkoOn30Kp8HTg9B
 Sekfgl3Ppxg2MDHaod2w/FNNosmzH+rNH966f0LZW9f6EK8+onpQf+wg8JQKRtDsUZchLijb/uG
 HX/WEe1T1EyT9bBiuhQ==
X-Proofpoint-GUID: U9RdPbkG9MvwynLRZBKQlW2dvp4Cjrjw
X-Proofpoint-ORIG-GUID: U9RdPbkG9MvwynLRZBKQlW2dvp4Cjrjw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> Buffers are stamped from the write master done interrupt, once the frame
> has been written out to memory, while V4L2 defines vb2_buf.timestamp as
> the time the first data byte was captured. Use the SOF time the CSID
> already computes instead, handed to the VFE the same way as the SOF
> sequence number. Hardware without SOF tracking keeps using the buf done
> time.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 9 +++++----
>  drivers/media/platform/qcom/camss/camss-vfe.c     | 9 +++++----
>  2 files changed, 10 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> index 75f83601da8ef671d8a9f63e8df264729bf256f2..25840100a6565aef25140c7c472cd302573c9477 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> @@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  	struct vfe_output *output;
>  	unsigned long flags;
>  	u32 index;
> -	u64 ts = ktime_get_ns();
>  
>  	spin_lock_irqsave(&vfe->output_lock, flags);
>  
> @@ -490,11 +489,13 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  		goto out_unlock;
>  	}
>  
> -	ready_buf->vb.vb2_buf.timestamp = ts;
> -	if (line->sof)
> +	if (line->sof) {
> +		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
>  		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
> -	else
> +	} else {
> +		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
>  		ready_buf->vb.sequence = output->sequence++;
> +	}
>  
>  	index = 0;
>  	output->buf[0] = output->buf[1];
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
> index 73320bffcd48936372a2b2c4f79b09d3575bdcec..87fc09f7849c6e147d2a3a8fc85233c2e1f52ebb 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>  	struct vfe_output *output;
>  	unsigned long flags;
>  	u32 index;
> -	u64 ts = ktime_get_ns();
>  
>  	spin_lock_irqsave(&vfe->output_lock, flags);
>  
> @@ -474,11 +473,13 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>  		goto out_unlock;
>  	}
>  
> -	ready_buf->vb.vb2_buf.timestamp = ts;
> -	if (line->sof)
> +	if (line->sof) {
> +		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
>  		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
> -	else
> +	} else {
> +		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
>  		ready_buf->vb.sequence = output->sequence++;
> +	}
>  
>  	index = 0;
>  	output->buf[0] = output->buf[1];

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji

> 

