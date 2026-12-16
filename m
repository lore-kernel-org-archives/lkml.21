Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408392;
	b=MWm99oqjXpumxA6wPEcaXQlA31s6ZBbx/YpKGqW281mgNDn+iwWwTV0rOMxcpg0U8ZHG
	 +Nmpoxn8Vg/h+u0dzUvp9bkrguaAui65Wz4awhXIqBBB298G7pP2XebciiPlJA3fsqeOM
	 Y//qoh07I0R6leVmU09jg7qu+OEXXmDrqaNzD99mnJYLCJvMBs/2yRnfIGiJRawgBdYiF
	 5nk7RfrFXzL6Tcg5b4SybnJ0DcsRa/zgYydW5ZHgOL5i9OHU2WGA+ylhduY08NopkyI00
	 fLX155658Em97BsQpITQmCrRWNhU/0LubNsCTwBixAqISXEuyN2GTcutVboYoC/hAOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408392;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1apupsQE+YbvNDSL0wOw92ELyBS39h7eoazwilrLsUo=;
	b=xSJRyLCI+Tdaav4Cg82K4dpxBY6zeoZeHeo9Xk5wWASggQ7uz/rpZtebVGcIolOyRHJS
	 v5pzVr9H6oOG9NQbZYO+LQEevXTWfNqGsiuzB2aWGCrpsD2GFzNjUmnZRdu/TFVi4hKAj
	 LXgvk6iCpycfCnmOUkdaZuai40xWLPhwMzCdDBnNIjcSWWuq+CmYEAB7KYwtBYrtoQXpN
	 swo7Vnj+xSEeqHRsPJ5GRF4POSH4php377G140vtIx2XzmIlFpdfYkd/7ujUrbD8wSJGN
	 g4XDxvbmGwkTeTTlgdYI4MqVkq9cPYrfCQFQpdQavfExdGsQlBQh7vA11GwP1tnzgJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCDf+7ux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3211606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCDf+7ux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781701F01572
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408392;
	bh=1apupsQE+YbvNDSL0wOw92ELyBS39h7eoazwilrLsUo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WCDf+7uxSX5D28joHhgmT4KEn2+EkHYbx6UoigTwGtkehZFHOaX/21Bp6PzJ2ak5n
	 /MYzYwqF4q1z/RRKcJczV5hkKd9SKl6iPHTSvZqdR6N41u/ryWWKE1c78oXIAvjE9E
	 UUaVDL8nj/o9BG0v6ymW/PaWlXVqZSZJVhvY+Dnr6BD+aSmYVkqS5c6TKZqBLTOb9a
	 xnLJpy4Fk+/UC5W9iUnZyNgnQWPWGhR0Q1n7pf+P1RKs4XpZ49b0651X9qe6TYK3YZ
	 nQcMiYLp7FHdvR/Qm0RdE6vP2AIYEnVlD6jonXxuIF/WoOvkGBVLCCAoOsIuTJ8Yxt
	 PaYtUDJLvjJ3g==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso16231571fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:06:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1gw3LFU5M0cs+Rk5AbYrN4sOK1xNAhYO8xCzrW7VSWGjtg10VIef5JIQVMCME/CQXgyEN2KYJAt+vYD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQCiIBM9XoXqNsDKn+O5meU9biOrsM9OCMRXXUCh9P7qjj9K4K
	T9C/kQyyyiyuU27OMTY9UMw+WRX0ro2W0ZQ43iVhCVGH8u54k+Bm9CTmSYeFXgraAnbYTQmPB8k
	R3C6EaLNXwxydZuUdE+6Bm54b0RUAtCk=
X-Received: by 2002:a05:6512:6cd:b0:5c3:9ca4:bf3f with SMTP id
 2adb3069b0e04-5c54dd2ca11mr427245e87.48.1797408391224; Wed, 16 Dec 2026
 00:06:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:06:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLn7BUTONGYBPHWisRXcpgDNLL9ETJmteAMGXZzO5qz3iQ@mail.gmail.com>
X-Gm-Features: Aa3M54qDViTEiA3mb46c-Q9hOXp2dqUW08Yr_eYeXSrvrA_ByHr6sd95sJSKs0A
Message-ID: <CAD++jLn7BUTONGYBPHWisRXcpgDNLL9ETJmteAMGXZzO5qz3iQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] pinctrl: Fix firmware node reference count underflows
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Laxman Dewangan <ldewangan@nvidia.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
	Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
	Herve Codina <herve.codina@bootlin.com>, Christophe Leroy <chleroy@kernel.org>, 
	David Rhodes <david.rhodes@cirrus.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
	Nikita Shubin <nikita.shubin@maquefel.me>, Bartosz Golaszewski <brgl@kernel.org>, 
	Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:15=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> This v2 series rebases the nine driver patches onto pinctrl/devel,
> updating all nine affected drivers in drivers/pinctrl/ to pass their
> controller or GPIO chip firmware nodes directly via pinctrl_desc.fwnode
> and gpio_chip.fwnode, leaving no device_set_node() or
> device_set_of_node_from_dev() calls in drivers/pinctrl/. For
> pinctrl-cs42l43, restore NULL when an OF parent lacks an optional
> "pinctrl" child node, drop the manual fwnode->dev assignment so
> gdev->dev manages fw_devlink ownership, and release its firmware node
> reference when probe returns instead of via devres.

Thanks Dmitry, all patches applied!

Yours,
Linus Walleij
