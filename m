Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060433;
	b=lir2XzeSjCaOLg57ZZWwroJMkX/bsqSQATyR+HIn8nlri/rjVZQ0+WdPPoTVOy4HuD3a
	 187NP82t/N5g6KTiTcPZWK/YLuzSEajGo1wSgY7Lwuhlz66Iuo2KosJ/wzzdLG8ynmRD7
	 PxSpGFU2sRMvZWivGqLJJ2GKmKhQT0sXW1B4ESjlR4uGZcwK7olzecaAdksRK6HGnqm2l
	 +o36JAz7P3Y1jbXwrznSXv/39lBs9AfBnIMoNwkS2IzPpWsJQhdRZmHZwb7B9M+fjvbws
	 QyPHvk+zJcnmw2aLXIEDcwMNAUvm4bdcbHtuvIp68HnuVgMBfWqMeQIGSj/Xhe2H3TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
	b=S7lfWdz+bIescCzLxwAX0iq4tDz075WMZdeqeP+7Fm+p6sRS0SF2sqc+JXSseikdev2g
	 d2cCTFoMRaFPaQAM6e/S/DfXbJuQ2PSxCuo0SoKQWK+FwM9lfJKok/GELxVycdsaP4Fsb
	 xFs1DOiFbfI3CMUSpaF5WkSty/ResDbkGllUDRdqyQzvfYlC0LUFn2ogSKJtcf/BUCTJw
	 1w1gjcG1wDIo1d2uHOAFP83Y2KX0zUj9NsztZ17I1l4PMhroNNXcEYDIgDx0htWi5zkPK
	 6DTJhXWy8IiNG/9MS5DVFnjSqWYhq7Ok40wR3jY+9W50p6AiqRKgAsPzFSuzsxjo8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Syie7fdZ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C63606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C63606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Syie7fdZ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so105029955e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796060431; x=1796665231; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
        b=Syie7fdZs2DAGj0nqhx4DJJTCQzhFkUlHTZuXy8fy6XiDtX3H/J1ETFz2iZHOdWQ14
         KcVIalbpAUT1w8sWZI5JkHWV7ulUC4oRsjPBuz+ojQTNEl9KI6PsMnh7FlD2E+LiHG+a
         NqInz3WBUzlsxtctY6+fIlnUOc3PTcQ3p5RgSigbDHIj8Xwls67F+YycGsSK75JaENny
         TzOO2wA7/6n3ytf5x1k+ZgLXnTrk7ZRmWGn7PxMUwJEWBAGS9nO43cHJhwxOfAOQ1DqY
         LTIDDa81B2zXc6RHbB5Syud+8zEDHX4u4STS0U/T75OF0aszmANtPjjZzb9EceAP1PTM
         uXAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060431; x=1796665231;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
        b=2ZX1KS/baGf7R401LBKOP2IB5BiA1uoKQYKVGHDb98fLiCjJ//sKd2FBYD7jdm+f31
         NcnHYDVs7rLD3lZYq+NSTaF99KQYX35ha7Vj9yg3LnNlymMLXHvjysvQCa1BkDWsOg6V
         oCBPQ0xA177okL2KtIh1wpIWzJNltFcjLkrCb2hZxb7mJhjm7XRoyRkr15A8oMEtIjQO
         TVFI3ZTtv6fUkz9nrXHgW2f3AjDyMviZY1PqooxmJfX/5cVATYYGAU8lb5AJ1HPoURso
         RFbqgQNx4Etc7AfwZn2/qSWhruSha5vqpdTGl0rEjncv/cBYwk2ELsPb5e2M0zsEg+ZV
         7eRQ==
X-Forwarded-Encrypted: i=1; AL+hErGvs3kdfdAuUL5mhISAIiwkvj+AQstAaS4JSbNqS1pEIiOw7p5bZmFMl5YKpTLVYXalIO9ONqm7ixIHDq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4ORyqrzt5U7G4HUJP2mi67pU7Pmph9QmCcm+l40bZkdHjwqqs
	v6ClKLQqVeh+WVZy1GVFec2N2yAk69WmXCvBXmR/2guecZuvKvrgJ/PWEd5rrgaJDMU=
X-Gm-Gg: AZFdTZdC24SqEbid/Wan3MpRT9gCxw4wQ65auEIuALuZahpysxvG5grRQ+KiGNYahHg
	CBStsEdRjT7qFYI35KIu1SUOPy/6sqYXR4m9MXQswmGzq4Ze8UaPws0qEN2gXhpba9mu+ahLr0Y
	5pdBisrB9Te6DJpADm1KqG+MdTIiDFq1KQEkSd6NAJ99mE0dHgqz+VVizO87xYkDuhJy0T6u6xU
	sgOm6k58Oi9+7JJ9ws7CwE+AW80Kzz2EGVKus2tNkiXpSGXxwzHePajPtWjOaftTCV8UEeDq/8E
	KE0G76v9eTEHxHr3fg5nwoYPReffbubYdC271/mcPqSp2q9gxt+xZA9kKU5jhbvW09I9EwKOVQp
	ZGRTZ3a0iN/EFk7IBQu+YxK3SdgSSLNLhwTXnhjbxzjPO2gZOsEC7x52PMV9Eszi9VUjCO00Fwc
	odupEHk8oGnsuMY2acR37PaAqH6ct56fcAp6EYvS6knFkNxzRh0fOrJfO9gHgDZM/f2vrpw8IVK
	5n5w+KGJD6O/63uEC5zVMW7+uDA5/bsE3LOIWEAqrtVTlSrpFxOa62Oo8prKqlCD+BvwS5utP2R
	3F6NlskGS/KYkQ91uQ6pbBPr0RaYeOfA1pOMGI+OZAvWoo2BdBe0BBuxUvksWJL4AJtGM/v4qCm
	ciUCN80BRYY3k4wn0
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr686724355e9.24.1796060431046;
        Mon, 30 Nov 2026 09:40:31 -0800 (PST)
Received: from localhost (p200300f65f125a08442a8896ffafbf0f.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:442a:8896:ffaf:bf0f])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb884b39b6sm879800775e9.12.2026.11.30.09.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:30 -0800 (PST)
Date: Mon, 30 Nov 2026 18:40:29 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, 
	virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	david@kernel.org, elb12345@hotmail.co.uk, eperezma@redhat.com, francesco@valla.it, 
	gubin@cmss.chinamobile.com, jasowangio@gmail.com, jhubbard@nvidia.com, 
	karthiproffesional@gmail.com, michael.christie@oracle.com, oss.patchbox@gmail.com, 
	sashiko-bot@kernel.org, shakeel.butt@linux.dev, shunsheng1218@gmail.com, 
	stjepan.poljak@gmail.com, syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com, 
	virtualization@lists.linux.dev, yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com, 
	zhaoguohan@kylinos.cn
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
Message-ID: <aw20CBoztBUHo2O-@monoceros>
References: <20261130105008-mutt-send-email-mst@kernel.org>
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
	protocol="application/pgp-signature"; boundary="vh3zhuhpbt7durcn"
Content-Disposition: inline
In-Reply-To: <20261130105008-mutt-send-email-mst@kernel.org>


--vh3zhuhpbt7durcn
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
MIME-Version: 1.0

Hello,

On Mon, Nov 30, 2026 at 10:50:08AM -0500, Michael S. Tsirkin wrote:
> Sadly, a bunch of issues still left. Working on testing and merging.
> Notably vduse is still borken, and v3 of a fix just landed in my
> inbox today (/facepalm). Doesn't seem prudent to rush it in, though.
> [...]
> Uwe Kleine-K=F6nig (The Capable Hub) (1):
>       virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

While I appreciate that my patch goes in, I'd expected it to be merge
window material and not go in this late in the stabilization phase. So
if you respin before Linus pulls for further fixes, feel free to drop my
patch. (But then please schedule it for the next merge window :-)

Best regards
Uwe

--vh3zhuhpbt7durcn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNtQoACgkQj4D7WH0S
/k5uTAf9HLjTl73tvN0lzsqLISGnk7gOT/o5x9xJczJE/xJWJRYuRv8kKFnoFugT
NMypzr6czofUotzCmIQaICxLCmJpErb5/z+9w0QJ4Debrtbjl055YsiiJzxRGgcB
AdFBboTuGCPI78a8YJp59vi38fwGaXt2DKaGj09H5E04jMjIQl/DbE3mycgehMJt
zibhxtHgksEFJ55l4jbHhtSgoT3FoNukikJu4qn+uC2vruhv5pUg1AICO7wEzNIq
y65j9kF+n5qI1o/Nm4sKbxmpl3OYERD5hthM2+tRv42YaqMGLFYY6ty3DVxXHcQQ
HmdwU2oUM9lEkiN4Sef96k6W01p73A==
=aFay
-----END PGP SIGNATURE-----

--vh3zhuhpbt7durcn--
