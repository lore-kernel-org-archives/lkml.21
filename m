Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165118;
	b=Z3JQemchoXOV6tYEJaGD4b4h6yEwfZ/wJE96Nev9Amfo89hwdmOfuTLGsBCAupd51cK/
	 Ym/I0NSPWklCM3x1m5v1B8aX5+kj2ROXDjee72kH2dSZpnO52RdqVfxWNyc5QUc8TP996
	 9cFkzf9kEDk+YS7+FJHm022pXjhvDAmrdPQreV0KyPU7670Ratnk3GnVWfVlIgIMBufcd
	 w4hm+CbUsykZpBBX4PXzmEtQrfeCpoVYwCjQkqDQ7d/rfJR0+mQkkHPW46uozPTHLKGa8
	 /b/AeTwz6HliXRa6EhZnskqBwZzJFfdq8xS5C8pv0ujQP4ZxJ84lgQTU9fip+FyJC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=fZvP5btlcHZCTMkidjnltUANqRWVA9IZT+VfFpzajBs=;
	b=LFr/UXVLFNzvH54gkGcDQKP9FpZ3VlyiGotmxqzRRAmKS8NpmCOnvChLBhhzE5qic+lB
	 nJC7LJaL/qlDV7ORUlE0RihjJmw0zcGzSldwDibw0cRJB1BvFA39af8t3muVSF60EmyGK
	 UxseOdgGc5QLyEh6YbpBcOmBFkc+tMwrYIjXHwAAYGxybSMLoIyZOg97vWeIHuZnyTEx9
	 ldwYi+g7lnlNCeRMP3H9lqawPqQ+TPqZxWcv7jvNtGa+8S4IUsV+y1OcZHFrIaW8GXxN1
	 6HCRSRF6tYxFQN/Mb/w6rQhQM5zCKYQGrJIpm/Sj+gKbQnx8BJ/VrkFRKvB6+UHOiBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=ntJ2vrzH;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C1F606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C1F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=ntJ2vrzH
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb61185057so78167015e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796165116; x=1796769916; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fZvP5btlcHZCTMkidjnltUANqRWVA9IZT+VfFpzajBs=;
        b=ntJ2vrzHb12eomE8TweoBPvz73f210r7aewzQBFmUl+TV0T6SXFE14Z6pe9wOI2rL8
         DjUuRBYpITUBu6liDTVWD7Z62M8JcE9hLH+wXIxPlpjNZpphEqPQGHschreoebn1qCar
         lwxHXIKDqzRrWmAewYIMEYDRoXKa4DfZjm58rolRXnFdvssgWB03DQJSEu0dCl6lE0cA
         kTqT10jZXGaKHyDWeO/z46amPaGvNs0dCD3jOxa1p5dYn+F7YutWm2qKQTBsyBL1kXkg
         6Y+paHihKpAJSAoO0U+h7CqCGOXLzmY1Zg+tFADAHwIi0uTF8T46KSMwHZJdw5EA4HdZ
         fhYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165116; x=1796769916;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZvP5btlcHZCTMkidjnltUANqRWVA9IZT+VfFpzajBs=;
        b=eBAcpiBeh7Hccp55OijIM7gnJwTl321HpFEtx8UH1g+dr0Jesnfvjufpi194lwbM6o
         h7VVbK7UNWN9x8u+pjExHtebSirT8zFrvVqRUayYCziqggzlpyCNOFKwJ3qvhJC+GszL
         cRp9nKVMaPbbXUToLF4DZvH4npB4vSsllwzQpQpGr9bi4XN74c9c7tcFckri6P42lTUN
         ModUKTl5P4o6ItQUUZ6JBUZedkGPsdkYQDnC0pO6EkD3wB8aRQVhb07dVYDq5HkQqYCF
         a1+NK2/m8pA+B4FZE8kFuXMjmlPQAvdxE40AYaGVsOtkdy1HMb9VfznF58PNAoB7HBfP
         kQUA==
X-Forwarded-Encrypted: i=1; AL+hErFvz3yUPRnmwWX+DiOeVMzShbL8XKYmxQv+FlIVXIiISIrr3eacmEw9LD/HE7+4yZ0q8Wtr5mB9bW9JWAI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rKLjAGHYHw/gEXp+r3PaE6e/TPgxfs2dK0t/yEyPXFNq6CdRc
	O2mHCbuCinoKjHmE3HPZJhmdLHjbNG2ZwfQIrutb3MWrU5isytX0UUib6kFx/A8zXRg=
X-Gm-Gg: AZFdTZcd/0SoGlfkIDfsbt2sEzWOgaDmrg13j5Tj90a3K9swf+oiAAEjE/ZYakoJGyb
	C+iTEzi5aiYp9IdpMelIHTPFncx2DylKCu4/I3YFai+0PxVu54MKl70UUOkLOgfR60uTvPrpnzy
	r8QPfqR4Qw08ezVXI26mNQj6nlTlfLp6RDFPOvXfJXKl7ya9evWK+x0f+UmWNEsrSpXVpPUA6U4
	XoyRmDQ/c/poQDxHl7o3yuldYuL5Nx+EiLmI08FgzMD/ftnt5A7eL8mGaISqziN6uf8GeffUVn7
	mXjsbdcM3yK3Tv7u5cWMTzx/+kx/jbPpMa9oXGaFFGaPbHAtnZEqXNcMttQWATaUc9kGBPcuM7z
	NimZRNlMxEQglboO4AMUFO0XrE8Y3KhN7S/gj96hWqevRW6wbbH6WI2YwG3ittpFnJLfFGooMaH
	49GpNAY6o6B64V/SqtVEgn5r/Lob1qqwImXQxUHeGEkNG0MlF80tciNi97qGBwK7UnWn+a1KbGJ
	iYvsJegJ3ZVdi2vTMHdr8u5YG5iD4ZqGvd5W2pV+zKOQ6EG3qx4WF8odECN1o263Y1OD2BEhEGX
	BYHxuLmwbNoturf7QBv4MQ4ByvNG1wwpLGWPKJmkes8OOELaX8/XvUYVlEJQ4xb8QWQ8Vg==
X-Received: by 2002:a05:600c:64c8:b0:4bb:6848:d433 with SMTP id 5b1f17b1804b1-4bb8881d141mr725564475e9.26.1796165113221;
        Tue, 01 Dec 2026 14:45:13 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b2c5sm1014413825e9.5.2026.12.01.14.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:45:13 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: David Woodhouse <dwmw2@infradead.org>,
 Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>,
 syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
 Tristan Madani <tristmd@gmail.com>
Subject:
 Re: [PATCH 2/3] jffs2: clean up xattr refs in jffs2_del_ino_cache instead of
 BUG_ON
Date: Tue, 01 Dec 2026 23:45:00 +0100
Message-ID: <5hmscKuSR3ughce1aoesBg@sigma-star.at>
In-Reply-To: <20260501110246.50647-2-tristmd@gmail.com>
References:
 <20260501110246.50647-1-tristmd@gmail.com>
 <20260501110246.50647-2-tristmd@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Freitag, 1. Mai 2026 13:02 Tristan Madani wrote:
> From: Tristan Madani <tristan@talencesecurity.com>
>=20
> jffs2_del_ino_cache() triggers BUG_ON(old->xref) when an inode cache
> entry still has xattr references.  This can happen during unmount:
> generic_shutdown_super() calls evict_inodes() before put_super(), but
> jffs2_evict_inode -> jffs2_do_clear_inode -> jffs2_xattr_delete_inode
> only clears xrefs when pino_nlink =3D=3D 0.  For inodes with nlink > 0
> at unmount time, xrefs survive past eviction, and the subsequent
> jffs2_del_ino_cache() hits the BUG_ON.
>=20
> Replace the BUG_ON with a call to jffs2_xattr_free_inode(), which
> walks the xref list and frees each entry without writing delete markers
> to flash.  This is appropriate during unmount since the flash state
> will be reconstructed by the next mount scan anyway.
>=20
> jffs2_xattr_free_inode() already exists for this purpose and is used
> by jffs2_clear_xattr_subsystem() in the put_super path, but that
> runs too late -- after jffs2_del_ino_cache has already been called
> from evict_inode.
>=20
> Reported-by: syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D44664704c1494ad5f7a0
> Fixes: aa98d7cf59b5 ("[JFFS2][XATTR] XATTR support on JFFS2 (version 5)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
>  fs/jffs2/nodelist.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/jffs2/nodelist.c b/fs/jffs2/nodelist.c
> index b86c78d178c60..9af269b78b241 100644
> --- a/fs/jffs2/nodelist.c
> +++ b/fs/jffs2/nodelist.c
> @@ -459,7 +459,8 @@ void jffs2_del_ino_cache(struct jffs2_sb_info *c, str=
uct jffs2_inode_cache *old)
>  	struct jffs2_inode_cache **prev;
> =20
>  #ifdef CONFIG_JFFS2_FS_XATTR
> -	BUG_ON(old->xref);
> +	if (old->xref)
> +		jffs2_xattr_free_inode(c, old);

jffs2_del_ino_cache() can get called under a spinlock, but jffs2_xattr_free=
_inode() down's a semaphore.

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


