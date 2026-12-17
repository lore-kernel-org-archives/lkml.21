Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797525547;
	b=XXNHa8horDKriz+lICG2r0PDiTRUL2+ZVgZIUmX9PdOdb9jCvwlrtdxNk45t4cd6AMNS
	 r4skFmYi0Xq7LQJkn0oMqxaroByIk3qGT4zgdPqkdKi0Ngv5CznSUZwMU/HLDsgvp+5At
	 dLqHKC2r2EBN9noLKLhhNf/iJYdmv4gZG/S88cr9od2CqXi1LXCkaHKKDS84hWONVgH0+
	 Jn01nmrDHEtwyGrorPPfqzqHVW0GreciZHRTLXZY6yDLNprGnJKPvzT+T404IkxWJN8PA
	 r0PVeayYEW2PZ9EnHbbVqUMIthQyTK1W1vdvkcoxKTu5uJm8XacBf6EzN4yBc+4Ubtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
	b=P1+7Dr8gbv4SmJ+RvfmfRifQenidGNDHzYw+6AK9IMWme9OyCqEo/3nM9gQdI0K/ywZw
	 hVBgX9zu6HH4bqD18jbl4Uuy+6oUbRZf9GpjT5+ZVNKbjfIzM9aJp6/t2RiJVsDVsiFK0
	 Rs+sHwFHWSYnMLIMFBjx2R4lplON6aoR5JLgbTMqj1jj5temUYd00fMQSUzvOQO1IyI/t
	 vuZiCEfzZSlonjT1QV8nfhSp3UrtxBARewPFzM8vMkVWC37xtl/X+eTbFlvL/ecXSrbsE
	 l5LiILHY8fYg2btP5q09JKKCisvKxgYuB55CJ/6m6iSZVmr5BKSHUNr8I1BT/ytQA5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJQUQ8zY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ASgbvXNk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D23606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D23606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJQUQ8zY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ASgbvXNk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFca6T680847
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=; b=pJQUQ8zYTw1LfzVl
	bIIZ+zFE1Prm5Xp8p/FIOrGvtmeRpO6oMeIL1ul6q96jyYUfKAak+jnor9xEAZ1X
	bFujqZvEdhpBA9nWdMJE2+7wP7KZggLoVyOTKyXeSxdguaJOd9OW8AmR1wIzCM0W
	E5qK0Eaw4nqkyE3XjQKYnkc92yraXoW9+IlFx8veVaK0VVqr3eIptrBB/SEjy9tN
	A2CXrYZd32EjAQURhtNqn/f7HJeG9HTvnrN1a5qFYMARqP1IhIBwj0rlumNqxtBo
	aDpskfIZkhohTO5KE4UTzo9qAvkZth75yZnVRDP6bPylFqMQw/GfKMb+4UQtsvLA
	72j1Qg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s1dak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:39:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so275196985a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:39:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525544; cv=none;
        d=google.com; s=arc-20260327;
        b=OTQevoao8ZPZ7cFS43NEM6F/f2r/VSpVhjG9N+/cjO0tKbnVY/6dIEmHXiw/Om9458
         tGbTbLvxgzGQuNYa/qnXKEVuUmF47BAH3qY698aAOX6JEHPHLHqr1xIdOT8h0sIiFDGx
         o0qODqSbw0iHNXodbd3Z6AomxOf2IpVEcouGRBKtlYVUGC86My6iHumg1j5OmpiSP4ub
         JPNRiDd+cICp+pSnGMBSZOBatIHXyCSgEYDOcRsp3uVEFU6kvGTDfN3xUunHx2WghyoT
         8gKZrhX2pxuCc1Q1J+Z6trz+fOvmwh1UHIpwaAP4AqpXpA7SKSvNaEt/4Lc/8AyCrGbL
         LKYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
        fh=aBiqMNYPa2GSy0X2coOZ9afVLiuz0ZMERHmmCgM9jAc=;
        b=NBoSbYc2cq3IOoT0MPe9rpdxXEQFIYzN5Z3xYGX9nurCh43oIJ+XsUX5pTQLXKqx4z
         ILYZibqLlvIyg0vfpcA3QBv0ukD/DRllRttEdLAd1wUgtatAwCnGf2ltAOkPTZsKj4hd
         emT4HQV4T4LQi3rPUYznqSBMyDmzI3+ExsR3KH3/5aMeMhJ+9gMxqZFsJl4UoA3ROKtq
         BV6tSMgV15KmFIXuW+MchKq+1WwiKVtqGKdsp9r6NDy4aTuDgCK4KBBOD6NhOWGqUVhP
         pZy5ztljh+w5wQB7kqVeMNFOFn7pukIlmujmWZvR9WEhE5577Y9LXxBd/lPWVvY4k54h
         VxQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525544; x=1798130344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
        b=ASgbvXNkmY6pMDC5UdC8v3jKpdnYeRdffWw5Y5xTT+jbuOlcX91F+DlaQtlrLWOtjO
         5Rfqe10gLmmvFhWBOrxX16jIYgnvYF1S9tSlbhR8pY1YpC/vLiLVLC8iAGOEwWzMw18K
         /ZedFG9zr+KjwELTweA2l+/5g4EJwOyBVEL00RNfUz/Jd4O/HwdeNH0j053CrDL4Uu7d
         GeWphZAPQsCkv160lfWqq+heV90V/KllgLw9OjNaTtJUpXwcU16XlPwnOUsRKJ323SJl
         H9lxLt6TfmEX7GAyHMqkfUQ4v1jsvhlMZmM42ubfragwIHYQHkdtBvLp+FOhWD+BSQcW
         rXsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525544; x=1798130344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
        b=2cIqYuz+TedqlXXO1KgCJwErDPRLAlfUDS4zFUbzi3bV8auSrUWsgt1z2dMdBe36J3
         XistrdnNk7G5sA9vXY7FylU3xl+SQV/TfqNZ4lJrK5BbMzePlWT6+6g8T6O94/lM53jo
         zIlHaRqLS/bHEL7S43YLKg4T5xoTETgSv+6zz/8E2g27pKSs/tO1C1YV0GRru1iSPZb9
         pwhvWq3GfpUmMSWM1Vs1NVbdc1nFcXlv5hWW6GF5E5r7yN50U5HVUFPzVEkWlCXIavVt
         MdBQnUYiBxftU8tAPaYSVRRQuquHWPq5vYrqz/TdjjLfIrFUFn8/oYFIQtu7PLLTFObv
         e97A==
X-Forwarded-Encrypted: i=1; AL+hErGAkfZS9QqMmICgmNaXElm658Fel7bumNEu2kw9s4ezYjFWb0IlRj0ZuY1zo/umpS5mk4TIejEFQ+WRl68=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtyvcbc5Z5/uGZaqJ+DphiFONDOyiVP4nHW0Kzp0BPnicVKllW
	0PWg8BBCajK9Viygk0NKMT4tPSyGH7+nyQHgpyXxmPgBkEZlnXU4kxn2l9v8B12v257qo9H719A
	M9jhqzYzpwKeH8UOmFL6rEuCD+Ck3sHUTQmfGzgbJD/T8oo1qLXWiGjMhNI7fuP8Tdlwtg8b/X+
	l0l/33P4mjo/84k+YjU+1NJsAtw62pSmUKV5syiWBYRQ==
X-Gm-Gg: AZFdTZexYLzgReZJs+kGHLhMbzuOUAbsCZ1+9gZf5nHtXShZ2YfYeliySSvfXk/TJn9
	C+BKPmN+MFjmv69oqvyDjifJfE7WvgEl4UxWc4C72eZp7EE/W4j2oBqutLcKKrZSUmjhMEXiyyC
	EHla5xkkAfOAAzZFybNq/BFRxshKioEj20Vhc8wqNdBwZ949A+H7MiNj64JBscKpMp3josXR2yE
	xpaFLFCB5Oglrrn0+ajhwKITj5iPX+k5l9LYQ6yrY5H2uqIswaTj2vd3TwEiBuAWxcOQsG95MSD
	V85l/YqVYANftWdF8XMSdMEotdXwalZwWYFihms=
X-Received: by 2002:a05:620a:480b:b0:946:2a0:a11b with SMTP id af79cd13be357-94f126c80c9mr443545385a.35.1797525543641;
        Thu, 17 Dec 2026 08:39:03 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:946:2a0:a11b with SMTP id
 af79cd13be357-94f126c80c9mr443534285a.35.1797525542800; Thu, 17 Dec 2026
 08:39:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com> <20261217-multicontext-v3-18-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-18-29a163b875eb@ideasonboard.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:38:50 +0100
X-Gm-Features: Aa3M54qfz9-v1yaY589a9q8StLQCqFvAxfJyos4rVZSK4XhQ9EK17Dvkw54QDY0
Message-ID: <CAFEp6-2aoQ_FRk=FJrgLvZ92BK-KMLjHtb407NMo+-6niMNZNQ@mail.gmail.com>
Subject: Re: [PATCH v3 18/24] media: media-entity: Support context in pipeline start
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Jai Luthra <jai.luthra@ideasonboard.com>,
        Dave Stevenson <dave.stevenson@raspberrypi.com>,
        Naushir Patuck <naush@raspberrypi.com>,
        David Plowman <david.plowman@raspberrypi.com>,
        Hans de Goede <hansg@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Anthony McGivern <anthony.mcgivern@arm.com>,
        Vincenzo Frascino <vincenzo.frascino@arm.com>,
        Nayden Kanchev <nayden.kanchev@arm.com>,
        Konstantin Babin <konstantin.babin@arm.com>,
        Linus Walleij <linusw@kernel.org>,
        Michael Riesch <michael.riesch@collabora.com>,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Antoine Bouyer <antoine.bouyer@nxp.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: ac_I8WEvDohMwpTrjA-DCjg_Tu7mnAm7
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b241029 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=P1BnusSwAAAA:8 a=o2NEQ3SqNzGrECgs80oA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-GUID: ac_I8WEvDohMwpTrjA-DCjg_Tu7mnAm7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfXziuPqaA323jT
 sutgPr1SBWTL7UO13zRk2KqSTFnwW9Po+rM7ikR1bnOP3nVMPcByFNCfuY8G9aUuz7RWih9d457
 6S9P/Q7+eXVxT79LzWIpzgfCfJ45JlXHKAhPnuIJxUMRX/hMvs8ccsnEooRjdkHhM2xV1hQKA+f
 vYZi+UFcrwYDnIzG2QP1N6BqjXL9ADSRsw9lxpuy1ItYdYJF2oTLO6G5Qkm2vhCKbO3+QOn1akq
 tNspIYuwprCaeX9h4eKAlUxy7mIH/4aZWSqCQYxb0eYiEgF1wVr8jM2Vv89QGUVb2LNct5NKQFI
 e4I4a37hW4Httk0sd3QaS8YFhx3U6mnm25bV7iY86slL2lvR0gx6D0K05ZYZCeXbw+g7KecbU9o
 374+jo60rbGx8NiAW6U4FturszovOtib91ykmwOLKDmACS7Je2oKeyQ3YPNDof4BdVy4sJVCGnE
 tpbjQnzNDEGxhtqaoUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX6FAwz9+WoAon
 gHTNmgMq9Vi/5b6CSMAZGQD+C7G3OlHRWBqXq++QlLOYWOOyFJqLtwFKVdvRUxhBzueFWqVKYvc
 mQSjjTEICE29jCr0cvM9NzPmtuK9NiA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170066

Hi Jacopo,

On Thu, Dec 17, 2026 at 10:53=E2=80=AFAM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:
>
> Add helpers to propagate an execution context when starting the media
> pipeline. Starting a pipeline with an execution context implies that
> when creating the streaming pipeline all the entities part of the
> pipeline shall have a valid context associated with the media context in
> use.
>
> When creating the media pipeline increase the device context use
> count to guarantee that during the streaming phase drivers will
> always operate with valid contexts.
>
> Add 'overrides' for all the video_device_pipeline_start() and
> media_pipeline_start() variants to support contexts.
>
> Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
> ---
>  drivers/media/mc/mc-entity.c       | 146 +++++++++++++++++++++++++++++++=
++----
>  drivers/media/v4l2-core/v4l2-dev.c |  44 +++++++++++
>  include/media/media-entity.h       |  56 +++++++++++++-
>  include/media/v4l2-dev.h           |  57 +++++++++++++++
>  4 files changed, 286 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/media/mc/mc-entity.c b/drivers/media/mc/mc-entity.c
> index 0b4d2127efb6..eb94430082c2 100644
> --- a/drivers/media/mc/mc-entity.c
> +++ b/drivers/media/mc/mc-entity.c
> @@ -773,8 +773,49 @@ static int media_pipeline_populate(struct media_pipe=
line *pipe,
>         return ret;
>  }
>
> -__must_check int __media_pipeline_start(struct media_pad *origin,
> -                                       struct media_pipeline *pipe)
> +static int
> +media_pipeline_validate_context(struct media_device_context *mdev_contex=
t,
> +                               struct media_entity *entity,
> +                               struct media_pipeline_pad *ppad)
> +{
> +       struct media_entity_context *context;
> +
> +       if (!mdev_context)
> +               return 0;
> +
> +       /*
> +        * It's not mandatory for all entities in the pipeline to support
> +        * contexts.
> +        */
> +       if (!entity->ops || !entity->ops->alloc_context ||
> +           !entity->ops->destroy_context)
> +               return 0;
> +
> +       /*
> +        * But if they do they should be bound to the same media device c=
ontext
> +        * as all other entities.
> +        *
> +        * media_device_get_entity_context increases the ref-counting of =
the
> +        * context. Store a reference in the ppad for later decreasing th=
e
> +        * reference count when the pipeline is stopped.
> +        *
> +        * Fail validation if no context is associated with this media co=
ntext
> +        * and be loud about that as userspace should be informed it has =
to
> +        * bind all entities of the pipeline in the same context.

Isn't it a bit too loud for a user related error though, it should
already get an error returned, maybe a simple dev_warn would be
enough.

> +        */
> +       context =3D media_device_get_entity_context(mdev_context, entity)=
;
> +       if (WARN_ON(IS_ERR(context)))
> +               return -EPIPE;
> +
> +       ppad->context =3D context;
> +
> +       return 0;
> +}
> +
> +__must_check int
> +__media_pipeline_start_context(struct media_pad *origin,
> +                              struct media_pipeline *pipe,
> +                              struct media_device_context *mdev_context)
>  {
>         struct media_device *mdev =3D origin->graph_obj.mdev;
>         struct media_pipeline_pad *err_ppad;
> @@ -834,7 +875,15 @@ __must_check int __media_pipeline_start(struct media=
_pad *origin,
>                 }
>
>                 /*
> -                * 2. Validate all active links whose sink is the current=
 pad.
> +                * 2. If we have a media context, ensure the entity has a=
 device
> +                * context associated with it.
> +                */
> +               ret =3D media_pipeline_validate_context(mdev_context, ent=
ity, ppad);
> +               if (ret)
> +                       goto error;
> +
> +               /*
> +                * 3. Validate all active links whose sink is the current=
 pad.
>                  * Validation of the source pads is performed in the cont=
ext of
>                  * the connected sink pad to avoid duplicating checks.
>                  */
> @@ -880,7 +929,7 @@ __must_check int __media_pipeline_start(struct media_=
pad *origin,
>                 }
>
>                 /*
> -                * 3. If the pad has the MEDIA_PAD_FL_MUST_CONNECT flag s=
et,
> +                * 4. If the pad has the MEDIA_PAD_FL_MUST_CONNECT flag s=
et,
>                  * ensure that it has either no link or an enabled link.
>                  */
>                 if ((pad->flags & MEDIA_PAD_FL_MUST_CONNECT) &&
> @@ -910,6 +959,9 @@ __must_check int __media_pipeline_start(struct media_=
pad *origin,
>                 if (err_ppad =3D=3D ppad)
>                         break;
>
> +               if (err_ppad->context)
> +                       media_entity_context_put(err_ppad->context);
> +
>                 err_ppad->pad->pipe =3D NULL;
>         }
>
> @@ -917,19 +969,35 @@ __must_check int __media_pipeline_start(struct medi=
a_pad *origin,
>
>         return ret;
>  }
> +EXPORT_SYMBOL_GPL(__media_pipeline_start_context);
> +
> +__must_check int __media_pipeline_start(struct media_pad *origin,
> +                                       struct media_pipeline *pipe)
> +{
> +       return __media_pipeline_start_context(origin, pipe, NULL);
> +}
>  EXPORT_SYMBOL_GPL(__media_pipeline_start);
>
> -__must_check int media_pipeline_start(struct media_pad *origin,
> -                                     struct media_pipeline *pipe)
> +__must_check int
> +media_pipeline_start_context(struct media_pad *origin,
> +                            struct media_pipeline *pipe,
> +                            struct media_device_context *context)
>  {
>         struct media_device *mdev =3D origin->graph_obj.mdev;
>         int ret;
>
>         mutex_lock(&mdev->graph_mutex);
> -       ret =3D __media_pipeline_start(origin, pipe);
> +       ret =3D __media_pipeline_start_context(origin, pipe, context);
>         mutex_unlock(&mdev->graph_mutex);
>         return ret;
>  }
> +EXPORT_SYMBOL_GPL(media_pipeline_start_context);
> +
> +__must_check int media_pipeline_start(struct media_pad *origin,
> +                                     struct media_pipeline *pipe)
> +{
> +       return media_pipeline_start_context(origin, pipe, NULL);
> +}
>  EXPORT_SYMBOL_GPL(media_pipeline_start);
>
>  void __media_pipeline_stop(struct media_pad *pad)
> @@ -947,8 +1015,11 @@ void __media_pipeline_stop(struct media_pad *pad)
>         if (--pipe->start_count)
>                 return;
>
> -       list_for_each_entry(ppad, &pipe->pads, list)
> +       list_for_each_entry(ppad, &pipe->pads, list) {
> +               if (ppad->context)
> +                       media_entity_context_put(ppad->context);
>                 ppad->pad->pipe =3D NULL;
> +       }
>
>         media_pipeline_cleanup(pipe);
>
> @@ -967,14 +1038,14 @@ void media_pipeline_stop(struct media_pad *pad)
>  }
>  EXPORT_SYMBOL_GPL(media_pipeline_stop);
>
> -__must_check int media_pipeline_alloc_start(struct media_pad *pad)
> +static struct media_pipeline *
> +media_pipeline_alloc(struct media_pad *pad)
>  {
>         struct media_device *mdev =3D pad->graph_obj.mdev;
>         struct media_pipeline *new_pipe =3D NULL;
>         struct media_pipeline *pipe;
> -       int ret;
>
> -       mutex_lock(&mdev->graph_mutex);
> +       lockdep_assert_held(&mdev->graph_mutex);
>
>         /*
>          * Is the pad already part of a pipeline? If not, we need to allo=
cate
> @@ -983,18 +1054,33 @@ __must_check int media_pipeline_alloc_start(struct=
 media_pad *pad)
>         pipe =3D media_pad_pipeline(pad);
>         if (!pipe) {
>                 new_pipe =3D kzalloc_obj(*new_pipe);
> -               if (!new_pipe) {
> -                       ret =3D -ENOMEM;
> -                       goto out;
> -               }
> +               if (!new_pipe)
> +                       return ERR_PTR(-ENOMEM);
>
>                 pipe =3D new_pipe;
>                 pipe->allocated =3D true;
>         }
>
> +       return pipe;
> +}
> +
> +__must_check int media_pipeline_alloc_start(struct media_pad *pad)
> +{
> +       struct media_device *mdev =3D pad->graph_obj.mdev;
> +       struct media_pipeline *pipe;
> +       int ret;
> +
> +       mutex_lock(&mdev->graph_mutex);
> +
> +       pipe =3D media_pipeline_alloc(pad);
> +       if (IS_ERR(pipe)) {
> +               ret =3D PTR_ERR(pipe);
> +               goto out;
> +       }
> +
>         ret =3D __media_pipeline_start(pad, pipe);
>         if (ret)
> -               kfree(new_pipe);
> +               kfree(pipe);
>
>  out:
>         mutex_unlock(&mdev->graph_mutex);
> @@ -1003,6 +1089,34 @@ __must_check int media_pipeline_alloc_start(struct=
 media_pad *pad)
>  }
>  EXPORT_SYMBOL_GPL(media_pipeline_alloc_start);
>
> +__must_check
> +int media_pipeline_alloc_start_context(struct media_pad *pad,
> +                                      struct media_device_context *mdev_=
context)
> +{
> +       struct media_device *mdev =3D pad->graph_obj.mdev;
> +       struct media_pipeline *new_pipe =3D NULL;
> +       struct media_pipeline *pipe;
> +       int ret;
> +
> +       mutex_lock(&mdev->graph_mutex);
> +
> +       pipe =3D media_pipeline_alloc(pad);
> +       if (IS_ERR(pipe)) {
> +               ret =3D PTR_ERR(pipe);
> +               goto out;
> +       }
> +
> +       ret =3D __media_pipeline_start_context(pad, pipe, mdev_context);
> +       if (ret)
> +               kfree(new_pipe);

Do you want to release pipe instead? what new_pipe is used for?

> +
> +out:
> +       mutex_unlock(&mdev->graph_mutex);
> +
> +       return ret;
> +}
> +EXPORT_SYMBOL_GPL(media_pipeline_alloc_start_context);
> +
>  struct media_pad *
>  __media_pipeline_pad_iter_next(struct media_pipeline *pipe,
>                                struct media_pipeline_pad_iter *iter,
> diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core=
/v4l2-dev.c
> index d38c7e6780f9..87a05eb716b8 100644
> --- a/drivers/media/v4l2-core/v4l2-dev.c
> +++ b/drivers/media/v4l2-core/v4l2-dev.c
> @@ -1267,6 +1267,36 @@ __must_check int __video_device_pipeline_start(str=
uct video_device *vdev,
>  }
>  EXPORT_SYMBOL_GPL(__video_device_pipeline_start);
>
> +__must_check int
> +video_device_context_pipeline_start(struct video_device_context *context=
,
> +                                   struct media_pipeline *pipe)
> +{
> +       struct video_device *vdev =3D context->vdev;
> +       struct media_entity *entity =3D &vdev->entity;
> +
> +       if (entity->num_pads !=3D 1)
> +               return -ENODEV;
> +
> +       return media_pipeline_start_context(&entity->pads[0], pipe,
> +                                           context->base.mdev_context);
> +}
> +EXPORT_SYMBOL(video_device_context_pipeline_start);
> +
> +__must_check int
> +__video_device_context_pipeline_start(struct video_device_context *conte=
xt,
> +                                     struct media_pipeline *pipe)
> +{
> +       struct video_device *vdev =3D context->vdev;
> +       struct media_entity *entity =3D &vdev->entity;
> +
> +       if (entity->num_pads !=3D 1)
> +               return -ENODEV;
> +
> +       return __media_pipeline_start_context(&entity->pads[0], pipe,
> +                                             context->base.mdev_context)=
;
> +}
> +EXPORT_SYMBOL(__video_device_context_pipeline_start);
> +
>  void video_device_pipeline_stop(struct video_device *vdev)
>  {
>         struct media_entity *entity =3D &vdev->entity;
> @@ -1300,6 +1330,20 @@ __must_check int video_device_pipeline_alloc_start=
(struct video_device *vdev)
>  }
>  EXPORT_SYMBOL_GPL(video_device_pipeline_alloc_start);
>
> +__must_check int
> +video_device_context_pipeline_alloc_start(struct video_device_context *c=
ontext)
> +{
> +       struct video_device *vdev =3D context->vdev;
> +       struct media_entity *entity =3D &vdev->entity;
> +
> +       if (entity->num_pads !=3D 1)
> +               return -ENODEV;
> +
> +       return media_pipeline_alloc_start_context(&entity->pads[0],
> +                                                 context->base.mdev_cont=
ext);
> +}
> +EXPORT_SYMBOL_GPL(video_device_context_pipeline_alloc_start);
> +
>  struct media_pipeline *video_device_pipeline(struct video_device *vdev)
>  {
>         struct media_entity *entity =3D &vdev->entity;
> diff --git a/include/media/media-entity.h b/include/media/media-entity.h
> index 873392cf3491..7ce1e95ffbc2 100644
> --- a/include/media/media-entity.h
> +++ b/include/media/media-entity.h
> @@ -22,6 +22,7 @@
>  #include <linux/types.h>
>
>  struct media_device_context;
> +struct media_entity_context;
>
>  /* Enums used internally at the media controller to represent graphs */
>
> @@ -121,16 +122,19 @@ struct media_pipeline {
>   * @list:              Entry in the media_pad pads list
>   * @pipe:              The media_pipeline that the pad is part of
>   * @pad:               The media pad
> + * @context:           Reference to a video device or subdevice context
>   *
>   * This structure associate a pad with a media pipeline. Instances of
>   * media_pipeline_pad are created by media_pipeline_start() when it buil=
ds the
>   * pipeline, and stored in the &media_pad.pads list. media_pipeline_stop=
()
> - * removes the entries from the list and deletes them.
> + * removes the entries from the list and deletes them. The context field=
 is
> + * populated only if a valid context has been associated with the pad.
>   */
>  struct media_pipeline_pad {
>         struct list_head list;
>         struct media_pipeline *pipe;
>         struct media_pad *pad;
> +       struct media_entity_context *context;
>  };
>
>  /**
> @@ -1219,6 +1223,39 @@ __must_check int media_pipeline_start(struct media=
_pad *origin,
>  __must_check int __media_pipeline_start(struct media_pad *origin,
>                                         struct media_pipeline *pipe);
>
> +/**
> + * media_pipeline_start_context - Mark a pipeline as streaming
> + * @pad: Starting pad
> + * @pipe: Media pipeline to be assigned to all pads in the pipeline.
> + * @context: The media device context the pipeline belongs to
> + *
> + * Mark all pads connected to a given pad through enabled links, either
> + * directly or indirectly, as streaming. The given pipeline object is as=
signed
> + * to every pad in the pipeline and stored in the media_pad pipe field.
> + *
> + * Calls to this function can be nested, in which case the same number o=
f
> + * media_pipeline_stop() calls will be required to stop streaming. The
> + * pipeline pointer must be identical for all nested calls to
> + * media_pipeline_start().
> + */
> +__must_check int
> +media_pipeline_start_context(struct media_pad *pad,
> +                            struct media_pipeline *pipe,
> +                            struct media_device_context *context);
> +
> +/**
> + * __media_pipeline_start_context - Mark a pipeline as streaming
> + * @pad: Starting pad
> + * @pipe: Media pipeline to be assigned to all pads in the pipeline.
> + * @context: The media device context the pipeline belongs to
> + *
> + * ..note:: This is the non-locking version of media_pipeline_start_cont=
ext()
> + */
> +__must_check int
> +__media_pipeline_start_context(struct media_pad *pad,
> +                              struct media_pipeline *pipe,
> +                              struct media_device_context *context);
> +
>  /**
>   * media_pipeline_stop - Mark a pipeline as not streaming
>   * @pad: Starting pad
> @@ -1325,6 +1362,23 @@ __media_pipeline_entity_iter_next(struct media_pip=
eline *pipe,
>   */
>  __must_check int media_pipeline_alloc_start(struct media_pad *pad);
>
> +/**
> + * media_pipeline_alloc_start_context - Mark a pipeline as streaming
> + * @pad: Starting pad
> + * @context: The media device context the pipeline belongs to
> + *
> + * media_pipeline_alloc_start_context() is similar to
> + * media_pipeline_start_context() but instead of working on a given pipe=
line the
> + * function will use an existing pipeline if the pad is already part of =
a
> + * pipeline, or allocate a new pipeline.
> + *
> + * Calls to media_pipeline_alloc_start_context() must be matched with
> + * media_pipeline_stop().
> + */
> +__must_check int
> +media_pipeline_alloc_start_context(struct media_pad *pad,
> +                                  struct media_device_context *context);
> +
>  /**
>   * media_devnode_create() - creates and initializes a device node interf=
ace
>   *
> diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
> index 0fe8248975f2..53d28617ece8 100644
> --- a/include/media/v4l2-dev.h
> +++ b/include/media/v4l2-dev.h
> @@ -602,6 +602,48 @@ __must_check int video_device_pipeline_start(struct =
video_device *vdev,
>  __must_check int __video_device_pipeline_start(struct video_device *vdev=
,
>                                                struct media_pipeline *pip=
e);
>
> +/**
> + * video_device_context_pipeline_start - Mark a pipeline as streaming st=
arting
> + *                                      from a video device context
> + * @context: The video device context that starts the streaming
> + * @pipe: Media pipeline to be assigned to all entities in the pipeline.
> + *
> + * ..note:: This is the multi-context version of video_device_pipeline_s=
tart()
> + *          Documentation of this function only describes specific aspec=
ts of
> + *          this version. Refer to the video_device_pipeline_start()
> + *          documentation for a complete reference.
> + *
> + * Validate that all entities connected to a video device through enable=
d links
> + * by ensuring that a context associated with the same media device cont=
ext
> + * exists for them. Increase the reference counting of each of the conte=
xts part
> + * of the pipeline to guarantee their lifetime is maintained as long as =
the
> + * pipeline is streaming.
> + *
> + * Context validation and refcounting of all entities that are part of a
> + * streaming pipeline ensures that device drivers can safely access devi=
ce
> + * contexts in a media device context during streaming. References to co=
ntexts
> + * retried by a call to media_device_get_entity_context(), are guarantee=
d to be
> + * valid as long as the pipeline is streaming. Likewise, the media devic=
e
> + * context that contains the device contexts is guaranteed to be valid a=
s long
> + * as the pipeline is streaming.
> + */
> +__must_check int
> +video_device_context_pipeline_start(struct video_device_context *context=
,
> +                                   struct media_pipeline *pipe);
> +
> +/**
> + * __video_device_context_pipeline_start - Mark a pipeline as streaming =
starting
> + *                                        from a video device context
> + * @context: The video device context that starts the streaming
> + * @pipe: Media pipeline to be assigned to all entities in the pipeline.
> + *
> + * ..note:: This is the non-locking version of
> + *         __video_device_context_pipeline_start()
> + */
> +__must_check int
> +__video_device_context_pipeline_start(struct video_device_context *conte=
xt,
> +                                     struct media_pipeline *pipe);
> +
>  /**
>   * video_device_pipeline_stop - Mark a pipeline as not streaming
>   * @vdev: Starting video device
> @@ -646,6 +688,21 @@ void __video_device_pipeline_stop(struct video_devic=
e *vdev);
>   */
>  __must_check int video_device_pipeline_alloc_start(struct video_device *=
vdev);
>
> +/**
> + * video_device_context_pipeline_alloc_start - Mark a pipeline as stream=
ing
> + * @context: The video device context that starts the streaming
> + *
> + * video_device_context_pipeline_alloc_start() is similar to
> + * video_device_context_pipeline_start() but instead of working on a giv=
en
> + * pipeline the function will use an existing pipeline if the video devi=
ce is
> + * already part of a pipeline, or allocate a new pipeline.
> + *
> + * Calls to video_device_context_pipeline_alloc_start() must be matched =
with
> + * video_device_pipeline_stop().
> + */
> +__must_check int
> +video_device_context_pipeline_alloc_start(struct video_device_context *c=
ontext);
> +
>  /**
>   * video_device_pipeline - Get the media pipeline a video device is part=
 of
>   * @vdev: The video device
>
> --
> 2.56.1
>
