Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665258;
	b=g0IchuRlQygPVXGsriDm6J8kZi8NCVkpiza/H0t9oJ1geKlifNlaLRzQaRTCoi53uYFd
	 ydkucx0f7yoVgd8mUx4e5Iyg4WjpcVhE0hxQhl01Znr7KWrasLrXr3q7qCyL7pU4UH5kW
	 58B/awLCr9dXe+SVClbUxD7q0i2jqdudxHOcFZMF29PXTDBtT4BezO0xj+VKAI/fqTsCU
	 9mNfzYcmmtv9lqz95HObORTbTJbnAEWD71PJZ2SiabOh6pFIV4+X8QmkHzLLJ5q+2Tq2F
	 VJNBdM3zJr2g8laA4ueNW03qn1JqbMG+CGVBpiCyW6Df9dlUeChhi2uQ2sXR+O7DO1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665258;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=hIm+3fQYdWRjC9NhSuyHv/PlnjoPWweVcUt8qBfTdAU=;
	b=4QoefF9XOZDclxTFIKB+Ohm/wfKj2vxyJyFHurUtIkJQl2XPtjyjFBXExW0UtZvYyAQL
	 hkpKRN+j3/a3jpzt1ShWYxTsuWPNnD9VAXGiS0Q0LLTUHUz7AnQkinAHKtB9j6HXyeI7V
	 ZAYwmcsAPTaeCzz11w+iTjNwwv1O+kCV2RZ7LUl3AZJDnYJGKxtZypzzbc6WSQRY5IN94
	 S+NeATa6G29YYRFz67Lnq+Zr/2P9hHedpsGOYHgSapdMh8MRWWnyQXlbQtwCsVghXFAka
	 FoTtjm1v/Dp+BQkAaYFKkU38jK5W1CBANJ2uIvHdGAYfbrBWDdhzfcleDn6qIGbaX4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=akI34ffu;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8443E606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8443E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=akI34ffu
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1712947a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:40:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665258; x=1797270058;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hIm+3fQYdWRjC9NhSuyHv/PlnjoPWweVcUt8qBfTdAU=;
        b=hKJzAabePqDc3wi2U7FH8ptL/6NHQPzLYRpqLrM9AVF+/sAXrNju8cz3uQd51cJkb0
         A4Smm1XEy432y1itztEo+U2EwbxAg08DMjoRIoos0erWdl4AS53Z5uqnOtVXbXD7nXBg
         aN/JJBgla1zr/DIYBo+B0zV35ksyPs8oSKVa8txekrBtTiZ1bxUixwZtdlTegVKuDa0U
         vpKmtJXs2qtIoMPKC1Qyirx6j9GRv7QvqmbjGSUAWYDaloZihptEWKnE0dhDx5x1zyBk
         WV0V/ydoLOxlMxtMKKu3eKxhDazRBMnsP6Xc6Z5tZBk+SO1XeXb47ZJTr4/GyukKl9Io
         FlVQ==
X-Forwarded-Encrypted: i=1; AL+hErG3AbCPXA9Po3qdjftgrjmKeE3H7odHhbzZtt3b/JnSvzN30SB4TsMYCGgZKFCuXWMe7XaoCYECuJCzzio=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3kQL5o3J7qNEC0byQHHcwMIln8fpZ+LP7rtR3bopJhq3koJBE
	+iYpWBLUlMqsGrNgzKKuF689Hf5CC8DaDHA3dQN8lG4UqGgBjOfM9HIdeyQlofLmp+PPHJ0Udb/
	PAExlWi7gURlE+ORfDbcgcPyFpI+zpqDPUNi5CMccghgmtiYgBSc7Z/O4JmOxCuSfjHVV7kVREU
	lnmQzWhOfXYp5CGHEiz+4JY6IW0adcYGa21dvFr7gQQuLG0gpLkP5ir9HtufmVsv950/254pGTr
	Aew15UvXmMpA+6AW5xe
X-Gm-Gg: AZFdTZeXw9OVwyBLSQBvq73iDzf5fKTZ/epIXoZssvnA8f43f3SEBOnjTSBSpetVKKr
	XVaiUzpURFOuSktQ3UVJ0vD7FTv8TpQSFf848Y6mWCUNIbogVPJGXoM0EC6AyQdXH4Ykm+TX9wJ
	ig9T7xa6yPrLuNnWoFmHAHSx7db1/2gDcx6k25B4NM2GFLNhSnSjkzWvDX6q3Hi+EovjHIvQY8O
	+P3/0ySMHr/Zu/5jbwPuvjPYn19NGmkUGoe0zGBJJGx0Hum8yRI6ZpGzo4x5K3Hy7HJUWvd2U2I
	r2gAhzOE4/tQGeykyIrWT1SdWycue1D0fUQUjAJJTD348GY+f4EUIucC5ptDK1JiVdKV+3nm1iI
	78dBWa8KkjKyUQpzgQey3hypH4gR8xsuZ5946+DRiblUJjl2/lJubv+pKn3Jp2iYeGhwoaCKAgx
	Et6iJs7WDzpcZdMyEAmZWKc0cBjPkght/5311L
X-Received: by 2002:a17:90b:390e:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b5e064d6a5mr9540306a91.49.1796665257561;
        Mon, 07 Dec 2026 09:40:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bc87866sm52409a91.3.2026.12.07.09.40.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:40:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71b270fa756so3841443eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796665256; x=1797270056; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hIm+3fQYdWRjC9NhSuyHv/PlnjoPWweVcUt8qBfTdAU=;
        b=akI34ffuZnwuIrkdHPL5m3LfJGpx2txtBoNj6UjGhyO+b5z4JqjPA/Y4Tg77FnK0rL
         1AaD0wBW7TXGNqmg6dK367Y0PHNrd8XRUPaU9sopgl549Te+X+n/VxZUjvepqow89IeA
         I5Nozf/0v4m5eDrc0zkwiLTIjf1oZqy5gqjXQ=
X-Forwarded-Encrypted: i=1; AL+hErEdFAwx+6g83IZFQSC6DZdOSgJHAEVSEMAJ8emS57tHBt7Dv6LmsYDM32Hdp1v/7Pk26I5ARlYGjcfPv88=@vger.kernel.org
X-Received: by 2002:a05:6820:1c87:b0:6f9:4f1b:3987 with SMTP id 006d021491bc7-71bf208be87mr8520636eaf.59.1796665255957;
        Mon, 07 Dec 2026 09:40:55 -0800 (PST)
X-Received: by 2002:a05:6820:1c87:b0:6f9:4f1b:3987 with SMTP id
 006d021491bc7-71bf208be87mr8520620eaf.59.1796665255477; Mon, 07 Dec 2026
 09:40:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115153.2995616-1-lee@kernel.org> <20261207115153.2995616-2-lee@kernel.org>
In-Reply-To: <20261207115153.2995616-2-lee@kernel.org>
From: Selvin Xavier <selvin.xavier@broadcom.com>
Date: Mon, 7 Dec 2026 23:10:43 +0530
X-Gm-Features: Aa3M54rEDxWehQXE4wTEdTf65QAxU2WAsrfFxAay7j6uW70WyGPhRa42Yu0SZ1o
Message-ID: <CA+sbYW3q49U0_RZp_MM4bK3qweYkjHAiy-4o-iO4Zd2zus_qXQ@mail.gmail.com>
Subject: Re: [PATCH 01/10] RDMA/bnxt_re: Validate SGE count in bnxt_re_post_srq_recv()
To: Lee Jones <lee@kernel.org>
Cc: Kalesh AP <kalesh-anakkur.purayil@broadcom.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Devesh Sharma <devesh.sharma@broadcom.com>, 
	Doug Ledford <dledford@redhat.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000064082f06620ebaf1"

--00000000000064082f06620ebaf1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:22=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> bnxt_re_post_srq_recv() copies wr->num_sge entries into the fixed-size
> stack array wqe.sg_list without validating wr->num_sge against
> srq->qplib_srq.max_sge.  Posting an SRQ receive work request with more
> SGEs than supported overflows the kernel stack.
>
> Reject negative or oversized wr->num_sge values with -EINVAL and set
> *bad_wr before calling bnxt_re_build_sgl(), matching bnxt_re_post_recv().
>
> Fixes: 37cb11acf1f7 ("RDMA/bnxt_re: Add SRQ support for Broadcom adapters=
")
> Closes: https://sashiko.dev/#/bug/linux-226287cf-d29a-408d-acc1-de866781e=
4c7
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/infiniband/hw/bnxt_re/ib_verbs.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniban=
d/hw/bnxt_re/ib_verbs.c
> index 92d8995b5895..2237d6d37280 100644
> --- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> +++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> @@ -2394,6 +2394,13 @@ int bnxt_re_post_srq_recv(struct ib_srq *ib_srq, c=
onst struct ib_recv_wr *wr,
>                 /* Transcribe each ib_recv_wr to qplib_swqe */
>                 wqe.flags =3D 0;
>                 wqe.num_sge =3D wr->num_sge;
> +               if (wr->num_sge < 0 || wr->num_sge > srq->qplib_srq.max_s=
ge) {
> +                       ibdev_err(&srq->rdev->ibdev,
> +                                 "Limit exceeded for SRQ Receive SGEs");
> +                       rc =3D -EINVAL;
> +                       *bad_wr =3D wr;
> +                       break;
> +               }
Similar changes were done in 7.4 cycle (commit 1894ed9a664d). Only the
wr->num_sge < 0 is missing in the commit. Can you update?

>                 bnxt_re_build_sgl(wr->sg_list, wqe.sg_list, wr->num_sge);
>                 wqe.wr_id =3D wr->wr_id;
>                 wqe.type =3D BNXT_QPLIB_SWQE_TYPE_RECV;
> --
> 2.56.1.915.g69d5ec7298-goog
>

--00000000000064082f06620ebaf1
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
zJH6Ivyz2skA36zh/px/UmF2ORX4Y0CY6GtU8/vxuN2j4rd2medlyifwALUm+KI3SsD782IwKLCf
8bNhYGiw4YxsbyX7dV7O4SNQc5U9ktrSKH3D4SuTnK/xdjca5PiNI2NTcBVmP7+u2bvVLdRqISop
9dpRkJ6xxhGJjxakljIxHdcZLXltxX4YM0Onf3agcjY3boIqnVlDjBwSZX674ZU+YVrcIlcRcqs/
W83e6PmIRFwpkKOhuLNKSpW5mZoEQdpnxGwE9U7qLGECAwEAAaOCAd4wggHaMA4GA1UdDwEB/wQE
AwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDov
L3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5Bggr
BgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUG
A1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUF
BwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDag
NKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJQYD
VR0RBB4wHIEac2VsdmluLnhhdmllckBicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQw
HwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFJA9fV7cOoiN64ws5XPC
J5qtayo5MA0GCSqGSIb3DQEBCwUAA4ICAQBFCIF4AxAiXVz6gX5YfFEbIYtbGFifcfe+QGc5cfac
CSzIrQWUPXAYAef3G5WouD2AKwa2tPGJgK2L7n1r2W4NIvr93588EDVnGgfMfWaFsB8VlLsPlH8Y
fLfaTdN3OQPnFFp54yK9wv8AtTIiTQcailMw7QX5x5GE6HVZElxf0V0Ljc2NrUQLoYzHzAU+sysl
6JQzomxjIfuXiIiUfmnWQdhO95kQchRdOUAaguLTV+RRfPZ1p54dRmgGEpJtzjGLdsrLkZ2rCN5j
cOTTXyxJmvlgm9jfT0Uy5SOPHdq1jtZbQyXrNT4fQ07Odmq3xQCUTi+a59IiC+6V7nFJ8zyCSk+p
n/iGouvun/owYzTmFxB6sVLWZcaWz2Ufcm7b6nOYV+pwUS/n6+6oFRKmGLrl0CRCF0AOph5p81aV
kgKuS5oXBoDefJfjKHuu5lJVelBx3n++iMGMW9FWFmXErCHy2d+L42Raai5X2PL8jAmh+lpPRDX4
CT9jL6xWM5QkCBtxyVKuxGxxUY2wczmVcQ1nGh9mGghI04Scs4OtE8Qh9LMOe2PXzxcV6lpF+yay
B3fwJWxl7miwNFjWuu9M6Z+rcjm3JF5srcAu2fp/VzQD4AE5Kq7ywukMvlU4Y3X2t+D2eU1DH8pk
c8mM1CtQWfWUboaoLABVmYmYfihDvTURkzGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAX
BgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1F
IENBIDIwMjMCDDy76dRYp65lyF2c4zANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg
D18A8WhNiwdxpGoCk0qt1z3hFxB6v6AMEdCalym5hq8wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjA3MTc0MDU2WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAtCe2BWHHPt3MDtdO53KBX66rWY2VROab2xnx
88mTGZ6xGc7rhgTTA7uGBCyoidPcVEjLPk16O+0e2I77dk3e8Y0Kl6r9/nYcFpfZPdLhcXNTQ4tb
OjdgP593NL+URqEf38afMFH7NYprWg3i0lOsC+7RU65+2hTm/3J+z+yhr9RLOLG48nv73K5s11Y/
rAB+MOj3WiGZ9ml678bcDUWWpCAqkkt2esruIXvC+BEob0SKnp9EjFZkEFkMWDpL7z6XVuXhHGZu
aMjLtDVxTbdu9pb2AeFXSbKVbSIlFG7Xb75Eqqwlc6+0wTtkgN/NqP41GYKxXSwYKSyiYvn51MQG
oA==
--00000000000064082f06620ebaf1--
