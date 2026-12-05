Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503319;
	b=Dm8UqxvjhMoi5HVNZbD+3Js+3z0nTdFMihGl3b6Yv7dDbH7OTj1GyRwpv+ZoCPVpJU9W
	 O2C6Z3ITVdE3NCk1dvrqsiqUv/E5WLKr449bDwoi+bi5d2w7u8IEPEOus7Y1+5je8TJ6b
	 7tkVHS2kPVgLMnut2U4x+1DgEjeCcc4jiWbKncqe8PwDbSQZpWrbsOrMgOj6GYNGOI9X6
	 7yKJTGTWVIrW+dTYSftxyI/kcwS7SutcA1YjtufqaSkE5pN3a4ZwimgejtqFm21akGD3T
	 fMIJdiBbWb8JiEgRMZFH2jISlo9PDuEvFP3J1NZWg2O2DaGiCgbW2p1qw7MqtfNuvnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
	b=Rh/85N0Llr1FCc+TFJh6bQZw8ETmIBsmgQV3/WtbCZjZlcSjO04MbGkrBeiNobArhxR+
	 lD9snO/DmLVnkWxQ8NDa5Ly2koRz6aFNUsao5UuzXNQpm6nm+Whhku8WIyzihgnnttLOF
	 851v3ICbpZq/XV6nWCSUQ4zSH2X1LRPMeBrB6JeliRbo0Rc8fRYjuZGUIcb/LXQHQqyHS
	 KOH1UQ6HOhYuEr134BY2TkQu9WEBJxtBGXZXb499X7TgXBTS+1tVg1iRtr19JNOm+Jmdg
	 8iK3j2G9IHvhkLEGwUe2BoRYiXVo+Bex2mrxPdz9isrmUd8Nutt9JwzqhUJiEje2BsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE6E606A332
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE6E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2281908a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 12:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503317; cv=none;
        d=google.com; s=arc-20260327;
        b=JfqG4zEY2kl6uG19SKrYzWgUjklTftKGu+sD7iZG92IOVD9jnlCXDvCDYLSf7Erx/k
         tzIIkGwa4x0PUZMT2W2r3NOy+HV62CW4chHTDD0O+Bb4CC+/rpf8hrAm3QLISRKQxpYk
         FHYproK5iQNVjO+FfiMfGpdEgRydAyBZ7pt5n+DEXdvLW8REbO7OeQ2sSk7SpAiliY5g
         PlxCaqt3MWQhucPZM6jAJY6B5trvjaXF8PmAnzbaFFCK6m45Bhgh7VeGPAuTAYuvYI2P
         Xh4qkQEoz/29BXlVxecOqwy8x9SldYUpfC6ma0uuZll6VinOU7o4IcdBurjn53DBmXRV
         U84g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        fh=AZpZ2ls8nHouwqk2j+GV/iHlaFp1dCwZdD3r39JDj3U=;
        b=p8COoyCmHn6WWn4tKabLZDiHjrfeyTZw125xEZ8RlSfpdoRRYy4z4ORaAutiekcJk5
         GwpKVMbJ7i72Ya13XJ77hHo80CLEKLjuwYKE1hxmk5vNsgfh+rmTTIZCRvXd2wMswbrQ
         +eTKIDHJHkf1DDM08wvHBVJD6bbPQicfIUxLQRAFD3Mvkmvmutsm3gBp4gutvIF8Enl7
         nlMcY7vCM/wMyQpHAhGbrCFgaipaBaWngjn0v7x/fg3ZScqJ+7nTaFl47mRk6859J9CG
         CECjJ9KVaAAuvVNkLdZRIp64dtS9k1UhfIKg3Hf64Qtowhei/WAAYwrY9ClQ7PFg/9Tg
         FLNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503317; x=1797108117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=rX396U7IYN5V2yRUNj9egh/Ln28U3+oqet4pos/qMAd+nSDk3U8zIZYh1InihbkAl/
         ET7DNm9AJS8CM6FS1d+kn0AlT8TyyJnSyvBC0fk1teQWt+/R8mbaTA4G+N29AEQHtvve
         uYXj4UwWuTD2S9/ideZsKw/Pn4H6HNLnIe4LgokziKCqRKknINst1t9Inj9yNiZiMXog
         hRkrk652LGeFwxL7EVVQmmOIr2glM/sGeyud4QbSO4zk4oi3LVcNxydxlqwGXisTUzvt
         mUIVf8oWdGwVw0DeAJ7rSpZhER2kCiuTWI7etXHiseARi/2acC/Drt5jSS4EkCC1+M+6
         XUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503317; x=1797108117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=DYDMOpVR4j2keG2nk8tVbg10DvPfIZOuRj6D1qYKgyWMe0x047eVhTk30fV1OhBKDn
         F9/2ZkQ/+PKbCC0k/43FFxkAGO47NbQzCo3fY36w74c3LHxF2rf2cQrTyrqneGQfJXId
         D5gKid9AwUgWiJv4+aneLWciEb8xIHAigFq3RKOhe4Y5MUAA2wChRYEAxo+Y2NxdEa+K
         bRqWVX0Xlj4m4Z+zeLwjWxXmfPVZIhvyX37NMZbxeNEXEWAnyG9DxI08k+w9sV0WGDbS
         FEzT99asSgtDLbUUh5LUjjYmEeeN5FVcWbbyeKfHsRIexrClaCDiFIfXs4gU7utTw316
         0Aqw==
X-Forwarded-Encrypted: i=1; AL+hErEmuj4Y86uxWNwlf1/7xmMtTg4nvleoDDuLPkF0jYNaBPNZKIW4XRHFCee1JUHVysYnZ7+3GvT7DjZ1phA=@vger.kernel.org
X-Gm-Message-State: AB4q+uESaTobmIJD06Y6ox6ku6ONOWPkyt3G6dBwvJt9mPMNYYNc17ml
	sojsoi0UaeXDhtiHhfDn/dEN5/BhO+81l0+Dz9u8LKiMivuNeU+TqerELzJMOjz5ENerTOUPD6v
	bzEUKFa13WIgfczUIYdl0SOctoXBKQlE=
X-Gm-Gg: AZFdTZehi0gPgyaGmaakTYfPPrTaxCUTX9uWx5xHLc+fR0GCxpeTE//BwRAD9wvnf9L
	xR4UguTB7Vs4BlwOYpBqlOJjcRiPehozlH4WofqEYM8ygwu96aD59I/gwUZVHOoVF9nHaPQraDV
	6vpYkDbbVIFhywwW7yRA/e6SDQAQbWyzKcl0JkjbnaxuJL+IX10BXJwCgCyoMnc4H/LrfZ5aagb
	p8WIj75rxyyh0EAfvvFheKB8Vzi0OE0h3K+tsSmFVrGlnYnToH3gUNj0DOeiWWfxbOyXp09yYpR
	dARgw3mh0FxJsxZFD0sfXL/ijJJqFQ5o5WX9lTWEgkuBlXGjr9Iz+7n9tNUIj6c1jNh1K0rv8UU
	9k/gQOmnkpl9RFlaVnPFGJnlm96jisoqPI3zOLnTUQwCoGj3vAZt/6FST1Zy2awmW7qzITQ==
X-Received: by 2002:a05:6402:3716:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5b9cmr2918548a12.5.1796503317007; Sat, 05 Dec 2026
 12:41:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
 <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:41:43 +0100
X-Gm-Features: Aa3M54oC0bp3nW6ovV_11FtQqC45XkPhVG6lASjgDgRWv8WqUnRdcWwObSa04q8
Message-ID: <CAOQ4uxh6acj7fs+Hjb_WqgUokLigjc8cveyE=NtFWgweBuB-wQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Sat, Dec 5, 2026 at 9:21=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> > fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> > advertise them too, in preparation for upgrading ntfs to the masks
> > API ([1] and newer versions).
> >
> > Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> > filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> > following the FS_XFLAG_CASEFOLD example.
> >
> > Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> > FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> > FSX_COMMON, following the FS_XFLAG_VERITY example.
> >
> > Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> > VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> > ntfs sees this as a change on already compressed or encrypted files and
> > rejects the operation. Fix this by checking for fa->flags_valid.
> >
> > Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.c=
om/ [1]
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, I kept your RVB since I just copy pasted your change, but tell me
> > if I should've dropped it.
>
> It's fine

Only the fs,ntfs: change it to fs: please

Thanks,
Amir.
