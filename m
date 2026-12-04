Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374452;
	b=kTRk0cI/7nJRpOZAXECMRByHtO63dvbL6mkfQawnyj9TNS0awplg0/b8LLjlcmS08Hyx
	 OOtyPqyqzEVki0lJMmA+hYneiUyThtDwsRsLgjYW9DQYeMpuKfFw3i9N+EESzHeGIXUvq
	 FdKsQTCrEk3Pzyn2IV63jdCVt0Qk2ks9ELQUjHdTKOKaL9+N2iNohtwI5q2cfUI3EEHEb
	 HwIyqsjl9X8TfLQnmOEsCOrt4cA0YX7+xQjnuVRdfzX/YJPu0K7W/7Y8FqcDBffzmLq8Z
	 stwFR6om5OnLfn4Cyxpmg95bWXTwzXEo+z7vXU7td/HuRahAeNDMWeT2Cspvic7hBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5NQqDRLMfBz9cKl5m2AeFZCGsCVI6lB58brBzAN/gkQ=;
	b=UOLZzYLSgnUAnCenWHCcBo7HP/ZFYoPvoxAAZhzAugv8tGEIlaoYTZ0X7zbGgZ+ShN1e
	 SdOlZ11Mfik2n3xiWG4f7WhaYnHBLSMMvy2v1kPspZQL7YDqOE3riHAirsWJRCY1m+SEN
	 TXaC4Nb0CxacUloiuMVl0QkLuNdqUiudRGbUcsYcRYWro7hKuPHDUNZmqTcbRDn8fJjwF
	 6wumFsm4spIdctI4EbPwLaOXC2JifXtqHV+KRurHg8WakiofYiao6/CoBVe/eR4JWdZMq
	 zVK5pLqk+bhk+EWx4JypgIC9xuHyOD11hWJh5JI0njpdjDflTub6JeIz/getkppOE6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dR668R8K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XcB4mVv8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBE0606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CBE0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dR668R8K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XcB4mVv8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GHmb053042
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 08:54:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5NQqDRLMfBz9cKl5m2AeFZCGsCVI6lB58brBzAN/gkQ=; b=dR668R8KmsxcA9ZO
	fL2ius5k50NwqBov3SC4N8+quFFL2uw+n8McSMi1m/oy/RVCysr9mhZ1ZggnbEFv
	lyCqdyR4/dUkR3kk4vgIpVa0pHqRNabDtsUGof2h321a/6vh/nTNjZ37AG2de/YI
	/CJ+m+1gJrtYQ04dHK17zY2SjYdFsoJX8KD8xU174PQNccgnXbstTZZBSUoFaW40
	JVVdkD/P+WXP8iC0gO49RLuMkh7zbd01f/F9FxY/6ebxDGt8b5mB0sBohyFo1p6g
	sK24z8RTMG4YKb/xwj0QR6O1xVY6+QvJu756LI3j6yma7qPz0ATIVdz+aAIFU49q
	x1H8oA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7prmvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:54:10 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210bbc04abso15428366d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796374449; x=1796979249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NQqDRLMfBz9cKl5m2AeFZCGsCVI6lB58brBzAN/gkQ=;
        b=XcB4mVv8w0NzI/2P9v9xrcHdKNIsavU6HCzqTmUaqnVKpUeNlgMO8bqHPLknMGeXW2
         mVmEm971NLqGEK9pajY8Z5q9dK7EIVv6PWbuhIJFpKPkLEYcz0pmkrp4PJjFuDBkFr8V
         cFLt7zOnqKsSlfIJvYmcEmIMy4XvlYBUzcSpA3WLHb00Nr6Vupr7ihXzbzp/n8vG5xcu
         N4AtZQY0O6a8E9DszZMB9ItGrOwOin1MkPFTFmgZhyTrWejyhMGr3f+dm9bqFFPF96kO
         B1YyybqRjXyC1TzHAPfCLZklRja9TLmG/xjSqSZwmxyApXcU7HZ8ekwDeXchwCSD7aos
         Z5wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374449; x=1796979249;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NQqDRLMfBz9cKl5m2AeFZCGsCVI6lB58brBzAN/gkQ=;
        b=x6JYdgJZvfEFDGy8FAcGFuHKoEWKb8Cobr03ZU60EXSqmIaAvIxQwqUhS6FiCnqTvD
         riAvp14nLS9UHJcXQaMipWa81OZFQz+UMujID4QEIdKusmdz7gpDv5kNDIQPbDeeBUfD
         qNV3Bx/PreOw55Tr4UBY9hf+Rl1ZbSaVbat5FIs1zrKfthhkjzHEQPnBS5zC4fc2+TVr
         DA7pJ1H7NpGJRAEZXsep2kcVChpQQcwD/AbhNGKX9EeN9zaspggPObzNYByuYiPr4UlY
         zRpTUybt2GUjIJqrP2DmTd7C0txSkWh8isJS9aTZ9jDpDaCa/EV4Y5lbnM+QM5BXGDR2
         9tng==
X-Forwarded-Encrypted: i=1; AL+hErFY/KkGHwFjJwv/TtaRKkz4N7IYG8taJVZtBMjZPKz+buYgOORAmmkfTb8LPjK7QsWb0mFbDM1BgCPPYPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q/yjPOZ3MzfJ8AY+yIb3L9b7n+YBAK8eDbgntdFQiOw6A3iT1
	VMypueANp1TqZKe29HKc4q4hZFxWVV604J3pU6wbX/lkHPkXhqbnLGarusEN6UL4Xbrfea/128O
	ZV6DGQHPh99CskKjBPKHMuDFsXLSqLce1K0xoBjTI4Qd7j6YJi1cfILYd3qt1fVRoTqQ=
X-Gm-Gg: AZFdTZc/CIeS40K88SLxXa4ZbQell8FnBNwd/I4TxaAJg96iCe4OYXvv7h1e7VD3LVP
	iEngpX0M8q3FMsml4GqtP/R2lyy0Eunmz/Lp6g7EXgfTq7bt7Grb1vSxad2+q2kE7hJ0DK6Jf1B
	PzabdTg1leiho+hJ9woYqk9C5divYmR/aLiVYMda7pQYD7YUg3QCY3z4RekzbhYmWE0dgxVhKCv
	5H8ofAWd3b7r0iFfMv2GnHMAYU4xdM2YRAruN3/bsGl47eOu5xVORB36eKUaRvHyEuFRgRRD9Dh
	89kAlXrxRglWYaSEHf5cIX4CZRZEh9vjkoF261H3gO2x3ugbOD13G809Zfv72ePTsrfW+HL7w4u
	ZLYwkBvIiFFinUzMkbWKjgAbUXn3wF8fKcg5hzWMZjOJe8vZr/spy4+i8bPnaiZMSCu7pT4B2DI
	PZeHOWH+TmuIRR
X-Received: by 2002:a05:620a:3192:b0:93c:5c60:c3bb with SMTP id af79cd13be357-94a82f28d1bmr195626785a.62.1796374449476;
        Fri, 04 Dec 2026 00:54:09 -0800 (PST)
X-Received: by 2002:a05:620a:3192:b0:93c:5c60:c3bb with SMTP id af79cd13be357-94a82f28d1bmr195624085a.62.1796374448918;
        Fri, 04 Dec 2026 00:54:08 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm23198535e9.4.2026.12.04.00.54.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:54:08 -0800 (PST)
Message-ID: <1d5a1947-5d8c-48dc-bdb5-c3e1297979d7@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 10:54:06 +0200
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
Subject: Re: [PATCH v4 09/14] media: qcom: camss: Tell userspace we're using
 start-of-frame timestamps
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfXyeLXFU/0wU9V
 bd6teukQRaicr85mKLCmRO2of5h8UMcWCVc6/no4NmW/z3HlJFXiQnI9Rcmq0bdXOdE7iIlosZs
 8qNsCr84v6AS9FwesciOmBcpmif9WlkUOucXGYTZhQFFfDGQvR5ONqVk4wlKFd9LrU4cT0wQ9wG
 RBdLEy6YCIzO//McfAJcJUz08ajrbihpVA9Q+9UDIttPk6LTDpIa0EV5ioG6g8PkzF09SNwCIka
 6Zhj9q9xQ1SrXsf9ynD5xe8ObzgyABDUnkESLHuFMtnL+avGpt1HlHN8izxnuQnXb5NG9G2xz/C
 YdQjg+4xj+c90JWRjugsuSdzwPUETZwgRkaG37cJBZfsmlySdm8Wp+fp6Nr1JhrBCYAvFNg+0Vm
 y7NkAzy7frOLhrDQfYY/E+5gOKJgQX/xw+zVkNQ/X9c6cnQ3MRGKrBJmRfoHx90RE8fZnHaELTB
 GssbSi09I55c0r4+oQw==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b127fb2 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=fiNrNDunhD4wYylgnREA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX8LEyrvI1Yr8G
 cztnyuRiY6j3mYffuoaJCk/G9tLs8ZLHKlSU9ACOiky6qrHSodfs7P7W8B4SrGu9E8WLoa6pR1i
 AjYlP0BRW5RiP3tQry18eExcTvlSkJ4=
X-Proofpoint-ORIG-GUID: ccQDM-_Po7HzBrxFss6SZh07zFikvoGK
X-Proofpoint-GUID: ccQDM-_Po7HzBrxFss6SZh07zFikvoGK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040035

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> On the SoCs whose CSID can track the start of frame, the buffer
> timestamp is taken when the reception of the frame begins, not once it
> has been written out to memory. Show this to userspace with the
> V4L2_BUF_FLAG_TSTAMP_SRC_SOE buffer flag, the closest the API has to
> offer, it is defined as the start of the exposure, which on a rolling
> shutter sensor precedes the start of the readout by the exposure time
> of the first row.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-video.c | 2 ++
>  drivers/media/platform/qcom/camss/camss.c       | 6 ++++++
>  drivers/media/platform/qcom/camss/camss.h       | 1 +
>  3 files changed, 9 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
> index 5de6ff5ecc76a2863e536fca1c40ae6b2de6dc0c..4ce87527b9b984068f5c9a9cc3bbdca645cff1d3 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -698,6 +698,8 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
>  	q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>  	q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
>  	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
> +	if (camss_has_frame_sync(video->camss))
> +		q->timestamp_flags |= V4L2_BUF_FLAG_TSTAMP_SRC_SOE;
>  	q->buf_struct_size = sizeof(struct camss_buffer);
>  	q->dev = video->camss->dev;
>  	q->lock = &video->q_lock;
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
> index 26e3f2aa3ef2485e0486eaa89f93b804926b6e32..e60aa29051e71cd70bd3564a01655251ba2f37e6 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -4839,6 +4839,12 @@ int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock)
>  	return 0;
>  }
>  
> +bool camss_has_frame_sync(struct camss *camss)
> +{
> +	/* All the CSIDs of a given SoC have the same capability */
> +	return camss->res->csid_res[0].csid.frame_sync_en;
> +}

Maybe shall be moved to global resources. But that was not introduced in this series.
So maybe some cleanup latter.

> +
>  int camss_pm_domain_on(struct camss *camss, int id)
>  {
>  	int ret = 0;
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
> index 8154fab54f99b12456cb377dc4ddfcadfcf8278e..da1095c436323639bc0fda5ebac8026a09565108 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -177,6 +177,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity);
>  s64 camss_get_link_freq(struct media_entity *entity, unsigned int bpp,
>  			unsigned int lanes);
>  int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock);
> +bool camss_has_frame_sync(struct camss *camss);
>  int camss_pm_domain_on(struct camss *camss, int id);
>  void camss_pm_domain_off(struct camss *camss, int id);
>  int camss_vfe_get(struct camss *camss, int id);

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

