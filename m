Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804452;
	b=UzzKCthh7mCIi4OTqalBDvdDQC2no9aFsOISk1CuwYvrlRpvL9SWadcBIPzSM0ud3yAL
	 gdY2BYcneUFJ7Y9lSq0PfafUftgGIzjAsvmMgE7T8IPnV/O1/SCPA31ANvz4QfFfilA+0
	 DO94cKYmiW5wVJT+3l5uabG14fQMwfP67AI6hN6SY9orAWavy2GOESKHADTokbQjW290n
	 MRLb5wl0aqwu4/T77jEfCw2z7mE45KzsELETGojmBwINqdaD7B5qlBnb/Mw+huH2WW3QP
	 IDQ6zvldDQTiJ/ScnEsM46SzA7cTH/Uf0s48wc/HS2Dn8urpWlF26PS1H7M2xsV579w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
	b=Cn3+TA5xAj14uIKPL29y2oLQvm0hiNlw7Weq029BlVu4OxqDvmAFF3kIkB+dmJYy223j
	 E5jUs9p5dpCAe6IiD86YyEvsHZGCUC15DzMJDxHUYY95PgtOfMYfFgYoQ6gboauwm/TaY
	 3PJY9cBrmdefZH1iQ4qXKKVWFPlMkttCWwKXT2mx7wsNZ+kNYSjMtoxSDvi0GcHbH2gFa
	 0ivXH+FJKL/adAdu4FQ1DH464+DGKt9on8iPL+5zUzvUCkF59YAqSj0qHSMUJWuMwu0Yh
	 fxMM4KyxVQ9FO2yU3rkrhOtBZa18epSqimdcbJeQYd9uaRN3L80hpp7J4YrT+oRCI9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnozSlUn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EB3606A691
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EB3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnozSlUn
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67dabd38cdfso657725d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:20:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804451; cv=none;
        d=google.com; s=arc-20260327;
        b=USNc8MApYEpG9iTLhM946XEy/n/NDR4raY2A1dD7xYnHe9LG29jxXIE2oToRbc7Y0e
         QHzxM4cKp95wFXOBffu8nAaSlx1TsI1GXhgN7ZJBkVgU+Py+3DnuRsgJ1u5qsqOUIYyt
         nmKw6mfbeqMUTcJcAdrOapQubi6vXo+idW7HR2sU56d0xHESykEhhHyQF0UDDvbfuDxV
         buKqkYRS4na17EP6Rm9a/K8gXnwTwGTRBwQTaZ5GaMsO/VjL4m42jmC825quJ63PMtuC
         0dwrLEtO4vEit6ktnblI/K8GrEph1b/FYP8OkNuYVwLKdWj957W71wf29CCC1AmdHQ+T
         aD7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        fh=wlhHLoGQik+8iKiXBx0D/5jUXOyRWCTsOYjVALmi57k=;
        b=feXjaoflQ8BXYCvBDmLXXHok/xKUfi/bfWWrarwoglBYdnCZXBZMAltyQhK7YGC0AN
         sipS3REbHWNwW6GRngs3aO2JpDrYotE4jqjeaA2xeqN1ySZ/i2OwVkuVu3H3KOB7BFf+
         TOzoFGTF71JFPFuxlv90CHW6HRqZp22rJOoLgZskf3NHGEj5XE2vYzAYNZB1wXewZtY1
         /AsCoPIedjX7Hxha4e/USa4xeoygWsHu6mSintK8bwAyuIVd0ZCTRdvrlljog0YFHMIJ
         rGo7bZ5q63prKUrh7IopAGqSxCxwS9OPLgUqp2/G1SLiPLs0nGtx1Bcrg27ANXed/NJ1
         +6hQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804451; x=1797409251; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=rnozSlUnv+t3T0EvX6zmoC7jHdGOH0r0vZFvQEYOUogagUE6DMkyuYMOX2kwAkgL91
         5qZ3ffMm3zQMIbpdyjIBwOaZJZI1AqxMV+qDR8QzDcUU+sJSfz335ugTHqh+4erUSh13
         xGTKeDvG5aUz4Lf6QCK/3VYZncOJ2t01hGtZa2ySFwZqIXfjj7gqphbpNHhDGNK4sB8F
         lc9COUeZeWUe9Jzy/6Q0gRb4fRTXqmuMvpTTRkH8Z45xx7FKeQfHH5TYpBlwkJPSfOBm
         UpEpp5Wont9S8KpVsHy0ke4mg3n/ExC/Nk/LKK75+8eqL2y4Py9xfyaPeX7BUHOjyvKP
         tQzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804451; x=1797409251;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=bD4H25mE4ctWq42MB2aOI7QMFPWOOqrEISzFviDHyAPBDT0/kbpDzXI3VYmB8tOJfa
         C0Xh4gi2Tq6S+1F/aM6xkbnKFWCh1I8Y0s28W1S2BrCO93byHnG0SvOaWDusY3kEKN8p
         SGKWZu2y9O8fxTe2F3XaCiEK9Xz+X5bG7q0kqQkW3HmU7fGTbBqR8v0F8neVDhvKM0zU
         EOYxmze6Mq8Osfj9sWpvSQeP2KjPYQyb2+pmZRntpMM2bzQLzRFnJaZZyw6OgrGv4Aaa
         X7bR2iCUASYSLC6H/tWtbXVSOYH9ak8mXwYpTzsWsLc2G23v5yyESgYxk1EoVFTO8P1k
         j6+w==
X-Forwarded-Encrypted: i=1; AL+hErF5Fpx2su/YBAm56ISCu2RiVCcjD6pfpyKJIhdctqK1fx3yWeRPt7Ns6M+o3lhdoh5NvRwkg3DvBNgwT0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Rseo3G/d07jN9fIvWvG/nVQRhaZKRgVhIw8sM6yEiotioECiK
	RryWq0qjlkA5vJPvID5NEqqwmSQkJF2HZcXC7idvUYMEJ6A8TPR9LZxwSBau8E2AOn8Yu0BuQDa
	jIbXHHeZXpvn2ht4ee4G2izIW9J8Vo6E=
X-Gm-Gg: AZFdTZef4xR31V7FP8PscTV1b/bF/Gu566WQVzoEKwCSeDKS7rm8rQ979ZDEHVJT2qF
	a41dokcTt1H9RAteiOfV58Hfezb/Gy7Iqvlbmcy61Cbbn1tR8Vjs/y26WbpZ+TGqw1rRyl+TqYF
	aPIfPbFmPuXq92+3yFNTpVXn2B9dRiyhHR8GXgk+BhjBFSnZmmy3flwqJDYmVXX4CKbIA3jJvWx
	uUNUI4qxr2mXHxBnvJQCK/S45XMc+ExiEYEcmeMNeILTuniwIUDXj5/S9RQ86qBgvVrw79DFErd
	FeXVk3q335sT/VbGQWvWHaM9rUlxCPMlZrA49vrT6PpszhZT/U2xmtA+8iyrikOlvYTjSVLoILt
	5wLqHu3zzOGs4B2RNTDUm6uIfI/mtGmRU1MqyEQc71MQE1waAqGg/VrwOlcV6osDH/dsZJp+6vr
	1GTbCD+yWsCCZhgX5A7+Jb8cMU0UQoT8GcYJY0A0chT6sWPxBZsEY0srAebP9e5DT+Ao07bjcHZ
	41kEbMVamJqFrshLcOoDT4ARVxIXEHAQrqvVt0=
X-Received: by 2002:a05:690e:12c4:b0:680:2e6f:13ed with SMTP id
 956f58d0204a3-6802e6f16c4mr779984d50.26.1796804451444; Wed, 09 Dec 2026
 00:20:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:20:49 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 02:44:17 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-2-e0ae0c27901b@gmail.com> <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 00:20:49 -0800
X-Gm-Features: Aa3M54qjAoNfjlpYkaOqqq2W7UKma1e9VJWi6YUVa_UeDUhjX-MfZwz2aDSHtk0
Message-ID: <CAKb52UTTt-AgMh4U_WrAdQ0Mc20a6Xj8OFBQAhC29uxx8HXT1w@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 2/8] net: dsa: add a tagger for MediaTek DMA
 descriptor metadata
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

> If there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger?

Yes, if its conduit can express the port as a DSA user-port number on
switch 0. On TX the tagger puts that number in METADATA_HW_PORT_MUX.
The conduit encodes it in the descriptor. On RX the conduit decodes the
source port, and the DSA core calls dsa_conduit_find_user(dev, 0, port).
The descriptor layouts themselves can therefore differ.

The metadata has no switch index, queue or trap reason. A switch that
needs one of those would need additional information. MT7620 is the
only implementation I've tested. I've documented the switch-0 constraint
in the Kconfig help and commit message for v2.

Thanks,
Gleb


On Wed, 09 Dec 2026 01:23:58 +0100, Andrew Lunn <andrew@lunn.ch> wrote:
> > +config NET_DSA_TAG_MTK_OOB
> > +	tristate "Tag driver for MediaTek descriptor metadata"
> > +	help
> > +	  Say Y or M if you want to enable support for MediaTek switches
> > +	  whose frame engine selects the destination port in the transmit
> > +	  descriptor and reports the source port in the receive descriptor.
>
> I've not looked at this in too much detail, but how generic is it? If
> there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger? Or are we going to get into a naming
> mess?
>
> 	Andrew
