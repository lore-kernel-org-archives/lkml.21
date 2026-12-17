Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512834;
	b=kKs1Y9bQFJf+usKPDTEesdzD9tK3CG39TA5/hgd0tfELdu2QyETPWd0/IJ8KWku5/hIe
	 PS4ujggYJ3VK9KzD1UoHSpndlrYW8Gosi7R+R+MwrINu1m9Z4fxqr/49w9ThqCebqSeHq
	 cy1mhrCkERJFaqH7OC25lLkSI+7zPoEiDQqb68ljiL0OhoBvhP/JWd1E8XHCEC+Y3oVmO
	 wqoQ7xKyLxzKgDQbbn1ECJKMt9sr/NZd5nkXZbswilV29rj2X+am6OgjLTpIA2A0D1Spo
	 Mgxd1nTSlO21Z7HD+NnyTdL731q1CQPNhwNoi/Ckly+mJBax/qs9ccloxXRuo5ko/pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
	b=PxHbetI8EFu5MUTYAsZHNfd8GGS6TgbN0vskC/L0PKGmjuuVZudtvW+4qT79Z/TkdTbf
	 RpcTUOwx3ooCTp9VoO5oDTQMo7DVjNb0EckTx4qy6bbA1fs+s858a/UYBqzTWTcc4+GGq
	 TezRzgqiSX844S8nA9BpCXm1H9mmNZfqbfXBQ/9ilc8wI+QNdaIiHwQGPmtcAgkM3DoPR
	 XEGc6scdI232d9En1Qn2IthYSLYyG7ssVKbJMTnAN5F2XtsV3o3+KXT9Txm2LMR59PTfe
	 S/fUrSOI65zViIN0jgdsdKSX4FrR6l4qoz+DNSmX7P+m2NrLwONF94GY6OHB5VJaLrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xARjquQ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B63606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xARjquQ9
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso495718e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512833; cv=none;
        d=google.com; s=arc-20260327;
        b=Yra7ApCAThzkzY32QOnn0qgIYNUHcHKa2fIVvHrsNXKw/b/dqZ5YfSlqvCoFhT6e8W
         oANGM8rKf6u4NurvP64E/njzLdpls+BnKR9nADFm3mb3xvo1/MDLTyww2w7bIxrF8L6J
         ntqTP8C0rxdJg49N1mp8f9FCqtAqY62zvpJm4qxAA0lrIlFNo0eUxY0WG4VOqqlqfd12
         F/ZGq2SW4fWoDZwg7PiF16gT/cZgU7Y+axRjX2S9TKXdQKckOePK6TnvjlfebP8NbNYg
         cx4C8YyN2RjI5lGlp5FzSIuAaCj4TZF2Ezd1o4NyVr1NsjbxKZWMApcyTudAH189fMZe
         uiuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        fh=CGaLu2HVgZnzWhd6y5/38puMBe8o/hQIhK3qpiRpaDQ=;
        b=SHHD+tlfNk//IJYJib0zY+byylG0XKTHt1KGisbPixlppiXj1EX5eP5cC8m9I8VoYF
         uxVEA8KqCbTYwx+E6XT5Ea5ZyvxTTo1IKzN6IlbFsYqODOE4A05/75EbEUU95TeTHbRo
         EWmE+X42zn0haDcDYzm377GhKQWVodBjQu9I9Xm6SWCNFsJWbZIbLYqJjXL0GEhXZ9Ag
         fQfnuA9khtjPsBHhGez/wqxNRAzrGWDZin8KWCrRxa3g5HXdrt+1bFgzTxJdGHFTEm4L
         CAboEnO4E1Vahmi+riLiS9dUH5QPdrLxtXqctvRdaS6og86EdHbF0ooSwuTjrD0+Y+Gj
         MgkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512833; x=1798117633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        b=xARjquQ9vRCk3PxJgFMLr3dS+lMvmYKqgG2OW+yt7JqUi00M8feYV1TcKZy36ATCIP
         s/T0T12pfNUHsdP12eYUH5kN0ZlytLsIj2K3iD7bI2M9bGb+E/0zNc7U7oYW4nCYaZjb
         8qeT1AT+L3Ltyf/061KaDI1xLzYLniV4a/P6w0/3GWiDxDiLGMIrwvvxZY0Al1oNiLRI
         MpgJQIuIt6GZ+R2MJK5GwQ/hYpIqO5evnehDItPouiF2L/R5EAqzFwWluI+1bOZ6DuTV
         kVViefDurRtEGz+F+0LLmsCmt0XazvuS8/2hW+udjKUBZKOILRMfkVxrTinZs7Udm+zS
         lvcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512833; x=1798117633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        b=rn7puvF59/NO35EjPd9aafxAROIWzSgkQtJdIGbaiU7JFNSVSmUrOeQdbkejBdkhaF
         hpo4BU9jns2lm0yyL3JUtNKO8VUCND9N0l4JUOK1U/zwOVG/m5hLk8YmI+LLdZ/bklpK
         dM/v2CS0L017ZLKnuP7X/NeIA9ARhtrzDvVlmOhI/s1uRKshYBRjdLItXEQqUPr957KS
         b7G96iieEbr81U11nlv7p51o7JnItzjgLSQTizbTsJukmBJTQvka3wYLFixc802NSLN8
         g6cu7mCoxpVzn5cKG2VSa+pMur0eBISyTE+H/ogXqAc5UL9TncV7agyrokMBnkkpMLcF
         yoZg==
X-Forwarded-Encrypted: i=1; AL+hErGaQfPMfNOC9qDv3mJLAmo1m3G5HuHkE12jCKLNjf1MV/giYmtXQACapr4ByZmfsG+qRFKd38rqaX4n43o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5iAVaGSd7oDkcWibhmrYCrhLBf9yv+1oas+V0bp3dHKZL35GK
	2dyvKhO4YRHFl22OHonHfMb6rppHtAeLoAzgE9Pi0M6EWFl4ei9oWo7VCEOTVAeA6Y73RiLIQRn
	EE548tet8GOiRTC3rQUQdYKvS9Y8nkzQ=
X-Gm-Gg: AZFdTZfDBGOGUN3eOwzvTeRqQwVQ8D2XG4mP3pOw/slyrPOKCLZlPanaB8vejWXEgf0
	RV1h+0Has7bh2C5BFLCk5oepauwnbk/1iCZDu6PxPe0zT7dlc73nbo+y+jPkUyhRlKZzwfVCxOh
	tXusHZQplsVpVRO2G7WlDgZpsEmq/ziJLk9q4EzJUqhf6chvrzWr5t3BLQOhOa3QyEFtmuycV93
	tKxT+twfUWnm6MXKESdpwUladxRgmwOpCuWIIl29+yZnAQ8N6RrXBOsXe4a4JMzGMYzQYYONF2w
	GZX1PVodeaVfaUEOvk74tqNriZG1M6ZN6TPDlptfQMhT7WEXcvTUGUuAo9iOtJ233Gg6EWXgqNr
	HHglHx4XujCoYje+kPNM7XGvtM5s2xUInerzO2L9dPm+sXVuZcfNATtvGYoqhz+PPG1Jjx6O54B
	1Swq30aF5vjD2tMlHo3PC59RfMeqqzZU84X9Iv3HX1t7ziccpIeu1ZFL2+3Ec/+ZL7vPJi
X-Received: by 2002:a05:6512:224c:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c55af1987fmr682443e87.54.1797512832446; Thu, 17 Dec 2026
 05:07:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
In-Reply-To: <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 10:07:00 -0300
X-Gm-Features: Aa3M54q0fNvJqo_VZtCTKpAUe0m82tkMAcbwpy5_SF38fh1skeTYsRrhDWpdTx8
Message-ID: <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
Subject: Re: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Benjamin Hahn <B.Hahn@phytec.de>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Antoine Gouby <antoine.gouby@toradex.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Marek Vasut <marex@nabladev.com>, Qiu Guochang <guochang.qiu@cn.bosch.com>, 
	Shawn Guo <shawnguo@kernel.org>, Antonin Godard <antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:

> +       lvds_panel: lvds-panel {
> +               compatible =3D "sgd,gktw70sdae4se", "panel-lvds";
> +               data-mapping =3D "jeida-18";
> +               width-mm =3D <153>;
> +               height-mm =3D <86>;
> +
> +               panel-timing {
> +                       clock-frequency =3D <35000000>;
> +                       hactive =3D <800>;
> +                       vactive =3D <480>;
> +                       hback-porch =3D <40>;
> +                       hfront-porch =3D <40>;
> +                       vback-porch =3D <29>;
> +                       vfront-porch =3D <13>;
> +                       hsync-len =3D <48>;
> +                       vsync-len =3D <3>;
> +                       hsync-active =3D <0>;
> +                       vsync-active =3D <0>;
> +                       de-active =3D <1>;
> +                       pixelclk-active =3D <0>;

According to the schematics:
https://variscite.com/wp-content/uploads/2017/12/V2_VAR-MX6CustomBoard-Sche=
matics.pdf#page=3D4
There is an LVDS-to-parallel converter, SN75LVDS82, which should be
represented in the DTS via the ti,sn75lvds82 compatible.
