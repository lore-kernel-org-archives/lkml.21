Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114365;
	b=jDp0+dflYV4bXBK3RN791n+zursiWHaGp90AMNyEV/SRCXPuyQ1FrBJIIjLx8qFO3SIO
	 AYEeoON5v9nfze/fL+HEwOEofqqe4gHe03aUVE3dlf8Yj5jq3X/ugcp6C4vDbhfWKlii0
	 cw5ti101oRnRAs9k5UW/W7OzCwMyoecdmdrcu7xhFBdpn9llplRamdQClIjzsjHohzKdr
	 tnqCWUBNKrh9qqm1Q3VqlNSczCZ2VBYlTudukuicHA/f80QTsxGWgZZ8EWQKRvm6MeCUk
	 2xNP935PTWl6Fvxkv0MpN0T0XryTvBBWcGs7Qfx2s4Hncjxr/Hl7w2rR+/MaRZjY+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114365;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EPtZAhUXfobF9lg/lb6dZD25DUbPsizeGYmN+SOCSK4=;
	b=ml34pWI61HIk0BxTfsgm3pxSeLxu0aOaaEC6G0Sqn3/IJgRzs8iPRXA2RZJFEFYDMX4A
	 EfyJ4QhfoTR7WgG4uu3coxdtYbt+AhwzAeXUkiy+OeKsD5SpTbqIg6BY+AEHKS5Fl81E8
	 P+8xOmhxKoxVABAVJ5/RSSs62Dk2++pBSz6szUeR9SB+40bkh9JLgoVnbhb2q1JhcIbk7
	 7FqzHTxTRU24PAWTmrRG+S3JncguYopg38qnzKPs+KpnQ4EtRphwL5t5dPgW78juuHQCr
	 rNPL4usczXMMETnlLL60LicqzSsZlWt5ELqWjBoPlMrsuaKdqlgXxyCKP/139cQ6tbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkGAcEuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8BC606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkGAcEuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85B9A1F00893
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114365;
	bh=EPtZAhUXfobF9lg/lb6dZD25DUbPsizeGYmN+SOCSK4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DkGAcEuZ9xzX7lh/hgdbWES55YB75+ZCamjKupqwvn24FuuFqTWx0mBL7TxnKXIxn
	 OG0+14oAzmbNXqM8sRMVtONUxB0qYBaXiJJUChOi9Ck8NoxD6T1Esp/CPePqDMwN41
	 a2Bj0i/WUPZnLnhq7EB64eZUcXk/L7+MK3shnGHDaPzZbpM9iIYvcrdF2upHC84QNJ
	 RduJLYTnUc1jOQUqUJ8NKVfId5012kwZuXBognuPU5cih3xh3nRrcUKCtD23F77Cwf
	 Cft2pH5BREHhI5mSgG3skHzagzN+zvmPj1qztiCoJUkI0u2aZ6JSZdfPYkcbc4whew
	 JjdM/0HEbUs9g==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c1b8120565so7322264e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFcXCPkDg88xKGSpJiRNzN1QDYRl/FFe0jnaz+cBR/7pWwTBAl2XbLLYz+w0wJM9FhFg+8WryBtVFOLAh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9DaaWGd365Ime8Sp0xq5w3QtCeuRiR6s3RzJXK6TWe2CEdqTa
	54m5JOh0at1Zd1nRkLjQpo/E4JwfsvCXMWrOrasvy6E5Xhv1sIMsQB2VCe6fhsYPHD0cNDkLseZ
	qKjSjsIFAkdXmHbrv+hppxvt4LDNd4dk=
X-Received: by 2002:a05:6512:3e1a:b0:5bf:b67b:6915 with SMTP id
 2adb3069b0e04-5c1bc895413mr10341341e87.55.1796114364373; Tue, 01 Dec 2026
 00:39:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-ux500-mfd-ulp-pll-supply-binding-v1-1-2740b61bd839@kernel.org>
 <20261127094756.GS38590@joneslee-macbookpro.roam.internal>
In-Reply-To: <20261127094756.GS38590@joneslee-macbookpro.roam.internal>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 09:39:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLntYJ4EFxWXvAJatBdKeWFr5ODnR7HyNZzXath9Ux0gBQ@mail.gmail.com>
X-Gm-Features: Aa3M54qZjVm_j9kUYKvNVV_agOg_2XHqgERhbLoPMNZyGbYMXKsYodH7z8FI0o0
Message-ID: <CAD++jLntYJ4EFxWXvAJatBdKeWFr5ODnR7HyNZzXath9Ux0gBQ@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: mfd: ab8500: Describe the ULP PLL supply
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 10:48=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> On Fri, 20 Nov 2026, Linus Walleij wrote:
>
> > VintCore12 supplies the internal ULP clock PLL on the AB8500.
> > Require the supply on its clock controller so the PLL can be powered
> > while in use. The AB8505 does not have this dependency.
> >
> > Signed-off-by: Linus Walleij <linusw@kernel.org>
> > ---
> >  .../devicetree/bindings/mfd/stericsson,ab8500.yaml    | 19 +++++++++++=
++++++++
> >  1 file changed, 19 insertions(+)
>
> Needs a DT Ack.

No hurries, I think the DT reviewers are overloaded. In some
instances I am queueing patches for next just to get rotation in the
tree, and I'll simply add their ACKs later.

Yours,
Linus Walleij
