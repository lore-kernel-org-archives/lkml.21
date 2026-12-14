Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229179;
	b=A1nwH3MYn91vauAjLnvu+u62RXnxCUH3GWIaBG1npvCsBmipYPfgXi5bruc5rEjwiVok
	 p1fifbgrJPjuGYVzQp+hpgUjd5rgwzVM104M1KSgNwzaEpxHu13O3Naregp5C0sdG7WZX
	 zOwls1lc21G+vvSOmVg4DjPmde4OvItxT3g0boFxhOh6GjfnHdT0O1YQBwg/QaQ5aIWKO
	 gV0epEdnZ7vDqFbvR0I4JN1uixcTxjx5ezzj/FMx6z+auyI5YowMbMxJLbfj9/8VQ9mbL
	 ueVHtKIcrMNKycG0WMTu7QW6VBkQvrfjeULlYVVlK1IKChakdKEHWs2l+wrQlqG6xkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
	b=F2TWjRDi14HamPKFoemKjeZXNyUQS7hMx7dzAbxjs4KiVsN+/4Es61IXc+8mAKoH2jIs
	 5ddCxmEfxRhUcVBfbr0MVOc085sta65wwYBUQJXICcFt3UsD/rPovZ+0hAzBvdw936/h9
	 AvqM01bB4KtsbC/5N6NVE0Ng9TKx1GW0QOiN6l+FPtqz4Ei5yhoGTn3E5iJnToC7oDsNy
	 i22F2H64+Hxx51IKL+snAl0NcMNgPCJt14TEUtvKPAaWCo2Aldnv36w4nM+EH85heuNyC
	 tB8235Y2O5n2Bmfm7YVFwnW1KHLiq+l0nZCuQVli8lKwaqaxa5hAC4z0T5mIc/cDxqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5NwBCBL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95915606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95915606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5NwBCBL
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2fa8129ccso2608062a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:19:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797229177; cv=none;
        d=google.com; s=arc-20260327;
        b=GeSsSkcWytaA2rJU/sJuYdfAFUqvd7tnjRkluQrjdjilt8Wz6MiDFZcM4bBJIS2qKy
         zTQOz0pJ3RoZ/DsK+st5WFqyJVKCYIgzuAePy/drGH8Od9DxRTbwWvI8F6+6iKMzJFaN
         LLmVWSXICOptiG3O7OeRhGdjILkvi0OfrUQnKmz4gzFCDn36U414AG5OYAUXZl66Amhh
         dDTplkQz/TefHkuqxAzJWpVl2p55eS52aT1d8BH4mwb6Mvmy7jkCs1QbIu8KyMgpUqlE
         e2fGVbSrTIhe2Ca0GBmjRWRgvxeSErOpRV9Ol+GHoo8S/k3Eb6tn6UDUkZE0oUkRI0Yy
         giFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
        fh=k++GAKksZWkNIfSE0bmyxB5zvH6Fiw5o7em8TZezc0Q=;
        b=IGEq4Yp0Q2QrnC/SFEuS26mtJD7nKdUHuhCl+oFFC0Nau126PH0sIgwKo7AbR3BbTx
         c1UVcVKdmezbdrKZmBrd209GWu1Joa4JCKOZpIsigKgHETpKKmxf3QNTU5HVeaF97kyE
         o8q6OWBRXDElAbHbnUgwOJif4wvR6RG0HCX+R2a21T+q/fdCYW5izJkacuOE1u5NGOpI
         fVBMRNNE+4NWReGOreoKvNvXz1C7XrCIFkb24+rgSMaESRyMEbL4nqjeZSAOkBl6ycWN
         34EBy4OGj0+rSh8jV7Q22or1A0LnXAWNuqWVmwz5VkV4pOpFOVoYopq4EfZZJZkO5kZs
         bXWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797229177; x=1797833977; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
        b=R5NwBCBLV2hF3k/B7IWNIFgPtTbTFmlZ7NbN+NVglnI0s+1q80UaZtB/rD4KynmTaY
         Ogauk0W52MEihdNGZki8gCdwr9cXObLXag9Ijk5iVh29HOY5raj2+mVgA1xfLKBM7FCl
         KFid+Zg5pymMf+RjNraRlM0jdoNAuCPzzz+UIdPQaDwvH0I/RnfOJ2mexAjw7xu4wIn4
         tzOWetD3NPb0IuUV1XpCYeuWbwxFSbcZ7MAbqxgQSWYlGEbQ/tdp8kYLVCFSo+nG20QK
         LKQmx+hf2vEoId/jvSUx1Z9SDAaywuaAZh7/M9E4rC0j6U3HCU62AKpznDtoIjpOe7RQ
         IhDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229177; x=1797833977;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
        b=JGgpNWUhQsQQBxrz7Y7XxIswawdtY2XbKLTaTG+hjNG4kxE4XC9N4vJiegYNNCphTy
         LDK1rrC96BlsiIifPvK53t7V4CjNwhWwDJKSBTlfVkoaUTPgD69bBP0rGtA2QF/SwzjK
         q3KMy5J54wg+wn1laihfVNkCu0q370zWAJFkpeUQOjZuQ+Or672hWfsd6keosHwQUAop
         Jg2RH406E8i+QCPQ2eCaww4c3SxMB+Xy3MhcIYoUtaYSeR79bzfioY3ioouJQ7KtOmV4
         BGAkPRm+h6FjGRw2TVG/RGNwvvqRHO0AxemAeIQkM8sN1rFDkRBXn9hhXE23glTbfQBH
         rwuA==
X-Forwarded-Encrypted: i=1; AL+hErGJLaHkqY8+plC0vhPDd+g4m68SxXLqVvPNS3MISOPaawR2VdyFwwWvI1ZvbyqJp1tEysoj6gGlCIGbEyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXQaK1A2rfdlO34cigcRAhWPE5z7wt6ovEznUmrY+Lxdai8401
	aAJZkfHTM2vZCp0vu3H7/dptsX1c8h4zXVINiMTorPYNMdcUq8Oc7PBa2xcZ9C+daKV0Bes1CNG
	VacZnO2AaNSroONOZ396Q6SFfSDowfUkW6lfGdVh7ig==
X-Gm-Gg: AZFdTZfewWw4ZjMa+/X0P/7hGzocKH9UZh2mJbEIj/5frIa7S0II40UDInzSnanUCry
	CM3fjbESwNl2yzWGCQUgYvtufW7EZeEESFUEE9ygHVde5sv1nXqQNNnwvFum8xHpyv4i2dx16fY
	GJ0d1aSH0w1wjvSQ7h1u1hbZiOKAlP3OY2GZOuvjTKLXv05Ux9BWUCEDKPOZM5YCmipGjxERwxN
	pIuHZPG2eQtOXW5I5LDikcrkYgWDH1m2LU9KM5nqIcE8oskxi7SP5Q3CUod0ZklCPt9JRJ0513u
	G+0hYQ4sQsuSffHMuk636+1MKL3Z5JcB3XJ7kaw1eQHgpNxpYeFnSzGjbQ1HOSr11dxdOGReI7k
	1zB01ca/bY0i74Bsrd00a0v7hf3iXpXV1v/AhhR3OQEB1RY7WNby9gINV37CHYcJ2/CRWRB1eSx
	iAAKgHp+D5E/Zqh2xCQJdVoM+8SDA=
X-Received: by 2002:a05:6402:c74f:b0:6bc:2073:15d5 with SMTP id
 4fb4d7f45d1cf-6c36887744amr2607547a12.3.1797229176874; Sun, 13 Dec 2026
 22:19:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
In-Reply-To: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 07:19:22 +0100
X-Gm-Features: Aa3M54pK7bMx0i8TJ_j2UUGymW0X7n5eknbJn9nsTokNiHaNmPqOmza9e_gpkCY
Message-ID: <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com>
Subject: Re: [PATCH v2] ceph: do not copy unset bytes into snapshot file handles
To: anhnh.4work@gmail.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anh,

On Thu, Dec 10, 2026, Anh Nguyen Hoang wrote:
> fanotify allocates its buffer for this 28-byte handle with kmalloc()
> and does not clear it. A FAN_REPORT_FID event for such a directory
> then carries 8 bytes of old kernel memory in parent_ino and copies
> them to user space.

I tested this with and without the patch, KASAN kernel booted with
init_on_alloc=0, CephFS from a vstart cluster, nfsd in the same VM.

Without the patch, 20 FAN_OPEN events each for d/.snap and d/.snap/s1,
as root and as uid 1000 with an inode mark: in 70 of the 80 events
parent_ino held a kernel direct-map address, in the other 10 some
other leftover heap bytes:

  ino=10000000001 snapid=ffffffffffffffff parent_ino=ffff888109242800
  ino=10000000001 snapid=2                parent_ino=ffff888109130d00

So what reaches user space is mostly a kernel pointer; it may be
worth saying so in the changelog.

With the patch, parent_ino and hash are 0 in all 80 events, and the
handle equals the one name_to_handle_at() returns.  A handle with a
parent (d/.snap/s1/sub) is the same with and without the patch.

> This changes the handle that NFSv4 LOOKUP returns for these two
> directories. [...] After a server update, a Linux
> client gets a different handle from its next LOOKUP, drops the
> dentry and detaches any mount on it, once.

Confirmed as described.  Without the patch an NFSv4.2 LOOKUP returned
parent_ino == ino for d/.snap and d/.snap/s1, READDIR on d/.snap
returned 0 for s1, and "ls -l d/.snap" detached a mount on
d/.snap/s1; NFSv3 returned 0.  With the patch all of them are 0 and
the mount stays.

I also tried the case you did not test: an NFSv4.2 client stays
mounted while the server goes from the unpatched to the patched
ceph.ko (nfsd stopped, cephfs remounted, nfsd started, dentries
dropped on the server).  The client's old handle (parent_ino == ino)
still worked: stat of d/.snap/s1 succeeded and the mount on it was
still there.  The next "ls -l d/.snap" switched the handle to 0 and
detached the mount, once; a new mount on it then stayed.

=========================

Not caused by this patch, but found while testing it: decoding a
handle of a .snap directory on a cold cache fails and leaks a dentry.
On a fresh mount, open_by_handle_at() with the handle of d/.snap
(the bytes name_to_handle_at() returns) gets -ESTALE, and the umount
then hits

  BUG: Dentry ...{i=10000000001,n=.snap}  still in use (1) [unmount of
ceph ceph]
  VFS: Busy inodes after unmount of ceph (ceph)
  kernel BUG at fs/super.c:731!

This happens the same way without and with the patch.  The debug
log shows where the dentry goes:

  ceph_handle_snapdir: ENOENT on snapdir 000000009facd9c7 '.snap', linking to
    snapdir 00000000ea6015a7 10000000001.ffffffffffffffff. Spliced
dentry 0000000084356b83
  ceph_lookup: result=000000009facd9c7

d_splice_alias() in ceph_handle_snapdir() returns the existing
(disconnected) alias of the snapdir inode that fh_to_dentry made, but
ceph_finish_lookup() then returns req->r_dentry instead of that alias,
so the alias's reference is never dropped and the lookup does not
return the dentry exportfs expects.  nfsd gets there too: after the
server update above, the client's GETATTR on the old handles left the
same .snap dentry in use, and the server's cephfs umount hit the same
BUG.  I will look at that one separately.

For this patch:

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
