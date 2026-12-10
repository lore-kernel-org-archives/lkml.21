Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938396;
	b=eRNHPCaSbRL8BMB5thbkE0F2VLYXjSsoeRfLSqRizdlPiCKCgdov1jTuM8cWY+Hjae9t
	 G5WlgKWO5kF4u86eQBNd8vbi1DYnpPpTNjyX0cnhNqWBUXlG+nif5WhTaXrmhHIdG3JmG
	 0HL5f+Q+5T853E7EXWkg4rqJpTrJxpNySRJUlwo0L+fxJ8rEjatq+fhuNR6oQ37sjEEex
	 alwtaO+dq3oBrfao3EroK3L/OFeytKEt1AapCK34LqCIinseSBN6opx0uzEDBfwy2nh+f
	 kBT6SKBHsUkW2b1j+H2JMrFcfFvSVGB9nzOZnv0ZYBe8CYZGuMFh55XAxMVwoLeGYpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z4F3T9/bTFuTQt40wXxvbANxcXhST2kzCLNKG6icE7Q=;
	b=Ffrkxrz4PXu6BdWYj3xjhWGmX8okcX87FoIDSFEXCZxo0M77+A0kLf4FxVerFQo/vycb
	 4DQH1xR99eODVzOM4ur/UfC3v4uf022KRarUDM0/2FOztZsK3D+ltwkzwdD9s8tw2631n
	 ZiKsSJJ/YsZNixDkXKpvUHIRH9yfIf40+cmGBuuUG3f7Lr+8QCJnMwsNr1Dre7VqcyQBf
	 blETEYeh37VbB8OacvsOFp85XWfJCGxTiMC1uTPgDpwGeQ3POLxVA8VG4cw74CmdHZV1P
	 kAtIo/GIb6SbmRLX/nqpU0KjABjKYlnLiQBSFawX2+SvJ9MjDpJEBDkXbFBOI9OoAXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svJRgbxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B10606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B10606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svJRgbxJ
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da62357acso363892d50.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:33:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938395; cv=none;
        d=google.com; s=arc-20260327;
        b=aXfhUJcPo2f0bREXwepsC7RnQwvxF7wy51pdlxqsPUSwYJ0Z8n93QhlJcwZcOamB1p
         dXoLazh8vNqwy5J/sVmgS5MhasETmHlVjkfTA7aZlipqyx0GRu7DwP3BONl4p4QNrX2R
         be1n9arYhphqqvCbEXNDVGGa3YDycdlBbZ6HK0HDCe6rLA2t83cmi1aPOOOXfEtmEnzg
         73aPm/jSrM9Rc5kHhaWkPI2hhWRCzqEUNtAENnREZ02tsgwbuMftwcWuVDMErxoSzvBk
         YZWzTqFA6gG0wkEjWXCNQ+qkRIgySavdy7c9JV3FaWtUcTpH5zwTKC0tbwt0rYZjaiHA
         LTPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z4F3T9/bTFuTQt40wXxvbANxcXhST2kzCLNKG6icE7Q=;
        fh=I1UlO26TL1UFjXcEHfeqEmSLj4G2jfSYF3tE1crv/GI=;
        b=S8bFhjp8GdzxaGhuXl9NFsAFtEo7B7/bzHmUOvPFMrD6luZhR5RpBfJYfZamqje7Zg
         5hcFOg2/+0opBVIvh0St9/vJEUhP0jRf8kPDl6uBAKAMd/TR3Xz7+JF2lBJdHimMpjYs
         IOlBMzMtEz6RSjAp1Ej3V0hu/Hx8C0SI39bgzbYm0iyk3QIA0DQFjexQJMAitfLB0ZUL
         A6RslOIpn4FPsWjNxduiINuG7OucNZlh9Qb6j1jtZ2WT73pnq+5yPv+QXzLwTWD1OosK
         9KbulmYduJdMR/8VaqF8zhRlJVKercqQ+EWxlx5xFAWC5r8d2OLnXa7XDRx8IOq7B2aU
         MjOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938395; x=1797543195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z4F3T9/bTFuTQt40wXxvbANxcXhST2kzCLNKG6icE7Q=;
        b=svJRgbxJnlr2basQY64KSBfTxM7uIXaQbf9wiMLLNZ18vlldgW2horUYbVUnRQRNAE
         ABbCM/z5QYpZ9usz4XNpoIIyB0mO5KXjtXKpzjBd6imGzUykIH3dE/2O8ZWNcurEzwuC
         LOq5id6bmB23pIbVM/OtIQ3piIxJ8MHT2A1xUmSqMdt3Y4WDC4x6wxfTXAu1YVLd39Lh
         LnptYL1pq5umeDyR+qIX7D3g7V9qvJatYvzE3RNlJHj+dfOKxeTqsz3Qa0keZOu87a+u
         AUr5dtocYhfOB/nfwy4GKITByq2AB5juI+lzMHFdzz6EQWV2kMW7bvM4Jl5cl5M8gXPr
         hPtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938395; x=1797543195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z4F3T9/bTFuTQt40wXxvbANxcXhST2kzCLNKG6icE7Q=;
        b=YzJy/XztfCmuL6oqmInuoDimEPhMQyhlyaUKqUItFGyFhodQCrEo9iKruUhU4sf82H
         4VbWk9wqUzcG9Z3DN61R5/UGhJfRgoVDYtvYpOF8QQswdnbtHrbZYUfSIh3Lki0/7D8v
         W/TLT0e/U7RcHGn+AWMctXuhyguPLtVFF4K6QbkC3e9rc/Om85OCq1aS7YCWgu52YbYr
         mYaFcI6aUbaVCKZcwA2AoiFjdwJJOgeD0Cr8qNSSFdPZ6+EkF+kZj1qeDkyyeZiCzOUG
         +BjRkN2y7zZaihX1MTHCCKNV6xCqbZyCKQg+q5UwroL+X9813DlVUy239i2dsG+ozpDb
         Ny7w==
X-Forwarded-Encrypted: i=1; AL+hErHKN4nJWSaHFmrPIhybF9yFAuS2jB6LnFDabwp7Mtvog6czbZRadc+MC1OhJHOl6U/c41xgvFHXG858P9U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uvuV6C9nPKbadloyR0VyNnCFRT1/gcH9JoxE3m7E3g3qT/FqI
	RM5ndAebpIQf4/YX25z+mmMnvZNHIylSx51+Oy6t38PTIlf9DB3y85Mzzv30w8tTINA+xHlr5zB
	ss1DRWvcedZmC6Cq61jvgJcWi7bIa+cU=
X-Gm-Gg: AZFdTZf++guRjUkrmGoe5GGp3xvNo7tt/RNCB6WBTlXv8PqmYD2iwTr78y5hKrvntRx
	03XX9xkCV/tjtONQHnr+U7tPjcrQKpPbKGIXWM/LfibhLQ2ITEX8zN8uIThVveP+xJGWODdme6H
	EGGvjwsAHEZrBworTr9G8A4eJgMkSXYH94BFcLwsdqYZOJ0bG5FbJ9QIlH+36/ddpr5vqT1t432
	bHtcufk58pGRmi4KdgPFEWoGxeZuH3siQM/xdvUG+Y7bKOCOrwpD//wE6aim4xZjXu7+PbYyS4W
	o//AT0KofzO17OqG9YBsSa83/I+Mibff1X4vNdoFE7HuQkPzemBFKPLBkEvId81lnHKaaBiSj2d
	KitkVaD2AEXI9ITHD915F+zHtB3tnQAOioaXCx95Gs4A1uzO7/y62StfX33RsFXl2HzDMk9gsDU
	sfNvoRfhq14l3pBEQDnUuYJUXS1dvs6OjytsSkyiD4omyBu/nx5bu2kSWKIHpYp3YYp90C/vh7Q
	VczRKX4
X-Received: by 2002:a05:690e:190d:b0:67d:c7c7:f8f3 with SMTP id
 956f58d0204a3-680500a92c7mr493289d50.40.1796938394719; Thu, 10 Dec 2026
 13:33:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
 <I48gB0l0f3C0sd860r6CG0Siis5V0ZszVOUg4q0znwtbR7Pk-Buz9jPBGdQOhmwd4mZIQYupHO1CaQ-bhusVilz14kLx449Q7gbIQSwVMAA=@proton.me>
 <82b4b3d1a0654f0443d416ca61d479408db8af98.camel@gmail.com>
 <CABBYNZJo7F=SzTMs+fpXVsHmwNksHbM8MtvO82wZJNG-VBVGSQ@mail.gmail.com> <a77fac79ebc2f48053d3863699f09d86cc30b9c9.camel@gmail.com>
In-Reply-To: <a77fac79ebc2f48053d3863699f09d86cc30b9c9.camel@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 16:33:02 -0500
X-Gm-Features: Aa3M54pQ-Mt9k5qoi-cLBXJJRtMvqZG4ECJuBlUOYMi4F0ppx241b1_rXVPXFqo
Message-ID: <CABBYNZKqei4JQsp209L_MgqngrL1oNdSXEtwVQeWT0p1Vn=XJg@mail.gmail.com>
Subject: Re: [PATCH RFC v2] Bluetooth: Add a default CE length for LE
 connection parameters
To: Andrea Mastellone <artu72@gmail.com>
Cc: cochcoder <cochcoder@proton.me>, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrea,

On Thu, Dec 10, 2026 at 4:22=E2=80=AFPM Andrea Mastellone <artu72@gmail.com=
> wrote:
>
> Hi Luiz,
>
> On Thu, 2026-12-10 at 15:52 -0500, Luiz Augusto von Dentz wrote:
> > I'm trying to grasp what setting the CE Length means, but without the
> > controller scheduler's picture, I think this will be a trial and
> error
> > to figure out what works best with one set of devices. Then, someone
> > changes either the controller or the device and we are back to square
> > one, so we probably need to find some way to measure what would be
> the
> > optiomal CE_Length given the link conditions.
>
> For ASHA, at least, I don't think it has to be trial and error, because
> the traffic per connection event is fixed by the profile:
>
> - Each link carries one audio SDU per 20 ms interval. The 167-byte ACL
>   packet goes out as one LL PDU. With MIC and CRC, plus the
>   peripheral's reply (empty, or with credits), one exchange takes about
>   1.7-2.0 ms on LE 1M and about 1 ms on LE 2M. That is the lower bound
>   for a CE length that carries one packet per event. The 3.75 ms I used
>   also leaves room for one retransmission on 1M.
>
> - Both links of a binaural set must be served in every interval, so the
>   CE lengths of the set should add up to no more than the interval: at
>   most 10 ms each for two links at 20 ms. Android's 7.5 ms fits.

Yeah, and then the user has another peripheral like a mouse/keyboard
and this just breaks into pieces.

> So the profile can compute a sensible value from the interval, the PHY,
> the data length and the number of links in the set. A per-peer setting
> from userspace, as in Kyle's series, allows exactly that. A controller
> that ignores the hint is no worse off than with today's 0.
>
> The effect is also measurable from the host. With two links at the same
> interval, the per-link rate of Number of Completed Packets shows when
> the controller puts their events on top of each other: about 25/s
> instead of 50/s here with CE length 0. My userspace tool already uses
> that to detect the collision and re-send the update.
>
> When I test Kyle's v5, I can measure 0, 3.75 and 7.5 ms on the AX210.
> Kyle's MediaTek controller would give a second data point.
>
> Thanks,
>
> Andrea



--=20
Luiz Augusto von Dentz
