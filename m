Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673942;
	b=GOX/UXdPd0c4EZ3nUxiKPplYvZyeAJf4iPDGE5m737+xx13j/HAOcy950XNRe/kY8eJd
	 OOX2Vez4Xu4GU1rMxRlLzy/OWE8nlcu5GkNk7XgxN5BxPijRgxVnbSmxAq1fLJpYayPPO
	 Zilv5d+4S6O5baCrphox6ye3kCgZsVOAHtzmndAIxjEIikDV1jtkzVhoOmdHpqcqsN5wf
	 gFibbeTvk9HxqiGqi5Dv2FBvEItXKs8BNzX2wyiWS6C2iVjdN2QonrRy+GATrurZJ3Sb+
	 ZR7I35DKxGrUcUtlUSfSao0SXY+kISM5/CGNpfUfM5Bf7yIz5nMiO7re2sjl0wH0Rtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hSd+v6cJ4Y4HXlaFKHo5w4PSDmCrzh7h7Va07meqUi0=;
	b=mkeGzO9gx8ojrIKvXBlB4Ds3KwRxDlhgttKYekp6ag/9pu/SsY1eDDhNQH3Cr0K+gqYr
	 JcAIuSDmvZFOTrCgBFMQGavo8wEpWEwhBxL5McE5kw9mq5tWU7CzGkz064G5c7rsvLRLB
	 96E3pA+89dhHsiZ5lBZ0ZKzo2L0iyV8JsZzHhvDEk0N6td481H1h3u3ycTllJeHoHQP0R
	 xdwfcghZAYNqe/qGRv1QEvFY8wV/h4HizvB8FulneHHnzbCipW/ISrPGqGPJUxyg2lUKh
	 MKCAeF9hmOCXp5riDCfO++y0zOszhLb7XISn/gsY/Cjhhgq1ZFjW1bdrmWJOh+UEEGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8kJnnBQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f0l3jy0+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771A3606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771A3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8kJnnBQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f0l3jy0+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVaMx076783
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 20:05:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hSd+v6cJ4Y4HXlaFKHo5w4PSDmCrzh7h7Va07meqUi0=; b=A8kJnnBQDHjETQ80
	oQpvhUqpCoY3wok8Fnzojn8BvXZNzKPEiG38Wd0MCwd9LHhgDYiBv4qbW3wGEnzy
	qKNWVawmX1hxVdarrP27JiMrng5y9t5XOkgbPn9dIFqJuclsgs4bX4xtlzrdEZXf
	z3rPY6b2CWytOqCY29gmdP2HaieHTQoWdBZtl5htPi+krL27ZIZfe0qTVsEusftF
	3e3hc8+FI9PPmVm3k+4Bu20U5hmxi+Z+jnJOzLGaAFBi/5VZSehELrQhLU4/TuFv
	umCKWm8Nt1YZsBQfgy7NLjwWYaVywdoNdeYQE4PmxjRRcUZFFpTWXy8KKhEtsQ7/
	sTAP7w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayjews-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:05:40 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e5b2b411cso24900221cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673940; x=1797278740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hSd+v6cJ4Y4HXlaFKHo5w4PSDmCrzh7h7Va07meqUi0=;
        b=f0l3jy0+N2cpR+9hlIJCkhcHt7iYTP91jINupSLFp62SfhDWx5k9hINod6tTL6mdeW
         5N1xiyJ3O7JrHnkoAsAsJ0v6MIyr1aw2Xima4eXj+YSExkF6TFX8yP9w36J/qDNtJwMc
         zXv6jzP55CxbSDtBnhJR5fup/wRDXKZfHKMIZs845jL6kTFeQCHNem3wy2BAD7DTdgOz
         eh/nY3xoZ+jj3ZTkeJJvaYEyeT4ia2h7Z98gDg7yyfCND4mki4IJn7m7MKqYiJAea24D
         V4MrfGN41I4g5ND4SwxgQBI9ZPoMiWRklOJ67NQT56RcqlAmVRtoWKcLMfs089mTUZGO
         djdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673940; x=1797278740;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSd+v6cJ4Y4HXlaFKHo5w4PSDmCrzh7h7Va07meqUi0=;
        b=Ix7t1FVoApNAyfNRToW8o3/dLyE58Id0vkleHFPn39fuXY/s19c8Mt/dNPa7BX2Wt6
         XYsEtek0KyGFUimTyRxCb+UeyB+oEVmt/VXMXMto3TiWZZcxVOaEuhoLzjIyafnxpw9/
         NB25ak8XJpQRaL9RBGwYBhWc4LNx/hKLYYpRlHZpdVcEi5Mtst3+vnl96MhEje2Oyzxz
         uAbzOwdKTHBzZYWrUHJe0xQmMP6CD6XTPO8vbiPsf9pI4IePwExs7S5rWjIECB+HwIgG
         I0AhLYSsxKRzvFGsKZyUA2fp8Djh1XSTjhxeN9SlTmaEXPhDUZAca9m516Rc4pYWvl3x
         UpFg==
X-Forwarded-Encrypted: i=1; AL+hErGBXq/yCdwoPa+B5krqUQGyUtHN6vFm72BZ/bgahAez0FggrLuR5E2Ob6AFUHWnMyt6Ajqn8I4YX2oRtMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/c0fmXpSrlref1T/os5luWcYSqQQabBAv2ZO//Y6FbuEasG8c4
	aEBzqfXJ4aX8J0Opu0GylXw7e+Ec61VyGRItfFJ28hyDP0bcCPj+nBdZcb1FfJrNkuEeA7xra/s
	pm5vr96MPMOGnYgalz2b6O0pLsNcJTC+5EVM1aoXa0sHvJ7dvY0T7CHsuqbz0IpW+5vs=
X-Gm-Gg: AZFdTZcC6Lqzu+93leoyu++YoPXO+KC8HbiHVaq5Ng0TbvnSsEHqN9MYcb4YacIvIal
	Y1ZOA8um8geN/DqOhVC1l2rb0ci6Sggj+MJGuLqIE+Heg0H5QNw1V60neJ/pGOulvs2Ojgq5R11
	4jzBQrUzVUzdlbamVuZhNa4tDFz9p5ZIGZPSH+yWbdtEI1/q8sVDtkFyj2sy0PmpmqgzpDfYPk1
	VrlrBEHpAKgfKm328VOi3m2UuVEHDhCDe+SnuNbcgWca1OqSSxUkNym94usvT8jIO9SwZ2vSu/o
	IeaEeXoHh9Aku+HqzjaRTgVJUjD8/nFkPPenMBjvEGxnENB5ycACkET1gdciARll2yE/WGoUpJU
	xaFRWm0lw1QBQYxdBLThzJqGL173Ta39qwPeKpi1QHqk/P47x5pqIAk97tqmncQ4=
X-Received: by 2002:a05:622a:1901:b0:535:a5fb:67f5 with SMTP id d75a77b69052e-55e38d7dc9fmr172040541cf.65.1796673939610;
        Mon, 07 Dec 2026 12:05:39 -0800 (PST)
X-Received: by 2002:a05:622a:1901:b0:535:a5fb:67f5 with SMTP id d75a77b69052e-55e38d7dc9fmr172039741cf.65.1796673938931;
        Mon, 07 Dec 2026 12:05:38 -0800 (PST)
Received: from [10.5.0.2] ([187.14.57.86])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm97979696d6.6.2026.12.07.12.05.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:05:38 -0800 (PST)
Message-ID: <a829a340-303e-4a19-9b9c-a84c3e18b48e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 21:05:36 +0100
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
Subject: Re: [PATCH v3 4/4] media: i2c: ov5693: Use autosuspend when stopping
 the stream
To: Marco Ziliani <rylos78@gmail.com>,
        Daniel Scally <dan.scally@ideasonboard.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>,
        Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>,
        "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org
References: <20261128-ov5693-fixes-v3-0-bcdd169958b6@gmail.com>
 <20261128-ov5693-fixes-v3-4-bcdd169958b6@gmail.com>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261128-ov5693-fixes-v3-4-bcdd169958b6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX73vkkv6hxA8h
 +AUpOSsORvN06/0Vgw1aqE4edsSOWyXcX7JJz/wpgOsuuH+39Cjm/YSda/0LeDEvEqsQiTQcFyk
 M6RQ6Q2vgJl2mlDPOMdB7nXTb/aEWapTXQmerRyaPlfOXy98gIhsNxpOraoXg4CXGXddK1pxFm+
 qZnq02tNQo6vf2OtzReEwAb4D+9eOmUMDGhhMqDo70L8TygOO3nCAZ2o0RTjCt/rqcEQXyqSOvb
 bWGXSe86Fq/qrlH4S492TUwHzYbCUEHpq17AP8QOYh8KKbNPoFTmCpYocPmisvuPzhPAWpfb29+
 c6cYgFv/JhNRTF8YTn9g84K8L9HIiqsTzCzX3Um8e9G+3qXU8pBjHGou711+eNdz0//fJmLyZrq
 m1W+B6issR6+hXdjm+STncmlQnKzPdTJbqzN3x+2i5u6PxwWzahwhWQraAIUOZd8muIW3PXNl29
 YCC4v17IILuRVOIl/HA==
X-Proofpoint-GUID: D9DHkGrQfdRFm9FafGWyYBUEUA2qwV3b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX1QrVW61THNyy
 9SHC1DF9Ic3lrU3VQPJUnOZbk60XFhVWOBQ8QUmWeR49HixW2sOckmWrFz1kyAGJkuDiT3dVXZr
 VGky8KoRAbmj1dm5aY0d2Vne72+Lpz8=
X-Proofpoint-ORIG-GUID: D9DHkGrQfdRFm9FafGWyYBUEUA2qwV3b
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b171194 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=rbVJfw3IrUEB4xn1y9Yb+Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=pGLkceISAAAA:8 a=P1BnusSwAAAA:8 a=LbjcC2kGAAAA:8
 a=EFwYhBoqAAAA:8 a=EUspDBNiAAAA:8 a=TnpEgahyIMPFjQaNMLYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=D0XLA9XvdZm18NrgonBM:22 a=wkD_FXWuM03SqqimxJpr:22
 a=DI8J5I36yaIh9anXrFBA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069

Hi,

On 28-Nov-26 00:11, Marco Ziliani wrote:
> The driver enables runtime PM autosuspend with a 1 second delay at
> probe, but drops the usage count at stream stop with pm_runtime_put(),
> which doesn't update the device's last busy time. The autosuspend
> delay is then counted from the runtime resume at stream start rather
> than from stream stop, so after any stream longer than the delay the
> sensor is powered off right away.
> 
> Use pm_runtime_put_autosuspend(), which marks the device busy, so that
> the delay counts from stream stop as intended, and a following stream
> started within it doesn't power the sensor up from scratch again. Now
> that format changes are written to a powered sensor, keeping it powered
> between streams no longer leaves it in a stale mode.
> 
> On a Surface Pro 9 (IPU6) with autosuspend_delay_ms set to 3000, the
> sensor suspended 1-2 ms after a 5 s stream stopped; with this change,
> 3.7 s after it, i.e. the delay plus the autosuspend timer slack. On a
> Surface Pro 5 (IPU3) with the default 1 s delay, the sensor suspended
> as soon as a 2 s stream stopped; with this change, 1.1 s after it.

I'm not sure this last paragraph of the commit message has much
added value, IMHO this can be dropped.

> 
> Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
> Reported-by: D. Manresa <dmanresa@gmail.com>
> Closes: https://github.com/linux-surface/kernel/pull/181#issuecomment-6436016335
> Reviewed-by: Daniel Scally <dan.scally@ideasonboard.com>
> Tested-by: Chris Simpson <chris@nilk.net>
> Tested-by: Tony Garcia <tony@loafecho.com>
> Signed-off-by: Marco Ziliani <rylos78@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans





> ---
>  drivers/media/i2c/ov5693.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
> index 6e76e289f..5c64ae063 100644
> --- a/drivers/media/i2c/ov5693.c
> +++ b/drivers/media/i2c/ov5693.c
> @@ -1098,7 +1098,7 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
>  		goto err_power_down;
>  
>  	if (!enable)
> -		pm_runtime_put(ov5693->dev);
> +		pm_runtime_put_autosuspend(ov5693->dev);
>  
>  	return 0;
>  err_power_down:
> 

