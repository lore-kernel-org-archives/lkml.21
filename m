Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796856047;
	b=qqP1G0Vb8EUx2UvHsySJ+T1Pqjxrpuhj9D/yOyEFgTbvb7BiyfIsnWwAk/we19ptPYyD
	 mDW2vKJEsanHbQAaeuM7cIs61fRUqGtCwyO3cX9SkUv+bn2/NDDuUHO7rWDWnra+5EjOI
	 NZxOpMQMp62qUH4GCe09/MDOb+k33SpnXlyXkHQgXVlYACB//FLOM+D6fojAqDwrGjesN
	 ib2BFTB6mMf9AD6kbRdEc8/JI9DFMzX+l37Uhcecx5RSM9TIOcD5qYejuBY6VnRzJF/nH
	 e9yfbcMdCohlzNLXA3OGaJHF6K/Bx/JXVi2MiTsheORCazqOXefnC0n6WLCQYMpDdhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
	b=ko02VTWQZEmlNlvlLfiTLiIa8xlhfSBVBM7C0Mn2OJJRNeMMw6u+2aQ038TIasJOPXUk
	 adAKHM72q5KroZxDQQzX+4RNYIMbA9lh/cdDKE1wX5gQXbSq0nvbKz0d0at8NWfE2pgW7
	 gGt2F2RfK/VsL9racu9eVNFaqMYUwJgI0k23vB8+H97sZSAir/xpiIKrAd3mCskCyJw8P
	 CM2ZU0dD66hs7mRDl+eusLUCVUloGJuQ8AIJtDG9E72aRVtRAlAMlp46iCsHVBzYkwuCn
	 HQQ5EDKJ44yHrwcVKVOVGKA9nBfTnS/LVAra0DCUMsmb/f9wK5KaIt5D1nrb2kTwGRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+E7xpV3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC74606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC74606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+E7xpV3
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so782139a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:40:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796856046; cv=none;
        d=google.com; s=arc-20260327;
        b=IPR4iVX4V7HFr69qX7eRuoLW2HkgOj5l/MNkO2wsZILxkdd2vAJbDdNthmuZkUZr0F
         D7qVjlbA5XhrDnFP+R/3qHgYKdwkOEIM3osLhJNDfMeIIpZl131GmybBgMiZ9xUzfSI0
         FX9mZze7WXzCPBRDcR0eb8QqOJVUZN0R9tbt3eIqKRhC1kmU3lce4X4EOWGK/pqKiTLy
         cna2hV5088Mo2XDzmN7LYC+SgsQZmUzQBjOxfVxq9nMSR1jQ8qDRqAtw9RoQWcHwqIl9
         GDm3v176ts88iazSKVrj9J8AKGrNz6sKoWvJZyP047ubq1Njb4VYPzPFbkUX/KDo57rN
         YT0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        fh=uWHBc0opg7iVXUBOwE1LkOO2KNwD6DTt3+DeR/8SbPg=;
        b=YKUfhcL7WMDFJTs2QXlipCtAw1IjsajMeUKlJPyv3k9CFLGozCsNbD31310aa6ZaC4
         pxfMWHlTPLA5eqkNuY43pKbehqYmOUW8qQ5vTeClX5aysTgVCUVEjyVflKYSNsXvtdyd
         1cAmjrRuDA++lpFmN1C2CLwVamJy1MhfcADwRPxpA0C5YgEF3y92wygNqbmxftUwYgBy
         jbajlGu5CKBQiKCwuOPxm2T5ieIIO/1D9wEteEkMtQA5EEdVScMbshVcvBzOE3jUurPx
         urlopd7bJTQoytSQ2qMNlf5pL13Uv1soetZQjnuvq0fu73yycJpPhzqb+a5bWHTR+sUJ
         3qMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856046; x=1797460846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        b=v+E7xpV3K2aob2qfRcFLBl70rZzOGJ8uIJiIIiPjPHGBPcM5AdMx6LhlmEINz6dILS
         4KoYY3LxBG+/4+ub5nhbwtTH+mfRHunGx3W5K+UvUN79OhIXssFY7EvXJyBG9zoQ38fM
         8+J3lpz+tpFZpIrcIfndULLBpGWAXypX9VM7kiSecld6sfOClYXyp5OkqkAbB9XKm5q+
         7G/QzT7BblFhq94bohzg9A4RTlf9pd+0+vbLa7bK0oLg2DIG93BRuPKl7zYr1xbVZpmG
         oteJBVnvAtSMQnnRZny7/IsntC9IpRiZ/3UcEVN5pE4l+Yr++nt1YZM04LCf541gETUT
         8fJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856046; x=1797460846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        b=CuY5A0+D0LWplbwq9w9l6yN8LzDZk7vSodGX/RgmAyq3vsOA5Fx2fBrPGcodbYnx1p
         5OCkNwui9e0kA8j+PF2KHC7AtSG0CqETM6ulNgwABfZ+G3FqieQHUcFSm52YkRC6Bec+
         PS16eF4/f1K/ZLprCyrrCl7NDBFddmTxrEMtK7iIaXo7qG7ccAp7uc1G6AKNwQYAQlmi
         RjhZDBZo6OVriQMddzuMRF8Nyb1Pz6FWkgkEMl0Qc7ehpTjo1tvlqrbQNZGjrbb0H0qd
         mDXED99eEEj4q3X2iEGDF1VoGf9j0HAfsFyeMqZKJHa6vIg23kpNLrK/1i11JKE1eo0c
         J7hA==
X-Forwarded-Encrypted: i=1; AL+hErF9CYOhh+P2qJcs2pZktVWKGh2PgJ14gEO0ptjtLUe3OwOXeywLiL+Aw5d9UqZzOo+1i9b4lG42V+3TIWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYJOjOKPhYQMJYilahLVybxkr3LARhnTyzJUnILiuC30PRtSlx
	6vN2peMRJzkrkWEDWkVQa2vpQ6EEZ0/n70cmyqdsmJYjncrzq99OiNZVuo56OSk0D2PrZ56nG6D
	HR6BOq+bMFybOyR9+7R+PnmTY+2Xe7g==
X-Gm-Gg: AZFdTZfAXt1Q5NvdEeb9vCeqfyLi72Qe5tLeNYNp6EXSDJhF4cCyc49Jo+W+9EH+40s
	/7VLWZMHhkWTmYI6Xw3QRbYAFIOSmnRMQOqnqXx/hTBnWIYLyPQj2qGzUnlXm9sYGlapB4COEbE
	1WmM74/X2nvMWsZyza4QzFCRuCSpG3WfLssapla+pRDpcg5JIQ+ZiRgwXPyiTn7E6sYBGGQTzEm
	RMnX6KcyMWCsW3nf9VZFH1vxQ8480Zw3TjPufxC7dFuqFKV3ea6rFQimd8dcpCU8AOEm86otSLx
	8bpIEiN0cIbMAjPDpJBwh0r312rM/GcQaUIpX3MM1TBfDhN5wYXj8b0heOSFBbZbjuQzJeRZp+5
	42Hs1O9tmGCXh2pJHJA/TZItm2nnTn1vylmhK
X-Received: by 2002:a17:90a:c2c6:b0:3b4:625:3d2f with SMTP id
 98e67ed59e1d1-3b86f4f2d80mr4252585a91.55.1796856046583; Wed, 09 Dec 2026
 14:40:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com>
 <20261112-m52xq-nfc-netdev-v3-2-725a61ce4148@gmail.com> <5b31dcc8-8fc4-40ad-8c09-aad8d77965f0@ixit.cz>
 <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com> <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
In-Reply-To: <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:40:35 +0200
X-Gm-Features: Aa3M54q5TbWEoWBS07GSET5azLvgQKPQk6p0017GDOVAZTdlhZTsfoTKcotGUYw
Message-ID: <CAARotkf1HFaoLn18tYOQsqGz+t4cKZqQyV0UryNA9eokRkcDPQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/2] nfc: s3fwrn5: i2c: Enable the pvdd supply
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

I went with your suggestion after all: v4 documents all the supply pins
and the driver enables them as optional supplies.

v4: https://lore.kernel.org/all/20261210-m52xq-nfc-netdev-v4-0-b757b24adcca=
@gmail.com/

Thanks,
Asdlerto



On Thu, Dec 3, 2026 at 5:14=E2=80=AFPM Asdlerto Korry <korryasdlerto@gmail.=
com> wrote:
>
> Hi David,
>
> a gentle ping on this one. Is keeping only the optional pvdd-supply for n=
ow
> acceptable to you, or would you like me to change something in a v4?
>
> Thanks,
> Asdlerto
>
> On Sat, Nov 14, 2026 at 9:03=E2=80=AFPM Asdlerto Korry <korryasdlerto@gma=
il.com> wrote:
> >
> > Hi David,
> >
> > thanks for looking into this and for the schematics pointer.
> >
> > I don't have schematics for the Galaxy M52 5G, so I can only go by the
> > vendor kernel's device tree. Its NFC node describes a single switchable
> > supply: PVDD, a GPIO-controlled fixed regulator that the vendor driver
> > turns on before enabling the chip. None of VBAT, AVDD, DVDD, PLLVDD or
> > TVDD are referenced or controlled there, so on this board they are
> > presumably fed from always-on rails that the OS never touches.
> >
> > With only pvdd-supply wired up, the chip probes and reads tags fine on
> > the M52.
> >
> > I'd rather not add bindings for supplies I can't verify on real
> > hardware and that no board would use yet. If a board turns up where
> > e.g. AVDD/DVDD are switchable, they could be added then as further
> > optional supplies next to pvdd-supply.
> >
> > Does that sound OK to you?
> >
> > Thanks,
> > Asdlerto
