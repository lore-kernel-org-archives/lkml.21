Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157893;
	b=MKQp9cWIMQfSQOo6XTo778iXwyTO6AjHIpC8l6N3i8lpVi1y+F306QIQ/e68Ys8u1Ng4
	 3AVP1uyPkUnzJS0Y6UaNR5BIMsLCOuwCTqA4x+BVz9OWqfZQekGQdxK0QuqiIw52KckUl
	 RnCM07yIVnsDr7DpJWfTOooEhde+Ofs/Va1yEJST4eBmDUunzBWTbEhhHHUBcTFo8XAyR
	 eOarvLVgPWlqesXBTI2LrUQWzsEa7QGBFLTfskmGv0LmzYN56yZtu7xWzebb43ut8Koqa
	 a7E0flsgaA6B0g9khlW9vxdbduI9CrqfiHGRE9+FPOh468TOu11PumI1ko1GTT55BbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157893;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZzPRz1XGoxI+pXDkcmLCBbXroW47/KJNxQA5WYvzEco=;
	b=W178lBvdbArUCd88oL38seuhBdg6+ZdBDEWTj8jQ7mVY232Lbz6NRcDjiEsIgd8MoGO+
	 KkG7UaHj2X3ApokZfYNFoUdx3QxBgp0DSUehL8awO+LQdCUijy6ct3B5QDWCZDf58iPb0
	 c1VbxbI7MXlHl9LusCBIQTrQvmG0SpukE4v9gRQiGgAV5kcqu2ufXZ40DbZ5GUKBTJMAx
	 O0aYTOD0LTeq2009kb0wb0+rnu/WHPksfJmvg3YrjnQmZChOG9Ha6zcHY8ldjslcjF4LG
	 5PZPlbJl1KuJ/mwRQpjHep1ngiGqk/mcQYiegPUyZZWG3CCBDdTScy9zSfa2x3z3liQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICdDDSaI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD3C606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICdDDSaI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02CC61F00893
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157893;
	bh=ZzPRz1XGoxI+pXDkcmLCBbXroW47/KJNxQA5WYvzEco=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ICdDDSaIv7fe6h/6JAzhDGJHzLgwtkg9VCSMJ2SQboU/ol/w/J+1m3gSZu+M6FP3X
	 dyCKXN0nloHnrycevjBLl4qUzQqCFCkRcfDTh0DwvHLrtCxUxNPoHriMI9CZjSqwm1
	 QYEbxfUgmwmKSZUVtC7UxjA8BwlXSEAHpD/AzKEGT4SRSeqllazsr09E/uB5IfI1T+
	 Do17sIPW5KFg3XVoRDpNU5WBBdSF6g7VnxvTOtPbVU62C2U1lPkwLjjFLsclo9d7QA
	 uyy8hdE5GmHTdUfDQPKEWvOcGRMSsuwipCIqzPYOI47CKCiEFjUc9iFeJFyWRIytjP
	 CFzR6CJc+uA0A==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1815177e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:44:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG7WnkfAZQOkOWmvlR397VtbH0fLN/piVNHkCITSHg+udLTbveeEstiHhoeiJT7SnbmCfTaO+nEarWsieU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CDyXJ3gwPBnhPUUMMwAeOCOOdJpb3bT51QNsl9uqdFKD7+Md6
	fznGD46KiLvilxrBeuxRy7lLJ4ZR9wLdK1g3Z9Pz/a83v1RThhHdtxFWk5ctaX8fnJLPpuEi6hs
	FaEsTIaPpwV4aUQFv3l31/1u3mfxdtNc=
X-Received: by 2002:a05:6512:33cb:b0:5bf:d60a:5c60 with SMTP id
 2adb3069b0e04-5c1bc872b01mr12745088e87.55.1796157891787; Tue, 01 Dec 2026
 12:44:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179599846717.10686.17869004160600605139.c258-v2@gmail.com>
In-Reply-To: <179599846717.10686.17869004160600605139.c258-v2@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:44:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLnqDs0fbFji3Oekx8gAovFQfNZZEkX00GZkLK4BMByhvQ@mail.gmail.com>
X-Gm-Features: Aa3M54q6ZDVtMaPtdF0QYUEBccmuGvib5eyB8mQ681JWKJS_JW3rweOeBxv5x-8
Message-ID: <CAD++jLnqDs0fbFji3Oekx8gAovFQfNZZEkX00GZkLK4BMByhvQ@mail.gmail.com>
Subject: Re: [PATCH v2] gpio: avoid undersized array bitmap in get fastpath
To: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:28=E2=80=AFAM Baek Kyu, Kim <pocj8ur4in@gmail.com=
> wrote:

> The array get fast path passes the caller's value bitmap directly to
> get_multiple(). The bitmap is sized for the requested array, but
> providers such as gpio-sim process it for the entire chip. With a
> 128-line chip and a one-line array on a 64-bit kernel, gpio-sim's
> bitmap_replace() reads and writes two words when the caller has
> allocated only one. The second word is accessed even though its mask
> is zero.
>
> Use the existing per-chip path when the chip needs more bitmap words
> than the caller provides. That path uses a chip-sized temporary bitmap
> and copies only the requested values back.
>
> Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set =
array")
> Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>

All right then!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
