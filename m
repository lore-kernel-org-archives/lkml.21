Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071738;
	b=sOhpo3Jz1Uhx4kd6QJb4FI0/6XVIYzqA0U5M3QydMdFXZ+5vjKw71S5sXnlIWF9OEUaS
	 7oSywg72GCiByXA6YLBhiSORAhBi6C9l7wTAmP+8cuvJ8zdZxZpntq8kQ8XGloqnIHq6P
	 HKJQeO8MOxTaAWDEi2XdFS7u5dGn89Ng3rQVKzhlgJaNeux3RJi7z7bWWGYTyg0E3ZvrJ
	 WqvLbvGCTi/veZwj3gg057cHWIAnFaME7SOMReT1I6/I7Bp+6Pr5ImKZkEpa4735pI07d
	 pzMPejMPN4Oy7k+j36rxxoR62ksdH90y9oV/5gbZhpllCReSoAlMRbezk6/fXHS2aqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071738;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZYX1Z0TBslXVkPNohN43ZsO7RJBHNprSVIFfidKoTP4=;
	b=aeFgYF4olEd4Qq9x9ChK35fh8msWiJRNI2w4+ortj9c1UJlmfq4AcxNssZIa3RL/L9YK
	 QBAx3pCtGR1vtg3ZsDM9Z8lUbrQN+dnQToyfxODZdcErvcoRRzFO99jX8LNZ9txCtlYw2
	 SGT2mhMtgVYt5oVXkKPIKXRzf5OVAVDC4EqBsr2sMHVeiGBciUlK5NZOhFhbrqgbJzM08
	 6nAJFkcUs7Tef/eIYKr0MyRk3/2DMjEnuzd0deUM37G1pmWqnpSz5Cs1owalXlUQtfQh+
	 qrSVRs6y6DaYFK7FZfhbt6RGLVe67QCl7yA75wqbQyMJ9oHkkr2FQaPnjDAx7IvOTNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRG4elLc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C6E606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRG4elLc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5451D1F0089A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071738;
	bh=ZYX1Z0TBslXVkPNohN43ZsO7RJBHNprSVIFfidKoTP4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dRG4elLcF/M4vl2eSry4qeN8nZU3EQWFyOAw5+6SIsW1+f2vgASEl4/us/ZOKAuwl
	 rBOFKe5qBM4V/om1kcBJKLJZCRK29kEq9SqzZ+bU+RG4R/aIOTP/JqLiSzXA9gD9O7
	 XNtDd/CzJaVhC0FTYsBY3CHqVt1vtZpBauK6mjg2ceIefz0f/X768muZsBcGQqi9hK
	 SCV98E3u31p/tNNnv8s/MVXrH211xUU+5BQzeONt1lPrkvBT0GtyQRDGDpk4VtOTTM
	 6Ie4jOE4oV8LGvU2WXwPS2zqMuj+FvUxFwcZXkGMBKLfYC/R0oBxv1B41IUbenIbzs
	 CiXOeKbaw018A==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c26207ee6eso5693932e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:48:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHm+tl63wi62iYMyZOZ2gM52vjF1ebHZOnkWMDOfRdBz2/WVD+WZK3ZU2LLkInPOzCb/FvNCjYnoWdUncU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TxdkQ5w2xZyE5ACjioa83LKVk7ym0wtyccttb9Hoc9uyHqh/Z
	v3636hJxqXeb6w18YgrHdcTV6qr731YNbQkbAoqH9S2tvdR6NZRpa0MSr0CuMcQy7XBWft06kZw
	E60M5HluENuymHHMpS0+U/Rttko9OUKg=
X-Received: by 2002:a05:6512:1045:b0:5bf:a89f:d46a with SMTP id
 2adb3069b0e04-5c1bc6812afmr10563270e87.7.1796071737105; Mon, 30 Nov 2026
 12:48:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118111816.2483052-1-sai.krishna.potthuri@amd.com>
In-Reply-To: <20261118111816.2483052-1-sai.krishna.potthuri@amd.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 21:48:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLkq5t4Ro+v0-2aNFG-vtguEaKRAArb_ZGeOAz3tGs0vRA@mail.gmail.com>
X-Gm-Features: Aa3M54r1r5WBVGA97ivik68TeAiFbafvtgypFbojxGYRYa3jfncGhbxNmEKg3C8
Message-ID: <CAD++jLkq5t4Ro+v0-2aNFG-vtguEaKRAArb_ZGeOAz3tGs0vRA@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: zynqmp: Ensure function names are NUL terminated
To: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Cc: Michal Simek <michal.simek@amd.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	saikrishna12468@gmail.com, git@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:18=E2=80=AFPM Sai Krishna Potthuri
<sai.krishna.potthuri@amd.com> wrote:

> PM_QID_PINCTRL_GET_FUNCTION_NAME returns the function name in a fixed
> 16-byte field and does not guarantee NUL termination. A 16-character
> name fills the entire field.
> The driver copies this field into a 16-byte buffer and subsequently
> uses it as a C string. For a non-NUL-terminated name, string operations
> can read past the end of the buffer into the adjacent groups pointer.
>
> Reserve an extra byte for the NUL terminator and explicitly terminate
> the copied function name.
>
> Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>

Patch applied!

Yours,
Linus Walleij
