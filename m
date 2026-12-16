Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412120;
	b=jbf9bn7UJp/VqIY8aAnDo2bbhZFBSTjltB56Jvou7HvMIDPKaKPLKIGi3aF+SBjQ38tL
	 z5CvnOGt0+a1nmahhB9cqThjwRayIbHeNQLDPfR3TZSZ0v2JFNkouMdQr11zLbVbuM08n
	 CDPSUz8naCD4CGhtETwzon7cgIEIuYN8mSW9WEmYNtcoad6OcQRwzgyKzb//YKkOBrOBg
	 AptdZL0ZlFtctFX1YaSXmV7t5nmuNxsFU+wAtoxq5+v30y4lLzjwuTYuqkoAUj4EQwaiY
	 18s2CXUYAdpS9OuqqFQaK3JoyFQVRI+HEyBkswsGF+6/E+KIffOTbbydcoQnQ1MQt5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412120;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=53bDPv00Mp5CJpT4sZp/dMbNXHSFor6hepPpdO3tHpg=;
	b=RCaB/A5+gf0TC2S6eH07x/qTz9go9vLFj4yt/2UPRLF4kAQdiw6jbxO/OYYC7Hn4QLXG
	 3w9EKERsipSmkMu1EEkXo60EwMF1NPiF+3FI7oLEqkvzxtXCxOOxvOAM2fPylV8Crp5xP
	 oGV1xqwCGR5Luiit7mFWcx05DFb30UMaTnZXXl7p279+CoEY4SiFJW6qnPrVp/vWj/C0z
	 wtPaGhWJS0GGNeTOL8Fo/F2+ueGny0uVByckGudl+fO2JwwzYiRvJFbJOszYw9WAggx/V
	 ARWQtDO8fzYo70UCYQqASqaJ+EootAh6cU4/gwlLRjN74Rnop16uABrH1AmTOzzCx1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9wnGbuB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77489606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9wnGbuB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA1D1F01562
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412120;
	bh=53bDPv00Mp5CJpT4sZp/dMbNXHSFor6hepPpdO3tHpg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=h9wnGbuB2g5Tr+IoT01YbLs90acIrXlVBkJ9GeeSbKPAfifpknxEOu7oVP7bXoFRH
	 U00Fp2+VIqIcI40KaBz6K4g11UCOCBvHGEBv57Hmek9zGboYqNgmhxAU8vwQY58Vuo
	 b8L4tgxSy8OO6Ei0ybE9eEjqBM1dYez2k39hKx5aZZFkSOy0skZaOBqtY/zmwXyq6H
	 ocjoYnjxpVngZ1QW3uPw+AAyw8IOlTt/MhlfpGw/vvZqd7QyWYtFeQhKw8mnklEY8I
	 +SLWcI6++KqMn2qKS+F43kJqaDKG3oYjAeYe0mkMkaxXWPLyl1dFjeEetgRVj2r2Zu
	 73tJvP82R4sJg==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so16268481fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:08:40 -0800 (PST)
X-Gm-Message-State: AB4q+uGmV4Da9mynxFu5GNdv1xUIczVE+wayULhSHhNKIbSKhH/Repew
	fGVJ2P4OGghjAGnWh80APa1IDVUfe8mQeqafeQ0398qzngHDoBsWYDv3EXPboO6PI3LDbIUEy+L
	RHvNlG4Bqd+qNdf8znz108z1HiQdg5FY=
X-Received: by 2002:a05:6512:31d5:b0:5bf:fd1e:1677 with SMTP id
 2adb3069b0e04-5c54bff6ed4mr565043e87.63.1797412119083; Wed, 16 Dec 2026
 01:08:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214151840.16672-1-jszhang@kernel.org> <CAD++jLknPjSHuXF4k9kL3pewe1OGCT+DqzuY54j_a+-gR4+P-w@mail.gmail.com>
 <ayE5H-CRIfVhO5EL@xhacker>
In-Reply-To: <ayE5H-CRIfVhO5EL@xhacker>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:08:26 +0100
X-Gmail-Original-Message-ID: <CAD++jLkiXifE6hu+CBZPY09YazVJaJ7fnJxWB9jp3z4jJxSr=Q@mail.gmail.com>
X-Gm-Features: Aa3M54rgUI9MH-qdr6FzQSKuBzq3gufqRNFdxeaJE3mHsGiJa9pNYXDn0CS1msY
Message-ID: <CAD++jLkiXifE6hu+CBZPY09YazVJaJ7fnJxWB9jp3z4jJxSr=Q@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] pinctrl: berlin: add Synaptics SL2610 support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
	David Laight <david.laight.linux@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

On Tue, Dec 15, 2026 at 2:17=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> =
wrote:

> Ref:
> [1] https://lore.kernel.org/linux-arm-kernel/20261204140732.31223-6-jszha=
ng@kernel.org/

Thanks I see now.

> > 2. Can you show me an example of a device tree using this
> > pin control stuff?
>
> Here are they.
>
>     syscon@e5025000 {
>         compatible =3D "syna,sl2610-mcu-syscon", "syscon";
>         reg =3D <0xe5025000 0x1000>;
>         #clock-cells =3D <1>;
>         #reset-cells =3D <1>;
>         clocks =3D <&osc>;
>
>         i2c0-pmux {
>             function =3D "tw0";
>             groups =3D "SM_GPIO12", "SM_GPIO13";
>         };
>     };
>
>     syscon@f7e10000 {
>         compatible =3D "syna,sl2610-soc-syscon", "syscon";
>         reg =3D <0xf7e10000 0x10000>;
>         #clock-cells =3D <1>;
>         #reset-cells =3D <1>;
>         clocks =3D <&osc>;
>
>         i2c2-pmux {
>             function =3D "tw2";
>             groups =3D "GPIO23", "GPIO24";
>             bias-pull-up;
>         };

I see this is part of the bindings in [1].

Since this structure depends on the bindings I need the DT maintainers
to ACK that binding before I can merge the pin control driver.

Yours,
Linus Walleij
