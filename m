Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998171;
	b=AQ0g1n/rV+VpTDyK3Jv9R8BA0/3bslPPbD6hMvxyg5OrIV+a4xhqHcQC+c0TXuxGIKzK
	 uhPTajtxbYXwpj9Ho2gAi5OW93fQ2vm5y9sMbEiUO2ddEi6KTa7bhK5v6YpZogd19eVqb
	 kulTL07PBuOZB9N0gNEES5J8y6Njhwey6YrD5IrbdKWliUUCIoeuvRRB510TmGujCZFtl
	 h8L3wgxhXJ0+lEWsbaVgojLRPFNGAJ7N224TPl8d6RoDW9cmrnmNk5VRB19Y7jWBu3Z6o
	 qxva2jvGfnNrc47VF1mon0KWgnBgZ0y8Pmt2+B98QTvKjIAmWhykMdYh8rb8EDcF/Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998171;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TS9aAHAYn3kN7cgnNvWsJQ4B3QEmKZGVjEkFQlxwMHQ=;
	b=eNjFe22d/A++i5J+BRGRRUowNRcAwR8QR+2Cli+nX7z7+d6iuBbmcX9KsdM8Qf0Fbez1
	 8sZXgaKVqbtNopG1cEKwlJ9gaMTTkyb1hwyfv54yGxoRVALspjLYd0vpI5cvn+q0+3ECd
	 77zWfAocRObCQPqjojMiNHK8vNSEQHGh3W+2BT8AUJ5muAik1bil/za2Sa2OHh6q24i4g
	 e69w0KqzvXoCxm81Dw3gcm8sRQYpARYKM+yNFXorqx2JQDw6PDjw1b7aN+ZMZu5YLKrNb
	 jPyrx2tG+Dgh/N82GfqC1Dth1U4b9hbouc+U/kV/GplO2QJeXyGeIRlCbIb33ZZ0kSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZb5azvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348CE606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZb5azvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB5A71F00A1D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998170;
	bh=TS9aAHAYn3kN7cgnNvWsJQ4B3QEmKZGVjEkFQlxwMHQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GZb5azviC05MP/Iguw/haCXXeQ1jMfwNlkQcmylbM+hQ0kM+VT/5puo8BqECsWDBe
	 8v9FMVzgoHXHCLPJ/yd6IvRSXpvJwMFz/Wswkt/gJLWzZVnYnGfwFAwNYyCCkcf2Ot
	 ER4YfXG+viOQb6ndfkCbC2xhkNVJziyA1vGLREBPBrVEZzEFtlQWZe/LCPOAQA5N0i
	 nlVImZDKgdwfs4xN0Wfx0mBELa2arO2C1OtfVMZbST88oAovxhwuLRIdQC5dMOUrC7
	 JQ792xxP/rstyrsBedvsGFU4XdPFpeBZhLEYc7GXmRA/lpg6+DflNlM5wKqdEl5Vfr
	 R577MHddcWiFw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3aff917a861so5679701fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:09:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF6PcL9/oaiKY673/n/0yWJ/5LkHRtsS5I7OpuYUGN/iy4RSYNG5gJ+e0IyWIFYLSHK2Hbu6FTq6obnFgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwDkK7QZk7+y31F9Xgan1LhXSPBSZ6zBWGzj5rQs2wUIw1fc4k
	ycU9BroHukgO304taxoZbmMkeXynqD5ghgoZWalhwNcIyDKXd/QNNSgGeDbVv7AQDEEEJFImXHr
	fJQ09nNkcvoO9a/mbug68HkJnPeoGhIM=
X-Received: by 2002:a05:6512:3c92:b0:5c3:ab7f:4bc2 with SMTP id
 2adb3069b0e04-5c50555f237mr731706e87.55.1796998169420; Fri, 11 Dec 2026
 06:09:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
In-Reply-To: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:09:17 +0100
X-Gmail-Original-Message-ID: <CAD++jLn7gXmdxE_f9JpbDtOjr3imucymZopgb7Za6fqiJRjG-w@mail.gmail.com>
X-Gm-Features: Aa3M54rcyvUCvU0tsgC2kVVNYJmK2h_LbpmnuPw6luWUxvhDE60m22MbD24KscA
Message-ID: <CAD++jLn7gXmdxE_f9JpbDtOjr3imucymZopgb7Za6fqiJRjG-w@mail.gmail.com>
Subject: Re: [PATCH v5 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Shubham Paralikar <shubham.paralikar@mediatek.com>
Cc: Sean Wang <sean.wang@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Fred-WY.Chen@mediatek.com, Arnab.Layek@mediatek.com, 
	linux-gpio@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shubham,

thanks for your patch!

First: look into what Andr=C3=A9 said: split up the patch it is way too big=
.

I have some overall comment as well:

On Mon, Nov 30, 2026 at 3:21=E2=80=AFPM Shubham Paralikar
<shubham.paralikar@mediatek.com> wrote:

> MT8901 and MT8971 boot with ACPI firmware and both describe their
> GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> SoC gets pin control, GPIOs or EINT interrupts.

Is there a version of these SoC:s that do *not* have ACPI support
so the drivers should actually have device tree bindings and
.compatible fallbacks for that as well?

Yours,
Linus Walleij
