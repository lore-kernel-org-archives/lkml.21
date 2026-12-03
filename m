Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305763;
	b=MTKhxUjkZ7Txxh20gxAoxgxYPn6wM/foJBxCRgjQlLpWVcC9EeMnzu93zj1q8T2bimUY
	 +rdGlOfanqovXMxMHuRWTp3+cDr3NNL/Tuo7zNAeY9m1DxSiPbiOn6BUHLf6yz8e7zjSn
	 TuvLltVvwCfBv1JfB5Ot90ukdXMmSoAsgI0Q7Jqb8dDXiKek2zJ6/VQdHgU1+Lm46BrG3
	 An2bZ71DyBcB66JUd2F+dlWR/dQ5spa+UamG03zSLVd5FE0KpJ8RZuhR2W8UswE7Z6YjS
	 nuRo7AVeUdMygFsb5SP1gYPbm4lfSt5/TMQitKERmOCcBeB6igzckNL96OJN/AqSJ4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
	b=MDcrT+ulSV0gLBg5vZeXwuH189XqPHtsevS+Ucpxt5J0F5miGMlK/vRY/ViuBg8mRYF5
	 Z8g/EuV0As4Ri0Uz54HLvRYINWLisa21xHQ03Qu3FFk1WDiWn0yYAFY0GKHCM+iO5HB1O
	 syrH0q9RB/O4T/IM/mESMLEZkV3vYsyL7FYTyEC8ChJ2mmTfiqTnE+OrEvAIA/CMGAIrK
	 Zi0B1OlTL0P9As4Kp0/q3RapFCdsxe4MdrW0ubDk1emx9agtgYKJGw7PXsb3O87MhzP3h
	 433vYIJpjR6z09Hb6G7W1Gmjyfki8R1A188d4RkseQQFvgT7eY7727H7CoHYthwzmSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXTUboom;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09695606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09695606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXTUboom
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so19466459eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305762; cv=none;
        d=google.com; s=arc-20260327;
        b=esuNYkneMeNnwu4B01eze9tK4/ChiwDDooqIHQde02F3VHj8vR/D2NKoW0w6jUTs80
         KoziXEgDu7SBlP8f++2AS9idBNIBWCU8jx/w8fq9Lmn9ZDRJHfQ6gyiXd5n/fSb2AEBU
         DqREj/OhAOtSbSDgWp2JRcHExFP6WoqG4+1lHWj0ap+TB/bGyyGFBsWs3l5B6GNMPz8i
         j3orRQYIQiyX7SPPeoiOraUwj9adfBWalmTw9u2Y5DgeQ8UFcV4QUSSmkFXhfLxEtavT
         c8ozoNDmEpAVbz8UeJKZIv2mwH5aXTjCICzQpBxR7O4c/B3EVewCpR+Oqaocqw5i0DZl
         z+sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        fh=kGBvzDNvR2cljoJ5y95v8ep+45Oyxo0NOiCvx5PwLgs=;
        b=aIV5TI01eT2HWemZBxmeOgjPKsN8gOth5/2T/u174owaz+wa5SZAcGMDVQFaV0Q6Sl
         Ks32BzvviCGUEYBGIJLQrEtUqdjsPb/tLbbYM5qKzAKo+I201hfKuEZiIcIkm0qUOgkn
         f7K0nhld9eBhoTtEwQZynUecbiAN85Bh5k9e8znCxNd0MY6Kc7aF4TYvcCEJyA3uCZNG
         OZYeQnfqiw21nMsQRTEeLtxKgV7sAqAsGFYAoQp2lmxDvOXsi3/yUhD31h+b7/2DqM3t
         zK31NGP0x/86g4biV/b3Vvy8wDiJMMsyyKMpmCzmfxmDK3zNBMsiNuf6OtrOt9NtyHrD
         WxZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305762; x=1796910562; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        b=EXTUboomZktu1wLefQH3ppFkQl3ePAfIPg6V4kvngqb5QMJc/KWU8vhQ2u8Cnavcaa
         OTE5ppP39sShe80GgG9BZFg4ziidLreSQuwiEliZGhY5S9wz8XIcKR/ARWN1JYvyfKNG
         1gxt627WK5pj9tK1aHCjMdzgUX8Exr5NDO1Wx1dpmDh9MxGlRZN4EUDoB001GdeQnZMY
         EVzYwUB1RTJi6pkTDdyffqG9QHFIZiqLehj3nNv3IHpiiDCJ9noZer3bDYoeQtVPwvOb
         HxbBvHqtwVraYxwMihJZiGyT7YB5nk0CU0T2uJ1We2AeGBDQqg/drGb6wXXWcRD3e1+f
         lA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305762; x=1796910562;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        b=qMrhJ4zJPVSFqu1ApakZEbztiPfCn+4sw9A8m6OCTRLRqaBkYCv8D+neCjr/6UBYVF
         +HzuGS1kSQUBwWUr0NQ/2OjRpmn/vOpnsv93NCWobR9bygVdpNU9KJwJN0PUkQyVjbkK
         fjAvJ4epopUt3kNhvECApF9/AqjFiCFb0BxG1pa0hOsaQgP7IRmfD9XEYMg1chHkjAx1
         VqGt/TVh268ZuJbReibifTvQw1ESx7AztPyNHJpZGDIKPkkzDUiTNxSfahy93LnS2jtL
         nM8fBbyFcxbRZmbe1D6Wm34r0jdjLvQ6gPd95XcDnHsSgb9Skf1eQtUBJxXHgSGvHho4
         B48A==
X-Forwarded-Encrypted: i=1; AL+hErGoO+BqRd9NasNToRRPv3Sy6j5Vh+X877XygB64ZKvSZNZv7UXt/82JVsxpnhPrP1tTOX0/3gByPr3L68c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ukef2TF08G6id3kIhK/AiTP2D7Dq0ApEGQxGZTXzph1A3dltL
	xLQjqnFZFDF83AMRZO+nlFTaAynZGoqEpm12ErcuvAzh5G6GyWaBmJ9+fq4UPYUEYKfy4DguHwz
	Yg3lHwDQDxWVFyIdR/X5EduKCQIknbEU70Kf2KXE=
X-Gm-Gg: AZFdTZcLP9cmHh2qYeBYuMr5N6VMpA+15DLaQgANzCGLuTE6MOARLpH6tQ1wW50LPQX
	3pWJ697nMxUKkPiMSCr6L794P1A2zuZPfqU7S0kGeceDUPEpIcN0FBfJvChaZ88Q+4eY+NFO3lM
	U8+NnUb6vtFP3nx8GD3dM9Jcnq3wac/uk8Mpe+YG4PjzBC50nWnjgvhZbS3xX92wm15xvvosgPT
	mhThV7B+KrBxLqvEDC/TT5rGF2OsqBa8eF5nnggG7ooZzhUTv7CF4BwTw7DjOvJA9EAlwh/jYa/
	VqQHaLjgjMnlu7S8WXXse3yvJRvP+BG92MjwZC9lLGGWX/u4VSmEEbIQBwT0u3YCEnFLrDQCZSL
	08XbIzsK+bn7cNdu8ptNrmaL+/TMkXl2oX1Q/rWr3YXDL0m38YWD9Xowk/j1EQY8OL4/MAj+Rb9
	KMwOVALnR6sBqNHg==
X-Received: by 2002:a05:7301:240a:b0:386:de41:be4e with SMTP id
 5a478bee46e88-386de41bf8fmr23639305eec.27.1796305761941; Thu, 03 Dec 2026
 05:49:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
 <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>
 <axEJzXaPNmEYtgSG@stanley.mountain> <20261203064437.GA69004@sol> <dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
In-Reply-To: <dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
From: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Date: Thu, 3 Dec 2026 15:49:09 +0200
X-Gm-Features: Aa3M54o4OqgOgeukuVjKz1uw-JVxbKlloQTi1JEQdP-dxa8Ms8tAyI2i2LvbP6Y
Message-ID: <CACE9dm8jofM_ciQF7hyjkEBh_JECQCGVWMiNhWKGsUphsM73_Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] lib/digsig: fix some bugs in digsig
To: Mimi Zohar <zohar@us.ibm.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Andrew Morton <akpm@linux-foundation.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Nicolai Stange <nicstange@gmail.com>, Karthik Bhargavan <karthik@pereq.eu>, 
	=?UTF-8?Q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, 
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>, 
	"linux-integrity@vger.kernel.org" <linux-integrity@vger.kernel.org>, Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 14:09, Mimi Zohar <zohar@us.ibm.com> wrote:
>
> On Wed, 2026-12-02 at 22:44 -0800, Eric Biggers wrote:
> > [ +Cc linux-crypto@vger.kernel.org and linux-integrity@vger.kernel.org ]
> >
> > On Thu, Dec 03, 2026 at 09:18:53AM +0300, Dan Carpenter wrote:
> > > On Wed, Dec 02, 2026 at 12:57:16PM -0800, Andrew Morton wrote:
> > > > On Wed, 02 Dec 2026 15:20:27 +0300 Dan Carpenter <dan@pereq.eu> wrote:
> > > >
> > > > > Pereq is doing formal verification work.  These are some bugs we found.
> > > > >
> > > > > * Dereferencing an error pointer on the error path
> > > > > * Not implementing the RFC correctly
> > > > > * Allowing garbage bytes after a signature
> > > > >
> > > > > Fixing the last two bugs is just about correctness and they don't
> > > > > actually affect real life.
> > > > >
> > > > >  lib/digsig.c | 11 +++++++++++
> > > >
> > > > Thanks.
> > > >
> > > > hp2:/usr/src/mm> scripts/get_maintainer.pl -f lib/digsig.c
> > > > Andrew Morton <akpm@linux-foundation.org> (maintainer:LIBRARY CODE)
> > > > linux-kernel@vger.kernel.org (open list:LIBRARY CODE)
> > > > LIBRARY CODE status: Supported
> > > > hp2:/usr/src/mm>
> > > >
> > > > Someone please change this!!
> > >
> > > Someone needs to summon Greg.  Say his name three times.  :P
> > >
> > > Realistically, it's probably going to fall to Mimi or maybe we could put
> > > it under crypto?
> > >
> > > regards,
> > > dan carpenter
> >
> > lib/crypto/ is for standalone cryptographic algorithm implementations.
> >
> > lib/digsig.c is a high-level keyring consumer (using the keyrings
> > subsystem, which lib/crypto/ has no dependency on) that implements
> > support for the IMA/EVM-specific obsolete v1 IMA/EVM signature format,
> > hardcodes SHA-1 hashing, and uses a bespoke implementation of RSA PKCS#1
> > v1.5 on top of the MPI library.  Only that last part is a cryptographic
> > algorithm implementation (of an obsolete algorithm, of course).
> >
> > I think it should be moved to be alongside its only caller in
> > security/integrity/ and renamed to digsig_v1.c.  That would make it be
> > owned by "INTEGRITY MEASUREMENT ARCHITECTURE" in MAINTAINERS.  Likewise,
> > include/linux/digsig.h should be a local header in security/integrity/.
> > Documentation/security/digsig.rst should just be deleted, I think.
> >
> > Mimi, Roberto, Dmitry: does that sound good to you?
> >

Hi,

Sounds like a good plan to remove it...

- Dmitry

> > Note: at some point I'd like to fix the kernel's RSA code, in which case
> > digsig_v1.c would have something better to call than the MPI library.
> > But security/integrity/ is still the right place for this file.
> >
>
> Thanks, Dan, Eric.
>
> Eric, that sounds fine. At some point, the original IMA v1 signature format
> should be deprecated and removed. It played an important role at the time, but
> was replaced relatively quickly with sigv2 to support other hash algorithms.
>
> Would you be willing to review Dan's fixes?
>
> Mimi
