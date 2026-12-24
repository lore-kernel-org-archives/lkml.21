Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100011;
	b=RKS1oaLW026wMXto7UWPSmex96H9lXpdarbKBZ2NATmFxsPmn7aDmPnDIgErz9HaWr8L
	 s4cuYKbBKW6EeO2RnewIXRXk0VXoFFXHc69TrXa1LaOerr5C/OJCAqQpxmffSIoWD8A7Y
	 cznU4LmK4kXboBMf42LdqNXSyLmbSKbgko+r1BkrNg4alQ7i4170WGJQAaBOmZFOslL1c
	 b7HK28GHd+lv3PFGYRBuqwaZCICRM2hAMsan1zZF2BBBvA+Qw2iMJ4YrwbPHV+/bWTMiZ
	 KLYYOpR038C95vGxz9k1bFh7c9EKU5+mKlFQtVzEQlLxe3z4+mzPSaqj4IzomD3wXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
	b=dMsiC59UpCdPNXrrug0gkBwXZFVsratC2hRC2tDkArNztJfbdjN10c5JDaWrU5blCNSH
	 0h7N//f/fAoKQADzCQ9Cvz8nDegL3Rkz2otS6tcM66r7Ese2R8LIJRA2XYyzVaKmEhjNk
	 X30sNddZHelh6N6mjooZQJaHMcRIwH5ei3sxoWvWlhn8Kd31mfHuYB1IORPg0RpEcmIu7
	 G+gBJEcCcX1sNaws5qW2C+K7G/KzGuW1yQgNi5kMavpiSFG7xjgn+05eJ0uWgnXKzxZ3u
	 UZmbx2981v86sdk7LLAQQA3n4qZ+D1G5aYPAsgqZeT4yvJrTWb+jBAjLTQskwcJp71A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYyR0KqF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdBGOqrC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F34B606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F34B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYyR0KqF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdBGOqrC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5ShLH742646
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:13:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=; b=mYyR0KqFe1aHcMA0
	NAjivRE8ZwlzW7Y6LNUeCzhVEOjdNyBIcfund1SyNAiqJC9zih+M06DadWz8C70l
	T9ROUa+t8R25Ky/DOE3zvTnu3SxP9tnvzbw1rdWQ+D4yAdLwmwjN9tuOGGaTmitA
	Hn4lWRzI6tjco+yk+ef/ap8tES0pkCjvyaOIFLm/1xgmGQilj8BKrWq3MVl1M3Kq
	4Sg8fQxR9ImQUF87BkoJJlSLDVtpbEzw2FHYgjQBJZ8baC6yCzQ76Sqs+ues6mXF
	G6Cm4eYS/6SeS90sly8R6vGxk6AZCxkCTNQCswAUhYL9niFcV32DleWpvyS0D8Ey
	qCnWFg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjt75-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:13:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so2132087b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100009; x=1798704809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
        b=VdBGOqrCUt7VfKsHpvV7NU2Sk2vqlfymQ408C3v6kTe+HZA/7bV78WUbx/YwDxpb8C
         X4RIqfaragth4yry3adoGznzHrd1hrWgXAyKYtf7PqdU2alZZOfC8NeU6I2IQGQMuCC3
         utUQIj34haRIyPFbK1KCqDKpM6yuBhqQauNz+FAe+KcBME6hBB7yaPze4LvsnOWZ/9St
         kKUmCAMAZi1F6KXsGs9xEbUy3fnZivddgryEky2tsFMkMAV+j1/fUtzjahQ9buD1TV7e
         R198Fw3dDUmCOu99S97xzlPCNJ0ndfhaJqnWxVb4UUSjYtTA6u6lK0PAqkA3USy5lnN2
         oNCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100009; x=1798704809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
        b=gL6pMhtDFW7lnKoHv+TY8/boKczPmfS1kOOXRoQRNYwBft7Z30rPe1mxC3Qy3azq8I
         A8tnLIdeHwU6hdRVPvN7QJspub3X1LI6nZICKsjt69BC1WXXGFhaqMFsstrD2hIDnEsg
         3RXIvzHWJzuQjCr4Y7feynmUyh9bNCRP+5ISklV0EVz+oUIeTKaKqbG/c9t5qe9rM8qE
         gZIE9Kz0M2JiNKtSbEvhB3qzpSggwXF3zEJsadu8p/yFbp+4tPWt4kjVJ24zflmwjvlh
         FQq4Dvl42nRIaUO2/aAmjqv/c6DyfVxJOWPoFK0jhNGCsQcDd4GceP1rsKjrHagjF+cY
         RBTw==
X-Forwarded-Encrypted: i=1; AL+hErE3dC+rVAmINlIJLenmASqnIILOI29Ik6D1Tk/OSAH9WMqSyca7nfnOFOLMYlYbIS+7eFp0NsopXCzC8K4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxtLat7iK83mmqiqI0ZbVpGlmEhPAGEu9r5jv1BXe/ICTbLpiY
	wcs1uD4RAOh/fbjdhOv4/iV4bNrX1TnrW24nb6V6RymiB8wo7mNy9FeaOyS8NJTNOA3Pv9fFI70
	0cdz0PhTAnlDwNAgKnGA+DPcWA3CrEP1Nm3+uN91uDwT/O7bDUvgi7PNrqH+YfzqExUk=
X-Gm-Gg: AZFdTZfZKFigADdjHLeRcZZ33AuJsBh4dQsmp7+20qLnvTPg8ZulTGsLVs9Yi1ui1uA
	gibUOLbW87g2hah7w4qCXTjcDxrpIP7yT6VTXutL12fLyd2f6YBl2v/F1+b0lyEPng2eM6RTHcj
	709cVhjBB0h3wTI62kv/640qcIW/jb9BI7RK0qmOhVW3ryyVZs9YJL1ZoavDn+OmHdddDKkhwJ7
	SEMUCyzlqrbJSm45fGZC7pxHs5C7e5VfKbr7ghSFIS7Y692gvBbAS6m6t+SgL5Amdvas2g3Zzm5
	+/fUcSvKACpbfrsNWji3qY+uuLCeo31p1jbDwuIvltSUK7WrA/wzhDT9FIp5FZOwdMRf87orowF
	7tnY62La3H1Ijc61AfqaRxCyUVydMldiAQBGo170qyJs1yPaMiZQakpfjJ+iA7lZ51HftIRmzfc
	uF8rnNVUwSurbI
X-Received: by 2002:a17:902:d58b:b0:2f7:653a:5d28 with SMTP id d9443c01a7336-2f7723261fbmr73786495ad.42.1798100009008;
        Thu, 24 Dec 2026 00:13:29 -0800 (PST)
X-Received: by 2002:a17:902:d58b:b0:2f7:653a:5d28 with SMTP id d9443c01a7336-2f7723261fbmr73786235ad.42.1798100008544;
        Thu, 24 Dec 2026 00:13:28 -0800 (PST)
Received: from [192.168.0.6] ([183.82.187.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72cf31eaesm85477545ad.17.2026.12.24.00.13.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 00:13:28 -0800 (PST)
Message-ID: <8a1a0056-a433-4f69-b305-093805f396f5@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:43:21 +0530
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
Subject: Re: [PATCH v4 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7rfNTkx86rt-YSg6_6yAzxBU5XMs4JKU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX6jOD2H3U493Q
 jGOF8WnPNksRF0as/oqzZ2BTxZyC2y1p2Za7tvtbp1CjOvbmgjDrpDXRWoGMgcZPNKBzZCwrrLd
 avwk2yyOOQQGjyvGlJFPJ5o8MW3G31HSYWoeiGQeQqXc4F1A4FI2Nv6Zmpiu5YFJPcxou6tcb/L
 Ocyf3F5BxAx7jjN69pmHwA9gKfWjgqtCYz/cVFFAlAs1/CynpCQpdcESzabo/MTjICw8NwlnSqE
 oNly3X61kAM/b1Qz36jA8c8B0XmjMZ1WZxminQ/pSICjbR9qGvnH59FEb7BV7tnng2gbbkf4I3I
 NAFmIj3cYjkrjuU7vw6AEz9tPfTDHskLzpbt8fkP+qCQXwRLjR/dBhJoIJJJklzQBAdyY6EDy8k
 v/EMmSJqJifYKVPq4KY7A2WpVX8P07hB1Pn2I278wJ2GvLaTCoCONwYHwNpGzqxfJI8aDYqAbOb
 sO7VedDxMrqG9/FV7nw==
X-Proofpoint-ORIG-GUID: 7rfNTkx86rt-YSg6_6yAzxBU5XMs4JKU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX9wfWRvAvYP/Q
 0nqiMixxX+zG4O3aMG8KY9ZmpvrNZcO7n6PfDFbBzfeGZhZp2fFcy7hUYilJThxzsrhl/ke/z0A
 v5cbuFwE1j19xri1pfnwtNsg+rGRnJ8=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cd429 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Kw8OHdQ2vmpEK0yXMDyT3g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=9EQrpMpjZpN_LU763MwA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240032

On 12/18/2026 3:27 PM, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> caps it at 4 for VP9 and AV1. The firmware reported count can be
> greater than 4 after a seek. The driver then reports a lower minimum
> output buffer count than the firmware needs, the firmware reports
> insufficient output buffers and the seek fails.
> 
> Use the firmware reported minimum count without capping it.
> 
> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
>  1 file changed, 2 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index 574df1b8e62c..9845d18978c4 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -2374,14 +2374,8 @@ static int output_min_count(struct iris_inst *inst)
>  	int output_min_count = 4;
>  
>  	/* fw_min_count > 0 indicates reconfig event has already arrived */
> -	if (inst->fw_min_count) {
> -		if (iris_split_mode_enabled(inst) &&
> -		    (inst->codec == V4L2_PIX_FMT_VP9 ||
> -		     inst->codec == V4L2_PIX_FMT_AV1))
> -			return min_t(u32, 4, inst->fw_min_count);
> -		else
> -			return inst->fw_min_count;
> -	}
> +	if (inst->fw_min_count)
> +		return inst->fw_min_count;
>  
>  	if (inst->codec == V4L2_PIX_FMT_VP9)
>  		output_min_count = 9;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
