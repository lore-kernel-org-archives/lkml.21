Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797751601;
	b=tc2i1Cj/JaGWza2sePLqlTSSFptMvCN9HRSnFWQ2It6BLC8Xt1cfOVqaww7aPzkBCsXM
	 B6VzCGwJdqg/NQ5dbxzKQHx2nxnj3C7jMatYf+dkQC6lzfvy0u+EzHPtqwHS98mc/4In+
	 ewqjT/IKbgrQ7LSRHg+qvvL/7qPwGUflqQUBRIZG5vVKHx+1qlE3A0mKgsszHMvwZzmoE
	 sbv8IlmhE/fN6k7zNtjdP17ozj+apbEetoXkY23OMnGGHtkZ7dbQ05IYnv760c+9z1oHB
	 oeLwx+BzoIC7Dr0ZVuDSshuDys6X3TcyhOVoYoHQNgd8TXWqmnKhD5Itf72tx2VOWRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
	b=L0j7YCOwFEsqsJIhWwhAxNoa9mjDxPrv//6vVPtGNnutSTLTRPuTdSx9yrgFMOpE74Pu
	 J4JK4wm3mCF5qLtLB1sq7buWNbyVkH4tUzNkp8jFhImGZdLflLplGY8fZJqrNn/AWG+cT
	 owpuwFxnCBdVIkbSMfKr63eNEKerUxF/q6Z81SNk/enIPayh7JkJrOv+XrlHUXjA805Z1
	 1qkD7sEuN5cg0s8PJMLD+GqGeX3aFhqH10dP0lR2B75Er52+rowRaeqMJwxlp0PBJXaMC
	 OZ45vdOArLT4Rx6anhCJqTLBfn4/a2QEhx5ZC4R8Ll1ffujBzTf5MbfpansnhEJL3pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJWr4QGU;
	arc=fail smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB49606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJWr4QGU
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7995927b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:26:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751601; cv=none;
        d=google.com; s=arc-20260327;
        b=WGWw7gsqHtVKTvCtbbghcWgsFnjAKFY3nKevYe7+xTmQcHW8Lxrbi6Y70pwrVx/Vxj
         tUVQGsZVxfh2/Ju2K9bTGtTJKlElkx3CwEhsoMwYnCuUWW7gr0N+impsNlebneb5tQ73
         by7KKDbX2rV7Lc1+BPt3fBXp+MpfPjxMS03c+y+EzTmBqKpgK4aWE7yp0T8RUbAYm3V5
         93IKh8QCYe2QI4ISnk14yUZG1euVIRSkeXxNC3gBspOR9to6X/ayE3JHHTxbKdYeQ/iZ
         1dxVbrfuLZFp9d2LflD2fV9KBT+V0zQJFLJ54IyG36vAU6TmvnvZUCM0oAbzQcJvJJuz
         CQBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        fh=hpRB5HPmJI+77A2ML/qZl7E39LV2eP7vS7Fga8h/u/I=;
        b=Gbd7iQQ4Zlt2Wd/enDrCMgqT1i6O7LxTDfCZi+ZfK5oFxfCCeYmYar0/qjBGn+mabT
         QB86vFsuGNMptyxlQ0WV0fHmBltR9riK9vDFKLwRnjXHgQLq+m2PYfx4ZK7iz1RKHOJ1
         vDADidygxYuUUeZbz93VCvJjwQpJLnpIO3fqn3Vzj6/PuWv0vSKsUGKNqqUcCWsbZcgU
         Ohn8pv2WHlkzcGriaad+7S0nm7xxZ7Me5LGq5Q8pExZRq1dvsdi0CUHOGHeHBl0U+a7M
         5K0JPHx6O5oXSzxx8HK1j+YFzT4O9F7SNLbGPHLFD05uuZcqOfFcSa6AaiMixUfMpeDa
         D14g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751601; x=1798356401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        b=oJWr4QGUdRb/rH9YWKQRubahfhgt9FfEcwhR5joONfm0zm7tVMcxpo0koerzhdXQ+H
         uEYQD+XxdY1AZrBrKDa9NZkzNMkQrzFBzYfMR01/tbeCSKEmXrWPTOz3jP8EIV2S4f9I
         b1qHG6JGlmErh+WP9eS0DChvy1hgNYm/bJR5bjbJzpXkHfxkTVVpC/4cp4PCsAOjf0AR
         DX9FFniPPdu+rCWWTIJb9qUqGGMWnJs/qjRraYpH4Wf+ACcqOAsDHISkMF7EcUU3EXx/
         /W3GhFE6sfnO26Uu8/i3ecwyCZZ+SoRl/m3Bh326pfCgBtUiNf0oQs1mMzTeQkeBob8o
         jp5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751601; x=1798356401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        b=T0wEt4LUSWRH7znj/O+Fv+OglFdrn+W26U6mzGBKqL8xtwJXJLkdcjGvHVxpo33ONs
         XKOdx9YR6i8w2c+UaNIT0QsxrnFkswF1LX63hf+XBEuhlm0ZcSKu4scgHZdCrRN8Jml7
         hy7jgmt7RUgzZM+DSnLat1zrRNulOCjrUOcYXv7AAgPEWd23hJtI5/hCc1cyKJG3ouem
         2NOLc3A3uldnV9Gyn547CHaCC0VPEYSP8hB1+dwNl7aLnHrj1ChRoAb8oYzbgoKeN2Tr
         8xyWzlKGmYHJWKROjDMosm8DuXJEwAdm2ms+rMoMv1IEiCNUuX8HjeCvs74UoiPoEzjv
         Wqug==
X-Forwarded-Encrypted: i=1; AL+hErHeCi7K8txEKstseNMzB/8ZeaY9cciYHee7EJ5S3Ylp7eXBKIx95HvHSs2NP0nMEFKHjS7hwu1BlepqwNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiJLr8Wh8fC6pT6zRVl6eqe9/b+iGaEyZqKPrwVxmNAVuNre7S
	X1QCiMtA2qancSrdrkR9znyeyVt1J1f9xyZIaU2Lx6pADVQS697aYwtmr7342SGxxw4TcJUCSv0
	8064UaR1uGRE1bAZXwFHO0abfKF+ZJIU=
X-Gm-Gg: AZFdTZcoN6d70VUXBodRkNUlSvzvPCm21phl2mjHB8PtnlOe/xUe3CIcVgdMOViQ/MG
	WwTfmeZOgJfd18UFGHVXGmrII5+3u8V62lzzoyuZfPCnOThjYZ8zD5v7XCrb3TeC6mTyDwUrrol
	tqbzed1opkc9L2ZsfHhKFqyBgdfy5nKLmesHJNy/ff5UxZL2zJVHidxiiRdCApvCarBrhpUJPLe
	KcR230TmLTGMq15p/YZJubU5Ux0wrnmvvwx4c2RtCBMCESjsHc1jcSiH0Wkz9ia8OI6s3A2SwoZ
	czj+NTlIDN36GZeIkMgYBT+ajYCYnwbajh8tN19rLTmW5d6Iz6e3ndgeEc6FbJJjVS/x45wVAdg
	g/9RuYPIHbpOlrPu8k7y8peAUjak+HiMHLYLpHNgAdEYgS/N5Cp1Nki1eoebVHabp6VQc22GmYb
	ceNzU7
X-Received: by 2002:a05:690c:c95:b0:8b3:17fc:1066 with SMTP id
 00721157ae682-8b8e3397bf9mr13246667b3.44.1797751600728; Sat, 19 Dec 2026
 23:26:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219131959.2165831-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219131959.2165831-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:26:28 +0800
X-Gm-Features: Aa3M54oADdE6wKOb4ATTFjmmcLlJT26H4sVhBByA1gXW46ZA68kg0QWJ0iYUixE
Message-ID: <CAAwbnpf9kyVgF7OAZGQ1e=ikq_15_RQjaDtvgLiyKJXRBs2nKg@mail.gmail.com>
Subject: Re: [PATCH] spi: microchip-core-qspi: honor chip select level
To: conor.dooley@microchip.com
Cc: daire.mcnamara@microchip.com, broonie@kernel.org, 
	linux-riscv@lists.infradead.org, linux-spi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:20=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The SPI core passes a line level to set_cs(). Inverting it leaves the
> built-in chip select inactive during transfers and asserted at idle.
> Use the requested level and adjust the spi-mem callers accordingly.
>
> This issue was identified by a tool developed by our research group,
> which combines static analysis with LLM-based analysis to identify
> potential bugs in the Linux kernel.
>
> The issue was identified through analysis only and has not been
> triggered or reproduced at runtime. The described failure scenario
> and impact are theoretical; we have no observed runtime symptoms or
> corresponding kernel logs to report.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manua=
lly")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>
> diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-micr=
ochip-core-qspi.c
> --- a/drivers/spi/spi-microchip-core-qspi.c
> +++ b/drivers/spi/spi-microchip-core-qspi.c
> @@ -164,7 +164,7 @@
>         return 0;
>  }
>
> -static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
> +static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
>  {
>         struct mchp_coreqspi *qspi =3D spi_controller_get_devdata(spi->co=
ntroller);
>         u32 val;
> @@ -172,7 +172,7 @@
>         val =3D readl(qspi->regs + REG_DIRECT_ACCESS);
>
>         val &=3D ~DIRECT_ACCESS_OP_SSEL;
> -       val |=3D !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
> +       val |=3D level << DIRECT_ACCESS_OP_SSEL_SHIFT;
>
>         writel(val, qspi->regs + REG_DIRECT_ACCESS);
>  }
> @@ -508,7 +508,7 @@
>
>         reinit_completion(&qspi->data_completion);
>         mchp_coreqspi_config_op(qspi, op);
> -       mchp_coreqspi_set_cs(mem->spi, true);
> +       mchp_coreqspi_set_cs(mem->spi, false);
>         if (op->cmd.opcode) {
>                 qspi->txbuf =3D &opcode;
>                 qspi->rxbuf =3D NULL;
> @@ -549,7 +549,7 @@
>                 err =3D -ETIMEDOUT;
>
>  error:
> -       mchp_coreqspi_set_cs(mem->spi, false);
> +       mchp_coreqspi_set_cs(mem->spi, true);
>         mutex_unlock(&qspi->op_lock);
>         mchp_coreqspi_disable_ints(qspi);
>
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
