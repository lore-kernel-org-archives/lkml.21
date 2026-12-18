Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590996;
	b=i/8FUlpINmAbYRTniwGF3ZLYC8iO0f4/ys0UFiiRf2B6ui/+4dwqzkZnsQrH0+YztCBs
	 y7q4NIYVyhPxMt1IWyQlnZAjJF2zNe01TPdAxsszExzQryq474yyx3WTazb5QWRBeiEqs
	 bXHxQcL9A0PgTFwVk6n1E1CMBxeTdTEF4p8sn0zheicvWR5Ihj3dnJI8gYyob2+EMErO9
	 Bg7PUUjqH/HfRWG6tYKanPVnYShVarrTeYXHy5CNVG7QhZhuRD5yoO/NwhQhLwPtqgUCE
	 FL9VE5v6r4zmzt4Ksm937/5XdMo1TxyqAMO0Zp7uJ6VcVUxOFcuY+1isiPlrEfq5wMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V2EJMeFiDcNNRuZ5A9ieVpCcm+Y9kan7AUf66JcQwZk=;
	b=dnlZVLwCA+apBQTbJy7cmY2+X/pNle1IsDm6NG9burokIaMCWVrl+xDeTYdsNb1TtmL4
	 LtE22PAfAomWtkFGXFqbekmtzFuBRYOi4b0Thxtxu0G7B2GV5//deD9f6wjeInu9lSWGs
	 nbqdyqDSywhQawR7g2kRzJyyZcrhyEPbnpBT4wpIG1dBtlHQXGc6jt0RVPI0QgTOAK/LO
	 23dPwMy4gsIOKScD27OAb5Rn0V8hr4YwOOJOT300xrWXOAeU95on3CSIeSiHLG0FUaBo1
	 gl2ONxj9fiwDH7juj0ezg0l3P0B6063OgHrloW3KUYt92olBm8fbTIyWseNV4eEQXeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKUZoFi6;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF118606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF118606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKUZoFi6
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c51a145899so506633e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590994; x=1798195794; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2EJMeFiDcNNRuZ5A9ieVpCcm+Y9kan7AUf66JcQwZk=;
        b=xKUZoFi6mZi5DH1/P3wZtisKdUZylsDO9YgklYZMdFd9rgHSoh4najdCfuHbGodGmD
         h5T2WdWer+Dqzf6BpPxaJ7QChz6RN10c5liuvPoB3UC0SUTqUaoQ+3MBRjCGMAUxrhYK
         T5r+KV9fLmZOTQ8rotS/Om4JLwIrGwR0XYjoeCbxym+gScCIq/zkFuu9cnBiCRPmXDPX
         X/flLmBANs6zUu7x7kdUpZuyB3cM9Dg8sg13Mxp0RA9cQ3HviDs7TSbPH7dyop1ZOCE4
         lLVd9Os560SHmmOX3FwO8unu9jOubQr3ujmmvmFf5hBENeRmJ3DwLOJW961+ws7yCBXJ
         W82A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590994; x=1798195794;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2EJMeFiDcNNRuZ5A9ieVpCcm+Y9kan7AUf66JcQwZk=;
        b=11KBuEg/CmjB2tBncB4zdTLomgeJHk8SVSex9pwrYEA4QIX8uK+/tJtToChKrdFyci
         MkHhQr5qZea1zyyDfCAXpjJ29a5/UimLe4IPHkf/YstRHlzEywFgASy1H6mYBie7N2WA
         7q87SXSxcl5DWNsUooemmLM4vd0KxITqld4CEbxfpFlKKOY75g+57qFXaZ+XSuD+r2mf
         FNph4geHYpKL/z+mwNwacjVPYeEHn++4MMC/LBwZQ10Hv/vpWKYWy/Z1s3shjT3eky+1
         ewvgJPb7Ljx6Do9HARTodg0Rv+VWoiGZ035aPryZDv4Fcdt15EmYOsvqNAGkyki51S0h
         Pg3Q==
X-Forwarded-Encrypted: i=1; AL+hErFsY2cixJowzCvuc3sgj3/ZNUuoXvKi+QyaRQxQHJPumbKeqf1GzGE2VdH9CvbJCyteiStlaiuUY7S5KXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHus3ZuuuZcjImhzOJc3jQPAHHGX0zWrYLyasj0q9Wb8TosMOdT
	NVUaHsjDzvD3HyePDwyy8kPqPoXEh7FTp7YAmPeu9YEYq5mShBeVJFG+
X-Gm-Gg: AZFdTZc96M8sCd41yyqrwGe9XZr+nfQXQDdnSuN8YZrdBlIlt5CfpHPSWt34yXAgMtY
	adk62hZgqcbNpjG4gypb9e791vyRHABDpLxSExd2xyZ+yyLFZqnquHdbH6cvryfD1pJLoxEohkP
	20GAGDiV7/0yGx8sgB0cGKWggwsqe+NNTPmU5mwEbx8c1M63BLTWWqZEywhVB6gm6GYY7IwSkUz
	zaZa+uPlOGSeryz61obtZVeu/LDXEzdCtVHmgFS2/bPXQgrF8p8gXtPpL/h/Y5ArMiJ47FBXS0i
	VuoH2YzrWOxRqq2UzioMwWcK2wzLe5ifEXBp8MB6ZIITQZ3HzL8lBS+TPsZsvJqS39W20hbE9xe
	9OvzMMTrI3Hxtc6CV2r5gtrg/669eeyZo9fHJBtr7k6cX3owideNCn1nB1Z787OCH0gw7FYuWMi
	8GAIgyndt1WgNxmQPQpL/Yq/l+LFbdEif/F+a4otHXNK3v2Op9IB6kH0qt8E3NjAtpCCSma/++l
	HVU2I/lU4fADl2fk3g8VjF4SMxMdG1toGWE0qYlCD3HO3FGfQReSyi27WMpWw9xoHBzNsrxj8r0
	zw8CPsOhJw/Bgh6YS+8l6gNyrrn/kFRCT5cy5JFHbtAlDxs08Cxt4C+TdeEiQJlxDBDpMzkDB7b
	3MqcwhmFmsAo5n2Iym9Y=
X-Received: by 2002:a05:6512:12c6:b0:5c5:4fe7:f470 with SMTP id 2adb3069b0e04-5c55ac3bdaamr1111819e87.2.1797590993886;
        Fri, 18 Dec 2026 02:49:53 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2085sm2388543e87.16.2026.12.18.02.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:49:53 -0800 (PST)
Date: Fri, 18 Dec 2026 11:49:51 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 1/8] i2c: core: add callback to change bus frequency
Message-ID: <ayUPzwC-HyvIcDFu@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
 <ayGwnoIZA94appxy@shikoro>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="W4Ej2PT8noXFfLCq"
Content-Disposition: inline
In-Reply-To: <ayGwnoIZA94appxy@shikoro>


--W4Ej2PT8noXFfLCq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:26:54PM +0100, Wolfram Sang wrote:
> > +	u32 clock_Hz;			/* bus clock speed */
>=20
> If the comment needs to explain the variable, then the variable name can
> probably be improved. I think this is the case here. 'clock' can mean a
> lot of things, what about 'bus_speed_hz'? I know that DT uses
> 'clock-frequency' but I was never happy with that name. It sadly was
> already defined back then. I also understand that this rename will be
> quite intrusive to your patches because some local variables later are
> also named "clock". But I think it will make maintenance in the future
> easier.

Just to be sure before I start with the renaming;
Is bus_speed_Hz with capital H is okay for this subsystem or do you prefer
_hz?

Previous feedback from Andy [1]:

"While at it, I would dare to suggest _Hz as we started doing in IIO (id est
we start following more closely the SI units in the suffixes of constant
definitions and variables to be case sensitive)."


[1] https://lore.kernel.org/all/ak6lWKWDM8XwqLgw@ashevche-desk.local/


Thanks,
Marcus

--W4Ej2PT8noXFfLCq
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmslD8kACgkQiIBOb1ld
UjJfBhAApKFbu6EM37awgrNMINJBqdV1KB+fI3qufMxW4OkJINT0Z7QQN3rgLG4g
tPXHHqmG+r3cUwdhr+EIdyVd2nSBhQvBgEJWZu54xNHqFRHOJbNlVGdgJ+mvvS28
2TxPARNcASDb0hPa5Ao4Yhre9yBWtE13UjGAyskd5DelfQ9V/KvgXJpSPpu1vKxG
ln6GnTXxxPNekcTxr0IgU/bZgKRnzgLdTfuRawfnVOZ4M2Q9tD65brc55wrx6rVc
fNgtqOuXIrRjQYx8KK8GDGPTNpzxvcjIfvnvx4rMW1A0AhklA2yyGrsD6oIEAFc4
YySTI09HShVBPcihX0tqQik/j/vKsvzXWCKVQ0c049bSxnC2vih4kZk4FdEd2gcr
c/0Mm4jpT3KTM/BeO3tKooRU9xBWEyj1qWTK1jr4QMIbuOV3Die6V4M5TVPdjmsi
PBiyP6gSiulGQiaYjF3HZuRR31lyGS07PDgTXgdzb/7CD73BHsJcjs1p7cuSPNN8
JQjS5jtKTciYVMmkzWEV8jZVz9vK/HoBxDppLWlgdczeqdD37ADumCvZ4I7TU2TT
TOd+hBCqbL31lU0K7T6bUkShSN/YOKv4oMEKvbKNAtwQbXMbDJ0uDlTI7DJQ20hI
wfFT76qwis5Ar3BFJKtapPdYuuDIcPWCn4+lcZm8X0QLDgaIEsc=
=E4DG
-----END PGP SIGNATURE-----

--W4Ej2PT8noXFfLCq--
