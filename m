Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272180;
	b=jVB2U1Rg7qqV+dKO9407zlR8Xe55MEFOuJ+opGzG5bfA8LssVcnipoSaJtFwWKLwIGOO
	 EYtRL55zPkjqOsWbqbhKjqRvbN7QQ9Klityz+afNvvoxoMR0VULNB88Nl6vpjtsDbsPyD
	 4I8s7znzEhprwz9yjB+SHDuCLYDIX/xVKxbYTsVo3GDbOLoIC4CrMOt/qnaS9zJ27b4tl
	 UBqTbWsyb9kG457eGpCLc2JlCeKdR4T3MEcP4TSpqe3wOf6O8KaplwLPN/C18eR3emi6r
	 4oH5HBD2kZ2lkc05QVaLFIKEr/A6FyMDRE9Am827KNUHgk8iIhb3UfmhtJr287Tueog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zwTZSKJ0M3NeFnfNsA0EQZC6WYhIWXOJ9geCnGXHIao=;
	b=BUn/2Esygwbq/sZSJ456Q5zA6EuGIP8YkvSB11bt6Bj7c8vxLGBYYOnmX8gO6bfEsC20
	 BGYwK3t5RU8Fmx2C47itpOJC667cCsB4K8hixx6THmgF0z7S4QdI4n9+QFgsV2zdvMZC0
	 FE0BcuQCu6Eskkb+4AfgITK+hFJN0GyyevAR4yRQCpsu9Rx/wWWaXk/75WE1n7Q1VR3pF
	 8Xboq8O5o0kLBSLe8msJCs8XZEp6QH3QvhcYNge8oDT5kCOKPDsscUNjbT0QLuLsr+C5J
	 cIOvNBP497Tnw9qJJXCon8QvQBelaxuKgrnfxU9Ctycc7KwtdmhCRc8yClDSqFDB9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="NpLB/6jD";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B550E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B550E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NpLB/6jD
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5981118eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272179; x=1797876979; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwTZSKJ0M3NeFnfNsA0EQZC6WYhIWXOJ9geCnGXHIao=;
        b=NpLB/6jDgsBhu0rgKxqQ1TdO/mYLX3G3vfnHp+dxl09IHPk9e1aGygNG8rzoClCjE8
         B3MhPT43fMIKQmvJNlEfSbO2Ki3IfTxqHT3XFs2hWmUfWXeBtJr+0/YBlDR8g+fpU0kB
         lezVwAwu9LdCVjyjReuUcIzcEJWecjQx4xVoFY6G1fPgnnSkC3skOQsTArHfrfGygi5T
         cTSLlqOw/hluFBOt1JPL4/lvVqhBLc7FSQCZmPT3GXB2pEs54trPxKe2jQiDoICHSW1t
         Jrf8iMFt+ShulAoSvXYmSqAy5vTBAu3GqOmHpMryzPj1k+nNMhf0O1YcymxaivBJIKCt
         ep2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272179; x=1797876979;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwTZSKJ0M3NeFnfNsA0EQZC6WYhIWXOJ9geCnGXHIao=;
        b=ZPjNdzjXWDZ+jHvKkppQvT3WRRyogXg5tjeHy9GqAa+IFtBSj8xzjFY8MtTIl2fL3L
         OmXVLmYKeRv7MPjcgWNIMzh2K0QMtGV45MaoR+nQKz4zc+rZ9o3Jxhdk6Lr6Khy552k4
         clugNvVSwe88Zu2T7ybuRAC9E7xNwNz9D7KAMkpYJ+rL+ZGMFouc8daGAQbmNdqTdppd
         lLKAlIJ3dD7+2LJWRDeXCp7lTMirDRjyszh1OtA4vRVsQkIsIRteKm+v0vuUrkgVCgWY
         d05S8NuBWRHtJv8W6KM7BkA+ayuBGY65BQqL1KVuvNpxZ1bGEuPTzE97wsp9szZvj2Vb
         Vu0w==
X-Forwarded-Encrypted: i=1; AL+hErG8WfLoIrAwgMj0jiL3TLtWW/r7pxhnp40QkulC5AaWco6NM/2Qt5SGJjrUxCCE+gbNhJMIvkRQy87O5VM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNRGA71zbf/g5YhUlDm4hTUdhyzEF5GbAMRHCMwd5iBx9z7JNE
	8lM0Rih9jgiT8Qi/afPD6V5WYa4jJdhHuQTQvL6wrMhNianYgBlyZPd+vUgdgBBW4HoYNR11PyT
	RRSlOCGDQNA==
X-Received: from dybpn10.prod.google.com ([2002:a05:7301:438a:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:2c84:b0:387:47d9:aa0e
 with SMTP id 5a478bee46e88-389f6457741mr9136906eec.31.1797272178468; Mon, 14
 Dec 2026 10:16:18 -0800 (PST)
Date: Mon, 14 Dec 2026 10:15:34 -0800
In-Reply-To: <20261020003506.1010276-1-shawnq1@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261020003506.1010276-1-shawnq1@163.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181534.539573-1-irogers@google.com>
Subject: Re: [PATCH] fs/ntfs3: keep the ADS run tree when reading compressed streams
From: Ian Rogers <irogers@google.com>
To: shaos <shawnq1@163.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Oct 20, 2026 at 12:35 AM shaos <shawnq1@163.com> wrote:
>
> ni_read_frame() saves a pointer to the stream inode's embedded file.run
> tree and then changes ni to ni->base.  The cleanup compares that pointer
> with the base inode's run tree and calls run_free() on the still-live
> stream inode member.  Reading a compressed named $DATA stream therefore
> produces a KASAN invalid-free in the normal NTFS3 read path.
>
> Move the run-tree pointer assignment until after the inode has been
> redirected to its base record:
>
> diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
> --- a/fs/ntfs3/frecord.c
> +++ b/fs/ntfs3/frecord.c
> @@ -2282,7 +2282,7 @@
>         char *frame_ondisk = NULL;
>         char *frame_mem = NULL;
>         struct ATTR_LIST_ENTRY *le = NULL;
> -       struct runs_tree *run = &ni->file.run;
> +       struct runs_tree *run;
>         u64 valid_size = ni->i_valid;
>         u64 vbo_disk;
>         size_t unc_size = 0;
> @@ -2292,6 +2292,7 @@
>         CLST frame, clst_data;
>
>         ni = ni->base;
> +       run = &ni->file.run;

Confirming we independently caught this exact bug via a GCC 15 x86_64
allyesconfig build with -Wfree-nonheap-object (with kfree() annotated as
a deallocator):

  fs/ntfs3/ntfs_fs.h:1047 (inlined from ni_read_frame at fs/ntfs3/frecord.c:2512):
    warning: 'kfree' called on pointer 'ni' with nonzero offset 496 [-Wfree-nonheap-object]

Initializing run = &ni->file.run before ni = ni->base leaves run pointing
to &ads_ni->file.run while ni is base_ni, which under
CONFIG_NTFS3_LZX_XPRESS causes:
- out1: if (run != &ni->file.run) to pass the interior pointer
  &ads_ni->file.run to run_free() -> kfree() (SLUB corruption / KASAN
  invalid-free),
- line 2477 if (run != &ni->file.run) to mis-dispatch LZNT frames to
  decompress_lzx_xpress(), and
- down_write/down_read(&ni->file.run_lock) to lock base_ni->file.run_lock
  while mutating ads_ni->file.run.

Moving run = &ni->file.run after ni = ni->base resolves all three
inconsistencies and eliminates the compiler warning (note that
ni_read_frame() still looks up the unnamed ATTR_DATA on ni->base, which
is a separate question for compressed ADS support).

Thanks,
Ian
