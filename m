Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797714338;
	b=qrHjHZ9pFJytkrAcL2ld//tar59M7uWXyaTtaQcmpEMRxakODEH5Ekq7YywwwLCqAQZJ
	 3XYcM4piKh+9bbdfds4pYdWIr4CFdZnv23GlpAnmnyC9tk5qmy7hWbtTveq303WLpwAAt
	 mzuOYnBwLl245oPERaCGFIDxibwCuvxPb+oIXlYlgUzCqAXoxdcSLxNWB35EK5Pi6jY71
	 wZKIMxME+pO+OnQiMxoVyLK4flkgvio73kI4UGKoOBrg4dsKekbGAG07LE6kHa7ONVrU4
	 cOLTcy5RO0s6FLYs4OGIW21h3p7fGQ2w7n9CGrlojMbKkLNr9kJyrdqyoAwEhx87qmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
	b=Q0bdqNh9LSS3Iipj2zz4uz244F39udH29rKGu0/exwhYGGs9bBT2+nOQV1XtHkOB4T59
	 fTKKTVASGPBWNXcfuGOI/h/z8tJx3qsHQ7BJkG5XnLv2iW+FPUbcPDFy81edL3TK0A06E
	 e4nn4AKbqY3iOtrx9AyIOEvrxRLMK9dtKqTXhgmZ/0dCDYOIP5FXGYNAZfBgdfZTIH+lO
	 0yT8/4bQ4vo79Yn+UB6DeoqGgggc3VpXDiiO428DSDCw1Zkr4bxq2mdtWZR87zeBTpbwO
	 9Xf5hwvr1dPJxQZj3NSQTAhbz6oetoSGEI9FyTVUpifG4DXYYjKduD7HvDO+zPE2WQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjT39vjv;
	arc=fail smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0921606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0921606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjT39vjv
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so4175979a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:05:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797714336; cv=none;
        d=google.com; s=arc-20260327;
        b=mZUJfAUfE9dBlMM4lUtF3qN66HFeV0Gj+x3Lb8O7PMb4iZaGM84kb+LLOHwCkRV7mU
         oq7UAxYTmvMhCjoJeNOlek3xEV/TmEXt7VkP4rMGM5enxHILrcIFfBVRsdIGhCaUrWYS
         MXLCQ9Tn9JAJrySRDAo5vmwsxoJsxkNOVAI+/Nn78cWwE2gA9ybX4zzYZnzNpjJTrYMq
         yG0s2+xSEU8E63Ury1KLJLf76B/YvdlMaIe8uH5WY8HIm/aB+qKwZbWzWaycTLQmILSV
         1FLSDiXrURMHTA5lT2I7EQvf7sJHPgP14HDgjgKT1hnd5OalYydZYRx2/BNU3XHMdX+Y
         lOyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        fh=Q+CYPZSuF+B0eM4L4xdTx6T3KOXOVysXyweLR+V71h0=;
        b=HmNTtxO9SKDU+HkoC/ilR1Xzm3BnQNVbKRlWrwgAwEDXD51tP+EVZyEC9xtR8MjPAB
         cWaYyr62FFe0o8ZwibW7FJcoER7swmKQXe6gRaarWr6PbOg/rPFS583TeTAZNaZgIyvE
         38btz+TITT4C7TTN4eEioqT+0Z4MBgeMVRK6/1n5EaxjPPe2w4hI8OSUiPclG64m2u8+
         CzJ0Tbh+XR0w1pSlQzg/8Be2UfYHoiJuHdaauW3CHXV9NPq1XlmF515D6Dj34DPtuDim
         BJQ95zGAfoiVi8b6P9Dn20MOujCsLs71vBx/NsODBYzVaMw2opZIH+uSDhKumvsIUP/8
         jKzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797714336; x=1798319136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=NjT39vjvNX1xzuPEiWIsz5cQu44y7/g0zn2zwABMEgo4J2cOEOvHrGz22o2l4Epnm0
         J0XtVwY1aMW8LoyIhszwv2pJCRKWbWELzOrzl8F+Eykiy75BH+AxRo+UnsDdfVS4pDse
         ct1KpC2n0ly2MF99h4A9TUZrcpXgJ6MlaGP8AMjKZ6A2dw7wtHG7Ix3MoLlvYGiL6+Zo
         0HKe9Pi9rJZMmBJSHhcH2yPjsh6b4tgtm0wQbFBXr9EP+TOMDFLbPVODgk/1ULYwdoF3
         sGPPx3kczKRDxl/2ekAtqKNbwYm7RpHwkfVERCrHHKQO/ZERjq4vtsHvXs4tOOId9wUR
         hUTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797714336; x=1798319136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=GMahFUNjl0X0hz5Vlg6YTWixX2G/H03+z4BCu9W7MSfJhMo1CFk2olCLcv7u2vPX/J
         weQ1EFyxfWD2PcFelNNFyhIIEmhL7a7sNIpqcIfd094z4nnelQQFsLDB1m91aYwgZnov
         xEifyFspcYHVifQrt3j+HnIcFabOFX9kVonEjCmTqTBAcK7zlbZUpoebVnVNYyBB7X0e
         f5wuMnOSEen0dWU4F4U2TdSzbO9FB7SqpHDmH3HsZaK3o/RipOkyHcdLZxag2UlKmyRC
         QPU+EY5Ur6MNfDmJUQH69Ev+FnqOPy5tWqFJTcsYp0U9VjFTiRzZR1c8vgVHpjepvCpb
         U2tg==
X-Forwarded-Encrypted: i=1; AL+hErFdsENYu8J7IwBla2vLvDxSi0pHPUmdRjB8zHtRcUxxRXq0L7WXqNSesOD7GLatQrBszBfirtKx8aNUd3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIw8lQ7bavmHyYE8KA1bcOAvRosEktzRXDbyr1jL+7m/ctz0Br
	cmXCe/9c9Qt0vSfSsJ6Jxsy+XqUM/lgGsGSpsQJooCC+KIWIzh/OvXr5YVOsFxnXZh+G+iut7t0
	Tmu5jr8uCe5rlxKUVYkuzq1FOQS8LRoc=
X-Gm-Gg: AZFdTZdFtam0dTXp3IP/QZkO3nXbFm/OJ1cnXvhdhJ1BIN6fNhTmvMoIN9qM8ruX5YF
	d3huPBvGkAeVCbOGZm8pbx5vx4/iGhT3YXiUZdo/GXyDYopY9dZ0ck1vf7N/t4yKsPQDsIyG5x2
	ssTjTUwvMUoKcos9AFDW1dwl3yLEPiwGeglH2Gsmph4LIBKLOvLr/O/w0K7y1XSjP61D6fCpL/x
	3SFFWFs2KfhF/jl1LucBHwXlrPZGQoBuUSlrUqQ2oiAOTwkwQWJCTEaqaEvK5yYvM96iqaHD3hr
	xbcVcm0EwNg+I+ntYNe6mRvfen+mqjUz6JB+Fzskv/LHLSLIGjeGjO3p77y+52/qx+lBGfW9Tll
	XmM/YxM6QzhsEjFP2kEJzKJtt6T14eGB5XIIXi7cn5S5gozTq5kmlcXvmp8xSHUO07YkHNWcu03
	D79+Irx9muG7fTeKE=
X-Received: by 2002:a05:6402:364c:b0:6bc:ab23:9484 with SMTP id
 4fb4d7f45d1cf-6ce64494834mr1065865a12.23.1797714335874; Sat, 19 Dec 2026
 13:05:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
 <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com> <20261219042742.GB989762@ZenIV>
In-Reply-To: <20261219042742.GB989762@ZenIV>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 22:05:23 +0100
X-Gm-Features: Aa3M54pw8Ez0R9vWkx_d0hHBrjrZEfN6wXZgWuqT3kZYxxr8EfwUWrPG9YDHzwM
Message-ID: <CAOQ4uxg7jLZf2N5x3vmDXMnRZZ_V9Oe9F4GsnN5xyrvGW1ZFZw@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: imeoer@gmail.com, Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:27=E2=80=AFAM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Fri, Dec 04, 2026 at 12:53:14PM +0100, Amir Goldstein wrote:
> > > +               if (parent =3D=3D d) {
> > > +                       if (!(flags & LOOKUP_RCU))
> > > +                               dput(parent);
> > > +                       return 1;
> > > +               }
> >
> > simpler, before dget_parent()
> >
> >         /* Like the VFS, do not revalidate a root or disconnected dentr=
y */
> >         if (IS_ROOT(d))
> >             return 1;
>
> Careful - the use of IS_ROOT() is safe here, but it's not immediately obv=
ious.
> It *can* go from true to false right under you; what it can't do is the
> opposite (i.e. if it had been false, it's bloody well going to remain fal=
se
> ever after).
>
> I'd suggest adding a comment re apparent racy use, to avoid getting reade=
rs
> confused and KCSAN folks overexcited...
>
> PS: proof is based upon the following -
>         * all stores to ->d_parent are done either in __d_move() or to a =
freshly
> allocated dentry with no pointers to it existing outside of our stack fra=
me.
>         * all callers of __d_move() are under rename_lock (exclusive); an=
cestry
> of all dentries involved is stabilized by that.
>         * stores in __d_move() are downstream of the checks that would fl=
at-out
> oops if they _ever_ ran a risk of setting ->d_parent to dentry itself.  T=
he
> proof that these oopsen really can't occur involves quite a bit more than=
 that -
> call graph of d_move() is not small; said that, for "if IS_ROOT(dentry) i=
s false,
> it will never become true" that's not needed - these BUG_ON() are enough.

Already merged.
I will queue this fix:

-               /* Like the VFS, do not revalidate a root or
disconnected dentry */
+               /*
+                * Do not revalidate a disconnected dentry.  This lockless =
check
+                * is safe because a false IS_ROOT() will never become true=
.
+                */
                if (IS_ROOT(d))
                        return 1;

Thanks,
Amir.
