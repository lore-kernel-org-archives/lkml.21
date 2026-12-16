Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452652;
	b=43Jo/rPNQBTzCWCfX+dSrMfXbAG0Kd6IT+ZuNhyywN6KiSAH4TfUqOVi93ld5UTq9pSa
	 KiwXFKXudZ82BGrvd14XB7xYfJNTMzaLXDe1i1VGhD8e4FNANnpQ7+LE+JlWWYEYqz7/F
	 NxBAtdw2XbiwXykQOF4IYsZWsWGXUhE8n0pQyHFKqExu6ZAM2b3VDMD3S7Ol94i0JOrt0
	 QyrgWHr3frf13YpjU510mh6tPm/nP46+niwHdzz0AAB9m49DtqEarNYtvY3u4qDiEq0Ek
	 6mYyhrdoFwe8pvGNIuZ1x7sedYAkkWkwp6gKVEAzyF/m80/4D4Mcta/fwtMpkRBz5dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452652;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k0gKizUmgYvw+JXdzyRBVi8vYRPzEgY4nnJZtAWa6tI=;
	b=KHOG95VNOWCq6f5iTyNQLTadjOwo29/lzeVi4ynuMF2tOxXOeQIEg7N2EifcQ1OBXzwY
	 TO+MSBXHpDbLUAHWkavTE2tZNtPa7MoLApVxs4j835NGJFNTcQetCJ2a0mOwSZTHKzQOM
	 phja15T2vGFovfycLcN37nSLhJ1aKxRp5yu3qHQEEpItv2SUJ1R87nyTyIbdQGNIjIh9h
	 wtvsFArvdftChA7ygmrKiDZJChMH9KbLN3NPWuFFRjZ7xgpeQxPowHs0pFOGe3nTrWmmN
	 MG1NVbLoqoPTZGewDWwnN+HR4psAc/bbV5FgG7SyVjKWJbQsUa5cUl12LIqfUBtKbbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcfN6Hby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26526606A683
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcfN6Hby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC2B01F00936
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452651;
	bh=k0gKizUmgYvw+JXdzyRBVi8vYRPzEgY4nnJZtAWa6tI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PcfN6HbyI/gZe7WvKYXoR7YCxFs6E3taFm2m/WONVECH25GLIGA8veB9JMghcgeH8
	 KgsLZj1wDoWVBNkkig5LKMxv/Q6RlqEMTHf9j1lmWO+FcGuw28Q7Kd0lO0kyQCXlJ0
	 M40AFgzYC3YvRujAfhVa+HDZhoVnuQjmv+C/pnvt/LTelmHnJMbWGr3rfEESBtsNK5
	 aF+/y2uaGTUMaFuZTwKwwkGL3f/Wi2ttgN1eTCh69tUC8qOz0mCPe+1P2+muRGhRwT
	 tW92yxdYxv4SRalXlxTX37f0d+8z3FO8Hbug7H8hMz7kpavFtdSyY7eAoxS+FJHHrO
	 HjsUDuakQcnzA==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ace304021eso704491fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:24:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG3c+X5Tmm1XYxLFdSrrt+XsuAdij1PH0GEgTMIJG0U3E/zn19oasRZPPyDqXxPRS0w2rxLKpfAQzk91kU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtlE2VFZxLmx9jR40LmsZcNORKUyib3gam/GXd01TbLxy3M94o
	qmnkDP1NUUNgc/WnGV6maXFJQ1qjV6FEUJPCZBdiGZL3UUjCrXuc/LXMLhldqIzFlxJgFh3vhzL
	DLJqxLC/t37ttrSD9PoOQ7p3/Su5E0mM=
X-Received: by 2002:a05:651c:a170:b0:3b0:3fac:36ee with SMTP id
 38308e7fff4ca-3b9ca5b5e94mr12001791fa.13.1797452650576; Wed, 16 Dec 2026
 12:24:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216191002.2963792-1-lee@kernel.org> <20261216191002.2963792-2-lee@kernel.org>
In-Reply-To: <20261216191002.2963792-2-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 21:23:55 +0100
X-Gmail-Original-Message-ID: <CAD++jLnuGsssAzFM7_EPvwOWwpj7RNeFrxOz43w7t2dnQgu=YA@mail.gmail.com>
X-Gm-Features: Aa3M54oxSUCbInFAHJDusOGzVo0oBUFo3EhY7dm1wRSOK1HhZffj5hw_Rfzt4ns
Message-ID: <CAD++jLnuGsssAzFM7_EPvwOWwpj7RNeFrxOz43w7t2dnQgu=YA@mail.gmail.com>
Subject: Re: [PATCH v4 1/8] dmaengine: pl08x: Defer OF DMA controller
 registration until slave setup
To: Lee Jones <lee@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Peter Pearse <peter.pearse@arm.com>, Joachim Eastwood <manabian@gmail.com>, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:10=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> pl08x_of_probe() registers the controller with
> of_dma_controller_register() before pl08x_dma_init_virtual_channels()
> initialises the slave channels list and before
> dma_async_device_register() registers the slave DMA device, and
> pl08x_probe() does not unregister the OF DMA controller if subsequent
> initialisation fails.
>
> Move of_dma_controller_register() after dma_async_device_register() for
> the slave device and unwind slave device registration if OF controller
> registration fails.
>
> Fixes: aa4734da6674 ("dmaengine: pl08x: support dt channel assignment")
> Closes: https://sashiko.dev/#/bug/linux-4e233fb9-3b0c-4442-b601-c6706c9f5=
aba
> Cc: stable@vger.kernel.org
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
