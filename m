Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531168;
	b=WoUD2ncih4FEjVyAYtg3/CbWFdq5sMdA178Cn4F7iLnxmIr8ui8jbJl6tEz/q5MpTob9
	 8b/htsQCux64YUzyWiVkxizxk3qaxsphKisVeA70cTqUVRK+dafA4LAz8aXXPx0uM0j1D
	 N54pLq/ezpk+j18bgaC8K9pz9GqHtGl9Lo0K2ybLq5vEkb3QnyOZIsKmdryYGjNrjQ0Nl
	 5UB42RKtxrSnNVJBaa/F6JY7rqWIGYSOrZ6xfTbUqRGsHOYaTjd2XfGwEoz53t7YPekYA
	 QtQZWKwWvmHzo5SuA34h6Xgtl35OEg2RwhUh8HJTSqYCsU4mVfFGtYYN8KAYsYi5h6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531168;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=046jFYZ/otWc7ATrqwrW0pxAH1q6RD+bMey6BjYlJ2w=;
	b=ewPVzFIErItRB7fKECNN8GR+Dv6IHvNLfZ/LYuStA8RPUyUpk+ExOQUVIvMwjN60lXpf
	 7xk0RbkYg0NHxlMtui/3H+CR9Sm8xtqZhQfLmW0Fg0U++BpAiytnlrpeb/N3/d0sQ03pn
	 QHinGT0JcfjiPITRzV/Bxigzu0juN3ugdz1g7D0hyo32VjDoWOj8eXGr6x24NrW/jQTFf
	 nQo5EW3xfYZpca1RTX7OOBBEDbGjE1qEZBhSnDgCu1XgXZM+np/8R7cCsSRyRmeT8xFM9
	 FWfu5ZtkPdzGxnXLeQfvaBd7f5PRA9St1W0AQfxtIu/4Po2mUUmEMxrDAr764RmIH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lK037Qw3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCCE606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lK037Qw3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 581181F000DC
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531168;
	bh=046jFYZ/otWc7ATrqwrW0pxAH1q6RD+bMey6BjYlJ2w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lK037Qw3FgmaPAShyXwzDAdu7Nnf4DeHkNkP1Lsfjrbks8U/GEG4KXyhfYtayxqnR
	 3iqiXWXfeZcCHW663jrz5kgij5idxBRCRpbTYgnSr5m09VGyL261fy8JYNDnkN55K6
	 lxBNIgs7zbt4rv9B0wBVdp8fFrDRkia7e7i98vCne+ampL6b86A3B7Qa38AZ/+qwim
	 McP1hOnPViRKc3dZf/LSk55OVzx8t3+OnPSWy8RcMXncI6eSZtrjOwuRNLb5+z9RYf
	 TU+jvWPXqjVmjIuD6yAzjdyRXxF3m3obyERGCO/bflGBCifVYy3EOJpYZ9HweuCpda
	 uVcACHMWFAMCw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c567aacc198so871007266b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:59:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEr6S7HaELj7MnB0dYQ5sANz+XLclR6AmitUQKzcBTre5hU7+K+Gnw7pfOFpi5P2LcqOkgKMrf0YEJ552M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6sQ+JesJ6/Lq+G26TLdztBaNgR1ROiSACmmp0LntS/XkCmSIL
	Fn2gCIOgjeWRgca+G/1kSFVnVEg4I1brQ9Uvp2juUG66iF0teLyWk9YAf1SpB5eHakyTxkJl62D
	p3bW2RxYfSgdbB8cVZNFMdIq7sEYWKpA=
X-Received: by 2002:a17:907:94c5:b0:c56:af30:98f1 with SMTP id
 a640c23a62f3a-c59ea7be98cmr1405910266b.14.1798531167053; Mon, 28 Dec 2026
 23:59:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228055344.2084116-1-wahidzk0091@gmail.com>
In-Reply-To: <20261228055344.2084116-1-wahidzk0091@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 16:59:14 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9bmVtrsUwDthOx6+c==4Dc2qUpOMs6S3D2Ot-coVh8cQ@mail.gmail.com>
X-Gm-Features: Aa3M54qLul0DXdVUyX6FNgoBk-u9mR0lqHvL3rmT2iXx4NkBt3ypdKFrKEJF0-k
Message-ID: <CAKYAXd9bmVtrsUwDthOx6+c==4Dc2qUpOMs6S3D2Ot-coVh8cQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: don't pin $DATA attribute inodes in ntfs_writepages()
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:53=E2=80=AFPM Wahid Khan <wahidzk0091@gmail.com> =
wrote:
>
> ntfs_writepages() holds an extra inode reference while it submits bios,
> so that the final iput() of an unlinked inode cannot wait for writeback
> from inside that writeback.
>
> A named stream inode is unhashed when the stream is removed. If that
> happens while the flusher writes the stream back, the iput() in
> ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
> keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
> for the writeback that this worker is running:
>
>   INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
>   Workqueue: writeback wb_workfn (flush-7:0)
>   Call Trace:
>    inode_wait_for_writeback+0x219/0x320
>    evict+0x2e1/0xa00
>    iput+0x680/0xb20
>    ntfs_writepages+0x2bf/0x350
>    do_writepages+0x234/0x560
>    __writeback_single_inode+0x128/0x1760
>    writeback_sb_inodes+0x6ce/0x18d0
>    wb_writeback+0x224/0x9c0
>    wb_workfn+0x126/0xc80
>
> The flusher never returns and later sync() calls block behind it. An
> unprivileged user with write access to one file can trigger this with the
> default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
> calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.
>
> Don't take the extra reference for $DATA attribute inodes. If the remover
> drops the last reference, evict() now waits in the remover's context and
> the flusher finishes the writeback. Base inodes and index allocation
> inodes keep the reference. A stream inode holds a reference on its base
> inode, so the base inode cannot lose its last one during stream writeback=
.
>
> Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
> minute without the patch and ran three times for 120 seconds with it, and
> once more with a 500 ms delay added after iomap_writepages(). A stress ru=
n
> mixing stream removal with create, write and unlink of plain files was
> clean. The hang also reproduces on v7.4.
>
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Applied it to #ntfs-next.
Thanks!
