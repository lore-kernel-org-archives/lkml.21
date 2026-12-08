Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730215;
	b=5KE+RRiceP40P18I1V93/NRGnU3bvp9Xt8HCYaz4JfHEWHHhG5D4u3OwepEF1Ex4tXeE
	 Cb+XkzAVTNqqzOSFxIjiXAAJQC46DVIar60vDmns6X82xsdvdVeaw/6fgwjqbwUHK/Et+
	 sYXcS/MsdHScVY61uvEgxDb+uIklSNfFjrnkbnnLUdKN2wCXnHs/a1q0UFhvff8rz320u
	 /EdZPuII7pbSY/mhIFyKSdZmS89rVd5LJmqVC26gy0iUh8JBUqC7gYVGMymA+BCDPwPD7
	 BwzgZclCAwY602X5BzPuo9G/RtwhBKoz3f1vyAPkIZdL7BzXiHfnzNuSs2nPKYYk+gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LD3qyceoq/gLdOc4tYXJmnmlcA6AW3PLK5H3ioxEmqo=;
	b=P1r/2Qh8MT7RwtyyBh8QgHzzbk+UKWFLJ7yRCze2M2EZ4wUkZgr1J5yOYgZJPPMysJor
	 CSAMvZ6rGtFosMTYVUJJ9MYZgSvEcwctfdv7VTa+HYom4sgka12Mj3FBhQ6IqMAMVwJVS
	 AZ6bP/iOnxTxbAqsxxAG+NCKcrJ4fIQUrJxZNWDb2XS+r+IPyshIwmycQi0J+tUrwvEv4
	 uCts19LM/jidFUAylQajoprP+wVzH2xLyUepcZyvCJDfQgKqDF9d3jZ3tjqi/grAGay4r
	 upbh+RDdAIFaQz1Fyf3lLQiYB9VST9TaNaUOiwGAoZhKnixiUUPcDWmHbFVtMQ1BCgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nvP5oEYH;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0360606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0360606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nvP5oEYH
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2745388f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796730213; x=1797335013; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LD3qyceoq/gLdOc4tYXJmnmlcA6AW3PLK5H3ioxEmqo=;
        b=nvP5oEYHgS8e8Q7JgytqrxmW2YtsFVnxOgCYOK5qxUcHbaluxaddR3JjtNOVTvtf2B
         r6Uu2H2ygYN2rFRrXLMrPBvYHbhVOvw9W2LYqVvXuqLhbY1Bc+hhmEtNBFH0A6htwQZ+
         06Z7b/M04m52wSr4hSqUUup3YVkQpMR97sB/cl7gv5AOef8ty2/x9Wv/84UAC3vLaHXZ
         nEdmhUaDW3Q34wLmccv0pHOdufAgrzp5ZgQBHsgwNrbRdyrU8f3eZEIVGKG/k6EEchGQ
         4L59fgxQzWYaE/uyxJTGCuxCQ1nUK6+haXWyBD9eeyDNeDAvFhSiHrAgx1m0V1VMXrhN
         hDXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730213; x=1797335013;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LD3qyceoq/gLdOc4tYXJmnmlcA6AW3PLK5H3ioxEmqo=;
        b=s9lF34VireWgLMfKdvRvkKk1HWsITPRZKBg9A31rwAmzP12WT5ZcC6QIjk0wXTPhPp
         Wdv/Gjvzy8P5E3y9iuAP+Y6qaaEwIAyhNcOo5zgfxTEZCdHAY16Ug0c7Qrmh4TGKv4Yu
         w404+8PboJVg/ZF9eQeeElSz9NKSu116cQT7ESrzzTMh4XUHNY50aRi4eNJz0hhZv9dm
         kqdOMO8ISX3jSIbVyCvdJBzUowEwilwXXENVrDUL0pFvHTj+TSYWM/vcje1q3NbxO/eL
         Yjgigi1DttMuEbrvG/KjwGfD/1+/PUeGmRCdvzA1aZvfbnHBQ7CfskbE681cSXE1AEjY
         2fuA==
X-Forwarded-Encrypted: i=1; AL+hErEOPOwOB1jntaFAgN++x7j198tHMP7EnENGEXlROrrVTyTLnPOesKNsDIJnMokzDOuuKoldS+Kf963Suns=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbI4ZDIkwRpBppkJEon8emEWhjFFCL9GhQ5ldhNKrcCMZi7VEI
	5lEQhv4BhCTAWZAmKl/BuSJ2Q30sDImOJcM22pxlXgofu9DCiIMOEUNi//zp5f1KmTA=
X-Gm-Gg: AZFdTZdWpZxY3PcSMe5J5ZqS1XciAUH9vTntEeifpFjfWrIIEaMzWJupu4SO1im3Xmm
	3UaPzYUqJ8MeMa9gMdIq6d6h4teF/SUS6AsMBieZJTos38RWOdNy0qnKjHsRHQ2axo5hjp7Tg8w
	FKrsXrANLuZXgtmCFM58q282Ee5G6yG2BReSoWm/efwVC88RjlQEbYRiNPlN0cDYFlRV3oEkFhp
	Uqd1kZ0KFJg5Duha5xZfQrrBYHDYtc+Ygt84C/mqtIFOI7Zmg2svvg0GHiVfHls1FBjnn41/x/i
	Z9RJTW0wgfWCHUEKdYLS8Kfy5jjK6f3kcoP6xmXBfzCUowHGk71RFSozLHpHLRk20VOXxP8TDM/
	rsvUTghP+kZi/v744ECp8vq+rsYNgb7jfZGVEdHdY+lAIRRx4KZ/YQ4hmxuvDsiHAxLa0MT3xv4
	RganGCLzaciJvOXQgTrfa4OQOrqCmW2K56JEp8XNLPp/BbZQNAhxHoZlf4UPGZB0bRXbKWQEImy
	uOLq0PaLH/3XB2EYKpwfbgKBuwavwAUu0senebh12ylBS2I9HKOYU/44jlL4oad8AyzrZkBD53k
	sDl+3QnZt86bEFwJo98XHR+9FaCbWjSJE3vGZNyEhF8qlR6ud//tsh867hzEfyvtVIqd/q52tRZ
	lY4uHyhwjgOOV3MF43jw=
X-Received: by 2002:a05:6000:2909:b0:4d4:1345:611c with SMTP id ffacd0b85a97d-4d413456125mr22158938f8f.2.1796730212998;
        Tue, 08 Dec 2026 03:43:32 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17302b07dsm30137913f8f.30.2026.12.08.03.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:43:32 -0800 (PST)
Date: Tue, 8 Dec 2026 12:43:30 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg KH <greg@kroah.com>
Cc: Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>, 
	ChunAn Wu <an.wu@canonical.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, linux-serial@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <axfs90RheYB8YSlU@monoceros>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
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
	protocol="application/pgp-signature"; boundary="pzlgzt3yvgabqgb6"
Content-Disposition: inline
In-Reply-To: <2026120839-debunk-ducktail-ce82@gregkh>


--pzlgzt3yvgabqgb6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: linux-next: build failure after merge of the tty tree
MIME-Version: 1.0

Hello Greg,

On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> On Mon, Dec 07, 2026 at 03:59:46PM -0500, Sasha Levin wrote:
> > On Mon, Dec 07, 2026 at 05:07:05PM +0000, Mark Brown wrote:
> > > Caused by commit
> > >
> > >    d3b245616fff4 (serdev: handle devices without an ACPI or device tr=
ee node)
> > >
> > > I have used the tree from next-20261204 instead.
> >=20
> > This is a semantic conflict with the kbuild tree. Since 3727d0f61858
> > ("devicetable-offsets: Include the needed device-id headers instead of
> > the catch-all") and the matching file2alias change, scripts/mod lists
> > the device-id headers one by one, and the new serdev.h isn't on the
> > list.
> >=20
> > Adding it in the merge fixes arm64 allnoconfig here:
> >=20
> > Signed-off-by: Sasha Levin <sashal@kernel.org>
> >=20
> > diff --git a/scripts/mod/devicetable-offsets.c b/scripts/mod/devicetabl=
e-offsets.c
> > index 1ff2fdac71eb3..8aa00a2cd32ed 100644
> > --- a/scripts/mod/devicetable-offsets.c
> > +++ b/scripts/mod/devicetable-offsets.c
> > @@ -43,6 +43,7 @@
> >  #include <linux/device-id/scmi.h>
> >  #include <linux/device-id/sdio.h>
> >  #include <linux/device-id/sdw.h>
> > +#include <linux/device-id/serdev.h>
> >  #include <linux/device-id/serio.h>
> >  #include <linux/device-id/slim.h>
> >  #include <linux/device-id/spi.h>
> > diff --git a/scripts/mod/file2alias.c b/scripts/mod/file2alias.c
> > index 0f1c93e8cfe80..fbebd441f275a 100644
> > --- a/scripts/mod/file2alias.c
> > +++ b/scripts/mod/file2alias.c
> > @@ -162,6 +162,7 @@ typedef struct {
> >  #include "../../include/linux/device-id/scmi.h"
> >  #include "../../include/linux/device-id/sdio.h"
> >  #include "../../include/linux/device-id/sdw.h"
> > +#include "../../include/linux/device-id/serdev.h"
> >  #include "../../include/linux/device-id/serio.h"
> >  #include "../../include/linux/device-id/slim.h"
> >  #include "../../include/linux/device-id/spi.h"
>=20
> So I shoudl apply this to the tty tree, right?  Let me go do that,
> thanks!

Well, not if 3727d0f61858 isn't in your tree. I guess you're aware of
your options, if not, feel free to prod me.

Best regards
Uwe

--pzlgzt3yvgabqgb6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsX7WAACgkQj4D7WH0S
/k5a/ggAj4HfkzjIZpEQo+S3oi55keoLGgvYk/mzvr7tfaDlAP/+49gl1M0SzLXl
GpP1RNTkCi2gpSvqQc0a6e2kqAMAAt++c3r4AXvXX6g6VelmmhywH6gGTbnbXxDO
BE8mow+R0J2rqPKPAytPaoEOiy6FFj188Bqpq621FJVQbSkyVTTu6RScF01gGKbM
wPc2Q3TjgpILORr6F18GrWCm6UIzpgY4ITMGL838ZnS0bDdB5mVpzN4j/xELKcsb
wYprwORgwXVdHsz0/AJvjAhEinXy5izDSWNnMt2xDe6CjLm4Tj6tdfLZXEmuj9EL
gXF9B/9WO23Re4MxbjcBLNf2em1EDw==
=d+UI
-----END PGP SIGNATURE-----

--pzlgzt3yvgabqgb6--
