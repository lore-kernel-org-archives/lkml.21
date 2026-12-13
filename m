Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178160;
	b=Q/18mEHeZ0jl2BxWUegGtQxfadobCA1XfdsOhtBYkhnF3ftCGx3CNyUQgp1Mn40uK479
	 RPXiG8K9KIezLUjPukNpcq9bH/T4sBdX/SBiUiamq2ADmfUp4xx7WqIzE/BV3eLPqvf3p
	 zfkJ/pwEIjV4id7XTOvPnjnKUIWFER9GZBYhXSBQQgdEVUbs1eim0PPUGmDEVNImReTsP
	 FSTtLoSJ9qu4mJLkGTXsj5QjbWMZ2M6HPlGVVVKfaC4iaDtlLlMRfyMuyDkn6M5b4IuyB
	 bfjf6XqbXxFSbdKKjjX5Np7+ioyhHejCSje575SnIwu51RAFj9Y3zuadCTaPSh2NHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178160;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=leLRawasiEwvFHYmWRZfXxvIV+GCviuXJMmBGSjIgVo=;
	b=IUoonhs1Adt5seBexg1X9InS1Ageb7OuFdz0T/vSTnLj0QBgnOBkNPXaqzEMdBxXUZdN
	 tYaMuwmbjSGa5XVOm9xxS8F9qUXueczkFq6rjk6XA2xjThcurEgHhQd3S1rvBTEWvnD8M
	 sFt2JnsTIM0AOfV1RbYjN6RnTKuuVXSW0eD1r13PYY0bW2tLHY0iNHyc2k7vluuR05um6
	 cNUhD4G/y/ZBcHx5ZXe2ZgYZknM5gmdxNJYTEE2a36/bKrf/tEUlnHITFh2MRI5z4JnSv
	 E9EGYPXxE8FV/mTrUlffZjNBGv333N5TrFGg2xmB3vrA6uNaR6fP3TwV3fQh/z+mQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIsKomEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F78606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIsKomEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ECBA1F01568
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178160;
	bh=leLRawasiEwvFHYmWRZfXxvIV+GCviuXJMmBGSjIgVo=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=aIsKomEqyysaFJRsH3VF9gi96GGuhzx0ogmcozDL0pvjLHDazMW0nGUljTgiIqMc9
	 3cfjvsseaptv6jpTt27fvejY/uY1qYgCfz/V4Warg4CvQxxhX/EpEaDzciuvEDn0GH
	 fIZxMOYMk9RiwaGGwOQASTmpMmsnmltScG5Gl45I8Ygbzjq5dMnaK0UaN3xgBSk0Cz
	 aHPbBl8BYUileSkeNg+DaBmJDDX8oT74/PoG/0TfeUe+pLTnzno4+KOMSCEuzKMKRR
	 1mIx+F7IxKrzAOU96HONn6QuNlush7xOgGf7I9u1dLLvz5M0+OINUXWckAGDF4/1AR
	 6VV1c/PMzdoFg==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b22635df33so25002801fa.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:09:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF/med8pu2FA51X6Vrnq1s2T60pNhmefRd9oeSsapzxbRK/YClg3KnJiJRv6Zv2fz0rGiNZtNj+OFJ9OHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKXmkIfqZ3C8WGouu9Ym5FtcB3tcxqmxaT6DbTnpssdwKN49Qk
	Sca4yXWcMM9LLZyIflZBcPRU+ItBmxwEgEg4sJX9iBFMFpmQd4p3Xjoydw3TQK6OQOWse0RdU1u
	IuR6aK8M+yB7qBVVY2ByeTP4N8JSzV9A=
X-Received: by 2002:a05:651c:25cf:20b0:3b4:7f1a:d09a with SMTP id
 38308e7fff4ca-3b47f1ad289mr6828151fa.18.1797178158535; Sun, 13 Dec 2026
 08:09:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213160241.3094679-1-lee@kernel.org> <20261213160241.3094679-8-lee@kernel.org>
In-Reply-To: <20261213160241.3094679-8-lee@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 14 Dec 2026 00:09:04 +0800
X-Gmail-Original-Message-ID: <CAGb2v6645PO9cjsjUp1Ya3nVtTfzhkWMson46xrVGWSiBtHqRA@mail.gmail.com>
X-Gm-Features: Aa3M54rdiP6W1uH-By79gGSKqCrFo3gdaA8d51Gjt2LjLvC5ww4nZXEyRrItbF4
Message-ID: <CAGb2v6645PO9cjsjUp1Ya3nVtTfzhkWMson46xrVGWSiBtHqRA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:04=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>
> Read back LOCAL_IRQ_EN_REG to flush the posted write and call
> synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
