Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306449;
	b=arKaVDN19lWjGlLgkQpeKrwvwp9IT0rrNTbx9kzHZIXOVvxOGypg9G3n6V0GXO0rS76V
	 NS9EY0/o8tdjjt05c2e5l9IS+jwt7Gp3GCFuxFX9m1CH6x2dHKO11sSv3CZxAO2STZmwt
	 C/rRGuGfp+9XK1ONTa4PMtY7DhEcoATwRv6JVG7jT5WF1u4u02OaSd2LVMEA1aB6yKdU+
	 JJoU4B8TpB06UUnC5xDG1i0u44KpkgHDZHYjRNWawGvVrzLzf2N+V9oVbiBLXJER1+qIX
	 3RxYd9x1Gn+hb4gZaMaDHffu7ioUhBxI0NbGRNKJudtFPJsY4xcka2a51sYdyRwRUPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UM3/6XZJlXKPR60/SunBjbP8VTbOMnvUay/nk99wCMU=;
	b=E86cChE2dupKz1DM3zoOBaO3z8Vjg+gT4RaADOrK4eRkEkt+TTFNl3LPXCeRtHJpkGqH
	 IwKy1rfSVNCIxnlZoq8ZfhR4gMc4Y4GnSD94ko6aKde/sRdLQOR+IM9Jkutc/69d0BBIT
	 KuHobSDVlqOwqJKYJPnXRe6+V41D6szLSjGVCIq+FO+Aw+3UlTV395+hmYuC6Q7R48jHv
	 /vfCnG66mFPwvOchUQo5jRj8EJOIbKhdDBhK7k34s5JuIdbKsLte1AOhmBC3+DkqbtFCZ
	 3kYylJuY7DlH8E0AvPoC8mBlTfqQJm9pI0f/LebZS8s8LJHT/2tBE0DgS+5e/5Z3jBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sr5e1qNQ;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAAB606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EAAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sr5e1qNQ
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b0d126f631so2763377b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797306448; x=1797911248; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UM3/6XZJlXKPR60/SunBjbP8VTbOMnvUay/nk99wCMU=;
        b=sr5e1qNQ0bHnC/40rSYkHrjVE0jUFgF6sqNCcIsKL43XMFO1yhskBjYCWiFesH7289
         XmaPML5VyR1yY49LtrWidfg3WavdSff7nKckNoxPP8jMYWs0L2DUSVM4z8CsblNzw5/i
         t1Cts/eQdgYy1uPmtU5Y666FN2e5SNjQRMQkFxGbP2nFKFfD7ht7oltvLW9pJhophpEH
         9Csser0h7Akm9TRR8PsqgfbYkFw+ghBeZsn7ZKt3GNnXJ0KwifybULPKpj58qs6TH4B2
         iT2wZUmWbB8ld1CMku0KeSTAdi+n12/hGpbvlvgoElAR8RJDVDmuVd9lttNbFbSsKLMc
         3E2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306448; x=1797911248;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UM3/6XZJlXKPR60/SunBjbP8VTbOMnvUay/nk99wCMU=;
        b=Y5Guk0kT+xmYEA51i7tirdfAnpTv7BhNXmSMTSjhlbObGQD7gp1eyYfLaheDpjZ8/h
         WCg+TEpo4LCc8irIlRYspmCGCFv8fLxZgQ4Jiobm3GWMr1sYSLvxVkzMEEM+nazHz+NK
         iR6mHLYg658/toGwWzsTzYvDK9IpQIwpw15TaqARQbrrNH0WG2Dcc0Tb6pWvxvtfHwGv
         boPkAUfR6Eai+1H+C9IDcfaprEtCS3KQgsv5INS2bwbwUgQkZv+A3cjN2N4CuW6Rz+Nr
         2TWJnuxqmgtM6AAgzkQBXsJEk21YIjREZNDNxu9jGMgK99xnlHDxgnYgW5pH3jxQ1tpM
         Xz2w==
X-Forwarded-Encrypted: i=1; AL+hErFpNyOT7QDmNHDLhCXU6CJquTC6u7Wnp0DgQ9Ia8hZfaeF54BSer3H3R2uXaNyqJv4fiCyIuFQXs3tey+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBdKm+0nQyI73HI08lF7O8+LXntT5xn6eCxGFC/v2CKJ/lAZCE
	E2iQVf3E/K/4Dd8HLQfFOudT5Tz/cwIjMjg+DHM6b/f1QYPSFAiRjBro
X-Gm-Gg: AZFdTZdIZnzXvs/88RUXAfUPHkFYYAj75hgj8yGob+Z1kFxx6Ny3qoXvgbhvPw6N5tT
	Em4zvUWJM4U81DPemzg/w2iNeEu4oO9+RA4njoZ3ejHMunWeLOPk/5VQQ7conqa7R42Zf62oksn
	DKUpk7SAuL+XSMjvueNhS1vOYn0QUtPSTGQvvfswvWVWNc+mhpiCDf4qbSPkmvfWPjl0+CPCOfn
	msikB2G/OI4fWD7ib4NAlMoslyS7KU97D/TgyX2ZqD7dAB13LOuIlTySbMgV0YxCq1l5AmTdCmB
	3EbIb74m88+Hh9ttw6mrJt3SelayxMf1QnPxrcmuBV2rNcMn/6MfHgyCxInsOt3Z7/D945vSqz3
	qWa/avhx/IzlthxsDCRKG71yX58+N4ASrJWK+vaGZkvkSCuDYSS++tPNWmnnx5IJ63l5jNir9ux
	oGUCNhkLmcElmuvChcfKavz4eJaLxk7hHWR6jvIwAfUzSePiYUvVM1VdTZ4RlnKsNIgi59EbYsT
	hIZWfrrwoxLPpR6J6pIkpa2S+SudicofqBbj0TTyMr3tmPR7X7gchVziJbONzigG7mKe6rcJBFG
	qwabTjnbYG+3SjRmrtjfZt16TgAYZVBPD6w8C9TBYsZ5kpfpIVvfvAmvwvTSq0mdlpVLX+wnHrF
	8BSvdsBjlOMi6WVdz5cAKVhNzKxcjnTvMlZL86Mq6j9J1r44GKKcZ0ZyNyImcp9viDpJYrSABD6
	MJWc7CvVg=
X-Received: by 2002:a05:690c:c50d:b0:8b3:15c2:24d3 with SMTP id 00721157ae682-8b77793f701mr47834557b3.58.1797306448144;
        Mon, 14 Dec 2026 19:47:28 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a843392esm3321437b3.12.2026.12.14.19.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:47:27 -0800 (PST)
Date: Mon, 14 Dec 2026 23:47:23 -0400
From: Frank van de Pol <fvdpol@gmail.com>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: tiwai@suse.de, perex@perex.cz, corbet@lwn.net, 
	khan@linuxfoundation.org, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 01/13] ALSA: jockey3: Add probe skeleton for Reloop
 Jockey 3 DJ controllers
Message-ID: <o2swjh2xa2alh6p73w6fgqw6lhr2lkoqnzydqyxbs4e7cbke4f@oec4c6gs5vxz>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-2-fvdpol@gmail.com>
 <2dba1b7e-794e-4b92-a71e-dd7754ba65c0@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2dba1b7e-794e-4b92-a71e-dd7754ba65c0@infradead.org>

On Mon, Dec 14, 2026 at 02:10:53PM -0800, Randy Dunlap wrote:
> 
> 
> On 12/14/26 10:20 AM, Frank van de Pol wrote:
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 80912177a33aa..7e746de948e27 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -23698,6 +23698,13 @@ F:	Documentation/filesystems/relay.rst
> >  F:	include/linux/relay.h
> >  F:	kernel/relay.c
> >  
> > +RELOOP JOCKEY 3 DJ CONTROLLER DRIVER
> > +M:	Frank van de Pol <fvdpol@gmail.com>
> > +L:	linux-sound@vger.kernel.org
> > +S:	Maintained
> > +W:	https://github.com/fvdpol/alsa-jockey3
> > +F:	sound/usb/jockey3/
> > +
> >  REGISTER MAP ABSTRACTION
> >  M:	Mark Brown <broonie@kernel.org>
> >  L:	linux-kernel@vger.kernel.org
> 
> sigh. That entry is not in alphabetical order, but then the one above
> it is not either. :(

Ouch, sorry about that; placed it next to RELAY, but didn't notice that
RELAY itself is out of order already.  
Fixed for v7: it now goes between REGISTER MAP ABSTRACTION and REMOTE
PROCESSOR.

Thanks, Frank
