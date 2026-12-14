Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271289;
	b=MCTjYjS1yzWAibMgK8GKqsHHuJQaq9MyFYXZnpR+WGC9pK41g8qKIFtUj00b8TjMUz6v
	 7kBb/p2/xwaS1BLk4kubgVH5zPvRJd7Mpa41Gq4nOXHdG8iqT2b5KTKvPHlzFTmbKtFka
	 8wyiKFTCgaRTZ+dzdSbXpCQPURpvznlZPffJ78uXm4Ny9WCFoS4pPKV06bc8mbibLdZvm
	 iklnIWCbZjze/sg/54PE8m531CbN4vA1uCAK2DiRndYYEoQANnn7ksxzPG13YdzB8O6rC
	 pS6/EwF2KpqWxU468z3hZPNdSwwcpG18OfDwYbpOIijgSKLKt8HsMlh1hKMt0+FGrjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NCoxf/M+cjqbpVaM7lSnr51rtirY/c/gg8a+/6YIUHo=;
	b=us48haaivyJTLCEBI0swsJXFuG+391YpL6jWmblHswCeAxOVJXpxibzGyX1KKoiPFrnC
	 zhYRf6JRo0immy/kW4TxRpf2P/1Z0DqMLR/yZObX7P+TCf0Ej0nPRfgmcyw1tVxZO+ZBX
	 h63fEUInnb5QjWCeSYkfCLLUpNxQMVyIWPSAG+ZCRNDhN1TYXf6HtdK152kTEttGCJQB8
	 nLdu4K+Xcmz45hldh779CWbJl+lW3xhHF3kbA3jiaqPWp0tGauYejhuTj3DBX8DAx9RML
	 JWDm9UWLiyu/IjIyeNfitMOdfLDKdm2nkHJun1yKPPUB3Neu+khgkSDuUF09neM3GyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lflMJfyH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316D7606A31D;
	Mon, 14 Dec 2026 18:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lflMJfyH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214D81F00936;
	Mon, 14 Dec 2026 18:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271289;
	bh=NCoxf/M+cjqbpVaM7lSnr51rtirY/c/gg8a+/6YIUHo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lflMJfyHIxmQ0g98gWvO9LLMKkmfDnEwsD8k10DzDc5I3hkc4TrXLJ05tk7Zx/Bi1
	 AnE+6CBStdBhAqBqTXy5YlH3qvlNXb+VhJBAkyri3qf3EIw4QH73a8r0ZRhtiddxgu
	 tOKsWIwfr+YVliSylA7WObTY1tOSRWPxEODt8+G8j20YTFxZr5B1Go1CYS6F1q5fYE
	 A18oGPPuFM6wiM6x4l3+NoeJyVFkclm1IektZDw7ZYZmJm8zr+Wiw8QNpE6qPltTXu
	 6JQYvqYXXZXAGWGvxdF0TPxlMwU51dZD9PLAnIyllXRFQmHqarb2GtxhOesnNryBqe
	 8cN5eiAx7z6Uw==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Gao Xiang <xiang.gao@docker.com>,
	Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: manual merge of the vfs-brauner tree with the erofs tree
Date: Mon, 14 Dec 2026 13:01:27 -0500
Message-ID: <20261214180127.1845910-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ax_xuQWM6Wetgrqw@sirena.org.uk>
References: <ax_xuQWM6Wetgrqw@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 01:41:20PM +0000, Mark Brown wrote:
> - 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
> + 		} else if (file_check_backing(file, FMODE_READ, 0)) {
> + 			fput(file);
>   			return -EINVAL;

The fput() should not be there. 69c0ecb8d3d9 ("erofs: open extra devices when
parsing mount options") dropped it from this branch: the file now stays in the
erofs_device_info and erofs_release_device_info() puts it. 8a424a87b31f
("erofs: refuse files on pseudo filesystems as backing files") only changes the
condition there, the fput() is context in that patch.

With it, a file-backed mount whose extra device is refused by
file_check_backing() puts that file twice. Seen in qemu on a merge of the two
trees with the hunk as above, with an image that has one extra device in its
device table:

  mount("img", "/mnt", "erofs", MS_RDONLY, "device=/dev/null")

  imbalanced put on file reference count
  WARNING: fs/file.c:36 at __file_ref_put_badval+0x60/0x80, CPU#1: mnt/74
  Call Trace:
   __file_ref_put+0x76/0x80
   fput+0x47/0x80
   erofs_release_device_info+0xb8/0x100
   idr_for_each+0x11a/0x1a0
   erofs_sb_free+0x4b/0xe0
   erofs_kill_sb+0x125/0x150
   deactivate_locked_super+0x9c/0x140
   get_tree_nodev+0xb5/0x120
   vfs_get_tree+0x84/0x250
   do_new_mount+0x1ef/0x580

With the fput() removed the mount fails with EINVAL and the warning is gone.

Signed-off-by: Sasha Levin <sashal@kernel.org>

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 7592676ff3859..66f77aa90a98f 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -165,7 +165,6 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 			dif->dax_dev = fs_dax_get_by_bdev(bdev,
 					&dif->dax_part_off, NULL, NULL);
 		} else if (file_check_backing(file, FMODE_READ, 0)) {
-			fput(file);
 			return -EINVAL;
 		} else if (erofs_is_stacked_file(file)) {
 			erofs_err(sb, "%pD: file-backed devices cannot be on stacked fses",

-- 
Thanks,
Sasha
