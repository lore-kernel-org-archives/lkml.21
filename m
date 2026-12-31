Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741699;
	b=4p73ouDUMzmKxXfN5jYuK4rSrHYj9nFJlMM2CG62ZDWAAI6bsVjpHwWOOyGmJmqttt+B
	 +B/Pryi70Hze6Wt0j44c/keoOs7RfeR8p7MPDQr5Bt9MTgEUBoGvHBHk0U1Y1d3ZtXxIl
	 zq5hYxmtgCQe7ZhLYhQbCNvwwg+FVSLeNvMctWH+2yghmQALeJWpCcDoVJUSK3C4eKZKx
	 PMunWNYKCP6eTRTlyiFSRj4KjRrNz4MiYDVjwSxflVTYZnthrUvW6/Wzw59G/qKqsngMW
	 TNDUP5hRzEBDP+9BTNh991rRpC2RvlZQ4UNFNImzFLcvdsXphtckgkKfJT+sAVfQxEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=1tUaVKIXfVQ8zZlcGEo2AvlR4vaD9D1qR8HPS0qw0jw=;
	b=gSlqZbDrdLVh3joad0RFfJk9s8grhfxLhXs40h5Q8Z4OiO5rzfKVuV+Qpu33Ag5y+AbI
	 De/84Ei2OsiQu0/wGHqwnJY7n4KiNRTukpHFPBWXbYkzUmc97BwuuYgiZYNk9ejfAEb9G
	 1VDg5jVccfcC/H4YmVMJe6w21TF4hwKUyQsLfIunmgC1KWMv4uGnIQCN51o7rpx1qu6PU
	 RAXtOUD7rfBVyMLBGeR8/GydBMKtLFCFhjMsGPBTbab9Ljyc+YId88gVMivMJ6OIkoTi8
	 qtRwdwAh/ZwBguXwFovMM7hQYH90kRhEEFeo924PVUpXenK9E3qNd03Ewda9PPQagVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TSEor7sa;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DDB606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DDB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TSEor7sa
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-6825c5a39edso3295498d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798741697; x=1799346497; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tUaVKIXfVQ8zZlcGEo2AvlR4vaD9D1qR8HPS0qw0jw=;
        b=TSEor7sayw1sASIiE05EDT6RRbfESJks9xiT7Txm6zUEBtguR/uGQ719wRn7oaBeen
         fyorNtplPlxhXU7g8583XKp59gnORsLgU/NiQgJh4cFP+idpcyJCdHz8pLNgsf6dl0bu
         JJ3OtgGAXy9KTrsOchMFYchmW/gh+0HlXftICwQieUI8fGC8i+3ZN9IHQ7enTvqhB3xw
         GUDGzOQQVgTWjN+ypP2qhRZTGfYGCAoCyF6IiphX9OrFrwtZx0X6J89SGTzsdbzY8gpt
         dLgDrFaBFTXNPUONcXIlBJIELiaBHtOWs94Spg2NRTDgrAYTurGaFHI3skdxpIUUp8Bw
         c7gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741697; x=1799346497;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1tUaVKIXfVQ8zZlcGEo2AvlR4vaD9D1qR8HPS0qw0jw=;
        b=lCq1r9PCzzZGE//d+MR3qD1r6HIsTwg2JYBxHv9rxxTVloc09NREIK73Okpmx3i2uE
         cryRMMxoUdct2HkJg4vu/JsgliJwUPK2Gzls6HU/+toDqN1DG69hLZJULPXzlU9DaqVK
         XdNba8m2WFQNeXLPglhfqiQRfJKHASY+aX4woxcYx67blxu561qlYavnFB1CChsNnkG7
         +DhRH+Ae50b76AkSWGOVJ1uRsh0zs+4X3GVNrqKEHUX34aYWW2UZkcmFWYoamzltqpjH
         KLTXngA5XM0koQsmkwJrpFH2h4ByTX09/il2tnzJNfPqR+YS2ieCjHAYHzbP1rY6bjFS
         X/oQ==
X-Gm-Message-State: AB4q+uHxj5uYlHRVcummNDOCjKjhW/zkc//Qq8eXrWt3GSku8nxA+eC2
	tyf7lzqNlLDZ80Rq5ShavSJnQQl9bdBoKkKHxO6vSREPvcbIOZhVJl7/tD3KqHMW3pOie9yAIpd
	G6FVc
X-Gm-Gg: AZFdTZe5xvXWxIG1hov4mZrPLe3pm5ZF8JCID6LqxvStLxwPYLLI7Yo7WAY7SFSG1X6
	KE/efvtHzRFM5FipZ+5671asgTjFoUP4IMcopMmIOSARqU6Y2fRuBMG/8fDwePUb1EcTqUuCHzw
	KUZpmN5O05lenKbkWtvfcAQ+mqJjegXBDlNjB8oTqPUWcyYTgQfTENYqmzHcpnD7ZveiLiedJ9b
	S27SAK787y1udNrYbpxe9Caby4rlH/DY/sa1RPhZ4eW6pMIoTwjNp+3UAXJNp7nZZEWZO7Z6GGZ
	/ScpS9dHLgbowtf8JcqYLItr/C8df4cuj+pDYC8yOl1y/BDv2VjJJS8yfumN8VMNhvLL/GOgh5Y
	wBD/GP7wVaiwaZvMrdSyhBnQWXZvQoVX1rbmc9Ir8zE8TWEOoa+sHc9icjtyFpaS1+Fm3kFzsdO
	AcydHswX3IL9rlWK9wohwPG6HD8oqaVQHnL1/fZf6f2VOHFNQM3MuVJsDHhOd102s+WMNiPZL3Z
	14LCLz50Nyzb+4Ow4qBI9803zKLRVoRAofJEqSR4m1fDq/oLb2hOdG9+t0TrhGuOCx2TZedYAuc
	XrCD2DI54dioE97nhjpQ3x4O5C4VUMfu87fDqXy4CsQ/Cg6suS8xc4mZmigR4qZ8yiRBtQmvJB0
	ciGFtQ5p/ivZcC9LKS5m7Pc/bglJIFs5nkDRIVeqSJvz0cLPckdMtAMPfqF1wiietAY8cBGtIUM
	C7fNB7a8vgttjTLi4lcQgFL5EgeCIN2R2KKlC70w==
X-Received: by 2002:a05:690e:1248:b0:681:fae8:c927 with SMTP id 956f58d0204a3-6820eb91c02mr10402154d50.87.1798741697190;
        Thu, 31 Dec 2026 10:28:17 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:79ea:bdc:4c83:d1c3? ([2600:1700:6476:1430:79ea:bdc:4c83:d1c3])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e9f0865fsm15338009d50.11.2026.12.31.10.28.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:28:16 -0800 (PST)
Message-ID: <de0cfc00da2a9e6f3d51baf533679a1fa9b90d82.camel@dubeyko.com>
Subject: Re: [PATCH] hfs: mount read-only when the next CNID is below the
 first user CNID
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Jay Wang <wanjay@amazon.com>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 10:28:15 -0800
In-Reply-To: <20261230225600.27990-1-wanjay@amazon.com>
References: <20261230225600.27990-1-wanjay@amazon.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-30 at 22:56 +0000, Jay Wang wrote:
> hfs_mdb_get() copies drNxtCNID from the MDB into sbi->next_id, and
> is_hfs_cnid_counts_valid() only checks it against the upper limit.
> A volume whose drNxtCNID is below HFS_FIRSTUSER_CNID (16) is
> therefore
> accepted read-write.

First of all, semantically, the is_hfs_cnid_counts_valid() is
completely wrong place for likewise check.

>=20
> hfs_new_inode() then gives the next created file or directory
> i_ino =3D next_id - 1, which is a CNID in the range reserved for the
> root
> directory, the extents and catalog B-trees and the other special
> files. When that inode is written back, hfs_write_inode() takes the
> reserved-CNID path and hits BUG() in the default case of its switch:

It is not clear from the explanation what is the root case of the
issue? How this issues has happened? I cannot review the fix without
clear understanding of the reason and mechanism of the issue.=20

>=20
> =C2=A0 kernel BUG at fs/hfs/inode.c:638!
> =C2=A0 RIP: 0010:hfs_write_inode+0x92b/0x960
> =C2=A0 Call Trace:
> =C2=A0=C2=A0 __writeback_single_inode
> =C2=A0=C2=A0 writeback_sb_inodes
> =C2=A0=C2=A0 wb_writeback
> =C2=A0=C2=A0 wb_workfn
>=20
> Mounting a volume with such an MDB needs privileges, but the result
> is
> a kernel crash that fsck.hfs would have flagged, not an error for the
> caller.
>=20
> The 16 is not a heuristic. Every CNID below it belongs to a special
> file, and a valid volume never has a next CNID that low. Reject the
> value the same way as the other out-of-range counters: warn, mount
> read-only and mark the volume corrupted. A read-only volume cannot
> create files, and hfs_remove() already refuses to remove files on a
> volume that fails this check.
>=20
> Reported-by: syzbot+f03f7fb4b26088ca7b7c@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Df03f7fb4b26088ca7b7c
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jay Wang <wanjay@amazon.com>
> ---
> =C2=A0fs/hfs/mdb.c | 4 ++++
> =C2=A01 file changed, 4 insertions(+)
>=20
> diff --git a/fs/hfs/mdb.c b/fs/hfs/mdb.c
> index d438b9db7eed..e4b24c28055f 100644
> --- a/fs/hfs/mdb.c
> +++ b/fs/hfs/mdb.c
> @@ -73,6 +73,10 @@ bool is_hfs_cnid_counts_valid(struct super_block
> *sb)
> =C2=A0		pr_warn("next CNID exceeds limit\n");
> =C2=A0		corrupted =3D true;
> =C2=A0	}
> +	if (unlikely(atomic64_read(&sbi->next_id) <
> HFS_FIRSTUSER_CNID)) {
> +		pr_warn("next CNID is below the first user CNID\n");
> +		corrupted =3D true;
> +	}
> =C2=A0	if (unlikely(atomic64_read(&sbi->file_count) > U32_MAX)) {
> =C2=A0		pr_warn("file count exceeds limit\n");
> =C2=A0		corrupted =3D true;
>=20
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

Please, be aware of this ongoing fix [1]. Are you trying to fix the
same issue? I cannot make conclusion from the commit message that it is
the same or different issue.

Thanks,
Slava.

[1]
https://lore.kernel.org/linux-fsdevel/20261224184921.772709-1-hengyul@cs.un=
c.edu/
