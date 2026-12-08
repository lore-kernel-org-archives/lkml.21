Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698744;
	b=DsqyPu1eFiIk+81KPo+w/NSYA6C5do15xkEQMPgpak550fO8Mc4a47PCyLss9Zf+Mxit
	 Y545lZMSn8hHwbgyg68arEpSm0mT6a82zMKMPpR7j1cnRjLWAJgYRMyWCWQcqxCRnAyZ4
	 i4z6fPp+2NE/rMR+3pQVa+i5TgqZR1d/Y6b01c/DMD5TB/g+vlb5EhLl4Az9MPL9+0Lg9
	 ZVU/zP9ECV+B+2/PAIooGz4l9ZzCXjO84qXrgcnbdi9I0O+W9kcxPP4Sw0zBdmr2MbT7q
	 t4KeyHkVmXw2aRg72hMNJxu1BnuOPeMdO/4UF9mHcLay8ia+U1geL4e5XR6IxIi3XGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
	b=t3cTpcHPS7dLApR+ACbuQJC0eppYvZ1JxwUItqnpCDQS8YDz1zc9pPQzHaV11x2dB8Jj
	 zwmWDyaAfS5XxGPyuMRT1LfRAAo9gcHN3dCiW1X5AD5cbJPT3k0uxK07/kxqZ7tYDNVBM
	 /mSU9gdbtZ2R5C5xq9nqJMUiNCkEF4cFNk3L4YHXozjW3SIn74F3qlu7cgZuObO93eEKt
	 DuPFT9+eWMhqSW3BuNR3Lnz3/hpip8poPVTchqUVO5hfgBW/c0qcNOAV/V3Vlbp7MXwyP
	 opiW4Gpnq2hXGgMXfixx/+BN2laTn9Ma/o5BBQugEko502Lo/k/JN04vqnbKwbztuxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVDjybQM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949A3606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 949A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVDjybQM
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso10560195e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698742; cv=none;
        d=google.com; s=arc-20260327;
        b=EL9DIbUvwOWsxJ22z0I9erk3YHHUOu0ojmoMKfXlylT1+rj5tlNF/t/zC49HgzMOl1
         5L3blf+LL98fA1XCBfMAri/YJaMfiwzUsmPus9EEnyI32yIgbdlAUztpaZrc95b6HMNH
         +bCc9b8JrWcw6nlx/cP0Z7iggBeIw4aU0LGuOxSOUCMjjLGpowyG7XUhbrxn1nvsSNDn
         wESYuZGmyq+zAdomTM6nw8cxMqe3WysWRFBcz/GImzbmfYc5hBe5Q7r1QlPrn6HnQun7
         Yyaqh/foS6m2d46Ywco3c7i0pYoCDClq8he9N2YJd0yvKKFbxciDi6zmRQc/EmHMc28z
         OANg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
        fh=82UoGd/n3xXY4/VtVTCE8TQAwc2GfvBpBBB04E+TGgM=;
        b=WfqWWjXN1wWoq85FbLAFVtF2Dymqhc0sFSOOIrD6AqbXVv0k5xx0MQ0SqxfexR2wTY
         xvKVKjFPS03/fgFnZq5bsLw6ZC4tPE4FDsuLksouQuv+eZuL8XDcCNjCgzxgHJOvilCE
         gsbJJEf+ishavjETNHqFV7Q3NWQoMGw0VPPyDMXVVIlFGbWX6l0rD/QstOgmoEcsha5b
         93OHBdnxs3ZyO1cUr+edqsTQY7AUiaEtXxYTgX1icoOVIqUhq5XpFkKi/tm9u8URezRx
         /kAhzM493k4PSYEMRjsMTKvJ9cijal6L+pKeInaHLVE+ZeKY8OdRe9yRZ8SmpAVsykx+
         Dx/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698742; x=1797303542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
        b=yVDjybQMMGtL146O8BVqObS9kSesY+w60ZN4JscSiCf8Gx8e67uUPRScqZ6baSzTzm
         Aqip+0R2dVcXDAQSy0mePYQslf/HASBfJv8/Nqxi9mQCXZxfXiO9xDMuWz5LJv5vDyLX
         X1LIQZX5L4LN0182029R/S25py/RhZScmQm/6lpHJRX6EnCu5CZpO1PvKKBcXwfXyRdJ
         B5RsitKQAivwCzNjxZfuIOQOSyz5xdIOo9Xx9KuhgVNc8bKC3K0q/ZnSfA56CbWrte6u
         cZf6PieNE8bWU7mJdl0XNqdypKWK7G4/VcS8vKxVdB4Z1QvhHAgq9x1wcn5dkPjo2oT+
         qWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698742; x=1797303542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
        b=tcEyflGW4MT14MB/kiaPOIquzei2PICdQC7x9Rc6nJXinPWY28VWHHaYu8cDwS2o0+
         r3YqVXFUetgoylXOj84TrBWEhLDJCsU0moPvOyWjZlSdKkg7gD3DI7dDvLl8UKUcW8Td
         fMIUApFqDGHAhKxr8Y8vFxpmd2fMJfD0Jtjo2c9aapHqq61KDFcc1IOcn7pwNsPglNBK
         6jiSLHPlGNi0Dbsq6R3QDbYV9HT+BCYgWZ9Pjtim+Mfer+WBw+sD35u9mIfG5uB9HkfM
         bxSKGTO4DKiCzrXifVyBTpF76egiyo+0hEfXzXzMaCF3U+hvmjShs72yqOCCHiHTKqVP
         McRw==
X-Forwarded-Encrypted: i=1; AL+hErEIdZIi/0oFWIPZOvAVYOLqKnRHAAkLFTof4Ksse8dMiF+mG9TZM2t63NmGTSFUS8xt+ToDd06YO6V0DqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsJRiBDOiLK7XSSPgJ05nY63cmcCqA/dFmPZiHGnhKEUN12vnc
	lhQmQftAai2GZ/21beewQMnKrFTciO7KRMsAV6QY+2v+5xLiwUJ2+rxXBEv82UYUH5dsRlsL6FY
	dP/O6+2feLOeNVRu7BpeStlZUCK1jJSA=
X-Gm-Gg: AZFdTZe01/eINO+AS8kJ25HfXQtRb2hRKhgXZbDSTA4NuBTx/9+HtitQds8gPNBjfPC
	qGL6MdT4Wjhx7Q75B7EpI+K+NJBcLRnqm2IqgORdnkmLd2KlVH6lm3qCaatPi65UfZM9FQ8z9YY
	xGYfdMxNZPCg+KdRt3wWR8Zrz8q2em2SrK3QVtNtSVBowl36VCLMkbFdNO1QUYLCZPUNyyyYy3p
	MPZqq80bDwIdQB26A5bU9flVfAinTBHNJ6WNvM7nyJC00fwQPgXCpXPzxjyfQN/eI77HWI+jfXQ
	7bn51X7wunJ8yklMgY6qHGQpKSUnkgzgk/E2GHnnVY7Nx3RaMOQ9Cle49A3Jd0q9QABPXGzXW3S
	Y7Jwgz1qvPZEBHaD1N+6A+bEYa45u1coeYgEq6Q==
X-Received: by 2002:a05:6000:4b03:b0:4a6:9f2f:4151 with SMTP id
 ffacd0b85a97d-4d422573c54mr19391973f8f.0.1796698741966; Mon, 07 Dec 2026
 18:59:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207111801.3397360-6-chao@kernel.org> <20261207111801.3397360-8-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-8-chao@kernel.org>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 8 Dec 2026 10:58:25 +0800
X-Gm-Features: Aa3M54q6b2NAywoIT30dtQxPAfyeaQNddOhc6qsj-OQrtGdGjEXd2n8-T2ASITo
Message-ID: <CAHJ8P3LZJZMXhH9g=h3ekeNRZnFeN5PEYo+qnqSSj_JK2mFMYQ@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 3/5] f2fs: fix to avoid zeroing post-EOF data
 of atomic file via original inode
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
=E4=BA=8E2026=E5=B9=B412=E6=9C=887=E6=97=A5=E5=91=A8=E4=B8=80 19:24=E5=86=
=99=E9=81=93=EF=BC=9A
>
> From: Chao Yu <chao@kernel.org>
>
> ftruncate(), fallocate() w/ mode 0 and write past EOF can extend i_size
> of an atomic file, then f2fs_zero_post_eof_page() zeroes post-EOF data
> of the last block and writes it back via the original inode, however:
>
> - once the last block was written back to cow_inode, it loses its atomic
> flag, so its uncommitted data is written to the original inode, which
> can't be rolled back by aborting the atomic write.
> - fill_zero() reserves block for the original inode outside the atomic
> write.
>
> e.g.
> 1. create a 4080-byte file w/ 0x41; fsync
> 2. ioctl(F2FS_IOC_START_ATOMIC_WRITE)
> 3. pwrite 16 bytes of 0x42 at offset 0
> 4. sync_file_range() writes the block back to cow_inode
> 5. ftruncate(fd, 8192), fallocate(fd, 0, 4096, 4096), or pwrite past EOF
> 6. ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> 7. [0, 16) of the original file is 0x42
>
> SQLite may hit this w/ 16KB blocks: its file size is aligned to its 4KB
> page size, not to the block size, so appending a page in the atomic
> write zeroes the partial last block via the write path.
>
> Atomic data will be committed from cow_inode, so let's skip zeroing
> post-EOF data via the original inode for atomic file in
> f2fs_zero_post_eof_page().
>
> Cc: stable@vger.kernel.org
> Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file=
 size")
> Fixes: fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
> Signed-off-by: Chao Yu <chao@kernel.org>

Reviewed-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
thanks!

> ---
>  fs/f2fs/file.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index b15b556f4a40..376576c1d283 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -86,7 +86,12 @@ static int f2fs_zero_post_eof_page(struct inode *inode=
,
>         if (lock)
>                 filemap_invalidate_unlock(inode->i_mapping);
>
> -       if (!writeback)
> +       /*
> +        * Don't zero post-EOF data of atomic file via the original inode=
, its
> +        * last block may hold uncommitted data, and atomic data will be
> +        * committed from cow_inode.
> +        */
> +       if (!writeback || f2fs_is_atomic_file(inode))
>                 return 0;
>
>         return do_zero_post_eof_page(inode, new_size);
> --
> 2.49.0
>
>
>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
