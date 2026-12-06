Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577088;
	b=W+jf5j37kwfYYMSP0oano/wDNq1P8DwZ3Y0Ph3SBfMLPTORKH17V+eECrGw4rUne3a58
	 bYAPZR9XOKe6vM29qiOvR6q2q77u/NNr67yxi7PFC2wXP+vTwA/h1V2jpRuvSHisgLNBU
	 tSxkLwcJUpxvwnyXG58SZz8v45Rs3UeSNfMoQn3bCAXAqJ5cMsteru5XzsMaEdo5fut58
	 0kwRIiWD7PD4/0NMvr4lgmZqdajT6QzLF95y60klNUFG7fNmKesmpCtJiJ+nbC04/+4SR
	 noIGDl9cICY2j7JHgPO8QoHK0Lrarc+1ZwRo5ZQvqspuXct13ZW3GWZKl5HJcEla/Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
	b=Zq7Y+jkoqNChtKiPsj7DafOp/mP99wjqSPhA68k+tdgM5JxFmVJNwa7bq8enZfJaGC+N
	 qf201DcLhlKWVbxkhOzoMSygxXpe6sv/2HTQdlnTkY7tAdfoQwCXq8tPqrq3RSmwjUpDn
	 K/BnCjrslo8NrvIP8arzrA5OqqyYEfw0YTcnPH0JYXiynK5lktCiYW51Mfh9PPALD1tmu
	 rh5gXUnMZ3iqNqn6jss8dn3bCVuAapjLP87o7FAKGml4cOdy1jnpQYYaeg3PUXE6q5euu
	 bGjvaOaJKXm1lCVdIMvMn1k7DS4xU7qA/VJqUtKjR6sa5nNO7zfxSw3ZyTtIeYIOiRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FBC606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FBC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5786589a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577086; cv=none;
        d=google.com; s=arc-20260327;
        b=FzUVQcwgfQrFb5zWQV1x5OpVUTP9Gg1vN1YGn6JVDnSk6fbnjaWoNvbigJi92rubZa
         huOdxsK9KH1P+xlH66FAP1JV27tbEQxlUA4C0ZpJdwKJTXbdehNSUcINsmxkb/zL6K+d
         PGjjigqeYmkRRdaCQ8b+HQg4ySCItktFG9lZgeh5iNxVKmBEqhUTxmUDlBjhoite8+WC
         h9j44wt3tFS83zvxvTz/fi8jR7BDMM2TbdMZhr+MRXPjHmTyqyxexuZWFac3OgTShodg
         oBD+RtsiZ11oGtr3RA8NUn0k/Fswpuaiq78AbIh23aYqgn9XuVbl0vsTObjKKngRdsTw
         oo4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        fh=lUHnHcVMbNTBS78Gi011yGz+Giq9pp3BGv2g0wEyaRs=;
        b=p05K4T0yXD/nHoSCV4ixjvR1Ec1pKWtSa4L/kv8gIhVK8/RgLQ+LlDIVGABJXRFCy0
         1I9Vt3/mQP3Y/G7vF3dlyr2f9uYU1SlQB30XWsjwW6Sf9A5d5t253jjORb2Dbg4PgBdM
         77Zv2URwIGZ5a3Rpe6jEBTG+AFEAXy36rTk7eMx0c7KxBXwEjazNkTP9XKc6cRJr4OES
         tKmuk4z58C+BjhBILLfLnO1rFAFj/MnYkz0EstYLYyg5NF6grbMG7VmwqFo4y0mVdO7y
         bJcFvS1ZjPHmM5SggCVXG0RMfZXAkXvQlNTz/4BD7V7/XHrWlcsjnnr/LHGdiBwVbyPV
         XILQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577086; x=1797181886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=dd0jjCwJc0dBSr5O9/RqadGfN4qmOf9ImCnV9DMSbjGek6SiuSIMF3xGF4a2XqPRfa
         l1wWQCig5lPD+pMQqOmvDm68huzIhsBzPezlhvRpSLyW/eQFxt4ObtoPkDEYq0ny1NVE
         Dc7Dw+pbeiQiCM8V3wGLnUvc9KF99k4k9QfG7W2xSjUkUar9+4VeJvfIaV9UvOeL9FLP
         gqpGrq5AtMe+uHNIX3yhcw1wVq49EjDiSh+1HHgqI9m3pToXZQhHMZMNuszbCIIqtxTz
         J9E9wu8ZELNLWIkTFyJ2XwTYFc2vH9s21mvPE2O/1zBWXs/WbnBAMg/tph0RqHRB1YhC
         W6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577086; x=1797181886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=MsDAzjcYOx710xBXaJ833MtQkOtxCaxSvRpG3PKMM7vYN12k9S0D65gAUhpf0+sBfY
         9fp/nvrfLUFxtIN580l0TRb0nTJaM3zVmaGwd14BUWWZmoloQgGH/izUqyNIItivXWRX
         g78hoQf+GbyirVTINR/3HoSJpJ0/wmeXw1QEMBtKuLFvE9m3FlXpw6cb4BeocbwxTNhW
         rsGZD9TMvyjbpBHCbrqv6aCknHSC6Tn/OtuWwDVLMxzZBuQZiKUlhuPUn0HqFwqeaDCY
         TCH67OAvI+d6wcgtbPT11Ie4xulb3M0QGusHb3ckEQxpm3i4DS9OmiOak7YZTfhCWybc
         3GCg==
X-Forwarded-Encrypted: i=1; AL+hErHC5TbnszBPvqFIPXhZaZ/zQNG/UUG2/ona2QkeZDnyqUfOMCZoexxFBpwMnVzd6RuDcUdbvm6Gb8Tt//s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4bcXhWKAVGfBW2gG40duXib6Uk+TFQW1sm9BrsyBQpAaWW4S1
	4lhT9z2dHtBDWAgX/uQF++q8gR8tDwAHmt/xjFdbx6gUyV2SOTcq+XVZMU+nB1lyPzM3flnlpld
	WcO2ERn9c3GWtK7lm5HKpxiEsry8sIkQ=
X-Gm-Gg: AZFdTZc0ALhv1/9kWEELVXiQc+4gy6rSC2c3bDDXbwKMa70pdEw1CbgVfOHGq9V9xPd
	U/1rRgqjBwyK5d37X5yY3rdDAxi1GNSaRLA9/zK2WcQD+wbh3Mr5nPznJCJdtrGolSuQ+afVR1/
	zQmhaBhmTSMaUzPHxM/RMaqiFUK5loz1vOw8OhRTni47EUXmJfx34JyiS3RXVcnGuiFyyoxhhSM
	E/MwOUv7PkkiBmrKmZa090hjhuRD/NMFNckiKD9e5/WuKeWDb5aX/5OizFjuCxknGkqIon1AoDC
	2KxtGJ9lvmivG4HyHcvbQP0lt9dlvFVNChC4Oi2F7sTYElY/JbeeNoseO7Tj0tk+cAplg4KM67B
	F12RNQr7kjm5SnqAm5XU6tgbWI4GH8c83gizK6Grl8XEIATvzxW98aVoqaGFtdgdwYBfgc+0=
X-Received: by 2002:a05:6402:c706:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6bc9c6bc994mr4237274a12.16.1796577086006; Sun, 06 Dec 2026
 09:11:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:11:14 +0100
X-Gm-Features: Aa3M54pltGY74ln3v9ltAyP7zN7kvqiFKu_b6MVcyL4Qkfz5NLe0dDuJclxmzzI
Message-ID: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.com>=
 wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Add transitional get_only_masks selector in file_kattr for filesystems
> > that want to advertise their read-only mask on GET but don't want to
> > receive masked requests on SET.
> >
> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr(=
)
> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, is this commit message correct?
> > This is what I understood, but I'm not 100% sure.
> >
> > I wanted to mention the actual bugs fixed, but since I haven't
> > understood them that much I didn't want to just leave the robot's
> > explanation in the commit message :D
> >
>
> It's ok that you framed it as an API patch which ovl uses, but in fact
> there are no other users in-tree at the moment, only a future one,
> so we can frame this the other way around, as a property added to
> solve an ovl problem:
>
> ovl: do not accept masked fileattr set requests
>
> ovl_fileattr_get() reports the real inode's masks as its own.
> When the upper filesystem supports masks, the VFS would send
> overlayfs masked set requests, where fa->flags only contains the
> flags selected by fsx_xflags_rw_mask.
>
> ovl_set_protattr() treats fa->flags as the full set of flags,
> so for example chattr +d on an append-only file would clear the
> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
> not catch this because the request does not select APPEND.
>
> Add a transitional get_only_masks selector, and set it in
> ovl_fileattr_get(), so the VFS converts masked set requests to
> unmasked set requests before calling ovl_fileattr_set().
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>

On second thought, after seeing your answers about failing overlayfs
tests, I think that overlayfs should not report masks at all, instead of
reporting the masks of the real inode with get_only_masks.

The masks of the real inode do not describe what overlayfs can do:
overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
does not allow changing CASEFOLD, and before copy up the masks are those
of the lower inode. This would also take care of "bug 3".

So in ovl_fileattr_get() something like:

/* overlayfs does not support fileattr masks */
fa->has_masks =3D false;
fa->fsx_xflags_rw_mask =3D 0;
fa->fsx_xflags_ro_mask =3D 0;

This should be done in the patch that introduces the vfs interface.

Then, this get_only_masks patch keeps your original v5 commit message,
without the overlayfs part. It should document the future user f2fs with a
link to explain why it was added without an existing user.

Thanks,
Amir.
