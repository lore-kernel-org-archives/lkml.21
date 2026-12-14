Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236615;
	b=xbtMPL3XZt4EmBOBUvxTIHao01wV4lKtBgASw0a9y1tWa8QuXETI7IcD4ZwYCR884Srn
	 NVHJJEX78qgJWpOs0veE2cdQ5rYEw4OG0X3uu0LYK5YZNIcRFZGSdFvryUu5IktOFuMKs
	 PAlf3jRi8pCuHl2fTPF4afvcV/YVouOXAYTvHHPZoLIOCVhmenJndz+h4Vb/cRZTE9zWk
	 OLLXGFpdrBzzlExB5YK2nzPLigFTDxBfJ37v32Da3+uVpw74MCJQPlmQNfUKUunbcUabQ
	 NDLqVNJn2q6rAUDZEGNv6WLMuSyi40/zU3ar9uAvaGNnR1rDsZ7SwT2NxAQVgIS6bxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236615;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MFyXGr7YVxCVq1ByyEjmt1bp/BjvjNnJ7XtPKHen38w=;
	b=hbRSd1AHw55R7eLDc9C8wBf75gknvayf1pYCH+bbWozRokFZiAqOr7K+xyLpkYbQ6P+b
	 BKUKz5ovU1kBC59D++PR7Nm/QtQ2ZE/19Pg5+Tl2Hibb56iCDANLh/uv5ykkSUk5nOkgq
	 mQg/M92PzAzwy/WpAFgSID+Vj0E46VpkWDtALgnsBg3WtTU+nQvcz3HZNXm8SlWScTpUx
	 SiuqczbXhLKH579evIVnlR905/u1+Mk728TK4Q+eH+zZRnDUs3Ea8kaam4jtDLa94j9y4
	 E9+pf1/EZ8ZWqFirwou3sKfqg+pHxvK3yNW9QaYHZLGUMW3/VrpEjzLuVr1ytiDWRuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQRPWPgc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32929606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQRPWPgc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90601F0156A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:23:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236614;
	bh=MFyXGr7YVxCVq1ByyEjmt1bp/BjvjNnJ7XtPKHen38w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WQRPWPgcLnXbEytydSsmBO+7z6fOObR8QySCKt29ANupumN53WgLcMacf0USiiDCR
	 +U1s+LfjYrlPUulce95lV3kVaT8eboIeHoJ73DDTSV1+k9XjhbIO5sii9UFllu6BOh
	 jBe+RlVVz7osf/pzg0PS0YFqIAitKgoCRhugbecuvBGRpG05Nprkp5yD4JNA7HztaJ
	 hAJtmdDw7IAASKNu8JbB0VsiaxLwGq0ShvmaiotujRuRrvXfkHHiFM5QvvRtueJ4Fc
	 CjOP2kK5dxv0cKZixutDGPVHlUyMaEP58VD6eNTMbU+/bXR3fXxS53HYxqg97xWNa0
	 cFDERz5ctT/0Q==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so2258032e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:23:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGkJ4w2aHFwKtc/KJA7l8m2Z7ElzXYT9bPyLJWkMHr3PtPxm8kKWcdTV6IEsYe0Cepj9DbRVqDko7EdAKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAddMhRhIyBqNOcWl3qoYJxPQljlwNpxUDVeXa514fybagqIB2
	z8tERG4m/6ezsINVJVZhJEZYazNoA+PHL6JQ5sXFiZnh15QmSqV++Nmzsx6kQ4VUKUD07I1Tk9n
	3uVPMIXRRVP93hJyhTN7cw2lHhBPCtas=
X-Received: by 2002:a05:6512:a83:b0:5c1:a403:618 with SMTP id
 2adb3069b0e04-5c51894f53bmr1107952e87.37.1797236613567; Mon, 14 Dec 2026
 00:23:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-3-wafgo01@gmail.com>
In-Reply-To: <20261212125311.1494299-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 09:23:21 +0100
X-Gmail-Original-Message-ID: <CAD++jLnmZ618YBQZJerGGko=awhwc6wafPegUMGVtfxK0zPAxQ@mail.gmail.com>
X-Gm-Features: Aa3M54rlUsisR-61b5BVcl6BvnfFXgIIhYFb7KI1RyOzH-agtLSClmwT721ZSHs
Message-ID: <CAD++jLnmZ618YBQZJerGGko=awhwc6wafPegUMGVtfxK0zPAxQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 1:53=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> w=
rote:

> Add the watchdog and the MDIO controller. The watchdog is a separate
> block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
> watchdog.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
