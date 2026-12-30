Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591530;
	b=C6eM6ZhCdaJ9zIASP6FVwuOPSQOGIZefkW4tpi949eMgFkXAWHAXCmE8cQJtLzFyV5vD
	 ClTT2VUf76SlVVl2CC2W9q4YGTadRfb+nA4ecEuw/ZMgC7K998nKMJCz5VaehRUVKYI/U
	 bMgEgL+s9LHBaZIj2c4hjaT8Tl1IEZjZqPqYGKjlPl9ppyUBZa7zsQ9uhDkMMLYpEHB40
	 mhq7jTw6dELb9GGb435nxNymUSdx4VxHnGnYD12eom9qQt5JYgqKw65iI3U/Q0hi9nwcS
	 Zgw2GEOCywY2zNCxfcBeIH/S/Pdbey3eEyXzsEl2/fBx2bMKZRDtcDZeX25pyuDVXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=;
	b=TNle9RpvKp8BP8bes3D4F5Wfdld4kSjk/i9JI1yhrI6c23ZV53RGY8amIRgFUxFYPREF
	 vY68vA0du3hYHTZ7gnb7sagKUdQMsueK9nTFqf9WvHv6mhPybEL+eker1htWd1/SzT+1B
	 U4VH2yVp2aJL8hCm8wkfCg9vXwnGeZ2qDLpRGnrkcoQYuBtTeG9Cb6eb3v13zS/j+wCoZ
	 si/y1rcMQobwLttZ+I+awEfO8EDBnnSJW1wBDSJ2BXeJ3JZPB5aeiRzDxFZK753jiaBuc
	 aP1UQnPKpdwqRvf+dPayImLxqlKCeDbcjMtbPZ4LiUci/fdBXh12uAeRmDRfcUwNG4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bdoATACR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYI7MIeP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4D1606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4D1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bdoATACR;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYI7MIeP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNb2O92514769
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=; b=bdoATACRStb8GMEg
	hicuSRitUYGarahMzV7rx2OltGF2hBpZ/RASwiPHFNDdAztOTGwcK5x8YTDlzz9M
	4nr0Vvy85KJ1vgFlGZusewHUDPkRDG4kQZaHYer+Azi/oRDnENOLX9HIHXbKbG0M
	bA9MYWUWU/Z31hjc2pHrFdDVqs1YAcxxXTftxDsbqCNjGPfwv/c4W03dwTnnJuv9
	de7i9nVcS4STk56s42JVo3IphDOAZPfwZTgTmQsJdeQ1zAnF3S73GGFi0cBIpoMA
	iRgtPG+2A2d2SUnOa84zqfhaPXhccV9eyQm9e8Iv278ChXuxbrT8HlRE3zcx26PU
	R79A7Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp30qsr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:45:28 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f78875d311so56936375ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798591528; x=1799196328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=;
        b=gYI7MIePtr/QiYDrTJ59RIP4zIf9lZGffmLxaRDAEpL59j5b3pQlLvV073e34ZY2+H
         iw6LGjJQO7SEqm7h9E5G3H5DjOSFDOejLxyT3+uw00tkwnW/ckaJ8adMVQTkx1D6hmjs
         Bs/vZyJ2apb+Pm5nKEhhtN+PHjEx0o/1RdaKejPRZfsEH+F2F2nlvoSFkgT87Ivz9ypt
         tAI8ghnsOKChzFE9vCebBitwXPcJS1iQjoVZERi7GYIPdWEYBGXW9KAjlyPgR99ZOAim
         K/489hHQhkOySUshaP50A1isgMPva1omviEFTWAUpEBZXlOw1qUEsGkybizThjGBocJA
         PdOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591528; x=1799196328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=;
        b=mPpdL2r0sgaV7LHEUyudYgTtJ0WoB1tSMym4rL2IH1R0nmayPRxGOuVWvq18wQoJUc
         3o4lQLq4w/lmq7Fg5eXDeU3Co7fT9E3oCi0VD46AqG3iokAAPCCu6e24GuBw3fScxpZi
         EltNpndWVG5A8u/TlOKcGtuUC78WZSy/rgY69FsnVsaqNs2wU9/CSSyo6TSVpP1wd3Ao
         Z7Y3i3NaSE7NjAS+0M07xbzTsk5TUg2zgFIHGUk4dGKP25ThzZh9o+q6VmI8BOSvOkkH
         8rIUGUFkumSl0Hrnq6SrBr05yxIM9tp5us7mcjii2+RORG/oXmS+hriuxSLi3Loca8NM
         6pHA==
X-Forwarded-Encrypted: i=1; AL+hErEtzNgz1PfwV8/j1mCmZz2yy6mHXn/2SKa7uHBT6FYydlbTZP/yMmAzO/52QJSlaVIfsG2wabeWCkv99uY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9WwUlklB3YOtBRcY0fnK8mZbq5d72ZMw8gMEono9vGmj5IRcP
	rIN89Vg0uVwA6+NuQ3uV0hww5AwpnmPPV2E9FlUAEs5lOuNl4nNIMkF2gbh6qLmMt0oJ1EMz7wx
	78DWxRU8oHmMbdcWqmDpY+O4hVMbpc8Vjs8iZBziUUytPsmDcmJmbBboysWXos0gvZnno074JAw
	==
X-Gm-Gg: AZFdTZftEDJLY/KwKv8NTm7U+2M5UihNXXgkuMsj4hYq0ChxGhsg2Ehcgbfz41sz0LS
	28A2kXWb9tJdLoi8So5Kzlisa+6+GVTymVUjaG2VJ+txl2D1KTHJRtQMuu+AqA554Te6zYYIUJN
	Xc0E+zRgJlS/csJWjUdpzyi/GpuIcIDW9SOv/NZojQ9HyA3llNYINYrjaLEsIIatamgS0zltx6K
	f7qsM9sGBSHG+O5KSW5NWRUQvgXIjkD+HRTKTXLu6mZaHCT2m2een6LqZHtMjDhxhdFymQzDDpU
	F1teVVC7QQwRkifA7mqZVdEfDPCFoIIpHXXyfj2q3LSdDMnE7bVRf3DVHGRl/F22nKFrKuwXK0D
	61OqwzqtFFWLPzHOetYkUTMGVNZQ19ctUaNHxCIApdUZwVTs8B9EAuI77evxybbESpLNneZuuOg
	QLHHpn8e1z7wO26dckGZRjv2VUEFnI0p35liZ8zj3oUIdAjEH+KTmrMZk=
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr19114530a91.8.1798591528089;
        Tue, 29 Dec 2026 16:45:28 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr19114506a91.8.1798591527435;
        Tue, 29 Dec 2026 16:45:27 -0800 (PST)
Received: from ?IPV6:2406:2d40:1b46:8208:1ee8:14fd:283e:2e64? ([2406:2d40:1b46:8208:1ee8:14fd:283e:2e64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm50843561a91.5.2026.12.29.16.45.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 16:45:27 -0800 (PST)
Message-ID: <47444205-b5e4-4843-a007-ff755c0ce134@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:45:21 +1100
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
Subject: Re: [PATCH] tee: qcomtee: user: reject a response to a release
 request
To: Hungyu Lin <dennylin0707@gmail.com>, Jens Wiklander <jenswi@kernel.org>
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org
References: <20261226000750.58504-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261226000750.58504-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAwMSBTYWx0ZWRfXxEdEhyH6GnNd
 VfS59IoHePtmrtmfYJtM6EDB9+++WDM6MDw5u0tTZ76QJVHZna2JxL1LVIQZN15ORkaqcwv1o0F
 W+xDeCK4I9jZuCR8vAmW0iF54RTPoW5e7saYKsFyvj4gP39/ZzapJ579dM4vbalh5fto6PZu5Al
 QYq2yR7k1CkYUH20hmyNeo/RwgTNQK/v25fPrGfSgZkUdF1VulGOQ6s0tjCAuFZHBW4bbBXFkTE
 yRWjnyGwxWEP5fgijhW5LWhMrScyJF/SHqha4MhnwgQ8cWk2Bgxl2FShJz/lqJWbMOIuv2fMXOC
 SeQJ3jbBDyxDzB/+ohPpjCsHjph6PJ5BES5cCJ+HRu6g2EXpAtl6C7WuQWL81DAXiS0cXH1Abji
 FCdOhEjCUwvUiK6fEcL/upgv49AqQDxUyaHqaIVRpf/HjGYoJpk1W/9B5WhXvSVQ++74h3iul17
 y1nRla9nEm/4bJ2gQ5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAwMSBTYWx0ZWRfX4tzpIRib/HeV
 16TwugFWo4f/KVVswwlAtnwwIgh0ErAcu0PIQ1zEPgKrWClzUtTfvN0t+qCGMn6GX2QXR0SuyrU
 a72J4DqEBlhiIRhWYs6PaWQqgIF4Zy4=
X-Proofpoint-ORIG-GUID: asxYcDReb7OA8zTI0xYduhgsSrSOenan
X-Proofpoint-GUID: asxYcDReb7OA8zTI0xYduhgsSrSOenan
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b345428 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=BjNYZ6Cqun6gM-RNZHgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300001

Hi Hungyu,

On 12/26/2026 11:07 AM, Hungyu Lin wrote:
> qcomtee_user_object_release() queues a request to tell the supplicant that
> an object has been released. No one waits for the response, so the
> completion in this request is never initialized. However,
> qcomtee_user_object_submit() only looks up the request by its ID and then
> calls complete() on it. A supplicant that answers a release request with
> TEE_IOC_SUPPL_SEND while it is still queued makes complete() use the
> uninitialized completion, which crashes the kernel.
> 
> To fix this, return -EINVAL for a release request and leave it in the
> queue, so that the supplicant can still receive it.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  drivers/tee/qcomtee/user_obj.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/tee/qcomtee/user_obj.c b/drivers/tee/qcomtee/user_obj.c
> index ff424fc364b5..e5efd8a6afb6 100644
> --- a/drivers/tee/qcomtee/user_obj.c
> +++ b/drivers/tee/qcomtee/user_obj.c
> @@ -671,6 +671,11 @@ int qcomtee_user_object_submit(struct tee_context *ctx,
>  	/* See comments for reqs_lock in qcomtee_user_object_select(). */
>  	guard(mutex)(&ctxdata->reqs_lock);
>  
> +	/* RELEASE does not require any response. */
> +	ureq = idr_find(&ctxdata->reqs_idr, req_id);
> +	if (ureq && ureq->op == QCOMTEE_MSG_OBJECT_OP_RELEASE)
> +		return -EINVAL;
> +
>  	ureq = ureq_dequeue(ctxdata, req_id);
>  	if (!ureq)
>  		return -EINVAL;

Thanks for the fix.

I think it would be more consistent with the request state machine to
check for `QCOMTEE_REQ_PROCESSING` in `qcomtee_user_object_submit()`:

	ureq = idr_find(&ctxdata->reqs_idr, req_id);
	if (!ureq || ureq->state != QCOMTEE_REQ_PROCESSING)
		return -EINVAL;

This would also prevent the supplicant from submitting a response to a
request it has not yet picked up.

For this to work, we need to dequeue the RELEASE request before dropping
`reqs_lock` in `qcomtee_user_object_select()`. How about moving the RELEASE
handling into the successful path of `qcomtee_cb_params_from_args()`?

	if (ret >= 0) {
		/* No one is waiting for the response. */
		if (data->op == QCOMTEE_MSG_OBJECT_OP_RELEASE) {
			ureq_dequeue(ctxdata, data->id);
			kfree(ureq);
		}

		data->np = ret;
		return 0;
	}

This way, a RELEASE request in `QCOMTEE_REQ_PROCESSING` state is never
visible to `qcomtee_user_object_submit()`. It also avoids reacquiring
reqs_lock and gets rid of the goto done_request across the scoped_guard()
boundary.

What do you think?

Thanks,
Amir

