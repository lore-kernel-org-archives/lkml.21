Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313724;
	b=JvyZzBE8OPbviX+1XE27AHQUzNsKXhhFgNSkTrngf8sh56h7QxZQTEFloeUs3MuIYu1e
	 9yW0VVZ9J7ymrV78SweSTaeTnTu4iSLFsSctrTmQ0jUeW5ypMeNuDtQpoTU8RKiKRpM8t
	 X6f1t+B/+ym2V2yc2F8L5ddaJ2D4OBUgpxWeo0YCyPyVu9Lo1QdND6gAmRbquWtREIUbU
	 tLSf0jmKZe0KZbIxoFcjDhxlkbqAUyVMsEc7p2pws18LJXj4XEOSAIqCkZ8PTwpmAdNe0
	 e7AHiiHNuj/ZTA/3RSE8Abn/2VO76D+RQnkDG4brlqKUtJ54UR81fCJ4S6IZU2+7xxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313724;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=;
	b=TJmYI5T9Pvrxhb/h+AGHRex1HQe4fgw0E5pbmeaFzEsNd5siEvgfzR4lZmM8vXeVhsri
	 DOxmvg04rqT+P4RIJvq/VFcmV8j6E/AgdrzuOPIpp+oq7YEySXJ2P3Zi3EWWNdMaJ6TbK
	 HT1Ck4zV9PtWrwkwaD7sS0c2PsTBFQgDlv63SmvZX04oWbCxD6Av9p0A+H7its2Jvq8YQ
	 4sGYNUEG/bcwjQIiZE1foVa/vAd1vylz8jS+92ln24RMXGaYEjGxgzb3G6crX24n24+nn
	 hTgQ8EWDGj7kgd+HJzbMGD9UzHSGIlkXMO36TjxxHCQEkqY5ltKFI8nmpbakltfB5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rkt1XyZl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TeIuFKXA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB02606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB02606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rkt1XyZl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TeIuFKXA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fn7M11839002
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:02:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=; b=Rkt1XyZlzF+RlP0o
	3mfuQHoJwV0bQySOjTivuaWp/nwEIM/u7HWB/I5Y9P5NzrlwbgAmHfXJoVCH8l28
	Tsc9J/LVV4jVY3Zp5xFFUa2VE/MmQU4N+kteWkVlV7aBu5SNLB3YKFRcbHnMf3c0
	k466+joaAvfHtoVUplZ0AX/sbsYmaoaiHkBo1SZEuBxbUzf1aVoloXvNee3/ReDm
	m07DGwyQ1sI8bjmMdGB6UmQZ6C/CNpTWEYJJ3HUYiY2V2F5GIjwM4oF81z7jom3u
	rv2+Fn7hDaum1gzJIrnlJBvPtimlq3xNuMJlssxFTKA8eWni/XxViovpC662OtM9
	n96U5A==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjducu8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:01:52 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67c58f18a42so26173087d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313712; x=1796918512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=;
        b=TeIuFKXAsBT07FRXipixUsOZAH+wJ48YtGVvtEqtX8IXoGcBsWkzAYnVOUHqJkuw1n
         md+eHk4xmHP1+2UEJfp8xcKduxEEmCnkwB0eNwRSwhV5gxdEiaYwpnpAzfYhylCF97/U
         FC2kecwsKk0EvlPHsjqAIl3kBCGH/MRefm7cw7KD3QnxYBbL7LAlrFWd1M56bpuuUIHV
         cjz2BeN4QtuJjd+12IqPZyp3GNjwGLnkyzUs6TdIzPHuj1p3y4s3p2wOrx0GxmHHUsuv
         4OPXJdI4QnSetG57T1+Z0hZOmoLOyLzyQfFaBqnyRAgLbqB2mTyqVC8fdWBxLHzUwWUN
         X1NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313712; x=1796918512;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=;
        b=AT0+s86AoAmv46jTNS05/mOTaQcUNjE2WM9hYyJYREI0p4C5xjO8LDpIjwrt5Knyax
         n4IgGD+6/e17okshEaMvEORuMLdekMt5dro5O4fWgPMZWeU1clKLZJ45F9Vgjdwk0EsP
         fYzA29vC0iI6KSKY6gLf2lxh8UnV0l3ujZwEa2UjI1le4hoREaZ+Cz6YtNhoFnMSCWd3
         MqujLxGFtYcrbo38z+0fUZO6+2CW0Vo35taXP7r+G8R5tX+n+dnXMPSBBgGtULCWxDVx
         RkoeeBeutrn4cfrhRFHGFqA6/pN/t43pokhj9WonxHUm2PlPVeAqfjqJfFjii5guIvlm
         4GtA==
X-Forwarded-Encrypted: i=1; AL+hErHUtSIqzi9WPLUUsqXshtVoowyoVBEpCUBYXwbIA8PSAWD9PxUEhhT6DJXxhUHQcAnZd8Wx/By6TsMX2qY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8y1MjerPWoxgtJVgh61/5AIIBHHcsC6bPhKmTeqz3thCS0DocS
	++xa2eA+g58zwd+vgt1WMu9zavKqN6shkuJy7EcDay51EHmQc9r6zEM2DKP10MOXPY1UcBkaZw9
	YsI52BHNnqeRYz49FDR1ZOUcTzw0ClWHNCeKIijjQtNAzO4W0/FHNuj9aHqbFZ48AzAU=
X-Gm-Gg: AZFdTZcJnuVihldXc0qu5+RowN6gW/vJqbv2VMn5mGRzSPWqn7DmFgsnkk+OLSEj7HY
	wxZzrVGK0psRyDPcP2ettzMrZ9wS71aoKSbAO+21eo1hLCOdPjV5Z24ymMTrj5nZfJmDyRPVRoe
	aMgyFpYebl1iBQX6DnnQiPn6aWWncn7zbJwkxFnl+jLh4T0gg4IrI/1KpuCLm+HXleUHj8WDDBY
	3lRUx8KlgxgUQSKPLbFtb2MlrD73A9Heq7f4XD+zuTGI72s271dtLdaX59zLpVYMZWJFCNE5m8x
	Yv8i0vpFWy4DxwGe0iTCWFFMlaOVbvn+DNpI+95v6mgow7rnlTMeJ7Z4FPWHqM0RhtVKOdKJMNz
	U46NQVVMkKfwekzya5JaOBE2guK2fgT4PFA93dh8V+BGYzDMA6kPP/yP9U197fl4cWAgKpiOK5X
	WpWubUT+MBEpg=
X-Received: by 2002:a05:690e:43cb:b0:67d:a6fc:6bbb with SMTP id 956f58d0204a3-67df44f65admr9337651d50.87.1796313712094;
        Thu, 03 Dec 2026 08:01:52 -0800 (PST)
X-Received: by 2002:a05:690e:43cb:b0:67d:a6fc:6bbb with SMTP id 956f58d0204a3-67df44f65admr9337611d50.87.1796313711626;
        Thu, 03 Dec 2026 08:01:51 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm86818855e9.10.2026.12.03.08.01.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:01:50 -0800 (PST)
Message-ID: <19e03bd1-7532-40cb-a751-b01b930b7073@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 18:01:49 +0200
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
Subject: Re: [PATCH RESEND v2 03/12] media: qcom: camss: Add streams enable
 field to camss resources
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, Hitesh Patel <hitesh@ebytelogic.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
        Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
References: <20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com>
 <20261125182326.2767771-4-gjorgji.rosikopulos@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261125182326.2767771-4-gjorgji.rosikopulos@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: VogT0MeJ6ZleDqBbwyWCcFdEV5pB43R1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXxAwZN2bO5dsW
 kjWW/xaxhNK+ZxLkq0+nJvCwwihsMBpj17RlEZbU3UidOT/pnsz9EclxI12ot3dfSDBlXgqz3GM
 0MsnhJtnaK+8eW/i38Jdghi2ETgzqeQ=
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b119270 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=gmv_cWQL6D0Jf28gQFwA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX1Mp20UMkG+4j
 XSQ+FLfoveNk42Rd/LzJ82c5rHbbRzYpys1h2A46bjSEVu/vhwRakdMSI1rqgNzaRn663xA6Ybb
 V+hMNNGIQ99OE0TQ28pfK8rzxFLdsEYIT/lTXtKaJri3IUDE1FhyVcalMfzhr4tjz6wFAeVVoeF
 X7I8l4qbnZCy0cQEo0fNjd8Y/GSCI+HI52/7HVMU0EIwBx7LmO2/ArLNb6LtDK+3utYkcC/VPY7
 ayyIfZjZF5bc2yjK3xcqdF2uyOBlvd8kqDkGPgagUjOr+IsMbciz4NPh73eO/Wxkx2Jci4MND6u
 LyniTcTakFS9Jm+Re9IZnTtDT4NE1axt6V9MmDlyL+N6JU2scLstmsQC+XdmWUrtLub+OpXXbmK
 7WubHucbyc4xraC5bnx2s3P2zZ4enQ==
X-Proofpoint-GUID: VogT0MeJ6ZleDqBbwyWCcFdEV5pB43R1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612030062



On 11/25/2026 8:23 PM, Gjorgji Rosikopulos wrote:
> Add a per-SoC streams_enable field to struct camss_resources, used by
> subsequent subdevices to select between the legacy s_stream()-based
> pipeline and the V4L2 subdev streams API.
> 
> Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
> index 7564a7c46fa2..621ea2e3eba1 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -121,6 +121,7 @@ struct camss_resources {
>  	const unsigned int tpg_num;
>  	const unsigned int csid_num;
>  	const unsigned int vfe_num;
> +	const bool streams_enable;

During the internal discussion we have decided to use stream_api by default. 
This means that no need of additional flag.
The v4l2 is backward compatible so everything should work as expected.
We will need to test on all platforms we can test and most probably
ask for the community members with old available boards to verify this patchet.

~Gjorgji

>  };
>  
>  struct camss {

