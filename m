Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383477;
	b=AxgjG1VDCVpJz6UtL4fC7eqi4i7rnCijrJ2jshlwvmfrYjn6/0tRFw0aL6KLgHrUbcZo
	 IJ64UaY95/OoSFkWhsCrznngmsPmiial3bkLDhSGzIhJvuVWclffcbfhbv22RvB+v5agA
	 RtShriL6eQizJ0jGsQOQ+aVsv64Ayax4/MViI8HnF7hLWc4SFmohGu+sn4XAIBfTIsJjm
	 Ld/1hqSO+ZW3skNU51zLluoM4arGnWl0xBCNXo4+RzgQwyorJtH7j6kjGG0o2oPCLMx2a
	 a7/1SA4yonWX/v3Vbj9nwi78f3OaIFA4KZTXrjzD2VjGqSxrmmQ7abU4oTu2T6ZxGlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
	b=qTmG256ik9d0k3HkYnDK7SkDeglTkqljJmz4c7Uc+csclUpUCz1gPuZPnSbQ1vcqN8Y2
	 OcbYgpRQpcBkaIUY33JjYdrBpjn5rTFW3Fruiiy7ZF45PJfeNmKl13OhltTNfwblaCas/
	 sHQf1ieEzgmdqlq/AdMPUAp1HzrVPiWyaZacfoCk2AmFpSRoGuS0zUsmTtQnGP6UJU5m6
	 xnBLfEP/9FMgNpMqkB2ZKOMijN7kNw+ho2165YaLIiShxjkuagoTZY6oTywsOsWLFKYe+
	 u0KDd2R3yorStW3EU7TwDEwJ0i/wWYEUXxdKU1M+dBaWC4wzHRm8x4bzMuh8L115rcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RfXM7xzK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD47606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD47606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RfXM7xzK
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5273da69b9so10203666b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383475; cv=none;
        d=google.com; s=arc-20260327;
        b=n8surHEaexnkVRCZWneByEGpgxYmjnQACFuk2gTDXSWugscF4wr7JMXa3RjyoKAArx
         QTmQOAJRhbMxylwHP2uR1aI3gDKk/18Kod7TjemBQrXgo9o3x4k5QSw1a6aIbQ195494
         zMiFjAsv0HxZDXqU80+hoOGJYE03GdYEKPvzb3n/qToLJBSNJnW3vFxntBSDYASUixPo
         cLeUtWd+T+3Slgc/+b/jNka7zeok6v/iofqLUyNMGiW5xzU1laRKzjBXpbClsHNNrUX/
         3GJw+EPlgEi0EWHGeJORzL6zSnNALj/KEH06N+XDovxAD/LCQj0ppP8DENmecMrRMGEV
         ILdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        fh=y8Qn+1DNRGKH15Utas+GbAiLjNgXH1s+04UlEIiILsI=;
        b=RqhXWMgnZJVYQ9Y4boKKW2I69VJu3ZeIfTlB/x7lgBeH2Y8LaQnyOOGcwBdjC7AdFo
         WeArHJHz0Cz/1RD2sPU+Ksb0ank2rTJ87fMzQE0sVKSUwzr0bUjWAipYnSmqllVnL5LJ
         uCCcXrcBUGUTtcz/9U4h95HKhhz1iSeMgyyzVQ7K2Uu4U3AmqcSF/xnlFt21FabPgVFy
         Dnq+ss3xcIXy38NFiZ2f2XsYY7WtEMegIeY00YfTTQF8aMLjDP/SgCpTwmBqNfAoqzTj
         J0tsGrQzUM2AT8AxVTjxM4keVP2pZWQpOQUy2ylY7visBReZmEILQ0KBYh2BRWcdkyk7
         hCBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796383475; x=1796988275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=RfXM7xzKf7R2kS7MtXZ7r3XndxG/iGCbklMmmuQdeZy6DCk8f7z2Ze3fPo2rMJm1Ww
         jEmxUS9aBNLKt2MA0sCj563On8jkGkYGoUAF+f8i7kRhtOsOrbAeakbEON8Uj1jtddWr
         kVwJLdRs5okIHrQS07SB8e9v7EBfbLPrUel7vLu1tQELkyWmG+TK8bo5+zmUEInTLokA
         ESTT2NCbfRhyFItQH7CX3rK89aIwToKdvLGpjW3oazxXZB/VyGdOprOW6vQcIIBRZpNT
         Oea/XwR72rD6r067pYZLF35O3TnKVNvcNNQJR4Am5DgDk0jPYExnLSOtDwlfMB7ndCsA
         mvzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383475; x=1796988275;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=nDo7a3ttQVruPhQXfXHF+wBIlWv6T0xQ+V2ciL/ipHJNe4UcIhU6r7HzecQ5kKDB7t
         3JV78wl5ST5l1KLMkfUE213i1UO3UUATQ+V2qOhMUx9fcZeeXlHTNbNF1zh5XFwcCRhs
         XgL8nuoLmpo2xebfIAeBfH3jHklHLv+TzyJe/uZt0GP9bU/WxrlEbQNLXd6bg3r9PH9W
         U01rl9vz5ro+oDPS4bt/7q1TlikFFcKmOGxnRWXZrOxgt8fzY7gwpuFXjoyyS31eAlpG
         x6VsE1OhaKJ0TTsjIKmvUdfPeZKL77Fd6AnlO/PHPFePPvhbukLrWsnrjKkoC54dITT6
         sPQQ==
X-Forwarded-Encrypted: i=1; AL+hErGUbp838ueeR9Z6FNHwc9L9W/YfEjVvy1MCO+8WGL5UyGFjA2O/91i2Yu2edGmzglKpOLgvpSE6XzYy4dw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vGSBhdGWzYvH+FhFZ1HRlQqLiVYR7p1yl2D0/S6DvB59VK8Eb
	OQJ6R3pt4vBRTDp+qkRtuwQE5bAwWlyt+Zcgey5kJ6wZrZtuPRKRz/PYgC05qxdCg0N6bqo6G6i
	rgg8cNZe9B0weJoGvkDTaj+n5VGOvdfU1nVJ5J6rhLg==
X-Gm-Gg: AZFdTZfKi2dQcW8UFvEuT3/U2Q8bMMVQz9/GZx18lSybnLdwiltHIwVTw3zBpbpRH3Y
	YuEMoDHve6frb8Csj8UeLuV3fHLGMBST8D0sPd7RxXu+Ya+D+6dBi4oV4GyxjFSQR2V8Lsre/LJ
	60pe+a4qoL2tGwGHCNa8NJWkN5u05hZNL9PEPmf73oHrM0dfYXpygUQsQ1yDqbrEQGWTqe5/PMs
	Xz2cixnGvhyPc9yOHutmXwYLZVGtrz84y9F/swV+z//3K8xlBpnEPKPq1yutmonH0eEYbRTzD6V
	a/cRfB5dbK8nAaLOAT4SYSVPhaHWbvBV2wt3tpvyVI6Dtca/llbItcDNo4Dr7xBi1fRM/35xVVy
	uLqCl8tsxqSfW2DyJMjNoq2p3wG+uFsYBO9mgH3EduIa+ALBvzI/kSeE/FzlQ1fk2/YJ+
X-Received: by 2002:a17:907:a88e:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c52621cb828mr104163466b.14.1796383474925; Fri, 04 Dec 2026
 03:24:34 -0800 (PST)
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
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <20261204094552.62ffd53b@pumpkin>
In-Reply-To: <20261204094552.62ffd53b@pumpkin>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 15:24:24 +0400
X-Gm-Features: Aa3M54rSU9mht6NKRyu_MMROgD-Wwj-sxm4Y2kYV8PS8KFg79gCP5D5996zIUtw
Message-ID: <CAKTNdwEF6nYP5-TuzkMi2CP2eV5TXarZEnEW5SQ4Cc7u_p4ovQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: David Laight <david.laight.linux@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, 
	Ricardo Pardini <ricardo@pardini.net>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Fri, Dec 4, 2026 at 1:45=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 25 Nov 2026 23:36:40 +0400
> Alexey Charkov <alchark@flipper.net> wrote:
>
> > Bootloaders on several platforms derive a stable MAC address from an
> > identifier unique to the chip, such as a SoC serial number in OTP
> > memory, so that boards without dedicated storage for an address still
> > get a persistent one. They patch the result into the device tree they
> > pass on, which leaves kernels started any other way, e.g. straight from
> > the SPL in Falcon mode, with a random address changing on every boot.
> >
> > Derive the address in of_get_mac_address() instead, as the last resort
> > after any stored one, from a "unique-id" NVMEM cell. Doing it here
> > rather than in individual drivers lets any controller with a device tre=
e
> > node use it, including PCIe ones. Pick the derivation by the compatible
> > of the referenced cell, as the algorithms differ between vendors, and
> > index the addresses by the device's "ethernetN" alias, which is how the
> > bootloaders assign them to interfaces.
> >
> > Start with Rockchip, whose bootloaders hash the CPU ID as a lowercase
> > hex string with SHA-256 and XOR the index into the last octet. Follow
> > U-Boot's rockchip_setup_macaddr() exactly, so that both yield the same
> > addresses.
> >
> > Suggested-by: Andrew Lunn <andrew@lunn.ch>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
> > ---
> >  net/core/of_net.c | 105 ++++++++++++++++++++++++++++++++++++++++++++++=
++++++--
> >  1 file changed, 103 insertions(+), 2 deletions(-)
> >
> > diff --git a/net/core/of_net.c b/net/core/of_net.c
> > index 93ea425b9248..1f9858d2d444 100644
> > --- a/net/core/of_net.c
> > +++ b/net/core/of_net.c
> > @@ -4,7 +4,9 @@
> >   *
> >   * Initially copied out of arch/powerpc/kernel/prom_parse.c
> >   */
> > +#include <crypto/sha2.h>
> >  #include <linux/etherdevice.h>
> > +#include <linux/hex.h>
> >  #include <linux/kernel.h>
> >  #include <linux/of_net.h>
> >  #include <linux/of_platform.h>
> > @@ -97,6 +99,99 @@ int of_get_mac_address_nvmem(struct device_node *np,=
 u8 *addr)
> >  }
> >  EXPORT_SYMBOL(of_get_mac_address_nvmem);
> >
> > +#define ROCKCHIP_CPUID_LEN   16
> > +
> > +/*
> > + * Rockchip bootloaders hash the CPU ID as a lowercase hex string with=
 SHA-256
> > + * and XOR the index into the last octet, see rockchip_setup_macaddr()=
 in
> > + * U-Boot's arch/arm/mach-rockchip/board.c.
> > + */
> > +static int of_mac_from_rockchip_cpuid(const u8 *id, size_t len, int in=
dex,
> > +                                   u8 *addr)
> > +{
> > +     char hex[ROCKCHIP_CPUID_LEN * 2];
> > +     u8 digest[SHA256_DIGEST_SIZE];
> > +
> > +     if (len !=3D ROCKCHIP_CPUID_LEN || index > U8_MAX)
> > +             return -EINVAL;
> > +
> > +     bin2hex(hex, id, ROCKCHIP_CPUID_LEN);
> > +     sha256(hex, sizeof(hex), digest);
>
> If you are going to use sha256() (or pretty much and other hash
> function for that matter) you might just as well hash the ascii string.
> sha256() does seem a little excessive, jhash() would do even though it
> only returns 32 bits.
>
> > +
> > +     memcpy(addr, digest, ETH_ALEN);
> > +     addr[0] &=3D 0xfe;        /* clear the multicast bit */
> > +     addr[0] |=3D 0x02;        /* set the locally administered bit */
> > +     addr[5] ^=3D index;
>
> That doesn't look that good to me.
> Setting the 'locally administered' bit doesn't really help with uniquenes=
s.
> There certainly used to be plenty of physical ethernet cards that had
> 'locally administered' MAC addresses burnt into their EEPROMs.
>
> It would be better to use the same OUI (first 24 bits) that Linux uses
> for 'random' MAC addresses - just with a random number that is fixed
> for the specific hardware.
>
> IIRC 'locally administered' addresses mostly exist for DecNet where the
> MAC address was set by the local network administrator and was used to
> allocate a 32bit value that identified the machine (cf an IP address).

I'm following the existing derivation used by Rockchip algorithms
already implemented in bootloaders both upstream [1] and downstream
[2], so I'd rather not deviate from that logic to ensure we arrive at
the same MAC addresses from the same CPUID.

[1] https://elixir.bootlin.com/u-boot/v2026.10/source/arch/arm/mach-rockchi=
p/board.c#L326-L364
[2] https://github.com/rockchip-linux/u-boot/blob/1c535d65b8509f388d09e49fb=
6961f49fda35a1d/board/rockchip/evb_rk3399/evb-rk3399.c#L77-L108

Best regards,
Alexey
