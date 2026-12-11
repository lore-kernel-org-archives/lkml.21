Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989374;
	b=W5ehNdzn8hOmGm7aeO8Ej114R5C0tw3CpK8gw2g50S75PgXdMN7p2izpAduZ9gIlqVbx
	 1SpAsKzh8zZcGo+tvdjpYQ/UsDtMIM4ZWD5iLQZeap6E1mCvXH1E5alF1FBu9pRN06cgP
	 Kz0LvF8/f5yDWWvY4iiwGragLaIUaOod9B29Fr1UpRM1L3qAb8GfW5cjmr6U/HMmtn2W2
	 atbSYZUUieDuOeMRoVfwPpzppvjYXma20LZaWVo7Pr3ncodUYjo1LyiTJTYRdo9ykhv4o
	 OfoXAXtsvQJIEAeduDwUED0ugiL6RKyxnssnYW9mJdbuga7NpEvUbSizQgALPW2nNXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989374;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2A/m4kA4XsGw1XLibu8HOSfDxYF6NJtyQgRM2aNQRw8=;
	b=o5LYqqLKitsuiJQu69rCU5nbX1qRUIP5StACuJR70M+qThUNlro1VpmRmM6SAVzmnjTa
	 RswQPTwdVPo5Sl2aMtnbHM44FgwYpcqfSLoghk3hJij8bESQQlNm6mtvLWmrqpXlJcInP
	 T7p8Vtm7ujLPCh55EeTFaBXvK2C84maJlGsArHDF7q9J33eIb+AKNQ1PjgpVn0D/sSfDM
	 FNrIN9+L/+1xgjad+QkaAuYQydPmfPifodWuzgTwMQKA0d+W9QmiArXNA3sbQcI2HhKk/
	 R0Kr6gBZGcEvg3q5Xg+4QlhNsNcovfRU8tbTG9dcbrR+utk62HdzHKjPTbOWNQFGeww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8NsMlA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107DA606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8NsMlA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53C31F00A1A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989373;
	bh=2A/m4kA4XsGw1XLibu8HOSfDxYF6NJtyQgRM2aNQRw8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=C8NsMlA48gbERioMwMGDRckbjkf2n8BT13i37t5Fc4Bt0O5pc+qsoJ3CIDTGca23+
	 YRqNAl9otofQ5s04qpZSwmHrGAIOUlYCO1arTwfnsl5NKVtAnxp6R1ODut1EG3Chux
	 vCR5XKl4r7QxwJSpUn67klBf00lNcUhysIs4Rusxs26AGoRiqLgHRHbl7/Ch0V+5Ak
	 H6GJHCsBQEID8AjdG1RdtfpRV06cMNHpmZLVPmoBS1cqoTU8waHvURqgI89VoEW/ql
	 AAQtjpGbPok8WpTShLinnB6zNPpQ5sfcMhUXrHZghFDT9vrxfCKByOwgbPS3i6m5zv
	 y3a5vInuQg5hw==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso987870a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:42:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFqN5yKrV0FY3oz5VkaBwGqmIOUcWRXEt6YZelnKRvoG5aGv0LhhyojEGwTmaZoBqvUwvo2qUd0xa50ivo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4RFN1ecZbmJghnNdx6RnVR+aYqqVB+WGrpkPGPpO+pJ2OBaZ7
	po+yy3vwCU/lgVYvyTNHQt/LVGMuNc4vrR4/CV19jaUPPxlTVg1RFZhHDMRq0dCUQ+Qy6e62YN6
	bHmLSynWnix63F5qaA4wfUGw1KCyVr84=
X-Received: by 2002:a05:6402:1e92:b0:6b5:8695:f838 with SMTP id
 4fb4d7f45d1cf-6c16d65458amr1432825a12.39.1796989372526; Fri, 11 Dec 2026
 03:42:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
In-Reply-To: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 11 Dec 2026 20:42:40 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9E5gkf=SkrGrsffpz9OcPZe-xqXuMSuXD9qAKyujjrzQ@mail.gmail.com>
X-Gm-Features: Aa3M54rI5I_3xyJ4BLkjvfnurpAcrlPxv2sxQwZxEWu7DwgTpv37X0ESmajBSAg
Message-ID: <CAKYAXd9E5gkf=SkrGrsffpz9OcPZe-xqXuMSuXD9qAKyujjrzQ@mail.gmail.com>
Subject: Re: [PATCH] ntfs: rename the extent inode slab cache
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:49=E2=80=AFAM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> From: Ernest Borowski <ernest.borowski.git@proton.me>
>
> ntfs3 has created a slab cache named "ntfs_inode_cache" since
> it was merged in v5.15. This driver creates a cache with the same name
> for its extent inodes. Kconfig allows both drivers at the same time
> (ntfs built in or as a module, ntfs3 as a module). When both are loaded
> on a kernel with CONFIG_DEBUG_VM, the one that creates its cache second
> triggers this warning, added by commit 4c39529663b9 ("slab: Warn
> on duplicate cache names when DEBUG_VM=3Dy"):
>
>   kmem_cache of name 'ntfs_inode_cache' already exists
>   WARNING: mm/slab_common.c:111 at __kmem_cache_create_args+0xb0/0x410
>
> The cache is still created, but /proc/slabinfo and slabtop then show two
> caches with the same name, even without CONFIG_DEBUG_VM. The classic
> driver used this name too, but the warning came in v6.12, after
> the driver was removed in v6.9, so it only appears now that the driver
> is back.
>
> Rename the cache to "ntfs_extent_inode_cache", after what it holds. Only
> ntfs_alloc_extent_inode() allocates from it, and inodes for the VFS come
> from ntfs_big_inode_cache. ntfs3's name is left alone because it has
> been visible to users for years.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Applied it to #ntfs-next.
Thanks!
