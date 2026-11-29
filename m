Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994518;
	b=dWYVquKhHSnTraxNf3K8V2XPDceIpFD+25nE3bvrJRG1wmg3+7NSdfCkyK1I6fO9opKL
	 mqbrJt3iqlSZi22zYUHb2O9/7yhVx8Pj6OEFvplO77mrDWPJAwvhiHh7CoGpDikf84Jft
	 rEWqwyGfovgMpMALDTWoHfH22cuzSZWCvLHpnuKFJ35O4NOn6LvVnigomNZPzb3YNHGjN
	 Pr6pUU1x8IiXtIH2qyvPtAEAIk2hmKhU74vflPe0WCVskznCDVoOlFmQ+sDvrNWOCjtlZ
	 qVDC8YupUjz7O/XUROaNQ4+X+5S2lHNwFKAqwktvgU+19EZtmwvpsbJyGy1T7FWrzMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994518;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=;
	b=xlojgicnRFUJnFzFDxfAJheLnraRvFeVkK+mkK/DBlHd+Oi80EQUNQoGiOWEpmCjdnsN
	 fi4ulnVUBZmKxAKDtUCYTjwVzFCt8kzyDTrrpr1gJzeK/KZbeY5jVWDWlrK6/sJbtfDnM
	 ijo36BriQILeax9QwZc5GwhYQTqqAJNS3F0nLIi53ZPWUl8W0Ze+vmOXh8aqKY+zZmPo1
	 9p+vz1sIIdJPy556CsILMw7Ee+2qopRkfETieJXABHyYX+ZJiK7FiHAiiama1/1lm23P4
	 VJQbxqET+YgflSTrjQDE7KcbVfSC1AQo7XHt5D/173m2ZAqwSBFY/vOMX3eAlDEsCcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrUlcB3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36AA606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrUlcB3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63B31F00897
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795994517;
	bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mrUlcB3t24t2to4WpLCYb0htCJ/q9rllr2hF9aW/7aB1LhP2ENad2tAWYG5UmJG+9
	 TVTo/SxOsHT2nC0RABuXWnO0NLdiGdRqvK2gEm2DASTUDpYtkJnzT38RMVSu95IYDY
	 IG+4J5iUNCBqNeQCjgQtwKhl/PUM+fsK2fT7sSOb72D/krrw6TM+IGvjCKx9QUxwbq
	 wzxxtPMfPWkbdQkZH8/G+zGpbDrjptFZOpT4Eb9e9usvP6hEfCpppt9GGbUNFmpw+C
	 1quzxnpt08R+hTuwfCBskVzrT88cWLvmjJO4WZRLsRtX9FAiI3TdyPIHRPIhrd3Fn1
	 OPxRgjMurBlqQ==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c1a3374400so7942649e87.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:21:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHsCw9OXfI1ZmoxEz1bU8Ffqb9+gG6NM3FIw1LqTKrXSqWKBqL7DulXgk6i63+Eyy+f4SUW5Gs4/iBeoaw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+d3OkI3WUqxNAMKMUCzDVrZviG//cNK56fd9rNxhF0UJnAFYk1
	HpxDoXIxsxU4iO9GkmrG2oCK1rx4kIkqvwRcS2bXS6w80Zb6eIhXEIDXl7GAPEBpZlzNKHgsKtx
	jYAaHiQwuQ6UGA8zHfIjFGtsWTdqLsbo=
X-Received: by 2002:ac2:4c54:0:b0:5c1:4e18:39ca with SMTP id
 2adb3069b0e04-5c1bc7cf9a4mr8893066e87.21.1795994516748; Sun, 29 Nov 2026
 15:21:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
In-Reply-To: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:21:42 +0100
X-Gmail-Original-Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
X-Gm-Features: Aa3M54rKipmwODXkG2eqJnb7PR3sgsBeen-4viaBsOyOw8DDeasb-NJh03P_c5s
Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: mediatek: Add MT8163 support
To: bengris32@protonmail.ch
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 10:12=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:

> This series adds device tree bindings and a pinctrl driver for the
> MediaTek MT8163 SoC.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

No review for almost two weeks, and while I know people
are overloaded this needs time to sift in -next so patches
are applied because LGTM.

If people are unhappy the patches can be backed
out, and incremental fixes can be done in-tree.

Yours,
Linus Walleij
