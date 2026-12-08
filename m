Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738799;
	b=qEsqZ9L6Lj4wdnhRWlO/2gvA4IQdWdPePDMn2nR3Nds+zfmBOcG1srinlSIBivYsUvak
	 Oz87ciqvhTi00pJBqyAmcFOLM+H82DdYJvGO0D3yykRZ1TQ0TGGWTS3PYrVE0gMu/HsDA
	 ITeyfwxcuVapUO839ntjp+LGxTyVBvD+WK4Etde10HhT4nuVgA+9aDhw/yDk1RYdmtdVy
	 ZT7Q4z7l8Qvozkzy6dbpuKbI0xK0AwslqDUf3OMAh8rZ2rYxvklPtTcxTHreAuNl+pQsF
	 JPLTptjx0SRXvutJSlfSJfW3LKdU1RunLBOPGM/RymNBkN8q1yKCzq43ok7CNsKJRfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
	b=HBA5r50o6MVgl+W3HNFbkyaJ4ERFJWGEuFYNh7pkiqvVESAWPBcsgfsixyW8XylVc565
	 C4YxHHeU+Dzxzgdd3XsEuRhVxDtx+TYwBQsNNOm6kx/PN/pqe4qiwQqbPxO7LDF8276SS
	 7HJMtc5/g98b5/74kSLlrwzckYwhoFDnWPmrpzk/+i2LXccxDF+5q4qzGa9HYRgckiV4x
	 HWqFEvMqbWDZuMHrkiTYHNgUwJDStJhCCrwcGaZmTL+QyO7hB4qjbMPyWyWdqo6S9Asu3
	 /XIWDo+tYAfDG92kKhv4DUyjSBNw/hKoxGv8xy+n13ZGBW2U1nE/3SzvGFCKSLMsfXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMEYyhrh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D702606A6B0
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D702606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMEYyhrh
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso2237444a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796738798; cv=none;
        d=google.com; s=arc-20260327;
        b=sZoYZzZbB3j3pxOijJr74KpUBO5U+LyKork/6/u5CA17TOZrtwMgR8a9CJCn0zyEEJ
         D0mUDwyKF3DiJ0y1i+Pbk/XjbXnBZHcTv9phRA7qYtY5Dt0pbNep+vauR00dUEAJ1opz
         TEnPCxrjM3eI+VnkhDWzQ7fHVOBiwu39dvBRJMDCJk0Yh6YLiONqpGJSiDKplaE+uq0g
         zqtOIJjj19FOa5Ql+r/OadyLFFst+Vp1LzwKshQvPYP7ZoM4VsH/zq0vfFJAJBwdGHp6
         H31fO7Q4e4NngmYvpbkNCjpuj0iTWCexENnV+6SBv0OX62ED4/qhSYa7A1v9Y139Eetj
         QQBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        fh=/oR5wj6CHEkN8vzYEtEuuJjj8pFoU4FFzcwbRo6tIQ0=;
        b=jU8xXXW8puhNZ1tXcG7aFbnPKO37iTKtbfrhMjKIYILbhRpMxsIcygdPp9kMUymYNw
         KDisQPn2ZuLL0lSHFq9EH1WJJ/d/Lqt6bESQ1AFEDts2PmMhF0WtTVdANc4ar/Z6/0ub
         GLecLuWUrANM0uaYj7R626ksDRxaa6GG2Dj43w3ZYKI7a+hZbFpqcPq8xDXjPkIXS2kD
         /W8Gm9PmGy2I04n7HQp9ZCYaynnBuOnCbLQY1Gw8c7vYq9NE8OUwHoz5A/0h4qVoxvLh
         fe0E4D9y2sThml4nmiexLdl2hK0VA/DQ6cr1ImXwZKRcvSCsczslHabIwJErv5j8q/Xu
         LLhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738798; x=1797343598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        b=FMEYyhrhMT/z1CYdKF3SLwUuCtUIGQddhSGklGSOLK+74JKG8T8r9k/9OodXZJCOsS
         kA+j0ElhAUm4NXIku2/QclBZ0VcECX8nzmcrLjxjXnwrxeJ2Z+d188ZRobiALvKOAP6t
         1I1+If8OitvJ7xN5u5P0VuSvuUt/+TQimwxRtsyLLfqTQoWU5tukqTnYvPcs2q6P3Q2E
         xAS0AoG0LmeKnxmx6CV6HzhuFzBNOKnA9lvVMznU2CaNQ/WEejEfsarQuZiTnH1nZEU3
         wy5Bf8vfokwAP/Dvk3OsNITbRIH+c0EAOY2+7F2l+tr6CRo+l6ddXfti7Sy4xM5ttxyR
         Tp0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738798; x=1797343598;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        b=Vaptnxv7WZ9V0/HIQ9K5fHNE9orguy9B+VLBPqo22drnKZ4+mhjrjzwHTKF1yXO+GN
         HS/rpjLKzZjpF5NVlUcFspnHyn3jfSB+3wCldHRHChLKavBFvZJpmy7anlpeRc7ZQrHM
         wxcOLHpgfE3Bfz3dum2OG+VBiwaLav3XOrLU0Ub3u43lf7AOY2zToNOk0dkhjZw8pRrO
         T6tov8P1lgVNAMNxO+UbCTarGaFKaDV3uphnm0DlPozA2Ph9o8/HJ7lq8mlX74AeAgtj
         OLXlNthEuURvXYC14iQ3cXYqn3L+RFfoxepcbeOGA4Iln6BbWd7qIm11v0KSWPW/rAMl
         Vk9g==
X-Forwarded-Encrypted: i=1; AL+hErHDXSDs7MSOebR0SuD9KTKHiMMAXWjsswbdPdIGE5B1Yd3oqRodT/IqbVqMhRYxclZyH00xM8/FLkRq6Nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+TiI4Wkneij4Fj8EXZ/2V3CQfFngm3XAo4uUkiD/lMx5pBo6S
	ESmkcFnd8Tl9KHg88F5uiwPNU5/v6uYiPl8jMdbMh0398izz9bIbEJFUudVYgFtKFnGGTmV1oRA
	cyEnufO3hkc7w/CSGpBPg7U62NBZyncQ=
X-Gm-Gg: AZFdTZfxVVFV0ee0dolFgD6kN3yJnxY/1IOH+/pj7MolEvidmgZkkO7eMQ/gY5BUE/M
	S3ZZe7EXttoWHVmURTySKlvw2zV/QTQ3TaKtzDrWIJqtumUA1E4t1DooEsi2C0c2KfPc7WXEkU3
	YPG56yPCKlzbu1N0I4l039OJjeqyRbJnJPPwgoSiL64elsXPFM4pttI2XWdZ0Nlds1khKq8W+pu
	FuCojpwjHiKZHtTNZHbnO5jJ3gf2kZBzUiDY5gTpb16cdIWMBBTcpkjVKWpPAA48XeFEmAue1U/
	b+VLtGU3/zYwUtky/s7VUaiNAy0bhOyEg1EQJ22YM10MpL3U8TdsfHcqHFMIE9wmNMJbQwdLU7P
	nhfZTYB8Luj69CeDAyNGOgnMncvbwXcgzX5RL8CWTMLvKwMGelbvmzYF0kTsOAz/5auqTXYNhY4
	I9vShjkA5ji1RkqHiY7v04qoiUXFEqbUulJyGtvEdTOb8=
X-Received: by 2002:a17:90b:578e:b0:3a0:516d:9f88 with SMTP id
 98e67ed59e1d1-3b5e064cb37mr11932404a91.26.1796738798455; Tue, 08 Dec 2026
 06:06:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com> <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
In-Reply-To: <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
From: =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>
Date: Tue, 8 Dec 2026 15:06:27 +0100
X-Gm-Features: Aa3M54p2e_S8wtR45y9Fo1ZFlQnHUjjkGG2d7KMI3-pbdVBtVcLD3eQRlfJMfTk
Message-ID: <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Subject: Re: [PATCH net-next 06/12] net: phy: phy_mux: Support SFP cage ports
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, =?UTF-8?B?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Gregory Clement <gregory.clement@bootlin.com>, Heiner Kallweit <hkallweit1@gmail.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, thomas.petazzoni@bootlin.com, 
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Christophe Leroy <christophe.leroy@csgroup.eu>, Herve Codina <herve.codina@bootlin.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	=?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com, 
	Daniel Golle <daniel@makrotopia.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Frank Wunderlich <frank.wunderlich@linux.dev>, Pietro Ameruoso <p.ameruoso@live.it>, 
	Aleksei Sviridkin <f@lex.la>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

Thanks for the series. I have a design question on this patch.

> +static struct phy_mux_port *phy_mux_choose_port(struct phy_mux *mux)
> +{
> + struct phy_mux_port *port;
> + unsigned long id;
> +
> + xa_for_each(&mux->ports, id, port)
> + if (port->has_precedence && port->available)
> + return port;
> +
> + xa_for_each(&mux->ports, id, port)
> + if (port->available)
> + return port;
> +
> + return NULL;
> +}

I understand that the userspace API and active port selection will come
in a later series, and I'm not asking for them here. My concern is that
phy_mux_choose_port() and the workqueue state machine put the selection
policy in the core now, and that policy is specific to the hardware-
switched case. Software-controlled muxes will need different policies, so
hardcoding this logic and planning to correct it later seems like the
wrong direction. Changing the core's structure later would be harder than
settling the structure now.

The example below is only meant to show the structure: the core keeps the
port list, availability and activation, and each mux driver provides its
policy and private state through a void *drvdata pointer. The
hardware-switched mii-mux-auto driver would be the first user, and the
later active-mux series would fill in the optional callbacks.

Here's a rough sketch of the interface, signatures only:

struct phy_mux_driver_ops {
/* Called under RTNL when availability or mux state changes. */
void (*update)(void *drvdata);

/* Optional: called before the netdev is attached. */
int (*prepare_attach)(void *drvdata);

/* Optional, for active muxes: userspace asks for a port.
* Return 0 to accept, or a negative error (e.g. -EOPNOTSUPP). */
int (*request_port)(void *drvdata, struct phy_mux_port *port);

/* Optional, for active muxes: report whether the driver can
* switch to this port. */
bool (*can_select)(void *drvdata, struct phy_mux_port *port);
};

struct phy_mux *phy_mux_register(struct device *dev, int max_n_ports,
const struct phy_mux_driver_ops *ops,
void *drvdata);
int phy_mux_activate(struct phy_mux *mux, struct phy_mux_port *port);
struct net_device *phy_mux_netdev(struct phy_mux *mux);

Would this structure fit your plans for the complex port MUX work? If you'd
prefer to keep the current structure, I'd be happy to understand why.

Thanks, Nicol=C3=B2
