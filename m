Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264947;
	b=TPW8dKrp7IShbGRwcQB2iVjtwzvq8BJvTHlaj5cfmm0g8gsEURoOtB9zVe9nMINieNpF
	 GgfrVg4bYNZolThEqLGJKBhdkmAgL+uxefz9WWF2FCUtAHIJNmXSItr/SjELggqWZsHVq
	 tAcnbXSUOGEkASbN2Hr7QJn/PEnLM85EVPUYd6SNioNT5tidji1NMer3euMgKjzgLPwH1
	 lMMEWbK31h7TM0JCivt9ga3ugoh+/hnbw2vXte8/ER7Cz4TVJ40maBsLyYsKo6jdnQdHy
	 YyGTixs41ye7K7EpyrO1Y24dFTQSI4peGuvtLQpjbmmXRMQiWMucbb1YEdDaWK+qhpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264947;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SxvPM4AJdqz7Aos4Q8nU8lcfHaGZdHg2I8mgN2kELtY=;
	b=qNHKeDWxH9GRlW41I10MzjBNaiQDeFB7HQvGIVHM85yU1/UhDDj932qH4k3aN66KcE1e
	 kz31NHSSQtWk+XUel5FuaCLYjgo9qhDPTOy2BVmm35rPoFEkamXGWmXXrYUiMcNJs9ZJo
	 SonWCCz5efMTxRT9yrvxsOMpg7jIvuuXj38tD02T8JuaauFgHJXkqB6rPzQpPHxVEVKUV
	 EUvNH0Wkt9aqN6oYx6XTQOyDB9W2NpAcereUE66fLenQuqX1AEQoQOUgwY0m9r4PqLh+z
	 aKrAW9e3b+a+5uOiEQTydIkJ2tnbBpT5nPehcIYH4aiA5cKdOv11B0gAy0qgx8TS8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wMCVNyzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE1E606A31D;
	Mon, 14 Dec 2026 16:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wMCVNyzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4AD1F00936;
	Mon, 14 Dec 2026 16:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797264946;
	bh=SxvPM4AJdqz7Aos4Q8nU8lcfHaGZdHg2I8mgN2kELtY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=wMCVNyzwN6VFMCJ4uqPAMe/IppjvN0RPjLkzqv7dAghNoKff+8jPffFBtQ2siJ0uF
	 5b0fJMMAiWDEeVV/vyyC40F9q9iQAUpKMe6PwUsKojVlX6ixarHR6s0oRIls2E1xF0
	 EaB44nQYC3xGzBrVQnVXIpnd64ePrdELuEyF9WKc=
Date: Mon, 14 Dec 2026 08:15:46 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Mark Brown <broonie@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, Linux Next Mailing List
 <linux-next@vger.kernel.org>
Subject: Re: linux-next: manual merge of the fs-next tree with the
 mm-nonmm-unstable tree
Message-Id: <20261214081546.757b8eaf4373321878ff040d@linux-foundation.org>
In-Reply-To: <ayAFhjev2ZqDYNZa@sirena.org.uk>
References: <ayAFhjev2ZqDYNZa@sirena.org.uk>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 15:04:38 +0000 Mark Brown <broonie@kernel.org> wrote:

> Today's linux-next merge of the fs-next tree got a conflict in:
> 
>   fs/kernfs/mount.c
> 
> between commit:
> 
>   4ccef3e3af72c ("kernfs: clear SB_POSIXACL on new superblocks")

ah, I was about to send that out.  It's minor, I'll park it until the
next -rc cycle.

> from the mm-nonmm-unstable tree and commit:
> 
>   903f8e2b98020 ("kernfs: use fc_init_pseudo()")
> 
> from the fs-next tree.

From: Andrew Morton <akpm@linux-foundation.org>
Subject: kernfs: clear SB_POSIXACL on new superblocks
Date: Sat, 12 Dec 2026 22:40:00 -0800

On a cgroup hierarchy mounted with MS_POSIXACL, "mkdir foo" with umask 022
makes a world-writable (0777) cgroup instead of a 0755 one, so any local
user can create cgroups beneath it.

The VFS leaves the umask to filesystems which say they support POSIX ACLs.
kernfs has none, but keeps SB_POSIXACL if mount(2) passes it.  Clear it.

The flag also makes listxattr on cgroup v1, cgroup2 and sysfs list
system.posix_acl_access and system.posix_acl_default, whose getxattr
then returns ENODATA.  With it cleared they are not listed and getxattr
returns EOPNOTSUPP, as on a mount without MS_POSIXACL.

Nobody is known to mount cgroups with MS_POSIXACL, so this is mostly a
correctness lets-reflect-reality fix.  A kernfs patch of mine has a
(correct) assertion for this which goes splat in testing and I don't want
to remove it!

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>
---
Testing (x86_64 KVM guest, umask 022, mkdir(path, 0777)):

  mount("none", dir, "cgroup", flags, "none,name=t")
                              without patch   with patch
  flags = MS_POSIXACL             0777           0755
  flags = 0                       0755           0755

  mount("none", dir, "cgroup2", flags, NULL), new superblock
                              without patch   with patch
  flags = MS_POSIXACL             0777           0755
  flags = 0                       0755           0755

cgroup v1 and cgroup2 file modes, sysfs modes (mounted in a new network
namespace with and without MS_POSIXACL), and setxattr of
system.posix_acl_access (EOPNOTSUPP throughout) are the same with and
without the patch.

In the queue this also removes the trigger for the
WARN_ON_ONCE(IS_POSIXACL(inode)) which
kernfs-path-lookup-scalability-improvements.patch adds, so
kernfs-path-lookup-scalability-improvements-fix.patch can be dropped.

 fs/kernfs/mount.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/fs/kernfs/mount.c~kernfs-clear-sb_posixacl-on-new-superblocks
+++ a/fs/kernfs/mount.c
@@ -300,6 +300,8 @@ static int kernfs_fill_super(struct supe
 	info->sb = sb;
 	/* Userspace would break if executables or devices appear on sysfs */
 	sb->s_iflags |= SB_I_NOEXEC | SB_I_NODEV;
+	/* No ACLs here, and with SB_POSIXACL the VFS skips the umask */
+	sb->s_flags &= ~SB_POSIXACL;
 	sb->s_blocksize = PAGE_SIZE;
 	sb->s_blocksize_bits = PAGE_SHIFT;
 	sb->s_magic = kfc->magic;
_

