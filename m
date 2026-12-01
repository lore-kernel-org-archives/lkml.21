Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136287;
	b=NYu62LhurA5/ero+aCdlOp3JIt0/QRvycHaiaqWho4yZjUUmiILKZviLqIB+W0t2mjBO
	 1bjRQtRhV6t0JGGs0jOzwvLaPglsO2uWQLH68gyV82+3ok06rHB7fReaXwkmP8ZIrtW5/
	 ynLUAg/mbCSDp/IFGAKrn107E2sR9vNfP2jY2W/9T8VXxQ1EkjSavMUSuUuenPbk34kNC
	 SJNzmWE6fmhsV7UIGjHED4ehGqGg03t63MED7gSKHegRtOnUa3G+tfRF8ZPt1akNE7f8L
	 WxkMAOsoux7Nu79SKv1Zw21pCTwQsogjQo36fo0Hw8l0JFqmFd0xDwnSH47rbTNJ9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136287;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v3AELU975rSZ6f6MPf7riOd1zVs/r1kTkVH8iVe8iDQ=;
	b=sj+f9Wk7OwQWJoW6/H/HGTRH4SBvBzznFzMwETcsbSyqzrM69pHJHQIacvCs/QWy+4GT
	 syCiZc8WZYMOxzp/H7odYcHltrKlDlaT+PIh6vRQcvG3TtmAoa4KVf7MJtTfuEV0ZPCcZ
	 GCqV/F33QzoWQ6nxfdR4LzMQizeJ+icuLDLYFhE9MSHlQeAeHPMpuR2LNNJ4XWTyzoTn2
	 NU39Chb3O0MLoUdiAN0AfjjRHJuJKLi+9TecDChYvdHsEjVBB+uASg/dP4008cSBECw4G
	 MyF6j0J0Pr4JVvKjnwNdCRr/lV1PMFEI/OfD2IQuFC524yUeMSIO+V7HypnlKOeJ4Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUzPhLxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26B3606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUzPhLxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58ADB1F00898
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136287;
	bh=v3AELU975rSZ6f6MPf7riOd1zVs/r1kTkVH8iVe8iDQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lUzPhLxAkkvDiCIpzwDwm2ogQygajB8piu+Qve0G9ZJYWb4ZTOgFcCj/g06nVqFCT
	 tJyXrmdG2SOVivedcWl29K+yCLRDEGVObuoWaGC7yYZedVFSafO/eHrJcY/QF54NNG
	 I8C8V7x16MP8A2ClkmTD4GU6Z7RxjydG6C5GvC14M6zpAdm9hhI8AVf6214rjlqjyu
	 Vr5Ts3gy3yu7WotfTvRbWtZwq6d+4IeBg1kM3fvA8CUwGndVkoZ+QM/734NpOKSQDZ
	 NYxU6+GdJ3hDYP1JCV4tyW7bQ3wejSVzBemhFmLVbMZjTDzhD9sQJLBbXjuEv/UTew
	 E6lgke1zUH6RA==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c126f80426so11125083e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:44:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEiclljuAmN52BLaRCJficgfzXn/tOxOtF0hzfjobU2Q58TpsjKKCv+abasn6qWA1wqsTjAar+ZaDXM4Tc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KG+MqrQwD/6yDajDSZ8NPYvoYvplYVPYJ86tzJl5VcJ1PQVs/
	latWsoyZ4sA4uR2nan+ChJP+xxXi/uiS5TKO4fbTOhXdlonko5+OCsBDto5Az9Ma8JzuuV8Uaja
	/NYGvur0OiISLhjwIAOScg1HrrmWZoEA=
X-Received: by 2002:a05:6512:3048:b0:5c1:7da5:715f with SMTP id
 2adb3069b0e04-5c1bc806ee7mr9689372e87.22.1796136286059; Tue, 01 Dec 2026
 06:44:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125142230.18076-1-andrea.porta@suse.com>
In-Reply-To: <20261125142230.18076-1-andrea.porta@suse.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 15:44:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=f0jFLh8ug=-7erkBubhmfkqgg5a2=uELQqeZUA7kL3Q@mail.gmail.com>
X-Gm-Features: Aa3M54qpeIQt8e9c3CbIh0u2BH9FYQOiS__ppaxlfZR8MvDUyF-6ivk0_YXcVuc
Message-ID: <CAD++jL=f0jFLh8ug=-7erkBubhmfkqgg5a2=uELQqeZUA7kL3Q@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rp1: Use ARRAY_SIZE() to compute group sizes
To: Andrea della Porta <andrea.porta@suse.com>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 3:18=E2=80=AFPM Andrea della Porta
<andrea.porta@suse.com> wrote:

>   drivers/pinctrl/pinctrl-rp1.c:343:39-40: WARNING: Use ARRAY_SIZE
>   drivers/pinctrl/pinctrl-rp1.c:444:33-34: WARNING: Use ARRAY_SIZE
>
> PIN_ARRAY_SIZE() and GRP_ARRAY_SIZE() open-code the element count of a
> compound literal as sizeof(array) / sizeof(element), duplicating the
> element type from the corresponding PIN_ARRAY() and GRP_ARRAY() macros.
>
> Use ARRAY_SIZE() on the PIN_ARRAY()/GRP_ARRAY() compound literals
> instead, so the element type is no longer repeated and the array check
> in ARRAY_SIZE() applies. Wrap the compound literals in parentheses so
> they can be safely passed as macro arguments, and include
> <linux/array_size.h> explicitly.
>
> No functional change is expected.
>
> Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinc=
onf support")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261117140555.KfUW4BDK-lkp=
@intel.com/
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>

Patch applied as nonurgent fix.

Yours,
Linus Walleij
