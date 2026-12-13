Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184886;
	b=tzwnkItJeh+Ec5998C4zdELNGzWP/O+lNsis8v6EsTizmMjNz0V9pOq31y1eb1yL2Mbu
	 MJ+EJmaRH4olk7egAMoCnXiQTHyjIUiKBtd3b9IyRmIbj+bdx5azbNFHVCrD9IIBL+pUl
	 OXZEwrXRJJbd8ZMfnwaty4Rpe0Lev08IMheiQ/7/tddZRHh89Cm5OZo5Sve+ACvRhgeCJ
	 gd6PIXIekHagrcNOUUieCh9b+iKJE2RX4YNgw8wnk9r76EY83LoBwNIfiHI32lI+TX1ND
	 TjcOfBdYdimuA1MU8rGEhLyX/7GpBJw5fZ2xWWl+duoMDjb9ol0jX/g46i10YSTUtEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184886;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fGeb3CLWnDs7LO1Lj/LUuFiWLp8zgZa8hf0TGljS/o=;
	b=CQ8Fb3D0+9tUHfCsRq+eLrL8eFC+KhLbbhtDplPThH1jSfworiW0Ol8GZJ1aHA9GUDim
	 +AWvgxxgSvngxv/TyFKSU4gwm9cBjvCWQ+m8ZtSM680Bk59SV5BPLTiAU0IKkkeQ0btKC
	 Jpuw/YOhg4OODLOC5MhVCUmIX8XcvIn7kMcAn+uOsWQeKFv92o4Zfa21R7TtH6ZfEJO69
	 2zp1lanMUvwx38yi5RhkP2c9bQojXbdrWlc780qTttn73uXGscKlKS8yvCJ7i0z7P4OLS
	 kpvymO9gQYdh4nxGT1fpXGdU6VVaXdWta7N6bI5HGhD2MHeuxeSua8/X/O3DoQlwHDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ND9ZKRiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6F1606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ND9ZKRiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C02681F01563
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184885;
	bh=+fGeb3CLWnDs7LO1Lj/LUuFiWLp8zgZa8hf0TGljS/o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ND9ZKRiWHa7PdoGL/YeKt+v+SyM1u/T3IOvRFhxqfbv4eLJAyztA+lP031LxiMaRZ
	 TB2s3CAyhBTQXhbIwBuEVTTj1EMkVnoucvSiThOYbNGThdwAjzQ8Gt4HB7EJRfJ1aF
	 vG+F51QETfG48CQqCCk8D/+ih5T9AhqVgcgtPp/MOvRw25xikub7yUeH9OvyBMN/Zi
	 BkessPapfgm6EeU4pnNgEkZdub7IWc+D3Od310ip+dIh5w4ZOIQv0n1OpGKl5DoRBM
	 KAqybHRkyQJhlEUUC3Q467x0nq9Vmw+KrYVDwRe/AOR6t4jGYvbToHdk+FOyhr6Joj
	 K+QAaBq8adwTQ==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso2918065e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:01:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEGg2JEM6Pk6wt5V5C3ky1/qH2Irm1Q9g0P8xtLSmCEYaumpW+Amv2E/DvZrJQZG4zgcbflnYR2daSY9xc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHciX/uGIYb61eBwXElDRPJPgPWKjGtd8hD0N32t8tGMcrt8uhe
	lWw2ZVEfr78Voynz/zXq/z6YFR4bDzWl4OfSQ34e6JSdnPS0ECb/ffyVvVqH4oVZXPzcxx6gEmk
	38ttYTgqPbkIFPBB5d5CKHpHqi3HR/oI=
X-Received: by 2002:a05:6512:33cc:b0:5c3:a326:5e80 with SMTP id
 2adb3069b0e04-5c518360688mr1001552e87.4.1797184884560; Sun, 13 Dec 2026
 10:01:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-stub-devm_mux_state_get_from_np-v1-1-3e85df1e4b49@analog.com>
In-Reply-To: <20261212-stub-devm_mux_state_get_from_np-v1-1-3e85df1e4b49@analog.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 19:01:11 +0100
X-Gmail-Original-Message-ID: <CAD++jLmhkx_n2bnuVwUDtW4ZyiXc_5GZRbup3juZ52uFNh8Zgw@mail.gmail.com>
X-Gm-Features: Aa3M54qzkPism2ZQyE7wweHJ-9Rsnh_a1YwLDE2dzwgDRnXflWeYx15jhCE2blI
Message-ID: <CAD++jLmhkx_n2bnuVwUDtW4ZyiXc_5GZRbup3juZ52uFNh8Zgw@mail.gmail.com>
Subject: Re: [PATCH] mux: consumer: define stub for devm_mux_state_get_from_np()
To: =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Peter Rosin <peda@lysator.liu.se>, Frank Li <Frank.Li@nxp.com>, 
	Fabio Forni <development@redaril.me>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alvin,

thanks for your patch!

On Sat, Dec 12, 2026 at 4:26=E2=80=AFPM Alvin =C5=A0ipraga <alvin.sipraga@a=
nalog.com> wrote:

> diff --git a/include/linux/mux/consumer.h b/include/linux/mux/consumer.h
> index 449e38e6e2c5..3921601fc394 100644
> --- a/include/linux/mux/consumer.h
> +++ b/include/linux/mux/consumer.h
> @@ -142,7 +142,8 @@ static inline struct mux_control *devm_mux_control_ge=
t(struct device *dev, const
>  {
>         return ERR_PTR(-EOPNOTSUPP);
>  }
> -static inline struct mux_state *devm_mux_state_get(struct device *dev, c=
onst char *mux_name)
> +static inline struct mux_state *
> +devm_mux_state_get_from_np(struct device *dev, const char *mux_name, str=
uct device_node *np)

This is problematic because struct device_node is defined in <linux/of.h>
so at a minimum you need to include this and use
something like #if IS_ENABLED(OF) around the code.

If you want something that is neutral and works also on ACPI
systems you need to use fwnode from <linux/fwnode.h>
which will fall back to whatever hw description is used
on the target system.

But I'm confused because that seemed to be what the
blamed patch set was using... so now I don't know what
this is.

Yours,
Linus Walleij
