Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815064;
	b=NMMRcrmv2Qv6DLbEhDu0S2BTTxiphzdfjSX6uJkb0697XQYJWZ/UQXSrQT0O/v22cCDW
	 fI/GKL6ewXXsO4G0HjpOu3KITzA7H+YpaPaZLmEz83hM5t9pUovNrR6R2ZxjjNOIIeiXl
	 TUh/2fqEEf3WMU5+B6p1aUUohAeSb31Croqx3YYkuf0C3PUUlDqua26uzVcPqCT4S12WB
	 jf79zVYVlI957sh21sGS+H0cKlHoxTanqADAgryILaFoc2qt9ERSy9uuNp6bFwNhzcapn
	 7C8Qj+BFmv/oBypoPorugzCYCosGpgjLS51GpXVHV0kt3qTaH08k9BwxChukRqhSPBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
	b=1cdKQ3EgyCr7Chh+RpNrSLlyOMznUX2xacOQROlCxLCZ6tkX+OfaiHJo7Xt4FtWkCcsn
	 k5fQJMEz3ECPOVTmB4j6kT+Y+rYB824KPevyAw7Inxl548XMpriCP8H5VNgJIg12DDVYF
	 vVy9njGLGfJuA0fXS4EJ+jU/8DvLRHuMsgFynnlU8rHCuuJz5u/SdFsg0bRqjuT61oVhY
	 xF7H8O/6wbXmnNKDKXbvMWry+gWZWTdcI0J0nFjbqLBrUrSPIYkhc4OVs4am6r5cYwTLF
	 0sITNqWlEanWot/NBVpbEFXbpNyRt5D2Cq6StPc5IKt5PnSawMPQWIGLN03mMLN5AZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIQ+fNiz;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B730606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B730606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIQ+fNiz
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e09aa5264so500874f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815062; x=1797419862; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
        b=aIQ+fNizfgE3CgB6xmiZ8OHoOFxvmNi/ehnMNI60lEOOccZ6g8fszWARZCw+v3+wAC
         rFKJCOHHEZumAE3OJDFD8qn2jI+S8SPfi64cZmo6Nb8yYnatbEAabbkR/ez0PdxkfhGc
         KQ2QAGsv+IURSycUBquA4s4/jmn+Q4sXcoIuOe9mqP2tD2tkvKw/TxcU01rm1vX4MfWU
         wiySe5umwSb1SiS/hS6osEXhBkUEwaMGHEQUy0zuaaz1xDLSqUdj6MChvS9Z+SR/3qgH
         4m2wSCIGVlIETgJZfAuQXFkGSLOrpMEetyBpw01rT5dbfsSmfHWLziXlOgTghB8qG+PM
         zztg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815062; x=1797419862;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CaxEyZWjINF7oxnHWETjuxPjsn0Ru8FfvQDoie5sWCA=;
        b=0BAkK+1YWz/2WKR2AfnAauXdi6FR3iAFpLbdCKK/B7ei1iVeviVoqVjYle2zD2kjlF
         pLBpezanb99/OTKsOffVIHf4cq8i8FiFhYKp6mmtPDMRozI/5FmvrC6gpKX406gU+1Pz
         C4XY/4k6VpF8K8ZIGKwPnr6AMl2CbwAMo27310PDHany0P22lchXvt8S5wS/7EDMLUAr
         JH5twrI3O6TtEZYYiNFxhzPD3juCfvbRzi2rTLSVIWou/c0As7XSQ1lxTD+4B6Cwimm/
         IKRIh/ipp/QG/ZD16ys2wtyMwj6GsvkbpVW7Bged6fQdERJ68akZp0/kkSjTvHeC7tlK
         LpfQ==
X-Forwarded-Encrypted: i=1; AL+hErGvVI98pWLnr2YIHGzriMFGs5TqC46WQ2RNBwbclWSysjyi+qF0Q5DOXaKYlsq8aw3yjDio3TTVNqA3Ot0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWqsRjRpZhZRE0a7xchMoz5G8ZsROItRQekgx72e8BIgDKcAsw
	tc+fBOhg50KqkiaV+UlYjqo/JfwPNMXO7dptW+h2kpSYIq61JtK+Pwq/
X-Gm-Gg: AZFdTZdHsgcmaGUaDalwNDp4lgB+nGwPxPrnuwLmN8PKVyeplG5yBhLfm2mWURR5D/m
	ALAj+Nzk7PgyowVlaS/HZqNNDnXFq2ikLwdkPsQ1nbzSIc3XJjbm56f6/BtnhqeKqVuaiNsPnxx
	LEMUTNZuCj2ITnhsvD7s/5eOoneJH0BX3zeF0FVKMj/4eA4XRYcQGhmIqMAisitlx4lQ+5NVRpk
	YEi0b3dLwDmRP8MjpWfTZZJ5KmAzWuESYn0LB7ysAb6r44V+1jcvqIG9C/WM1rk7bKPcY4qq/v4
	zenEVqlyQZg0Pg6A+7ajTUD/ApryuVhboC8JXd1d5zE0UJ4PKucAcCe7dvOA4hJoA4mHhc4P/ax
	UEwCvYeLwdQXu2mZlphRnRmhXB9/YZsYEeD892wraFjUeTC4o/EcWN1JQMQqQ0YIGtWm69OU+R/
	ZZaKvWyQlCqy/ZgPZaV9DW5dwG9356e7lrNuadS/6aKnk0NF0ImcsdVuJk/J5SQSaBGFu98gUiD
	hwtoOvowFPJ0cZjdrNU5I4Tn+VDlOskUUp3MHIapExBz2Q72qKskejs7xQLROJwBfXOReynO3np
	aR4vOxlDDgVd3OgG9vmsr5bWFThc5YFw+QI0wF7dtYLHOLJme9YyxefnpUn/ozZK
X-Received: by 2002:a05:6000:18a3:b0:4a6:5a2a:f5a3 with SMTP id ffacd0b85a97d-4e04034f62cmr6606671f8f.3.1796815061760;
        Wed, 09 Dec 2026 03:17:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm5626043f8f.39.2026.12.09.03.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:17:41 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:40 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Greg Ungerer
 <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, Frank Li
 <Frank.Li@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Sashiko AI Review
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 09/11] dmaengine: mcf-edma: fix wrong BIT() usage on
 u64
Message-ID: <20261209111740.1995ab4a@pumpkin>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
	<20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 08 Dec 2026 21:35:13 +0100
Angelo Dureghello <angelo@kernel-space.org> wrote:

> Fix wrong BIT() macro usage on u64.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
> Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---
>  drivers/dma/mcf-edma-main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index cf2048bd77bb..82fadfe4552b 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -29,7 +29,7 @@ static irqreturn_t mcf_edma_tx_handler(int irq, void *dev_id)
>  		return IRQ_NONE;
>  
>  	for (ch = 0; ch < mcf_edma->n_chans; ch++) {
> -		if (intmap & BIT(ch)) {
> +		if (intmap & BIT_U64(ch)) {

That is going to generate horrid code on 32bit.

>  			iowrite8(EDMA_MASK_CH(ch), regs->cint);
>  			fsl_edma_tx_chan_handler(&mcf_edma->chans[ch]);
>  		}
> 

I also can't see what limits n_chans to 64.

David

