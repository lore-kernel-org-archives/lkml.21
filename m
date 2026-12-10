Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940994;
	b=T5CrqIUaFJNOk9zJoXPA3uhpehv2kgxeEFnNRgfrJuF6Ak9kobDUAPfV2B+J48x+YH1/
	 X4z/n1szKAvsYRx3GksZxbbM5vMzB4itoXCQ/AKdtUszqYyInluQ3aXWzxias652XUWOx
	 cq12BLSQdoUtusvum5qD8cLyj9iRj+1yQ4xxoA1by1uUPdqut4G8dwjC1L5qPA0J5gnrV
	 CQweKzISNDnHsZw9kGmYOiOI1I1NNjcbxrndOlFTUw+eAQQfg78pl9A2Xaii9pALZ3pUd
	 56G9zx/3gPvhmoOJhKDUfeSqfhv6is4T2m1F+V1UzttPovkICl3USh4ZOtdQgITiN8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940994;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E5B/nV2tJWIh0eqMSW7e11ZGac30TQ6QQmo3DBWz+jo=;
	b=UH7NeIv60+8k9FIU2y9kjynkZ3MwJbkb0YQN91oR2sujiXgoepDx50mG4DMk0vqiK2Zk
	 lRYa8enzBo92DEohWiGMFHDpDr9b/0UhL7WEZ/ukWrNdHx3JQjjmrtcQXcpo42/TVwlwq
	 O1NCrjsvv0L4nnEV1ZOlNnSOFDyS6HLhN6HKjNrTkXEV/7GxYkh9QHXUkFupqnfAOShtP
	 gNrVL+1DBqN/b8IR+xGWfjq/RHXHHPCIGGiHdhO8yKH0S8t1peLtcZZ5VnHMUI1LbNE7r
	 J0+HvZNfEFbpBxgrY+3y2MHepjzqxE/gkJPHLco53Z7hBC4Ut5Lv/cgX60vMDc4BuUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krpwXg4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F742606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krpwXg4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBAF81F00A10
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796940993;
	bh=E5B/nV2tJWIh0eqMSW7e11ZGac30TQ6QQmo3DBWz+jo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=krpwXg4IEQR3p9EfYzLILQLyrqKxWE7geKhpe5RgDgnEVAo2OsUKSI8Tva/yuDZ8P
	 5eT1Z+dLto6JpuptqQk7wWwbG/WmY0/TC+kbl3uJ+W1KRvisXAw3XLxB3+/GnSkwV4
	 oVuE98c8YEcevjB+ZmrOWxHT1eaXDXXjj+pvc0QYvGFOKMc3MjelZKtbXTzztpCGGN
	 sLLxbVJ6QrDupcFfcGOREO3qShpj23RjO2wBoiEt8DyA4/yxLPVWKHdEHimFoMsxRg
	 4CHEJNnUJdC75HUMY5dfkSNwG49WM9es4RCCkQfNVSUJbqNsRiDEq/D53+fHPRI9wY
	 fL4lzLWmKDPjw==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39f43238fso146380e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:16:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0zXMFVoXzAnCNTvY62Rkr8vWHIkvtISdUze5+qnNFnmXFMt4wGfo6gUhilLH2Bpqhq6tdsQMYBNpNFkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLDVFWeyGEfbIMrBJicdvCq+mL3MkwywqCW48fBLO0EfnE+jPh
	5nSdPrK4UW6Xb+ykwNLHGYD25YRe4SUSaccLjvjH42Ut8oqWFvgPEL3gmJbZiTHcqcjBlVzw7KR
	SSHTeEp2hL+nr6RR/VhZAnAYXYJlrnBk=
X-Received: by 2002:a05:6512:1107:b0:5c3:97bf:f3a4 with SMTP id
 2adb3069b0e04-5c5055653b2mr142447e87.60.1796940992687; Thu, 10 Dec 2026
 14:16:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5b55cc9b-bbe3-425d-9eae-18f6274bfeae.ref@aol.com> <5b55cc9b-bbe3-425d-9eae-18f6274bfeae@aol.com>
In-Reply-To: <5b55cc9b-bbe3-425d-9eae-18f6274bfeae@aol.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:16:21 +0100
X-Gmail-Original-Message-ID: <CAD++jL=anVqX3P=g-P=ryBrCvtFWji6023Uu2Y1a4XdYsOCkmg@mail.gmail.com>
X-Gm-Features: Aa3M54rfsLy_BeqwB9HrrDXKceegdKqGQI9uzi9Wb9o2GduBEQHKyn5QjIs_vC0
Message-ID: <CAD++jL=anVqX3P=g-P=ryBrCvtFWji6023Uu2Y1a4XdYsOCkmg@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: xway: add xRX200 TDM pin groups
To: AOL <matthiaspeterw@aol.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, John Crispin <john@phrozen.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:20=E2=80=AFPM AOL <matthiaspeterw@aol.com> wrote:

> The xRX200 pin table has the TDM alternate function, but no group
> selects it. Add the groups and document them.
>
> The user is a driver for the analog phone port of the AVM FRITZ!Box
> Fon WLAN 7360 SL, currently proposed to OpenWrt:
> https://github.com/openwrt/openwrt/pull/27176
> The groups are tested there on a 6.18 kernel.
>
> Matthias P. Walther (2):
> dt-bindings: pinctrl: lantiq: add xRX200 TDM groups
> pinctrl: xway: add xRX200 TDM pin groups

I wondered why I didn't get these patches.

It's because you sent them as attachments.

Don't sen patches as attachments. We can't review
that.

Preferably use the b4 tool to send patches.

Yours,
Linus Walleij
