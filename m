Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798111411;
	b=sJkL9aX36rrLlwMsRr/WxyScfY7VNKizNT5D+0BI239VIP3Lp7SjPtbEV2f3EkfAhCvf
	 0dXeu3i3HPcvfrIyT5sdXb8W0wFXExlG40/7X8RvHo0L9lxdUqyU45Q2moH9bcKalPqZA
	 18m9oBkBfT/lxXsk7mrgo34p3SLKH77ZMpHZIexKls43WgzeOM3d2T36ZdEfHBO80sDv1
	 ddXpjZBoXfdxQ2aLG4yn/OtTT1Cl5NISZB9XkPqOT7wZQrYKw2jKq6pn6nOaAs9nqEjh4
	 HRRrm85Jj/T97CMMgWLh92oL+nAPh658e1ehRthy63a9N8FXo5BS+D5KOsSeZVkT/Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
	b=u41nC/SPWgSC7qnbdMHs+dahGABcBab1xSmWNUpuph9aO45rP7U4v0rj+Oc9gCuxfDgp
	 HU8K11uSJl/rZCj7ZeEYIqCIRS/NhKvlaQ2ubcU5aA3XUTniZK9cKZzJ0JGd+QCXd4Wqi
	 kfRtzoeEqZszB5RUOu1MykbQlpqIfhLISONoYfllhPe53fImwYOMAHAiyFwwnQjrBhcDs
	 QAfvyhaUVBfsHZiDm7byTU9M8UnIqYhjpRNGzZSEZOL5aA1XnmEo/AIiH5hvFvtepU7vM
	 gWtyAm2bKrdhDCM8Pw+g1itoEPu364m4drJxTIEZUGdeQN4kwxuj56o5vkq0PZcfnOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXcKG0Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5081E606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5081E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXcKG0Dn
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-732af8e9c59so1400934eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:23:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111410; cv=none;
        d=google.com; s=arc-20260327;
        b=DdLOrpea7sqjgC55h6umEVYEeGUjGwE41ToFKUyuzBpuvifzWWWcpFCRnjuNSdajCB
         yXXR/Hotosa4MPO++l1d0cNHrAA7NlQWS+OEe5aoAkbP4qarlzporp73X80llUDvomlP
         35DmPn2HgnUS6tQ8CJbeIyb8REMsBfE7+K0nT35tiR9MZ99JKI11MPRZXvSWr10B8aQo
         1qFz9QHLAJ4GgzLeKYtfvczz0x7vVmExiVnOKngltXTB62TwDVqa+pi0T9NCL2AsGSP3
         zof9Q6ONnylOBMFY4hYBLeMRc5TRKmEk9u3jwVRwnIJUyQiceEGaXoDuUbQKkurumg6x
         yoHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
        fh=OV3X+qnt3EfJAQWZolC/uSZx+DfJhYxG/VvzyUGFs7I=;
        b=Yg8sf98DvFO7B735MpoGixQBT3sueU3kqY3mGDZZgfq4Uzkj6KWrK2xcj/y9TKI1Gu
         sAxA1S2SxYU2GCTPB1EpeABw8bgd9fgNhyIctAfxOrVgSP7YVne8IupXXzgph/XSPcfL
         R+RceJhisE4zFUnGlxplffET8diCJoIePOuGhC3A+O0TP3c0SdARkkrZzDpD8s5MXkWf
         /pJLOSOfdUtdLkpNgvaT0VE37L5k10E0o4mbDma1pbYDn+pvW5J4GoWgLYzZVuI9O24p
         hQqM2HhLbEMFCFhR35koXj4A59QuWWJVv1QrfdbnbxZVRGPS+fQAo2avTCztVVFQaQKR
         3P1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111410; x=1798716210; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
        b=sXcKG0Dnqiq9nG3H2D3rlQq2rfQcdRyGiDISfsy/b5JA++VCdmtCE+OJt68rMFrIo+
         72ZfaZhci3v8FvL90c27hxeeaCChcQ3VX77+jtOBrH3Tq9SpcOz+iU4EFxwVzbyMr/z1
         4gudoyM0T7rWeUylEpCR4rYPXWlHOPEXfDbh9cGCUeU6VQiKLsPpSV5Bk803wQafwuaI
         hgSucsNa7SgGWAC1vhr6BBtJEb2eiNBHUHo9jQbx+68jkugb2F+BVjFcZoLXXt0Lm8NF
         F00tN/uTPLwBmaOs6mcT8IdXzDQSRm5uBK4UJS/FcEIJ3TY8yCLkidHWdRvcS7OdgAya
         mTFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111410; x=1798716210;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
        b=0TFtlpwXK0RM9w3jmWE2j8dkkJMJHsRMTj4b+h7vEayPeVeTRYg2mmTynYPMS8aY0/
         6vE00W++/xIU5TRIwccZMg+fOklMrzaBjj7RjIrqYmG851/tI8eUwUBxzVsXNW2WFGR0
         X2FWjxtZjpA49qdpwcu9NfqtQuBHJzIirtmm1y15v7GbBdfUZYjdz0waSludK2LCr2Vo
         amN7KRhbyat++QS6/jqOvkEgeZaVyEzxqGdMo/3VuH4VOMuTr7tnxmaCOzhVIQWwnjXM
         ZZ9i8iYOeHgb0hzU8TnLMDyldgQifBuiiqU/dAefbM6HSPkSTJOAAawgc89pT7EMSN5T
         gDJw==
X-Forwarded-Encrypted: i=1; AL+hErHXMPq/C4HfODYGMIWLiZUCPNjXN7zh/+QHdK4CtNiyxRdJvQ0nSwRUh/IlNrCoMfNlgytNNMCWB4tFd84=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+BE9cqDSHdrCv/nEbilM8ThshFj/iCMhK7V1g7hgn0HKXAF5H
	oIb/3V5nFAM7MExRerA+Cgr9wxy3r0HHaqxDzkQOgxmy6XVjCmelePoovhEHVZd6OFCsnAlW1go
	4w+AHfpY7LwNyIxXw7csJ2mDJmcK0tZk=
X-Gm-Gg: AZFdTZc8ie50MONt9KUQOtS/8bxvEGEBSnABOEyQMLkezQ1eza7MQtLGNGNmlCdua8L
	fi/IwxJk6bWD5oggPRCeazJxKCR8Z48D+gmfx1sBKQf2bD5hWOdge+V5T+SQcF0dQhqxKM4Yyl+
	bxaOXNCeGRlHTmB2QKpzQwLDVGZmDFKJ3rt2hLneuMiR8jcsPT6KSp3NHh0StzJWdmlWyONWuJo
	9HgQVdAliO3RaLyVtHi2N8Hb4L6PiqMlwKFiSiiJQEhdgOuVfsWyz2m+slZWx8vgWUhGiitanPT
	KHFY3F7g/j5wC2Ro6IfGlBZ1ZbP7ieL5dSzcaU14nmMINO4fNUmWFybYeF6+FfqOPfAJEzE+JG7
	gsrlhVop+OB4QCTXd2ebmZ9rye1s/m+sz07d3PZZTrztqNiVj8Gc3uWzNWKmVGwUcBG07xu9ohY
	DkIm5RQWwTVu2kUA7fGB86MyD42N7Yelomx3XekG1ARVZLu5g=
X-Received: by 2002:a05:6820:c86:b0:740:3e63:3628 with SMTP id
 006d021491bc7-7403e633cd6mr3173156eaf.54.1798111410257; Thu, 24 Dec 2026
 03:23:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224102630.1988169-1-luciano@lucianonery.dev>
In-Reply-To: <20261224102630.1988169-1-luciano@lucianonery.dev>
From: Vidhu Sarwal <vidhu.linux@gmail.com>
Date: Thu, 24 Dec 2026 16:53:19 +0530
X-Gm-Features: Aa3M54r12QVDEpozRTRlH4lM3E5QiFJfnH7irDLGhP_cBs-N6q1krrzJjZa8oFM
Message-ID: <CAFqz8L+RjSX32Qa2wGVqmBAiuSv8MG8Y1APD_1KSTKQWOE+xQA@mail.gmail.com>
Subject: Re: [PATCH] iio: dac: mcp47feb02: fix powerdown state read back at probe
To: Luciano Nery <luciano@lucianonery.dev>
Cc: ariana.lazar@microchip.com, jic23@kernel.org, dlechner@baylibre.com, 
	nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Luciano,

> This happens when the driver is bound again
> while the chip keeps its state.

Can this also happen on a first probe, if a power down state was stored
to the EEPROM?

> - data->chdata[i].powerdown = !!(data->chdata[i].powerdown_mode);
> + data->chdata[i].powerdown = !!pd_tmp;

Looks good to me.

Thanks,
Vidhu
