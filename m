Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411761;
	b=gqzTSDl3FGjywLAqL4GCFRvhRzZVqhcQwl+FX/ib8NLDVHaFrPTqgQBWqnUtBGes4NiW
	 iS83Ye8FBiIyAbVJvnDPDXubTWWOdVvTxc0Q8EaTX9Oh67NSHD/nJZGmU5/EK8aH5SEFB
	 0I5Pf7Wajpr6B15rQaIuy4tJpKLChqPCt1EFN78l6Xmv5oRfuxwNznnT8iZmB0H3W8JaR
	 AgIZWioVCqqAXLKGggnPNXSA7SWPQrA8Ik/uGoDxJKYy63j1Esmue0SlO9iMo3m3dyqXw
	 E3THDGbCQvFsnaZpWJF/qUQ46AmyfBwh9PpRWDFX/P/Jma1SLm51sZHm+Sfiq7oj/5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
	b=Ep4MoK34wKtcpL/jhdr6y53xolQCbVbDtb9ih+3VUOG4rB4CLmlT6nipSwtzCFwwlVht
	 iTNuJ7OnSBhWttu85DKMdlKU8SnelcdP3PDXyKLGAaw/DuOwDPpeGghNQhRvb1e9DgMVz
	 dVubBQ2vgZl2xQSjkw7X9hCxr2+0sYd+1l3duC9T+uqN1RCAha5Zd+/knXBkdTAH6r1tR
	 uNyUQqNkR7n3lFvsGDXyDJ++4bDJNohX1r5dWbIMQaODip+4TMHWwP103mmwojMT/Csts
	 MsJ8JTmbtr51vDl/FGxFmUzc7lpj0eqSE5alwYQiBNC1q+y/jV872E2KOqIj4RNPXFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sd9Tt2ju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01214606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01214606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sd9Tt2ju
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b5c0d8a835so18975977b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:02:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411760; cv=none;
        d=google.com; s=arc-20260327;
        b=siqDAW8x+61tjg+gP5bXoc0SfPXHX7LU/FbIjeJVJ9zFaFTldHWIQR1S5QpzgulfCc
         JGh7YY5E41reKL2cd8OjfrEWqfzQktrxo3bmihiwHucI+6FxkhX+g5s/joCsej1uRMUY
         IZdTKoqaBWCP1V+PHQG509D/ghIFOYsUtwZPDpNrTfoKrF0j/27JFVaraCn8CHEe4GNa
         wn8yAm4MkbkiHYOfrYzhAPQyCWCSxFsW7qzvJcTp1nRTRYyRhR1pA4E8A2a1MCNgZU8t
         Jv8K/ZRUPlfkNHQkLoT9G4yXpqpr9ZQNdvJbxJFvzQPNqGgXQn2shezlCVPG3/OUOzFK
         Cs+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
        fh=dRBcAzyKqc3UV4/76Ay0K3Fmgf/iNmESEtqTZCtIx7U=;
        b=e0cWLfJKau9k6lo/jgbUNHoH7RLDVV3qZdxditJh5FHbKqlS9oFaTMb3TwAShSfYLL
         FBArNaDyc4xASC13/nNz6j6MKf5Hp0QX0QqTkNAEEeuAQXMli5PWRg7NPXxUnICPrqjw
         05dmM/UfbiPWQM89Q0lDYqbFHvsk+/gZPEgu7K3Hab0j1ScVe8ZM2mNGXTag/MOAgRMu
         d6KRCut3ZDb1tULskwe17nS/gZFpm9poIMD5OrBUa1nf5VwLHeIoEIr8p724lmnweJtr
         KqYPE1tgyF/PPimG9/3G5ZM4mpBuekeugC4UoNA6lNV/eFZpDN1B7fsFL3lOBXwj/zoY
         qqVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411760; x=1798016560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
        b=sd9Tt2ju9BTaCgS7/YeaBPFRWiXx3QEqsxuj40VZQp+spFSoaj1RU4LL0K4MuIoEk3
         6wE4govdSvGs0c/rn+hnqKEtKcCoGOL44eUuhfPJRox2cyeXenw3up7SSWdEmeDuu9Z9
         Olu7taJY3Xz44HRn9x1hJ0tX/Mo0bPkmT26o7GKUR4fxAOEq/aDMK0wrM1NAZuEAnAg6
         xYwtskDC8TWXymsl1Tnu5Cl397NjOYSLMlSIfhcc/rOVv0noLFkuoT4Gl5GiCbfcmVr5
         fmpOu7MKV10YASyejJWUEd366xAkz3542NicimSxN+LjTGaaB4hPSNOhIiMbYjynUQZc
         ajuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411760; x=1798016560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
        b=NbIcmVBh8YLAg8TUtK10ujtK06iqjIwuCZUTs8Kq8b7Gq4d1WtFVk47RxrMebeV8QI
         ug5YjVb34F9vdiFJBZoPtadjPn1VkJZ1aZDQVEQ0YQwCCLJqo8TqvRaeeMMB5jmlB/Wg
         fDHprbID1QS+pOz+1FsSvBlwYSdArzgQesavIkUFRCTu/YJuaXXo3ZRMQbofukwyVLH7
         YJUDwTdfoWtmeuOo/3OamnsSvbAxWQSDpAmTbND/O5tTFBpC9qwufNBdAg5fKJO+4+8Q
         Y96f6x1Rk9BM/aJnOxeQYrWSrUCTN8KV7WBinrRBUgt5HyOxhPDgLdyRDMnTQGSYRcTG
         eg+Q==
X-Forwarded-Encrypted: i=1; AL+hErE0X17Uc/wdpAANicCL4xzMsy87btcKpfDKMn6HwguSsSTpNsp3WXvAmVwhnMHoOtUgJgH0ZEzOy2LubgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXQPOqSpH9NsIrzcgb1WhLyyukmzCmK/N4r1NZJWNRBC5e+zkk
	NENJdS7Ig+a/Q+p3ipsCIvI8giMjOsFxlwYsrE7ECdXsgVR0Dtrb7KacQhwkrMv0oKjgF5GEb/s
	JF3dZbnDElIgbnBu7aPh/ngiUfAR8tMw=
X-Gm-Gg: AZFdTZcRI27TwJqib5V8w7SN0lxMd4lQg8OYxr/RA9Gw+HyS6AXu6TV0S2mBvewWfaj
	l49anEOe7AM7+eOkAKtCfZEgQ1bISf6Kg3Zb5qiqNXpbyXlOwb3JcOt9GkqhuVRobbbO18wDqWr
	3DX4eyRUrM9KoE7rbwLi7YB09fb9np+7Gn8M3Te/1wviK0WvcRJ/VmnKTCkEPTm9PFVTAGwrr7j
	RzGBadCiID9ORlXhCNbHvjLdawmGr4ws6gpmZCNtBvZE04IM5av7JE/saojvkUyxX3MQvvVimGq
	gVsp2HjY/t/+b3iApAMYLGC/nhgYzyq151GhYGvb6jzU8EVFxYd3//KjRyTdbCPtjYJczIhSlCH
	TddPZPtpV8ZxKHnVtr1Al10TiaewdXLZK8mCpqJL/VrPs2SE0U75PkBX0NaqapbZSG6rQsvauJy
	AIgcr3y/iPTe7hJO9Lq0FeF/v1iCt9FOSlfYfRP6Q10PRWDuNWIolv5qNcj3ydTD16JUZBsT4a0
	ov5/DVc3hpxFhPJR+tsRa7Umevm4Q4kCGlAW2o/+11jFVdM018/93FbJqYLBEAPGkxN97VQR2kx
	wyugivY=
X-Received: by 2002:a05:690c:9301:20b0:8b3:47fd:a020 with SMTP id
 00721157ae682-8b7bb125c6cmr7532587b3.35.1797411759973; Wed, 16 Dec 2026
 01:02:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
 <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
 <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
In-Reply-To: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 16 Dec 2026 11:02:03 +0200
X-Gm-Features: Aa3M54pwDKf1k7X0QD7uxA9sQLF-sCrPnznclxTE6cdXwv5MgqDQthwAqO12Mp4
Message-ID: <CAHp75Vf_x5=f+KOYr9=tZSc9q7fx7eykMROinZsK8VLysBm-6w@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
To: Linus Walleij <linusw@kernel.org>
Cc: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:54=E2=80=AFAM Linus Walleij <linusw@kernel.org> =
wrote:
>
> On Mon, Dec 14, 2026 at 6:31=E2=80=AFPM Andy Shevchenko
> <andy.shevchenko@gmail.com> wrote:
> > On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
> > <gianfranco.mariotti94@gmail.com> wrote:
> > >
> > > The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programma=
ble
> > > pull-up / pull-down resistor selection (register 0x0d) and enable
> > > control (register 0x0b).
> > >
> > > Expose both registers in the regmap access tables and wire up the
> > > gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> > > PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
> >
> > Ah, I don't think this is the right path to go. The proper one is to
> > consider this as a pin control + GPIO I believe. We already made a
> > mistake with gpio-pca953x to not converting it to pin control at a
> > time, and now the burden is much higher.
>
> I think it's OK as long as it doesn't start doing muxing.
>
> Gainfranco: does this GPIO chip support multiplexing around pins?
>
> If not, this should be OK.

Ah, got it! It seems it's okay according to what has already been said
in this thread.


--=20
With Best Regards,
Andy Shevchenko
