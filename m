Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923518;
	b=oNGdZcUeaI8gJ0BVHTRHHBZs2hij85f7plyIIapujOmHDzY0jRYope47zrBFsrGJFojW
	 PFSPbAw2fCBmwglZEbzX/1gSoIzino6qEpe77idJAJ/X/1vtrpYxCmhWnRJdgwYDN4ZKE
	 Pnua+6hDQF+8lIt5+WuSj7MnMZOxZXt1tyHHdQlli4x9IdVRzhs0ZrOpL0i0RmKZuGyep
	 PTocbyc6tShk12hYchtsY8upe57vJzb3kB+zM3O485cHh4B8nieA50brPWJ8fa94GIqzk
	 P1lC4W215gHslyDbSKqWGcDYeQnK3Qhr33MBsopAg6Mruy+uZG13ctwMs439WTILw2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
	b=RCTHv5utxpO7ymG3T8oMfrNPx5XTHcCZPjZCAKJ5c1YXEqgE9LLupcsMLC1mINgO4nPd
	 B1BURT8Gd0Eu5ToP4boEg1YZkszE2CotfvQ9Xg4Vk6ozoZ/iQfdsA6KXcon/psKoqKAVs
	 g+o2TelgpqssDQDxSBAI430l8+0X3ysw+1Kd/+9klCs7V7J7cpfXh3eTyYwOSAiAnWWFt
	 AwxlnuAr2Gh4howDybj37qRvh8YcTA2eOqrW94tsvg1Kht2Li5655L+NawRhqIsR9sBf+
	 ES7j0L/v51hn9xZ8nUgPmDoGJk25R4ZgXfTe3RbnEo+uDbVickOXGZvEc6OCAsbvzZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GT/E3zSE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4791606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4791606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT/E3zSE
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-7f421638271so13468a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:25:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923516; cv=none;
        d=google.com; s=arc-20260327;
        b=LYoP7xGJixYdX9BsytM/xjP+A6r2BldFVy0dutHh1HYq6Pm9An9h94259yNlVi6WOJ
         rPCMBLlouCwhIc9dbWat8yH1Yki10ks0rQoak3YDyWVr/EuCQwQXX9pORZARZm1fpndq
         IFAAKI7piI02BnexDURMZ37HmeYXVdJM8zE3xIRG+hVseF+CTxn2WRxBwBVZC19kJ9d0
         67CAu/f9xNdV8bNQp6hCTQKeCWZ4gqqn9GUH4uDJella9aEkT3WCTtht2XNkMqz/GNgP
         SLbSP4LILJbGl6hTGHK+sl3fvQCTYI0HcDcbJMl2i3L0naBrI93+zv5cBm/gOAQZD/n+
         Uh6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
        fh=q55btu/59aYw+y0tl9Nn+yyMlYDTWxJy9uOdVg2YZvM=;
        b=nPk1Tarx7aHv95IylrWik7I7L05O7KtEYR71eJ1kqQh01DICZJIHnwVKGD7DRVg/oG
         MDFHwsVTP+wNishsV1ViSFbnVTq7Yu4yEHYF47n10FwTVm+dYXhWLzLqVkSl8lIAugLR
         rsUG1GG7VI09k6E5o3689yVyDffbyg0st5Lt2NGoaFRzxHwLAaLGPtkh/tUHT6CKMA8l
         iRjoHHkdP3y0RcaP9+ihN3pvuCTFCwGTzX9B4I7rX09JHo1QG60SdhQfaDzg7nJJ5j3+
         KzZNrkD2zZLvOL5aKqBIxSVrnbbb05MOX7YyBbWOsBDiVMmIBDK6TyylMqiBqzDdb1Tf
         EnNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923516; x=1797528316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
        b=GT/E3zSERkIYJat6Beysq56jL8rdjnBCM4ubZO+G/nVJqVeE3z5+04v/ChM17CAI7B
         9qt7TL+TzDn+8b9qDf/4S6YiP/ECc2+KeK30vBboRGR0jGyuXWI25E9u+KLIQd0lX6wp
         hwkNyLIuEGLRTkpw++tyOEvAjYrY5baVFJ9JUBV9s+t4pzO6UpPzmyQVotqyLZ1SW5is
         X9gdCZE8+3KxqgnrtAqZCQWjYDXCyUH6KRDl5r/d0Bo6U2uFUA0eyl1/ZWuapp5C6uWM
         pZIzmfagUwUQUldqqOS2O4h7e373G5XwygOK3YecPhUAHAL54BNFj2k2cVhZUGTZVy2x
         yJ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923516; x=1797528316;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
        b=cCUjYKv9M5h3v33IXqHJehSCRXlnMgPxMlD/BNYVFnPgMggijc9XwAoHGR1jqToltY
         e0t8vlAJYwkpfMREwIxLW3crIg3G9hVsZSRVyyWBtznG5fK89rxa8TWZS0TsKvGMsKHL
         RH/0CO4zbdk1O+nxZXDV6RtxlL2c3SA5O6ur8ILmng1bOGc5ale2Bm6KFuPWYYsJPhFR
         Cnqz8/Pfd1sz5sb932EGF7/Eobi5rLlyFLCQ4z/IJpgsdk2JvIYtVFVxkT7qZ/1FYcoF
         cLw9OAFvD2bVHtSM+816wTINc0x33P903H5Jcg7iQXovNSDu3Iap4Fpk5HEWkkwc/PiT
         wveA==
X-Forwarded-Encrypted: i=1; AL+hErH6R50eiGUvbtCHoXiPsJZIGfpB4lxj0hTOFE1keOeWN7rYMS5PfiIlOpIcNS0GdtJubBQ4zMjj79Q6q+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M990Pt6brXulJjmszoJwTFJzGMaAnvZT2bBFtvx+WKaROxDef
	sr/sofNI1E1TZdPlONITWgkcjYQ7AyU11aRouszk8oqrHFPA8lceiMr3PiKiD7TsvSvUp3xJYfW
	yfiBty1L0WWQv7oqeBbnU2a9qHRITxqE=
X-Gm-Gg: AZFdTZfSJ8WHD4of6Ua54qzLPklIt9MGlIRQ7NihgQfLJvDE+Y9SIYp56XJ5f6ayLqD
	ECtTD9yIVtv7uWg0ilAvbJZqpGwtF8Dj1YqqTX0uRN+idJdWa3iYU9Eu3NPoCpDk4cXm8Gxs/2t
	3mJJir6Yk7MzDG69eXCFbxZjYm3+3Na/dTjcG8EWuBC0NtKe/ppwEjCAMmXq2zfdeyiuoufBp3V
	1/VBcsKEqg24pg6zI1mdlNDCzlDERSX17W1nUp1dxAXo2BsxQoEzucDnF4hvipwLyLwjOiluanC
	uQcm50SR7pPFgL3nc7wTiN2wIlk6pEqfF8hpZGZuImJuJ2jtfoKGX3M/YXvTNhpuisV9Mp3J/S4
	U16iZgAD5AIdV+jqn+zpX1Xh8MfwnqfR4s2K3Xs7TJDrXVeJSlBo6wDrsIKyW8pxdDGtAd7t35B
	8Gwuoa+9Lh4Niov+e6r+KsgO2PurXZJUJ7jXN0bCkvXOC6YKCBBnCgDuAofx4=
X-Received: by 2002:a05:6820:c0c3:20b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71c30a1e05bmr4767562eaf.0.1796923516339; Thu, 10 Dec 2026
 09:25:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axq3MliwtNjjHPNt@sirena.org.uk> <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk> <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
In-Reply-To: <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 10 Dec 2026 12:25:03 -0500
X-Gm-Features: Aa3M54q5_mcZkTZVzqof-k1n9lGedEVMaRn7vtlbmAtiGpolkkYanproAtbVpfY
Message-ID: <CADnq5_MUUXRSkN_BbG=xa=Mdq7SvE5HmRc1oK6Avn5LmNcwYdw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
To: Danilo Krummrich <dakr@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, 
	Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, Dave Airlie <airlied@redhat.com>, 
	DRI <dri-devel@lists.freedesktop.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Pengpeng Hou <hppiscas@163.com>, 
	Alex Deucher <alexander.deucher@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+ Harry, Leo

On Thu, Dec 10, 2026 at 10:51=E2=80=AFAM Danilo Krummrich <dakr@kernel.org>=
 wrote:
>
> (Cc: Alex)
>
> On Thu Dec 10, 2026 at 3:56 PM CET, Mark Brown wrote:
> > On Thu, Dec 10, 2026 at 03:51:17PM +0100, Raphael Gallais-Pou wrote:
> >> On 12/10/26 15:29, Mark Brown wrote:
> >
> >> > from the drm-tip tree.  This went wose than I'd hoped, I think I mig=
ht
> >> > merge drm-tip before drm tomorrow, that seems more likely to DTRT.
> >
> >> I'm truly sorry for this trouble.
> >> I don't recall having merge conflict when I push onto drm-misc-fixes e=
arlier
> >> this week, which is odd considering your conflict.
> >
> >> If there anything that I can do to help ?
> >
> > This should all be sorted out by the transition to the drm-tip tree onc=
e
> > that's completed I think, it just looks like a typical noisy DRM confli=
ct.
>
> Ok, so this is an interesting one. In your previous reply [1] in the othe=
r
> thread you mentioned:
>
>         drm-tip is actually just after drm currently but I expect it'll w=
ork out
>         until drm gets dropped.
>
> Considering this, I can reconstruct this conflict.  The actual conflict i=
s
> between drm-fixes and drm.  drm-tip already has a resolution for this.
>
> Now, since you merge drm-tip *after* drm, you already have your own resol=
ution
> of the conflict, and since your resolution and the resolution in drm-tip =
differ,
> you get this conflict.
>
> If you move drm-tip before drm (or just remove drm; Dave please ACK) you
> shouldn't see any conflict for this at all.
>
> That said, I'm not entirely sure the resolution in drm-tip is correct.
>
> @Alex: To me it looks like Mark's resolution is correct, can you please d=
ouble
> check the resolution in drm-tip? If I got this right, it should be commit
> dab95b94f727 ("2026y-11m-25d-14h-36m-36s UTC: drm-tip rerere cache update=
") that
> carries your resolution.

I don't recall running into this myself, but I went ahead and reverted
that and redid the resolution.  Seems correct.

Alex

>
> Thanks,
> Danilo
>
> [1] https://lore.kernel.org/dri-devel/2f2a886e-4d28-40ee-aa21-163425a73bb=
9@sirena.org.uk/
