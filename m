Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305813;
	b=F53R21VG4DYxPnKixNOESUTfvRq5ysEFEaU++t5Sby1A/rQLHRqufj2qrvAozxgoC+Uc
	 /85rffWVC9l6f2r7km9cPq/1hLRdEpRquv5ESaxEwtpBLcUC+EZGZ6Pbm2hksV9jMILmY
	 30Efk/iTKLIi41Pjxji5mXiH1OwtGu3IKs4hZnTVorz9c/4FECBDtwLdMkbjz5xT3I+ge
	 mYHRadUXHEIg6b5uTBLEqdfENCkpgp+zSWozm0bmKqcSqdpEL6YsjSspUqAf5oK5RvOcy
	 nX0nR1cFlSp3hwhAitVwnQu7XHCBqXldqIfsmsYQrmzqDSuq704F/IzcegO7At2Md1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305813;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DsUXcDsSy3cp1igH3vSD2pL2xcP9J6eLVaM1lQ2nzYk=;
	b=ONYHDOk2g8UYZ/UD9ohGG2CQqBV6pXowyXE+0uqenixqf94H+ViWGxezFnt9pC5e+2hQ
	 Gl1vGxyow7eLPgZCLP96VFEfNnv3tNB7XnwfypEqNUfqKChVSQSZOaOsCbpQCzUSLsdut
	 W7+El9YgJK80u+Z9snlKMkfm/WvqKUZd9i/7/GwLxGO4+QJ7+p7dk39CDxOjVg+ghUxTZ
	 GDtJyTggTRXs+47/GLVXWUcPH034PLQpXpd9kf6NcaIkKCKjFQGw+TArDY4GuKdCTLIlc
	 JLF1MvvSGJLBcQNxhljXlwqPVsK2SaVjIyUHmUyM5uIOnac4hVRsexAGv2Ra61RYKRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxnKk5yv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452FE606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxnKk5yv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC59D1F0089B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305813;
	bh=DsUXcDsSy3cp1igH3vSD2pL2xcP9J6eLVaM1lQ2nzYk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=AxnKk5yvb+LXRhtJ61LwVHH2549lVPw69YpRdvP+0N7XsbGluShvQbLIgm9c8hY9o
	 B22jZ7GNQJMPIwa+jTyxhSMwEgpUp6CkR4loJK7dmqv26TG+zdE4rHwDxCN9/gvMQr
	 YQrevTa+xOs6sgOHerCjEAe+Fq2RTH7V7wR4h39uVd5e3BJFo7oft+A+KQvfexVGGp
	 2GPsPqH8CgLXuUynR1fl3wJ6NIL89xlz1wxGouYthmMnSu7TaHKx4OSpv2E3wfu7ro
	 N2QbvRYL7H/U7c3DwS+pSGduAPohM0IVGGelp4OsqOoaVc5w2cI2cGOhC0ofBdsO0k
	 r8kH5V214/aOg==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so114577701fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:50:12 -0800 (PST)
X-Gm-Message-State: APuU4Z/6ea1YRxNc1vvHjKeaqwgL1nh3d30OwP+V2eceTjjlYHR4PxQr
	/Yzx0J0EnNX4X69c0+1salvTqCriuUSx9uytoBgImKxK4HaeyQhcjIVEAlO4DXUncQBnJCv8tte
	4jZpZvZQLgfBCnWEYzSxff7oWAYYS3gM=
X-Received: by 2002:a05:651c:991:b0:3ae:25c8:dc80 with SMTP id
 38308e7fff4ca-3ae7f9e0d68mr131543791fa.14.1796305811427; Thu, 03 Dec 2026
 05:50:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796286447.git.lee@kernel.org> <3de6323c3365658d81976170b9ea1460d9033f39.1796286447.git.lee@kernel.org>
In-Reply-To: <3de6323c3365658d81976170b9ea1460d9033f39.1796286447.git.lee@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 22:49:59 +0900
X-Gmail-Original-Message-ID: <CAGb2v66811iCcVvaZHQQohBj7O4djyeZUkwH4DTwYC34GoB0Dw@mail.gmail.com>
X-Gm-Features: Aa3M54oPOpeb7RtINRoUbH2xoGlDrHJgob7WfEMziYOa02wEpy2VLMiX4c96U1g
Message-ID: <CAGb2v66811iCcVvaZHQQohBj7O4djyeZUkwH4DTwYC34GoB0Dw@mail.gmail.com>
Subject: Re: [PATCH 08/10] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Philipp Zabel <p.zabel@pengutronix.de>, Samuel Holland <samuel@sholland.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:28=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>
> Call synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
