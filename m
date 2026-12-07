Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684336;
	b=4aOHXkRUIuuY4/+RFyFCvh7m8p2OXg4bpNKy3cjPrXRoesnfXoavk0dmOqC42h/Lyx8E
	 xl118wG1fx10A6w9Wkh9QfMRMLZtVZuFBLcmjqrFUrBThBtc6RJnyu2cqXnF5U7pIT0ok
	 9NCnOY2l0bviNLd5StBEPy5EGnklfurjoWDK1Ds1TOALEgvgyMR1E0TBzku/9BZF//Inc
	 kysWE7dpiwiS/xhqM0pT5/oeOQPoPPaA3g7fatO6rsQAY1bWfL5P2JNvRaxnA8cOEQw9Z
	 YRal0RbTDhbNKI3+tLiaAZdR0E7JCjyv20lbGmAyWqrOcp50VwDzjEq1M7cIROexTzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
	b=MIm1GCeH+sKYsWtfFdAJStTY+O5B5k5pn9vabL6dXX+Jf2TcvjydmEDOyCwIa7QVyCV7
	 CStDmTLmuDcvDuEkFjqYOBGIRz4vaDWsLelqN4XalEENCuD7ImSlmBhZD/6h6Oa7I9HEI
	 1xjJS6yztFPdr3KdDfn9zkDc1nNbU03HaE2ygYLVRinX4eoTST+ygKlX0xXI7nCduohpT
	 QvHi96FfwyeVA6eBzmHk5jdnocF8Cf3lTrq3cOHi7NKFfU2XG8zmzAyk/XZZ6XViCEPIr
	 H59LHrN0vltGUOLgMO534aeN0kU9lCB5DHuwqb80S8t3StqLbazDgIcGRF3Ee/+exFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ;
	arc=fail smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F1A606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F1A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso4230696a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:58:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684335; cv=none;
        d=google.com; s=arc-20260327;
        b=WuUiWCDv4LaUkZmoL8WC6iT/WkYSj5EfVRBFfBe7tCvNNcuvmi8ZIU4W5Yczi3vika
         dQVHpON7/TgO4YYEtNXQdqcLryI+seqaiTqOOV7iMt/0PfSfqGVZ8XGP46XlqI/BlwDi
         Hzernap7gShgCyKv2huyoS7ooT3KcY3FdCbmEGsaf0D2AxTeqtkwJozMgYH2eKOqGpWA
         /dYkpqEC04+zlkjVGluhgQSRKBDyeb7cw7Y6xkWFtMjkQrp1vXySTF1eOhrmmMwe61A2
         Up0vJsJbeK3cbnG5sn5L2OGxGMocPC0+65eggiEFnYb5bVs5VADrazPPNfqkcSHcAbUj
         CKgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        fh=yhpCXZUtBhybpSS7vBxkhyiktB43Mw2fyyqtU0fsQBw=;
        b=TV9D9spj/N+qR619aSVBaDRLe3yOOvrtWd3wEEe8RnYTIkfRPVhk8ro1oioocfSFQZ
         rHjmrzMKXAAhZyrRdo8eaOPXs4s4FNb4MeNUyQ+qynvOqwril/Li7RYWN3P7xiauRlwm
         DfguQ7svhgkbMYxQkebhWi7z+AmfszkJPKl8Y7lHPbzfNOdbrxrDfd43W3RNAURyEYLn
         Yfv6/y8aR/PmOvTCixPnQ6DW1C2dxgna/P8VqltrmCFp1dC5urF/tKiGyFh42CUc+JF8
         do+dSnxHteQSjjY1YSZMAW7vL/noKoy21xPTI9BAWn63HTwCOBQaKYKJ7BJ4jKgMjzjW
         xGAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684335; x=1797289135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=UBVHVJvQkTDbNLTW6ciKWSB9VmKcLSxwRV3dKaJIzqT3FqKGKVdYDa+IcLyunE+dA1
         DxPT1Y6LKVK5hPLNcj0RsggL+oUmoYnsYNJXS/Q4+fNFiTCrmz2qwYGwuysL2+T9D1jD
         DLONLla/YXVJGVeN5qkO/NjwqeHwHkYEeRp8hY/+9Nvw+s0o538ZsdslGFNB+mrw4nlK
         ZpQW/HI/+eu4xKT5G4/cmmz+Acd7DGCM5ASdOlp2eNVkYB3+6tRe33UICNr7shHWUOne
         TcSNXAWI15ieM9KNNdzWptAIkkl9/b+wvbQkTWMbBLbTPBjgajZ38kXwJbVfGrOU6v5I
         14Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684335; x=1797289135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=mIy0kymI4wOBNW3AzYWXsO2mn0Jr36aMemd38/SDPoyPyZgDK/JWD0djWMjnlcch7p
         f8WIgs1tBwuzZoN2vdvJ37ES1jy9X09EFRK5EjrlkuFaMGFNeVcuOhnh/eRdHV0Tdki0
         D3m7t+SWLkrdebbZK+r9+LQriFJwE9pDIfJulnFN85/YGGbFeQKFCsQQ4slMKUbtOoB4
         m8V0o7mYzYjG7jEcVrdOxX3X6xEftdj8hsLDF8on/beMiwa1hG1mxiBlBhtjv8bKMz3/
         SXJpb3ASQzvliAKu8toFwDxoAz/0aVpHx7kfkPcrwwFbsXxrzpv99+HD1VdHgrGXRBr2
         z47Q==
X-Forwarded-Encrypted: i=1; AL+hErF3TmvRd5VjAgeXC1DiYMOeOl4DQfjKSio5O1z63hWa4lSleYU1zdcAHxTWQPT+lZCE0XZWzLp+zVVZLPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+D7C2idRzpc6TYhU+9rgPVz58NqSeidhl4Op421HNL+hyqojg
	FurRrOPSG8SbFMZfQ8nBBUMD8M8DysuMYSi2tDI/Khj0+zStqdGlA6Bx1FwN4LKwfn62rFfw41m
	fyl/vrokeVnxLOABc2aZJvipynfMuTuU=
X-Gm-Gg: AZFdTZdead4jlrgYoKLZfvLz2HGAiv6rgcpogThCPvRqiC7C59pdvS1bCZz43658yFS
	rlvL3rJnY5HEZNiZsgyKoVcX9c2twpMPBC5c0fTy1tdgcLpHovphOZ9Np7DiWVcCLdgq7mGjwWx
	H4YReubQ0eaHV8NwzV8zDY6RG/E+UBhT89RStHLsXkq7b2FuxLTL3g0qAOaZSwLJDXqVXm+aQbZ
	xrfczNo8bbL2l15bekLLgFsH6xVi6hWm61QEPv1HjmXIE9maon9kxmb20RV8IjHfAzkBRsOarRs
	XO8HtMtXGwLmeXhnVfbbQ7CYAjkYxDxa47QYh1ZSQltGoG6ca9KmRBD8NvgZukRnj9RmwW7S8sp
	K1bu2Eyw7Rij+atiZFr7jhxW7tezHZK7ZFuDXLP+WSLFqM6gJ3AJ7cWKWHj3xRs5Pg8SAoQ==
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr6830383a12.38.1796684334319; Mon, 07 Dec 2026
 14:58:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 23:58:42 +0100
X-Gm-Features: Aa3M54oANVqKwkJCPLy1rTUUK1Zn1a76EnfhQKuevBh3L_Rik8WHgOTuqjOSVwQ
Message-ID: <CAOQ4uxhUFZXKFn+OY6m__D9_dMxpW3Wn25Zh3Anp_4673ar0fw@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: Eric Biggers <ebiggers@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, "Theodore Y . Ts'o" <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Andrey Albershteyn <aalbersh@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> > _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?

It is not really "another" way, it's more like a different API revision.

We created the fileattr vfs api and later the syscalls for standardization =
of
features that different file systems used in various different ways.
This is one more step in that journey and it came from a need that
could not be catered with the existing API.

Thanks,
Amir.
