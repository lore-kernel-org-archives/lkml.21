Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911844;
	b=hxauU73ONV3RN5RRhnh2EJd9fwuDvAUqZhy5Tr/rIHlx/WdaVvqo77ujwGv+Pg1eUK1X
	 EKpu/WiTiUrm1j0aSGjmkSxp8tA91qyv1IYqv/185gd4AkDOdQ192/Sw2Wh4DZE5UX2ft
	 mOzMcV521o+Dak+IDZ976LsG/c9pSFOBUpR7fT6jz/jKTjmJsO/98BqRcroemgFtuV78H
	 ijPR1Ek1TUUnzE9SlRai1/NpOj+vmr3eJhJcjfHK68FHFsTDd5uTDaBmdeWhH/R1zuwNc
	 b2Y6VsdQfq/NAAtmSPWsJEJi8566r/AzvsxPDSb7ybaRgQElaDh8zFE7lUokdZj4EeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911844;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1oBo6lGf1iIETLLWrDL/Iitu3n2qH0ogfmeJrQ4N8Zo=;
	b=iRhz9nP/ItDzWptQqEu+kNAWxu5VYswv5qJxgF5Aroo63o35xnm65VQC6ugNIYrcq/L8
	 GmfR8OqBPQJ3LnxFp/pv3Xjx2yrGUztNmNqioZ0VX74ocIA6M/g9NpSpa/QvNOXHASHEU
	 nByiu973zfGQcEkN53q7S0sV6/de0GFHafVcJFs1B/tjZKCI/f05Gm0a42G2ZoiA+b3fJ
	 ECWy1NEOXJ+rdAth2PIFXzBz6q7xiOfHWJGbrHZqRUmVQtvhDlWPxXJGvNJnwjE/hy9zO
	 FT4qtRwLs3/KtMS9s1y6kS15uDmj6RHZvn4rKnAPBwMCBCxmdiclhl2LjEw0p9bEt9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTqo7HIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC78606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTqo7HIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5B51F00A14
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911844;
	bh=1oBo6lGf1iIETLLWrDL/Iitu3n2qH0ogfmeJrQ4N8Zo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mTqo7HIGBt/YjA0NzDxGVk50XAYQ7Rmw5reDnq6zY4h8XYqmxvNIRC/plwNTUl+cr
	 ofouyi729mPVCGmetPQwziZEtUEApIWTwc4z9DvN70xI0Q/XVNcQ81b6c9Fnc7LkhS
	 9wI0ArfowLJgVx0sbf332rb8j4R49Ny3k7/O9fx4ArkPblN7blvfm5u+KVthQXBMib
	 NFKUPeKBIrFh6e/dWxlBozeJzheOoF7bGk01tuzl4y9/zUol2lqQgQ6m6lKPT5J9v1
	 I4neMRDdqu4lIXa0y8KvdMpDX7AYkqUaC1gzh5ZBLtE5akSg43E+1wTQ1aCknCeSY+
	 KPwQwnrMyTJJg==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1331178e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:10:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFCBK5irDPwaK/iolXHh5FJP9yCe39yhcWKBsoghpLrMn8lyyYTbh7ZUQeMLX22JpLeMSbXFJegToZI8yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGBv+QIuz6sy3sUtg+ONNbMSsgWHTLiH+o0GehPR9PNjKYFS1Z
	COWJrIuvp7cKZwOSLTrVVAP6Nfb3ON5DuPbQPCpCr+td3vkOJ2iSYJohDsx+wefu3JDgfPFVkcm
	8kX0bqSYw438P5bZHJ6UBQJ3uiGbXyr0=
X-Received: by 2002:a05:6512:1103:b0:5c3:4a63:c4ac with SMTP id
 2adb3069b0e04-5c3b4bc6759mr1624976e87.21.1796911843163; Thu, 10 Dec 2026
 06:10:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com> <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
In-Reply-To: <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:10:30 +0100
X-Gmail-Original-Message-ID: <CAD++jLkQvBTeJW3RyJK1KhOMm7VriV3pg4LHqsh9Ptef+E6arg@mail.gmail.com>
X-Gm-Features: Aa3M54oX9x7krPdnMSDLI_cZQDZM879mEYw1Ix6l6EiptOp4S-weesZgfFOiIOo
Message-ID: <CAD++jLkQvBTeJW3RyJK1KhOMm7VriV3pg4LHqsh9Ptef+E6arg@mail.gmail.com>
Subject: Re: [PATCH 2/2] pinctrl: mediatek: mt8196: support PCIe functions for
 pins 169-171
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:05=E2=80=AFPM Arnaud Ferraris
<arnaud.ferraris@collabora.com> wrote:

> GPIOs 169 to 171 can also be used for PCI-Express using function 6.
>
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>

This patch 2/2 applied to the pinctrl tree.

Yours,
Linus Walleij
