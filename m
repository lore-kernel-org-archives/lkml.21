Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796098636;
	b=CWJomGgzoThlKWaEXN5KQcO+lmlFR4WEvvcT/U4cOgxIWfRlIzV7mDTf2nfGdKq9xTzZ
	 qChIUmTIv0rvqb4XZ0rPSKs9DFfZL4oHfA9I7wLo8hOLFeOu36rs0YiAzPTwgFGQaWwBr
	 cfvnfHILyKnH62tVyLGlxo4s8cwT2n+LHsGN3xVvBRC6qjY09SszB3PS+gxqitXwo9eQ8
	 eSyshorxNNZ83Xm4T5E8m9wGBwFPCd1aIi6lbqH57pxnpXfxRNkNGKI3tG4feyy55mOdV
	 bDgZf1Unc59XS5QjerJr58qeGwU+qo1wvTstCmKck/8gIZgbwsqAuPXfVyjxPU/DOLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
	b=afSUSkgU5scyX+kf/P+4twGUvfX1SXF00SzA6CmswyPZ2cVsAaAl13hVWpMtyr+9m2U0
	 zKyfQx6q4nAbua1VmJqp40Hht/wlqIUYuC48uesZmZwu7ldjGakusAP3zyNbU4boNroeL
	 31jysNkue0c7S3I0Hj7A1WdP95W5MDntrR9csVt22jpImhaGnBTs3nQlByV9v1cl3noRq
	 s50bQM58YzVjIv8451/jjHhGjZ8bwwC8MYGoPAoXd98dXYxK+xULbC/vWCUegDQOszxta
	 V/HlTgl9kq0CloACxqnkuJBwBK89MCah1NXcgivSxb7Xso4ygSesBVihIuj1d65mJKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="n/Wbkw6K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E13606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E13606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n/Wbkw6K
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a192844so1320159266b.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796098634; cv=none;
        d=google.com; s=arc-20260327;
        b=LfTs20RtsGS+dpsu4DPSYkIHW0j7rkPlLttlc2otCINakT24TEvk7ncyhdpuSsUkwP
         /Z4tfe7VIif0VdjJXX3OAHbh78WowB45BfBqFgem5dkN22RpQwNazUyK0FQtei4Ux0o5
         rFZbCINpFF6mzKPdF/N4zjIiCgZ8AY3HaJ6XjJTitjYEQCodc0nHIfSeyDGNYhNBHwPX
         Ki6WZf2dPeeVddHaSi6+V3zPuQTNg+7fUuoAzaSlq/z+k1AVt453ko4KsPzZcHWwD2ru
         OXAy6+Iz4fb0pmp+OvB8X3CqaWk2beu1/yZkteMy+xTK0b4hxqKpIm67X9aA7CEkRfK/
         dlJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        fh=Xb/hKOhMCl9Z0J6hXq5B47cTVJdQTREzuIm05vVorn8=;
        b=QZf+7lBeKPYf6kOcLPtUqQtMy4WOvsgX9psXBFTyV/XMGPaZrNG2vyl5GYJL+JyRn5
         8yoNUJUIDmbUnPDGVYC3cbnUoxWjGu5KPZzNB7OCXhavB7275ly6h51Dfm0lQxoQwp7L
         oB3dQ8ft9WulB8gGYr87Z5SzvgrA810v5/y25iFk02ug9wGoxzk3vcNOgO35GWA33ryt
         h51H9dWF7PfroWyoGbqhm89fmPV/1r+YKTsIXjGErBTn8ASJw2ZWhW7GzkShfM1rFjhG
         WRDcx5hwoOQ/7LWzrujPBlsLj9l87nZHrAPHN2aOvoavHI45/6CdhD1S5YhQgjYTxBne
         oKVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796098634; x=1796703434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=n/Wbkw6KnjB2v7OLgNhJUgmGLw7AXWsZJ8l5gvztP5fN/frmnrPnfAR0wPYqYJXB8l
         ZOnBqD3MPjNvEtF/JQnP62VFqGZbFOSt+197xuz7D+D6QZJQC9tB0fzvRoupVndML2Bh
         a7Y/OfFRlQ3GNwVW9pkSiWtUAw0wmcR85VjeN4sijBt8m3JnyxngYBfYpQq+/pPJJI/r
         MCexRmSjNlWnR0iKdBvcQBCdx0s6jhWFTBtV6eb5Ew/fYJxdTGiWstwmIHnRcxOFTRXJ
         BfwJnIW3ZZW33yv2/erm7pA0xOK4RS0DPje9JDLxL0DBd2sIRnXn1nOaEUoq2+byIPQ4
         o91w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098634; x=1796703434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=q3G5vnie9qkOzrFXyz1Wv/Eu869zYdvjmDE2pmcG222pcPk2sa3woRY+/V2QXVrjf7
         AoyOdbQ2zoo9zR6SbpTS1jtHdsNnpwPZb9IazXBJ++wU/Izdq6by6XAFKsLwLOVohAHA
         mtPEUwhWLlM4fHCBzP4BnoKfeGf0aqjIYadzwTeD6pGUviEbIXkxyAfWufnM/mCKniJt
         GcX5T1t7dhn62DrZNsHVh/wUgk/uNnmeBs9noU9bUGmGpatnD6HZok1Zab2Nuy1E2R6c
         pMY7FgP26Uor+0zCbEZFh7mSTy0YxYcT1Qgw9FTWDS6Jz+X9IXFQiRGQ8R9xuyCx/hiR
         6tKw==
X-Forwarded-Encrypted: i=1; AL+hErFiLVnOdm6IYBZHtPVl0P2TxPeZXKY2RmEWh/Cf3EQJgHtCyGnoXwxjF+Xw3RdYc4dOg6rMmmvBlMuJe1Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IjkAn/N7qf2lxfieW1AFekp1nl0ZUKWCIpiPcHUEDhUGEoHDh
	Qr3g5XKBVOKkfuaVXP/Qo/ANRgs2EhjR9iu8nHFPffAaB5mkVfxv/MPxtSudEDa8SOu6YZRHHBk
	ycVTqAqhvkGK6PuWAuAL8p6+k3EAxWEEWiBq1jCZ4/g==
X-Gm-Gg: AZFdTZcGmxTcs+UiOOyNzv3inJJ7226UEoQeHInEc6Z7cEv10crk+eLcB342XoMctYo
	kh39rHkws/u9xYc8NzFWjvARcLteE8mNDP7TMGQlpiM2BWOQ0GMS1XWFGAAhHiMOcY5smo/cKy4
	Ua04/Tnfoxoq6+9wGUfpMSu3BdyWwVGWhQF6LR/xXJKfRPWuNldI7d8D9LJSNH8IP+9giwdIcwt
	Xv9BGQQYw/pCdWfzlVLUdvYEg6cw+CodC5CGqX57ME7+L/Qbzuavw5ZiSqqbcaH7hIPuO3NdAfC
	Cglpq1TfQQbWDddYbLG1AM9i3A8ZuagZbteRbzGUdZTZZb8LP8v52fvj8Y0407p5eBQODHUph2D
	L5vhL1Cir6rOyKyqW2YZ8wx7CzUIx7Gug/4BPjqn3jCGb1KVyYVF5h5wlu/f7ol7S/AYCNw==
X-Received: by 2002:a17:907:da02:b0:c2d:c247:5400 with SMTP id
 a640c23a62f3a-c513a8493eemr2755967366b.27.1796098634356; Mon, 30 Nov 2026
 20:17:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
In-Reply-To: <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 08:17:03 +0400
X-Gm-Features: Aa3M54plSF1eA09Q0cL7WIfy0wAeuPuZ4CGP8AUtgQ--JfFStizyCdZty5LD-5E
Message-ID: <CAKTNdwFHOTjzBaFJkKpcwTsxVQUc=FG3u4o9urO6noWFCJzfcQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: Andrew Lunn <andrew@lunn.ch>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Ryan Leung <untilscour@protonmail.com>, Ricardo Pardini <ricardo@pardini.net>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:30=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > @@ -142,7 +239,11 @@ int of_get_mac_address(struct device_node *np, u8 =
*addr)
> >       if (!ret)
> >               return 0;
> >
> > -     return of_get_mac_address_nvmem(np, addr);
> > +     ret =3D of_get_mac_address_nvmem(np, addr);
> > +     if (!ret || ret =3D=3D -EPROBE_DEFER)
> > +             return ret;
>
> You need to be careful here. There might be devices which currently
> work because they return EPROBE_DEFER here and try again later.

But that's exactly why I'm catching EPROBE_DEFER and returning it
immediately, so that the driver core can retry once the NVMEM cell
appears, instead of falling through to the next case. Am I missing
anything?

> Also, none of the other sources of the MAC address in this function
> special case it.

I don't think any of the others can defer, because they don't rely on
an external provider. While NVMEM relies on the nvmem driver, which
might be a module.

Best regards,
Alexey
