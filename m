Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532541;
	b=A9OX4B1/QqP9JfdHDGQtcQsoXh/kkG6KfNkAYP3rzfCHlmRVlLILbXYXcdMZRDVBWHxT
	 iXgwuapALcI6+B1RQ0T5NicX0sOyM6VZgCaKrRfWcyuhZn+/bUjxeFUZlAqgxsEzxXivL
	 vfxqXK7eGM08o8PpS1ghYT9T7NJYEdMvc5zHOEIBQCFqS+I3epSYZ+bCFLn7FDlI9q04I
	 0jz7NEv+R3S0YoZ9YZebfxAN5oCgvLX3H88q6R3BxS3CKVOiBDuFp8dxCG0uOMZPHVwdH
	 Efl6HmPsqXBbYesCfUc/d79aQrA833rzIi7J0+cEWv4nei3VzvNJ7z5k2QNxqJfZ4YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532541;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fvQr9QPlRrITKWbSW4PtvLVWEOfd2mrBv57gdVwPrOs=;
	b=X4FdLcjQlFvg52YnOeoeY0obO10PbQt2m7Y6AldS9iQCJj/ooJYZqlg24+k3KwXII9Fj
	 nvdULVwGdmtUMKfeUnQbvZJuYibkbcKj1UFbdQK2it3IdmNVxLCGhTbEK+rqUxIa19bfZ
	 xspakEuFERNj+kjoGscvX7ec9p8dmXMbygg3r+HQ9ZK9LYImzmGWERlbdoNXCn8ZxN6EG
	 uATj0YTsWPUxtk1wUxO4rFX4VBlVEkiTxGLF4EmLaG3/HJcWvzAnKouoIWtrvntmMnOqt
	 Vs/JVzbj//ILMOS+tTJXtt/Pk5pW5q9Qp6COJJ4gz8kJEiYyl7t+sgiyRZfU8EpONNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7Lk5New;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480D3606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7Lk5New
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D16E61F000DC
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532540;
	bh=fvQr9QPlRrITKWbSW4PtvLVWEOfd2mrBv57gdVwPrOs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=I7Lk5Newno+osBXILWX+O/ppWw1YmbJCUMJF+ymdEwpQh8mK8La9Jt9Jk1ZF/yDOV
	 z/BFzestMVCm+i3Szk559PKWzXbhrKkCAZa1ZBFb1YJ326/XbotpLmyWoDhvCGw2Aa
	 FB5nCq6+lp9sC+r2D7HhzGMFTo7OdKcIjsdILE2fP8O+2Xn639bO4qfJ78G5tglZ9W
	 Q+dWdUHM8uQG13q9Sc6cpJwg4wvRSmt6t+SWRHCWWCcrkCUS2vb9joapYWeQmxd8Bc
	 9Ouzjqa73QkX5SUli8nZ1sx3yI2eWubqMmjjOBQ754uwdWVM4kOLO/83HAWSXJwlrD
	 Cy40l/1+aZh6A==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so7275668a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:22:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErExlq3DCM0hkiS/Y+16p9swq2TIOlZC3kmR7v/aSQujerqyrkGVYYLz65BtZdEkTmRYSbz0L5eu0g+EE1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUnjAZZtNVIDhdqtaOBxi/xGTdYcHUPS1yLIMz59J/OIzNw4hZ
	0wdquZ3BimqjfjGVyDzgYGuWFWFiyc+G3Ec4fBK8txuajkv5ggSiEOIOBsa/wPSsAr0nh7q2NCF
	WAxJ9dVj5narWZS9xOhc23VSFT2l/ziU=
X-Received: by 2002:a05:6402:190b:b0:6d3:7e3a:36d with SMTP id
 4fb4d7f45d1cf-6d37e3a0f36mr10953978a12.27.1798532539486; Tue, 29 Dec 2026
 00:22:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229064602.2823059-1-wahidzk0091@gmail.com>
In-Reply-To: <20261229064602.2823059-1-wahidzk0091@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 17:22:07 +0900
X-Gmail-Original-Message-ID: <CAKYAXd965by1fQgehZc2_MMpgsyk=4oP6PkgTRmqs2EHyjsbyA@mail.gmail.com>
X-Gm-Features: Aa3M54q8ZUA_MXw6tdL1gS9khCJ4uCWibLY9ZMLFTDlWdHlYpiPdbUoJv7zq0uY
Message-ID: <CAKYAXd965by1fQgehZc2_MMpgsyk=4oP6PkgTRmqs2EHyjsbyA@mail.gmail.com>
Subject: Re: [PATCH] ntfs: free an inode's name only after it is unhashed
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 3:46=E2=80=AFPM Wahid Khan <wahidzk0091@gmail.com> =
wrote:
>
> __ntfs_clear_inode() frees ni->name from ->evict_inode, while the inode
> is still hashed. A concurrent lookup of an attribute of the same base
> inode runs ntfs_test_inode() on it before it looks at I_FREEING, and
> compares the freed name:
>
>   BUG: KASAN: slab-use-after-free in ntfs_ucsncasecmp+0x188/0x1c0
>   Read of size 2 at addr ffff888005485c00 by task init/85
>   Call Trace:
>    ntfs_ucsncasecmp+0x188/0x1c0
>    ntfs_names_are_equal+0x68/0x140
>    ntfs_test_inode+0x410/0x530
>    find_inode+0x1b1/0x900
>    ilookup5_nowait+0x84/0xc0
>    ilookup5+0xa9/0x160
>    iget5_locked+0x33/0xa0
>    ntfs_attr_iget+0x12e/0x2e00
>    ntfs_ioctl_stream+0xeca/0x1870
>
>   Freed by task 1:
>    kfree+0x1b7/0x550
>    __ntfs_clear_inode+0x1a5/0x210
>    ntfs_evict_big_inode+0x201/0x10b0
>    evict+0x362/0xa00
>    prune_icache_sb+0x185/0x2b0
>
> An unprivileged user with write access to one file can hit this with the
> default mount options by creating and removing named streams with the
> stream ioctls while inodes are reclaimed.
>
> Free the name in ->free_inode instead, which runs after the inode is
> unhashed and an RCU grace period has passed. Set name and name_len at
> allocation, as ->free_inode also sees inodes that were never set up.
>
> On ntfs-next with KASAN a reproducer reported this 663 times in one run
> without the patch, and not at all in two runs with it (the
> ntfs_writepages() fix was also applied in those).
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Applied it to #ntfs-next.
Thanks!
