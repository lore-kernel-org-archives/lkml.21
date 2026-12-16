Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460660;
	b=2WSeFm8twFBjYCb82lcEqkoLLfbx4oQF4HY3/DH4azF4Vd1C7QNZ3aflKkELXDm063nj
	 xeiIa37TKphM2PDAHFalHctyzUl0mYRdec+KQbEO8OrQHhSk7OKA3GE1HvpfENx9tgAqd
	 z3BcIP3K7w7W3LsbNTQGuK53pUeNh8Kfhl4l/+EffmAQGAvogPyVX+TyITByE59xxVpF2
	 g8jTJ1YRDod4H41a+ItjR1zxF759Anr/msomM2FBEWmlZT4ws+zP0V6I38PAhrf5HMaG9
	 QcDwYqcFk5pQ+0PXq547EY0IycznVIQMciHCDd0pK0kh7jYxP2iiNmThQI2bw6g7WlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
	b=lB/msf3OZGOVC/qJW+kaK9uWLj5KgZkG0KdzPYuZ3B3XxNEzePzdmkQTybz8oJc9Fl86
	 1fysEBVoRmdrsd3T9HVSPpdB8VN8p3+20BSrj88KtFIGbcZYUWYo2JSbmXODsaQrhMgKZ
	 EkzwYQQ487f0sUhXmIL59kqjlcIvVhypS5tqUkjWlYpBlwl77djWc9/YbDHfD4iSD/QSp
	 2Z8/9Nx1r/6QcQeFRDlIcr9LiaSZHwENxrEhFdcUKkuvfyRWQyfmI+xRhdKXIg6naWFtD
	 ngx7DBkOtjeFLB5VztDCwseD0vKH1HMoWKqdYeoTlE+MUYcQZZEWD+RsflYFUq+4y4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw96c5dR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A054606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A054606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw96c5dR
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso83916a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:37:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797460658; cv=none;
        d=google.com; s=arc-20260327;
        b=XExR/yeVJWL8pfNuhoku1oSkhZIvsRL7TH7Od/FBK2jbopyjrvgS12YyCjgDAsFtVh
         t1tf1ziqNj+1FY/+TXD/7wYKM4C8f2t0yn4mWXN7XGchoy0CCUfPnCnqPvnMoDOl60UR
         clfUneeTrGNUlV8UeLKOD34vh/htVTwmoYE2EkTIoOlTs3FeNcHsDfM/37/oo/yZdrxF
         hGkIHapA9E6Vj8bF7Puv507T7BCBMLf6tZ9qaHZQVqfJdqUte2ePchQVTceGfHXieEzT
         teQt0ETSqt4kk69W6/7Lsr7a1u0Rurds00H2ZfHOqTbsha/4yiOVFGFPYSKGq3cbcKLI
         WGKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
        fh=KFgPzMYcm4MalwFh39dhadYVsEtlCHZASDrtlkpI0qQ=;
        b=ozEfozVa2/l+Sz6Zz1/7qfpJIcNaui3S4S33J5pl2qfENLFiht5cuxEnIaIyOR3nOR
         cCN6/jq2uI9MaMspCJI88E7zGTX966+k0NAb7lHo5TgfLOG+v1mN7wOUeV6+7v/QNJGS
         B8HL8N3Cv1ZuVLguHMegKIQPk+4sJ+ZwGWRllHMUO/8/PxjiG0/No4I9Vi2XD8t9YobF
         AQWNyMr8ftIZWPJQ1HeRg0e11WW++6TqOuhqiFdnyUed/xTjUFoyB+QPBwaOMueMMGlx
         HpggBIKQ4Z2fSmkt1PNGas6emBFAAy2TvtA36FkNBB6RGXJ717wwsYfMJelbdrDa7g1m
         l1AA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797460658; x=1798065458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
        b=Fw96c5dRYN23rY+sDWJogf+fVjFCkKR1TxTFw7WGdcPaK5uVVloa0/Op4mtNxFV4uO
         fQFQmS9Ny0VIL+D1/s4mttV1G9uUeEOx1wuaSqYtHpV/DWEXAZVsJn1eUmjrloF3eyrT
         EXF51vJ4Yz/mSPcm2R5V3QMvKGOdqrLy0aqZzUY6IaOHpR0b4vzKvLiwxRc5LkVM5qQq
         ggFN3jowH6nXkinv2FR01VKJOxxiBS6MvWXLC2Vwd6vCsqyzjXxVMuafPXRZSOM34Lm0
         JKMe7YXZ3U1Rurd9P9cOpLRW8y96pRxvhlbjB8x8cmoSlmv/6IVyzeShMZUUUdLTMs4e
         o6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460658; x=1798065458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
        b=x9RbFkYW0kxj4Tx0VTO+fOYquBv7ea5cseZpDgjs9PUsiKF6hHBYIYpNmG/q04eM+I
         kC61b6KAQbjz8k94jhIfKh4NYQOo/bbT/Lia6d9pQ53+j06ImUncqhs0b1B2PPQBwjqn
         84GNPgCWK1/E+5ctLsViE3u17pNANDuxfx4twpWFpwvF8Reg8L0fsx1rTl2P0JB3aks6
         gFUMnXEiRFNgvhM9UVHxlzcifBhkrP65ndTjRHR/Vrro9AXEqhouH1NcdHDt21EAfm9e
         +l/ULIZBlGoorY864MNW8MC7bPq5FN4707z5/0Rkck6hqgEVNlb2+F6+Z60SYXBvAfTP
         MsbA==
X-Forwarded-Encrypted: i=1; AL+hErGFoRlEiF/AjqtbaGBDg/oskV1FCLFJDL6cEPCtqcg/Rr+SVB6L63jMrniVmU4SVCSgcg20LEwgElgI7GU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZuUSZE1HKhM1BIZTVCCr/WDUAI4UdGzOZBLA3pIjub6MHVu4H
	mKEdTPiRRHVM2Tw57wLN1pTkGIXKjG6RrFrNIQ8+XJFEFSnSc6rYCLM7c/cCO20BNDEpEenMP5N
	nJC5V6nYQYn6xj0lvlKa2PbnSoJ3oWZU=
X-Gm-Gg: AZFdTZeIkGJ5NELUj4LMBO0X1BO/ci8N8MT0wBRpB6VoOi0O75xskbM5jiBPB2paL/p
	jxUwYmVGjEdjdcP9n/pd9KQX9yCC+mAbxVw8ZhnzZg5TYce7kQyy0qpbIxOBg650h0c5varzxMI
	hHpCXZV3Yp151X9VBa8iRHjyFhy0JWjda77HHwWsItHJkboYild6XKZDTwsGtSVssS/Qtr0ZIrJ
	8+x43KiwhwzsWraj5AhaW0Jy/HSXLDMTU7nI12JrKay7NLSuds985IOkU+LOMYx1+mW+fPQ2x93
	YeNzJdNOyFhhz5TFCBZitQCXps8KrvVNiTskCmfmOxa5ksEQmDnrFVHRH0OOeMpHubAz7BxHwOW
	uLqFZoSbQFtEnTuZmbKXCU+SI7WYp/wH3uX3BXJGtvTXJ4OTAsbFFfBYHbSzyvYwj652n7WLKoR
	l1b4EvJBJRLC+002UU/mm72oVsgxDv/qisUuyhNZBFmWsirZ3FlnRo2xlDMgFYnbh68+G0x+our
	iMBmukWjrwkF8kSGHsRJj3k48IJC0VuwaYuSxBl9mCgUgPVkRS/IfNIREEBzACLc/v2y6FtZCnm
	fD5EcEs1qJOHcoTOgoe4G5Hi/eUY25Q=
X-Received: by 2002:a05:6402:1f16:b0:6bd:87f8:c757 with SMTP id
 4fb4d7f45d1cf-6c962184344mr2543686a12.38.1797460658397; Wed, 16 Dec 2026
 14:37:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
In-Reply-To: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 16 Dec 2026 14:37:26 -0800
X-Gm-Features: Aa3M54otUXAQW46Dtwq9m3_Vb9U58boAzs1Hexss5eyj5qYiC3q_q6k8ycYBmJs
Message-ID: <CAKxU2N9XvuXpxd=-jhyos5cWMhFYY+SZXBKZO3-Aoy9TeYdu9A@mail.gmail.com>
Subject: Re: [PATCH 1/1] dmaengine: ppc4xx: fix build error by moving
 ../dmaengine.h include into adma.h
To: Frank.Li@oss.nxp.com
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Dave Jiang <dave.jiang@intel.com>, Peng Fan <peng.fan@nxp.com>, 
	"open list:DMA GENERIC OFFLOAD ENGINE SUBSYSTEM" <dmaengine@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>, 
	imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>, kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:00=E2=80=AFAM <Frank.Li@oss.nxp.com> wrote:
>
> From: Frank Li <Frank.Li@nxp.com>
>
> The local header adma.h uses internal dmaengine data structures, so it
> needs to include ../dmaengine.h itself.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261216060804.13VrDEkO-lkp=
@intel.com/
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---
> Sorry, I missed this problem. It was probably caused by a missing local
> patch on my side.
>
> Vinod:
>         please move this patch before or squash into the below patches
>
> commit e41543a4c5c7f3bd7877c46890f3677a3ae6ded8
> Author: Frank Li <Frank.Li@nxp.com>
> Date:   Thu Oct 15 11:56:14 2026 -0400
>
>     dmaengine: ppc4xx: adma: remove unused async_tx.h include
> ---
>  drivers/dma/ppc4xx/adma.c | 2 +-
>  drivers/dma/ppc4xx/adma.h | 1 +
>  2 files changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
> index 3a7350bed1f1d..87252c887c087 100644
> --- a/drivers/dma/ppc4xx/adma.c
> +++ b/drivers/dma/ppc4xx/adma.c
> @@ -30,8 +30,8 @@
>  #include <linux/platform_device.h>
>  #include <asm/dcr.h>
>  #include <asm/dcr-regs.h>
> +
>  #include "adma.h"
> -#include "../dmaengine.h"
>
>  enum ppc_adma_init_code {
>         PPC_ADMA_INIT_OK =3D 0,
> diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
> index f8a5d7c1fb400..c21b3d138ea0d 100644
> --- a/drivers/dma/ppc4xx/adma.h
> +++ b/drivers/dma/ppc4xx/adma.h
> @@ -11,6 +11,7 @@
>  #include <linux/types.h>
>  #include "dma.h"
>  #include "xor.h"
> +#include "../dmaengine.h"
#include <linux/dmaengine.h> is enough it seems.
>
>  #define to_ppc440spe_adma_chan(chan) \
>                 container_of(chan, struct ppc440spe_adma_chan, common)
> --
> 2.43.0
>
