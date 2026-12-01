Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114876;
	b=ZuUMZjeKkSKRa3l1e4UgYSPybbp/gfM6/nxvpdLGKzuIclQEneb94q01WD2Hhsn1xtvu
	 Ka90yh/mEL5SOYIf+llr27Zh4f6HLvDG40UWomPB4IExVaqaVXohhcMCIY7cAKIip4/xF
	 ozoRc0R3MmYlSppOPira5HOpQ0rb6usY+pRoSEMi328EadcgbAtBDFuukmqAOiRe/f1ET
	 UmWDOisyJ7qgjDcasZtxPouW+/EZOI+Xj1KynAGn0fzGxq8DClXmilGri3VXww90ko0zY
	 uGneVBlUILic6YfqP0wlyfpHgkD03aB6bptXmK1Bt/vUYfBREJ4sN63TIl59s8nGCtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
	b=QYQK8Q2wiSbkioJk72O8kMPLQj+QqjPYzyvjHLobett3mDdf5xA/d8h5XUbmVP5B9I5+
	 u5P681d9KSLl6CuZsLX4mLxysdEsVfO6UZDpJWCUUqEOm6VDdKpx6zdJl9Weo92efC3IU
	 rWP3O24rJxUsjwiy2ZGQZUVcgYMnuRXEKYqgHJbL/sGqigXEDkoc0EZ0K2roaEe6VhWlI
	 QogvrJUJEAGBrWF3dQ1cwgeCUen/0+hljQ0Pb/YNZ4wrG6ztgSOH6nGmtvGOsz0hD5/UX
	 +/eM/MFIfAqXRN45Hah//2ly23hn77+rMokgd14Xp0UyGbaUX3jt4ANKKxxCMqZfgpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Je1zTvUm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0+qo9S7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454F6606A334
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454F6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Je1zTvUm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0+qo9S7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14uBcg743263
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 08:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=; b=Je1zTvUmgWp0qv7Q
	f7R50132i4bR8pUr7TSYcEszRTLqyVr9W8kgLULFCSDmiQQkbVNNo1SqAzR/ZbSe
	y98sSwxmH2l8TK/ND5hDMnPSq8q4HLqcT9/68DsLSmCMe7TSt9GW81Nh+fy/aaXI
	up2zo9QZWtiJ8l5wiEYFrXbCr+gr+phqfJhVvdYGTP+4iU868MOny0MYeOQG0Vhk
	IuWd2AEnKFxYFDeHFtTCrBiT9lIuimEML/RQ6zb3LIGGorGXKAcOmHqB+0K8vkqu
	BsLBBnVKIeSVLfPPlBd+a8j3t8ljctiI69PSlwHHn9kg/hsaAJ/SXNBNoennTUlA
	0svVOA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4rvsu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:47:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so7038927a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114873; cv=none;
        d=google.com; s=arc-20260327;
        b=GjIYiGLIoX2qEXZNwU3XIF5C+cFKeYBYUOGDtp6cqlViYANNjxsTooVTXGlySIZ2Xq
         mnINMkkSxmBCZ5LFMNAA4jo7QQLJNMaTjV87zG9Za4o6vBNE/qoarD91rTboA7IkVlD8
         LmfJQSHk8Z+Kdgg0Y4OU9MngHChdO6v9xuKCXzuePugCEldrkZDMrOGcqjDm0apAb0hk
         a7+jj/5DdH/d7YKGk+sXRFNXSY1F+2MpamguhCAzvTcIh911qF5K1gX3EHWjOtLBlENd
         0oVQDJe7nOE63V5S6dcmN3AhfYDQ2EAlItc7oHuQuBlYSudIHiN7XpuVL+kwmRleWo1V
         jzrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        fh=T2qaxyqezoEkKiAZ6Do5+Y28ErkgyMnDzvXhD2Pw9DM=;
        b=bvgeFhRd3O4rTx2lQ0GXk5qdv4g6CpEfbYMzaN6Td4YOiltY0s0WilcPAJutfjU8Zo
         y2DvuhGXvekDREV64bvnVKx9FnRWLKpf3CLGcWfkGmwR452zqLZgQpl82gxAZj54T+d4
         Q+qjqFjQgkzr5wOzrbsNhnTLwA8eawVfed2H3tJs7Mmk4Ttg88kHkGlr1de5mlk8aGoa
         K0FBROEaCiylypULlrTW8xSJkV0NBlEPhx1LdBpK6XOvMlK+0FPpYoB6EcXb9C8P0TZb
         4oUA5fMHj6BFP+fWX1gEG10NlbBl68Ua6cuf3KEpOfesN9oJW7OrX+OQrmf69H3dNBCW
         33IA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114873; x=1796719673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        b=G0+qo9S7H7EAxbccgrJpUpI32O66JZl5KodUt4OLYmsptzUajcINpNhy3V5LsNSiDF
         y4/BH4wzST6QWj18Cf7CZmtIuzHEmps5ySoqO+uQumTzNK/x714FT4cDKj6JGXUO07h6
         TAUShm+ssIS++/BZTFoJIM7sL5HK62UuPd6+QnQRzfZxmDpbeTyjg2Pzn+Elh6umsXqq
         us9hmBZ5lEGIyPEO2MEgpp2N961hRxOWEREyvqcpoPtxOTTLRVE4yM6gcK2Kbo8G1+jB
         pI463fKqsUOXpS/ONZiYFCZteEBRkxZBVZTrusu9mMeLtLO6R25fv1YageOzDsYuD6vX
         EJMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114873; x=1796719673;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        b=Kmuhr59OO2xQDQYSAWQDPqRbSSW+hPuyFfCZnetjloSacYdgWR/7yWK375X2FDNScm
         vtXPxwE3wvmduGrDS462vB0/cdHp9FMRK97bWT5UmsKNeAmb8iT19jFOnL163TP3M2WQ
         WMsqgXKf6cgaD4LBx7eKE7BAjtXbLdKbQVbY6fpSXEunP/TtGLBTXgeEPLpR8t2Q8rvO
         nFVH+sTFtkaocLbWqRlNZ3q7m2/AkhIF4lsoJ3zvj+8qAgBQDUrSXPnjnGkM7wv6i7Bk
         G9mOAGlNTkeAxXZq485OxmM8QS/O9MPDQec65qBlg4tWQzO274Hw+d/7GWKxH4qj7wrt
         vCiw==
X-Forwarded-Encrypted: i=1; AL+hErESvE3HY/0ZDLxGEvjIyzy2QxPbfnI5UOAzkA6yFn3nTkxM460WOyx0cJtDhhrl0aJ8PJrU1YWrzMgcG0E=@vger.kernel.org
X-Gm-Message-State: APuU4Z//pZIbZE3VUMYF7O1O1c4yNkvGQMkbpfFt5lK4PBRg4Cb3RrKR
	WqcJi80cG78qOoWHQ6g/UBMzTzHHWo+XNMuR3S06Sdd96kbdsLvs8bx63xuWbQ/TjGpvxUtqhKy
	0FtSWnLUV35Y8hwRkCV3iV9C+yCxMKbFOviLbE9FMcQ8dlOteTEIL8FoX8KuYhlDPNzC0BVnyLt
	QP2JiJVdDx2DMlZyIrfzRkwOT9RaDXIzYU9aYfh035jw==
X-Gm-Gg: AZFdTZeFb2AX3flDzV02orI+Aq6KjWzFTOll6cOZxPVzurqBlCQUyVtz+avzhN5VJM0
	1eMM+qH0sBbyY/CoaGsV8mIkf7UqSAJzrlrzBtx+hol8qAqO9jpMHatCgcGl9YVnZR+J9n30uZ+
	0D0iejZTJJXoHeLfYsi96PYhL6D7I+uYn4daqUg3NHXxufChNt0t4a14/cyw==
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b41c95e7cbmr37814453a91.48.1796114872842;
        Tue, 01 Dec 2026 00:47:52 -0800 (PST)
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id
 98e67ed59e1d1-3b41c95e7cbmr37814420a91.48.1796114872332; Tue, 01 Dec 2026
 00:47:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201083948.2283803-1-arthur@aheymans.xyz> <20261201083948.2283803-11-arthur@aheymans.xyz>
In-Reply-To: <20261201083948.2283803-11-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:47:41 +0100
X-Gm-Features: Aa3M54otC15hf7tNVGpPwS2afXes-UDDoqx5xlWBQhP0rqPRYhQWoesYmH-Jf7E
Message-ID: <CAPx+jO9jNVnbUbfmn8FQRG87ML-PrnJvLAOXry-qf0SW6AW94w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 10/12] wifi: cw1200: check
 sdio_enable_func() and IRQ subscribe errors
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX5gfQfIWu7qig
 pQtL+sC/3Xv6VAKdeAR2hgMdYW1Sbf/8tsUG6QRrMgRQa7dHNJTjAIppm86vQnmhXmI2YUZiq2I
 49PtWWdvv/QrAzonisXmgQKtKYvQTNhxyUNAWNw4zAODXoks4A/pl7JglmUfl/5GIeWts6zvqHw
 Yh3nOcnQkOHMpaphmAyKNWlf59R4W77s+VMTplBMP4B/U85jrN21jD0FdHNr2jOUg/sBlw4qoSi
 +hfpfm2BvydoCU0383Fxh34tg/i06LCx8r71ECsxFlvzFquXQ3Uw8Fp/NwvXz99pK4TDVBl06+a
 eHWjam5bKRCijVuu13z8DFZbWtwfd+n3OLLfR0ShncIDMRIZws7vbt9OD0od8JxxQNROf7b7qIL
 lxEmGHFGyNJ0Y6mBxnXzjxMMpUdld0iPF5Ev1Q3WeSKWMERoSrursM84EfEzIzWr7L/iG8aARqn
 CwGY0w/j/oK1WaiQ1lg==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e89ba cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=xu3WEwhe1dJh1zfISB8A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX0oHIJ6LnY2Dp
 wBbsFYZyXQaj2tgt9xLc2bDosnHIaslzKVubPXjgteTPNHFpsEeUHglB6G1CsNXT/UT0ocTjb+b
 AxBo7iKYNqpTh92ljTwVjI3iEMxXNyM=
X-Proofpoint-GUID: p3xhttGyYla5vry1h_98xdNVZxTOmE1c
X-Proofpoint-ORIG-GUID: p3xhttGyYla5vry1h_98xdNVZxTOmE1c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010034

On Tue, Dec 1, 2026 at 9:40=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
> overwrites the status from cw1200_sdio_irq_subscribe() before checking
> it. Handle both errors and unwind setup on failure.
>
> Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLA=
N chipsets")
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
>  1 file changed, 15 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/w=
ireless/st/cw1200/cw1200_sdio.c
> index 2f25cf0028eb..b992f6cd6e79 100644
> --- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> +++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> @@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>         self->func =3D func;
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> -       sdio_enable_func(func);
> +       status =3D sdio_enable_func(func);
>         sdio_release_host(func);
> +       if (status)
> +               goto clear_drvdata;
>
>         status =3D cw1200_sdio_irq_subscribe(self);
> +       if (status)
> +               goto disable_func;
>
>         status =3D cw1200_core_probe(&cw1200_sdio_hwbus_ops,
>                                    self, &func->dev, &self->core,
> @@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>                                    self->pdata->macaddr,
>                                    self->pdata->sdd_file,
>                                    self->pdata->have_5ghz);
> -       if (status) {
> -               cw1200_sdio_irq_unsubscribe(self);
> -               sdio_claim_host(func);
> -               sdio_disable_func(func);
> -               sdio_release_host(func);
> -               sdio_set_drvdata(func, NULL);
> -               kfree(self);
> -       }
> +       if (!status)
> +               return 0;
>
> +       cw1200_sdio_irq_unsubscribe(self);
> +disable_func:
> +       sdio_claim_host(func);
> +       sdio_disable_func(func);
> +       sdio_release_host(func);
> +clear_drvdata:
> +       sdio_set_drvdata(func, NULL);
> +       kfree(self);
>         return status;
>  }
>
> --
> 2.56.0
>
