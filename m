Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797273316;
	b=C40dQ3Whn4KTnI1J2KAvH0eJtS8fObQsJyUmAZbAk05Hg53YOju4YG71SmHxdi5RhVpj
	 p3DnjGblMfQHivhBLcgXCsebKsXALj4KRdsHe7Gd8gL7PnCJhxnNJNY6XZqWRiSVyhlzE
	 dpG6gRIhKeMyW9do1xQS2azK49PnhjnQF5OQPQreCYwqEoJMA9Z2ck0SKMfp0Bcd0Gdxr
	 lpcN8v9m9fx8HTZZ7cryTOv06TFHkqqB2JVKpkpdJv2x7z0F+/pz3dRk5JASnHBE10v7w
	 p2Kp307QojqBcv4We0+0AG4t/vpcyEytVY1758a0hBh7xG3/G8uKY4NS2gyKuc6+VrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
	b=3ru6c/1r6XTFNr4+9K6xjRIk5Hl6TVbVh1WwVnYXxwbOjEaHrKxkfkcDMSZYyLV4w1m9
	 ymyrym0qZNJIsTOGCXwSmrGPKvF4sftMZxNY0+gCTGewv5hJ4hiSPMn3qoZul+1fJOtui
	 nP15OP/bO/Hcj+VnTaBcp0h4/3dKq4/xblu41yiJu3nHutqq34JUL0FsJ0oZKBqHogxNe
	 rNPf6LN2OVFr3PsyqIdDrDjtyA/Rx8RRXW+SR6TsNi4+YwySl18BLLT/9y6AeebQQXV0q
	 qNRouqXo/KyzKjCEtkpvyYnK5lmydbZND6WaId2Hxsbr9x/s44ZQ/NCPh8FKueWJoHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti;
	arc=fail smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E553D606A681
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E553D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56020306a65so16831cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273315; cv=none;
        d=google.com; s=arc-20260327;
        b=DS79DY00Sn1BIkxKHytNz1ZaL9J6mBvHN9P/mcLfqVRzBFG4cMVu2tedJS0FYwaptM
         zKZXYmZLl6OE8La6nww5SN+Tb30FyE07H88NJfvgqTegPddDpL6mFxo0IANTFIgDJ8s6
         ff2BWh7KgY0ySGiTHQzb8u7sSb/sTVfeo7tPxBG4tFrB1DqAXPMWKR6abLJACATSlYY6
         eJo3vqHukZ7PLL9onF5NBYGvkdZxarZQJmph3A7PUnVplLJXinvef//+kd1pT5zCbeYm
         bybHogW0X4G+IzRmfauBIVKtJPT/IWl1qzlrEEG3JOEVJRD2nEVwpWbUGFNVd9uHsv3x
         is4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        fh=bwyvFgGJYdcziASv8nCqFSLABUio3SSTRpAkor16FdA=;
        b=VfMmX5anejp694kGnvWHRxjPH2mJvNcEJtZJ6v2ZZ3yca8qXevs3BqdSSd9DhBF1Oo
         +xp/vxuLUq6VIEkD2dK271PLNXlPX8SxpqH07mt5xxpPzGiRxXRJYBbDQW6ocAaSqwgE
         sMafZ+XNiSiEPdhTwK2fyaDTXJB0XuCgeCnEvOt18p4AW5xONXkUdzsDWcjXRPtZKblf
         0WYhQ5rZmJ2gqBw/xQa1qwxqus2yuzxt0DegHf8/7kKJ0gaaKtwFLi2QUyo/YRXTIeQh
         Xz9MxvBp4uJbuGsfQWGmNvoS4pcAhZLpShWrcjcIBOFiE9sIZ+pCQFlp03llBUezMpm/
         LYYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273315; x=1797878115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=i+0030tiiicVcOa2tfwfKqL5crzcWjwAByG4/HjpYeJbijFNy82t40MnNWajGHv5tA
         nvtXJdYg6Gc3ta/q2Ru42OVYmlN9q1MWF7zn3ddK31korR1RTv1GDkxohuNaiFpKJqCd
         6eun9PaZeDz77qAWUgHdfuGpXEoCuCObwiDKRo+oP7RYTpsRKOMp1BbcNAbxyDOG7T06
         55xRJOIDzAKHIyFy1EsG7as2D3dAciq2DL0JJPZvfr77F0yYpWLA3erSigk4fI+lmc6S
         C3Ap3OeFNYFtWi+DS3SQ9i2bpLLfUOTASHGdy4i1fgVzpeSsmVgSK0oL4EEGfUcPP8WI
         GU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273315; x=1797878115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=pOwNtpolot6UtHTngUUq9f63t9GfGN1GyPO6BHAko7X8wkQ18xnBYrXHMuRUXGHVZp
         3Qe+fLsKzyTq8csye9znGCa9RSiPGfprF4ko6uzX4I0qNfWP/XlZ+3NPv7TQ1PqiOR9p
         NJAcn4UOrDQRmANj038HW5gY6oj+0yJksl46w+L8luRgzmNdgfbDY3jcBTJugKJf7i/O
         w9WoG3JYxGFJRQWl1bw6v+BBAacTh1pTC4mgIy6VbESqaVITEgaybdKjQS9r+dLJuDiO
         iuEze450ZSjHQwYNmN1RXMtVVxYst5JkOlOZO047CuEJHPLQsbLhTWTlG5CMcpM6OvJp
         3YFg==
X-Forwarded-Encrypted: i=1; AL+hErFz6zK9ByEsFQANEd3yD13SUVELTBwRYb7yGS6RtZLj7455BA5yX2HKpJRNzfqcisQDJ+w6nG/g/IYkakI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PcuiBf4E+zKpktP7swHmlh0bS2bbWEn5bPt0dU8pq063xYYmp
	OAp4BE8+KAcYKpe5wYYzamojFDjJ/85yhMCxkgUxW4eOxNmuSTh2kzpRmJHKGGhaAD9NSWCNOpI
	9TM7VpTOvC5tcnsfdm+AOi8B33VfS1k35TdoYvPK8jN5gv6bC1scI2e0ZvCzlzA==
X-Gm-Gg: AZFdTZcA9jMtoYcELbtCOVp8Own4oxzbz3AanksJk5GQHsf6dF2QpUM9Sk0yK4hC47Q
	kaZNJ2WDOpL23sdsvRW9qGsZHGmYbjCSIIc40VHCDPmgDiG8xBrI/CeUv7RLd/Uz3ljVjHNwGnT
	WdwdZ7QODk0JewY31KOcZQfVVVsMIsYi1djEudUceESxuu88btKiCzKklawYgaiYn7rGW5/X/KR
	9oi4EiZTNAZ50Aa626T71VdWDmRxTbI4/aunGv/szreGclCmyL9T/3W072JFz7V75DS/C3RV5B7
	m2mbXg2rhx8UfwBYTfOmGNfGkVqORlAdRv9Kfe+jKL9Xn48Njiwnpw6UBu2wCjOiIaLwqSzosll
	SbgajXUyrBpZMMUV6Erpndf5tKKhoxDMkqe7749+tp4dUp0+Xs/VcsJ/wL80DH49icskItEtL8N
	bS/181C/maQnB22l9LQb34wP+zGUpk8IywvEq41GgiYvhVi5I=
X-Received: by 2002:ac8:5c94:0:b0:55e:36fd:9305 with SMTP id
 d75a77b69052e-5602f3d369emr252671cf.26.1797273314162; Mon, 14 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <20261214030448.2826328-6-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:35:02 -0800
X-Gm-Features: Aa3M54qyHQvuSjQBMeDvZzZDLuzjd6ZJ38l7hSxTrekGQe9c91rvkW2wCGRWEh8
Message-ID: <CANruzcS6y71eY6T9KMXNCe0yEdMzprt+bEb5PxEjoPrD6q43Rg@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:04=E2=80=AFPM Sourav Panda <souravpanda@google.co=
m> wrote:
>
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let character
> devices through as well, so that a driver can implement ->fallocate().
>
> No character device in the tree implements ->fallocate() today.  For
> those the only change is the error.  Instead of -ENODEV they now get
> what the checks further down return, which for an otherwise valid
> request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
> file on a filesystem without ->fallocate().
>
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
>
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
>
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>         if (S_ISDIR(inode->i_mode))
>                 return -EISDIR;
>
> -       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +           !S_ISCHR(inode->i_mode))
>                 return -ENODEV;
>
>         /* Check for wraparound */
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Got feedback from Christian Brauner <brauner@kernel.org> to revert to
the RFC implementation wherein we do

+ if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/
