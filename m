Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200452;
	b=1EtBiR4dhpBf8Lr1rXU5yFWiKSBkka9RWfXqcWTEwLbZdsi29tkVua0JZYL3//azariQ
	 c+NF9ATvvRFDv6RyBNR3vuUAxXHPTVs/4kyGjWMn1MJ768ocLSBe6mPPg6UDYjJmdRLjI
	 yOff7kqot+/M83Es3IVGh5gJxcPeoQpSrf4evYIZ3l3rMKikknw9ArmLzGv3X74rHPsFx
	 798hJajmbnosVRxQj4Viz2EhZJaYU38Hx54zY6qx3Riv9kXBmGHwnqVdcA260CljJsjVj
	 FNZJBbF3zsAajwZLuiQ0zudKHrydcQCbMqsDXNOH5mCZRa6A0WD1TeJiFwFwiGASSCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=ywCdLt36Kli6u3HAYlPuEwPjr8pLahxWUnCiKAkHqWM=;
	b=FM8XX8u7M0oxOLRe7qb4ceaN5/uRYCj6wy5Yu91qZtLnSpRSk0n+ICcTTnLRrdOoZekI
	 g0QeRmNtkMMLaxvQ/ZEUaTq0lN3h6Q3nJ3OvOaD43xTLaw5NMgkbLx0IqVnQRaFc5Ip3r
	 TwUXerHJS2Ss6pKN8BhR1mNI8KlI9taHznA7Xt3aPT324+QoEQPbdiXPbGH+V5p9TKUJN
	 vvsqgWpfpDJMKsqrYnttjkSBx4Sa8C5aR+lglYdqB5s/8EkOvaXLR0oYBq8LiJXbyk8kL
	 T7l+8Iztupna2zU82GArWV/M44xqB9FxEJRKs3Nyvks20SqZzxNxyld9XmeDnlVeuxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqZwxQMm;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83ED9606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83ED9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqZwxQMm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6518054f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200451; x=1796805251; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywCdLt36Kli6u3HAYlPuEwPjr8pLahxWUnCiKAkHqWM=;
        b=JqZwxQMmxoyg2eRSOM24aOghQy01q7INGAA7HqqWeP5GjzIoGRod9pLhQUQDNaf8cY
         bhrxjw9IKOh6mhnzqNARpkuTzhc6eSjfSU75qz80mt20PlmI80wozVMR1EOshEiyn9GT
         zY/BO7n3dfFpjI/LNI5P9PYr/NcCeU3u/km6tyPEx9ibEKL9gYDiXvikodPUWG4Dpj0y
         jjwPpY2HWkdD3zPOGPBYGANdUx26mTzaYG9D8GCvCbo4c7SzZNzwU5FyE/Ei3iOSKsg+
         nJ9Ao7jq1oEhQo/FuMOI2ldehWJoKHoLoS5pJf1BwOgl9/1r10+K9ecEfWlp7lwbv3ia
         he5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200451; x=1796805251;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ywCdLt36Kli6u3HAYlPuEwPjr8pLahxWUnCiKAkHqWM=;
        b=psjepqWMLW4wMIHQ/LLb3xu5kxQhTFRix60ONvf2vgUKZi//FcV6EIROvbh7r2LXw+
         PAml0ciRYK38te0Cdf4KaiiXwd9Nzaf9jX+70L9TCPMOhKmQEI0EPxvFnIn8X/2nZkV6
         faf5+EJxfD9TgB7Lm6jHorUlKcxcpED8MIrpFCixfWNiNLZfMZDYJayhtByVvfdmGsxr
         tDnII2VGdmR1nem2psHl/myiKsRj38DfL4W+W5QVzR2O2QQDmG+8WytT2M5OdcdebrR3
         8PjmV0Vw/y+ZMQr66N7NbJiUjkHuutx4SEgw5U1wJJzrYL/IQldVWYkjNNlnA7c8Btxz
         UoQQ==
X-Forwarded-Encrypted: i=1; AL+hErGYw7wSNkhJn/z+f0bCW4g5VUSJyTieHJN4ex4Tw3uqlXjPJjHmSabs1xfIyu3q8tkCa7XQrV0Uve8le4c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EWys9C4POVXvqlqpqHlV+vLmDeiIRIMSkRhDx0HEk6LkJYIZJ
	EZoFyNFmMek93t3XOin+qazVmeMI5aYoBPo6dG58lXkVIc4FGfT811Ct
X-Gm-Gg: AZFdTZdlkYQCd+NPJ+42NOiTobo46mp0YJ84y7hhfeQr+RoD1xdPTJhXdsiy5ai2yJg
	WE4NH5SRG/jbIaoAou1i4D4fLJibTJM9ODRRdSXJy04ZKkEWRQPh+JQKFUGOdu5esoGhB/nBkpN
	KXfwmyXKg++QauS0uZoS0pFY737uzBfeET7ZfgPfbB6qprKn3JZyeWD/bfcromkL3zoqMKrCiR6
	jOmo32wEyNW+vZKkSsgJg2QktH0MKaxhTuNG06Ej/lUdc99FQjyrsCdzoHeuGb3TyWx0onnxy78
	jCzTq6ckThY987EM+tBAC585FDgtDDJ866I4qvSIVHIprRX9Khpb1IOjUuCaPFGeMgDcqH8ooy1
	2gPXO5nzY2GV7PAt1BTPonIAaF1AqnAvJGCKe0tX8nieEjSDHwg489Ut+ZSulZ6xoF0LUfCEgjc
	ZactdwRikMReMQVm3MM1FTTy1mgiynuhFQx3U0mIBT8nx4QXKrpEiWKEfmSy1zqyP3RR/UGGAPm
	OHt0s6wbImrk9XbA5UfgIJ6HQ2UffeyHwRRpPkroVG/8tnU2OppPH924OZf87IuOokajiVIGU2e
	K2cXMcz1kYKsJHsU/Sodu2fXnRmiSgTgCpGNFWaLkQ==
X-Received: by 2002:a05:600c:4f4b:b0:49f:fd2d:23c7 with SMTP id 5b1f17b1804b1-4bb888226c0mr975031545e9.27.1796200450706;
        Wed, 02 Dec 2026 00:34:10 -0800 (PST)
Received: from strix.localnet ([197.250.161.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1994920495e9.4.2026.12.02.00.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:34:09 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, spacemit@lists.linux.dev
Cc: Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, Yixun Lan <dlan@kernel.org>
Subject:
 Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
Date: Tue, 01 Dec 2026 22:33:15 +0300
Message-ID: <GeX11p9TRk6WFUNHgqnoWg@gmail.com>
In-Reply-To: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartwx_dF0mGRYetYMrdRe134g";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartwx_dF0mGRYetYMrdRe134g
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
Date: Tue, 01 Dec 2026 22:33:15 +0300
Message-ID: <GeX11p9TRk6WFUNHgqnoWg@gmail.com>
In-Reply-To: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
MIME-Version: 1.0

Hi,

Am Donnerstag, 12. November 2026, 10:45:43 Ostafrikanische Zeit schrieb Yixun 
Lan:
> Connect downstream Power Domain consumer with the supplier through
> the device link API, So when the pmdomain driver is unloaded or unbinded,
> the consumer can be automatically notified and purged gracefully.

I ran into the same issue with the zx297520v3 pmdomain driver I submitted [0].

The issue happens when the pm domain device is an MFD child registered with 
mfd_add_devices() and the #power-domain-cells rolled into the MFD parent's DTS 
node. In this case from the DTS's point of view the provider is the MFD 
parent, whereas the runtime provider is the MFD child.

Linking the consumer to the MFD child that actually provides the pmdomain 
makes sure that the consumer gets unbound when the MFD child gets unbound.

Why not make the pmdomain child a DTS node? writing-bindings.rst explicitly 
discourages it:

> - DON'T create nodes just for the sake of instantiating drivers. Multi-
> function devices only need child nodes when the child nodes have their own
> DT resources. A single node can be multiple providers (e.g. clocks and
> resets).

In my case Krzysztof Kozlowski reiterated that in [1].

The clk subsystem takes extra care to handle provider registration from a MFD 
child - see dev_or_parent_of_node().

I don't deeply care about being able to unbind my pmdomain driver and/or build 
it as module and unload it. I implemented it because Brian Masney asked me to 
build the clk drivers this way[2]. On my hardware the pmdomain is easy to shut 
down without crashing/powering off the board, so I might as well. And to me 
being able to unwind a device registration is a good check that the device 
registration itself is built the right way.

Cheers,
Stefan

0: https://lore.kernel.org/linux-arm-kernel/20261120-zx29usb-v1-3-b0433258e51b@gmail.com/
1: https://lore.kernel.org/linux-arm-kernel/20260717-uncovered-feathered-groundhog-eab16e@quoll/
2: https://lore.kernel.org/linux-arm-kernel/anPD-I9GDyOZSDO7@redhat.com/

--nextPartwx_dF0mGRYetYMrdRe134g
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsPIPsbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiEU8P/1Wdxy/uGvge9JUu6n6H
gldbwDUS71pCnZR44VA/LO1IXOuUjSUT+k+TsEaLh4UoJkbqwgO/64Tj+AUtfnsa
nhlClFRYf/zkDEHamiO5Uwz2w+LLXYH1k3a/rHxbn4pjL49R8kHzQq1qVBfzptZs
jJZsviAG0u3iHZKUUTp9Ng9tnZHWfSmQOYzdmOupAPdgsK637FMCp14U/qFh18NJ
OOv6s+IA2xQMrWEALPtil9t7fa9Gr7+kIRgV7afOGtwnWaFl6luPZAGCYhjDGe9+
7LJPpjBJgY5V0MFnCHOR7wCPPkz2LSuL0UrDRNJjSWLDwMB90FT60FxWwZechvdt
ODALqQcKheU3fCI36he+jesaI6XJBZvlEaSirIaOa4ak0P9dZe7Z2v4YSWAIy6vy
4IHSnxWkwvvLvvq8OxyCJXOmkn+8OFUgJXOJWUTZhVSpA39azgZK92r+f5u2AHZs
7PK+fijuqK8vOi/ale8084jqjSySpUx0SZkIfcVzskVhsdQ6GHxLHdbd0dlchBeb
Hxf9Xetfetu5uBeAGMbl4d/5HnspbkSbjbzHhCPOEqbAFliiLxzw7llNx3QNeFSw
U2N7Y3umiloq2nMBCjZ0R8DbdbCIy1rfoazT64Xab2WonY7ItQ7ZrGchH1F6oamg
p4umPsh3JZqcGKeudx/6REtx
=V2px
-----END PGP SIGNATURE-----

--nextPartwx_dF0mGRYetYMrdRe134g--



