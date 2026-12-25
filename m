Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198172;
	b=c0CeDvnISasFOJsSTHfv7w37pO49ZvS6ygOsh7TU9KBIxz724O5NrJuQwRv2PA1h+SnW
	 cdX5+aA1C6xpz2OknvF7oc1xDlp8+0bdDJrjFu8Ba0Z4lEL/hppKC3vMv5Am2SLDeINU0
	 bAyFG+UKfGchBL80BaKomzjQBeQ4xBvgd1p20btBJVrTeYAZwIpM3KpWg8mNmLv8+MusW
	 VAIHnwb0HAYkz6/7AKvyha1qiKG2rJDST7B2iQi7loJelQ2kYcPhuiG+CWg9NGySiQ8Uy
	 qyzkRpbqmdtLqNesFSDloocD13FrDB5W1rSgwBx4J9zCUAed3CAPshtcSlJ6eSXywGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198172;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1JtALkWlnloE+ifajVgeAu7R4J/Q3zQXnO0RRiSe5hM=;
	b=DzmpB29b08N++dM/x9Nlfho06fZTRJ0aIVixWnTDUlAWbA0dcMt5WqGni2Ie3mIBAl9I
	 O85IY4Fg7byWdR2yBCihyjDIx7rybFX+cSChZU1MbKL+IWoqLU7n80ghQbHIxV91kpTue
	 4U60WQBtlMc0TauCH1oP224+rzvcSP/v1ohKW2zLGEbgBiMFWIBJDB1rVpp5eLd+zcLiS
	 4+1jALcGvxKi5BwORR9wEDsBgV2J6bytLcx4OLADLlx1R88E30hsjEFAZdGhV+3O+AGLm
	 wBjNr+htj/ETEKkEy2VbH3Tp7jfBOvrzXO/6vqdwKImogsnWFhdvborf6hdsAriODWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3442FHa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A9B606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3442FHa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60FC31F000DE
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198172;
	bh=1JtALkWlnloE+ifajVgeAu7R4J/Q3zQXnO0RRiSe5hM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=U3442FHa4YbTwTkfiaBnT23f1+Wiqo6xu+0QwQWo1rlT26O1iFQaDyojkb7p4f1WX
	 /o0UAmq53jYrAsOvd27opjrvrRwEib/LcopwaoM10DRFSqeLdABofI3BP4tlg4IJLH
	 mT6CDyp14Q2kuUXo1GEnBDvnOVUdBXmzt/r1rZRkKasYL2TxR3zgHxlMuJUsXoyQkb
	 b/nEBTCYEJ4y2bNm3UpsD1BAzqHt0JLMovCwbc2HZMAWMJu5l1ltSn8YxN/2TNL2bD
	 pfdXatHsgCIsJeGvEPQPiMXnH1Zysge1tUc0hU7bAc4aze6SpVpIcXhJGdSVbXdoIR
	 FZm0ZcXzxckTA==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5c70874c0so1550645e87.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:29:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHYaBar+cWlgYLxopVOuXog300yi2bJ8nVo8cI+Yj1oAmoBuiaRI2ZuRv3Ux0CoNGjvJacyUbgBSzvNxmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvzarqA5Ol+Zudw2KVXq2RNJDQFHeiLvg12mw3z60oDB8bFdPW
	YvZ/h3gV2CbNANfgFf1f09SxwsAo7LWs5QZRr04fCGYXjAZyhmD+w7DvJK0x2Hic29YIDVD6McD
	D/YQVpwZ+FSq6u3ElrJoDiRkaRWMXqaA=
X-Received: by 2002:a05:6512:158d:b0:5c5:819c:e843 with SMTP id
 2adb3069b0e04-5c5a3f1b29cmr2834451e87.53.1798198171121; Fri, 25 Dec 2026
 03:29:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220061151.1717174-1-liuc63@xiaopeng.com>
In-Reply-To: <20261220061151.1717174-1-liuc63@xiaopeng.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 25 Dec 2026 12:29:19 +0100
X-Gmail-Original-Message-ID: <CAD++jL=xaiopxOvcQ2smSB26ZLnn4n_tDP8_913F8UL27vQLqQ@mail.gmail.com>
X-Gm-Features: Aa3M54ovf85QAKxt7d8QUg_MUROjLyqxggiEZkwnfdmwuwLjik1GcfuImL_zwGI
Message-ID: <CAD++jL=xaiopxOvcQ2smSB26ZLnn4n_tDP8_913F8UL27vQLqQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: microchip-sgpio: reject an ill-formed port range
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Steen Hegelund <Steen.Hegelund@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com, 
	Lin Qiaojie <linqj@xiaopeng.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Lars Povlsen <lars.povlsen@microchip.com>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Liu,

thanks for your patch!

On Sun, Dec 20, 2026 at 7:12=E2=80=AFAM Liu Chao <liuc63@xiaopeng.com> wrot=
e:

> microchip_sgpio_get_ports() validates every range it reads from the devic=
e
> tree and then folds it into the mask of the ports:
>
>     if (start > end || end >=3D SGPIO_BITS_PER_WORD) {
>             dev_err(dev, "Ill-formed port-range [%d:%d]\n",
>                     start, end);
>     }
>     priv->ports |=3D GENMASK(end, start);
>
> The error is only reported. With end past the width of the word GENMASK()
> shifts by more than the width of the operand, and the resulting mask no
> longer describes any port of the device.
>
> Reject the range instead of using it.
>
> Fixes: 7e5ea974e61c ("pinctrl: pinctrl-microchip-sgpio: Add pinctrl drive=
r for Microsemi Serial GPIO")
> Cc: stable@vger.kernel.org

It's certainly not that serious. Tell your agent to be more
conservative in slapping
on stable tags to stuff.

> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

This patch is a bit overzealous, I won't apply it until I get confirmation
from the Microchip people that this is something they want in their driver.

Yours,
Linus Walleij
