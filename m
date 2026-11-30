Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061898;
	b=h0mFVaSqGo01mH7cDvHt51kZ3sSki+DZtqMkFPQRja2xZHqj3xglyx7NorSyyijKt/kW
	 4+DdtWWvJvFeoxxd5UcN4CfCzVlxZN/DymxDO6ZEBg2E+YHjmQT5AqkJtH9JgJYcCu1kx
	 dKyKKDNbLWH24ZzU/hscQyhY4CSxOlfTtjKc2jgcxnfPPqut9bUQFn1fAFKlwre16hQcB
	 uF5L+NyiOO5V5FpS44xXRheu9SMVNNRjK2+lEECqJX+Jj2b44teDPQCEiPPIRat7m4hlv
	 1nG+N5l8no2mY0Y15JQSWVI9MWLzVsb3ryHb//Br9TuOYJ212s6+jXFn8QHbr3/yCIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061898;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
	b=g+xkprHZmxLCSNM0LFcQIfsn8pNuI1zXQXgaXMu/g9THoWndMtE/Iu8ntrRJMQMdcb8K
	 hjbF6/k3CyzeiByMDpstGfN8BuIlDh9sNTqET47LwbSnXq2ZyZv/oVYGplkUWami1ZgSM
	 Y1UiM68ZX3b0lf9GM6XY3jxK3nmUDydXX2KBJB8a7y5unHIJ6iROa+UuvxBCb97+JmqEn
	 D4/gmlE8sjGcOuO1lWAogZdbk9DiwJBHdAMdIERmOJYgRUNIbFcDlohk4z7RFtsm+ISu7
	 8s8ZOnSJKU7BOpG0CEtaBWES3CuoLbhmn+9CGQ09dYwT7Ug1J6Tc5zp65GYArQUAlmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JMHvkJAL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rfdOg1Ji;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005E0606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 005E0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JMHvkJAL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rfdOg1Ji
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
	b=JMHvkJALhG9iOEab3odc/VRRB2mge5XH4dyLSNt64fnwG5OA1qRMXRUEPON6JbHTR9UdqT
	Q8ImO7Wq2x0gsqXiwPOJPFzUhChKZJxVYVfLVasE3rKau8wQ6NEHvH4IsG47pSIf4NzLF+
	bPAvpBnyhr951dvxKuDyDNk2kuu7Org=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-549-_s_3JLglOTKfDldxrYbBCQ-1; Mon, 30 Nov 2026 18:04:54 +0000
X-MC-Unique: _s_3JLglOTKfDldxrYbBCQ-1
X-Mimecast-MFC-AGG-ID: _s_3JLglOTKfDldxrYbBCQ_1796061894
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b0e878f574so162119557b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061894; cv=none;
        d=google.com; s=arc-20260327;
        b=bHnCldpXqwFmyei4Y4QkDZcgBVo9PsgtSbhsX2SL2ER3867bJwXFeBROOcr/PDpfC3
         0DjPKCW30jfImBshfT5gKH76IW9B8Eb1Nlfe2YAMa3sZU5IbH7VGm8Kfy/lXbcZwjw7Y
         0fr9ClH1hNn4mx+mQBLzMNN+Lj1KSvaL0ZdUpAS/AMS7vvJIIw49ZsHN2pMd62gNtXK6
         uOvgnsJnOWAVQxVkcK2A0qpVjvN21RBpuduiGadSL0VRCbxWlcc8nL0Ke7yriJ2Z7k8I
         tWELN9ogWSe+PQZyhtW3bzX1vkirVl+KFxm6EGib657bTO5fRosMYjzL7Cj5wMJTvi8Z
         IOvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
        fh=SVy+brU2LkkU1kMXH1exBXh2ZLnq38fmOuKDsyu+3iw=;
        b=L6epiY/3jzpnHQn8q1G2zHVRKfe4vNfTOPz5r6DoFnI61cz2rtWXYVljI6iOVZiASO
         09tJtPpvVsfhMLT4Y2NmGzSDYoMkxAm1WJ+6mQ6uekgLvUuF6KNvxk4gl26pE1RzEQoc
         2XTPeDn/EoIqQpZKYbGN5g1kZeqRpU7qcouhVR12Wjyh73n6gkA6U5tX8ATwbIR68/PU
         q8taWK0QPI9W07Jk0XYbQePkmtAIyDm20t5FVHY9fo6wGzoKn5mv3CpH1FQajb2fwgMi
         RMptuxZUuJ3kmzZSMuFkqmP4e4cQfXTfqMrs66m3HMNgvrdVHu+TA85g3QoUAM/tyvJ6
         BisA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061894; x=1796666694; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
        b=rfdOg1JiwJ+dXBp6akko/Tm+4dHWzdRsZMJkco+0GEK86oKfRE6xDX1Thr1LyC/Fra
         cl6oiEkc3dWHWj28fUjdGWC+yD1K9baZVhH23GQrM3WcBoDDPXgI0PxzvyQMFwcuEX2D
         4KSIlqkxdpdezYdG7MhGeBzMtJaMgkcMjtl871EsxeXPRkB2Ni5xCOiAZqsJj3rdg6mk
         FKBCZw5gWqI3Ir20Mjj24/HNZzkpRu+DT/0dKbqCPezprVAkwBt378BRzkW9TA5YDcFv
         iC/N8rKZ7+i1fui68L/ZGSUQqRkiMqRZbUFq7XeBi9ZfOWz1IBfJS0qi1cOaTTbg+zpF
         WcFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061894; x=1796666694;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
        b=BKmaL+4ugt/hm3STCBIEYK6numoSx+l/oXCiBRDtUvTxkIEvym+wI43ZY4T2n3Yzds
         pb6IkLJZN+Wedo5simEYQnMQowasKtbSsdFErzvCAYe/gyNuyStRnzgLC4HyM2ZYMMKT
         ncoWUn0HoA9yCPKiquCRdFF3vb9HXUGVO/vN3C+yu3bAN+lY3JpQSAe7v6QK03RCeaIA
         /StnEBma5LPKw/IBzUg4PbazFmaSVGfy91kvW4PKdo84QuN77sTZCXwlNSWNyjqwBURF
         m8I5junLbNTsaNVefqO4MEJubMQ55JR3ywIT1FkqN9Bstz9fyDXV4o8KQAUPMjhCBc/I
         OIZg==
X-Forwarded-Encrypted: i=1; AL+hErFLYO0XoTLIc0jrTxWsiKuIyWe97spyD75rtVgSJ9o8W3WBvD1rOg0k9RwN91zYjJgZzYc6cKVkQUhJmbY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gj1A6bwZSpIVKpEGlqS91+JKKjP44Rbj7+KP6499GsFscKY9n
	OBGp7C9y4R4zOqrXGrJABWtZqjfR84zCXvqe4gDSuPcaXxi7cmatVhSRE51eglEGG6xJgfvh6go
	QjqB5bPvwJLUNM9K0D2hPca6hLnbzZYSbDiVXdjXRuq+4owHgkA5fvtXDHXxgXvPj95kl0Tteuo
	6sId8z1WFeH0WvT1zVb/fSmdyPifVswQNtPMOILejC
X-Gm-Gg: AZFdTZee4wklrK0CwnHR/GY2VLqLdvYye/T8Y5ByLQPRzhC+e6acLV2IppoVuGN+xJv
	4YCuwKQctnoLYISB++2rTB01Mz7RTYFiEX9rEk5HyXw2kNi7aiz87OSBSMDLd3MXmj1CPG7G5r7
	P6RD6T7zDS0zd+5OuenvQzZsrhMXc9aHXuGFhTcn4gJfTsDdC/43HKnZ4iRYubhP1w3llQspQ32
	SjuTHvrk4U2MBLoE3VuQxpZRjVZC0Mz9xQBBJXx8EKDmw==
X-Received: by 2002:a05:690c:9a0a:b0:8b4:cd96:e2dc with SMTP id 00721157ae682-8b52031d184mr126532337b3.3.1796061893990;
        Mon, 30 Nov 2026 10:04:53 -0800 (PST)
X-Received: by 2002:a05:690c:9a0a:b0:8b4:cd96:e2dc with SMTP id
 00721157ae682-8b52031d184mr126532027b3.3.1796061893330; Mon, 30 Nov 2026
 10:04:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org> <20261130-work-xattr-at_fdcwd-misc-v1-2-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-2-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:04:42 +0100
X-Gm-Features: Aa3M54r6fhlR3UaVSHzLqhsh-Ffd94pdS2aAvOL48TS2lSfX4XbgW2srk_9rYmo
Message-ID: <CAHc6FU5YdBkgh3P3fEbhB2wU5s28crzCbk7UzeUp99Ep6NGWvw@mail.gmail.com>
Subject: Re: [PATCH 2/4] xattr: let listxattrat() and removexattrat() handle AT_FDCWD
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Commit f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in
> setxattrat(2) and getxattrat(2)") made setxattrat() and getxattrat()
> operate on the current working directory when called with AT_FDCWD, an
> empty path and AT_EMPTY_PATH, the same way fstatat() does. listxattrat()
> and removexattrat() didn't get the same fix and still fail with EBADF.
> Do what setxattrat() and getxattrat() do.
>
> Fixes: 6140be90ec70 ("fs/xattr: add *at family syscalls")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewd-by: Andreas Gruenbacher <agruenba@redhat.com>

> ---
>  fs/xattr.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 8e7cceeb0d23c..0c59dfcbe6958 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -1026,7 +1026,7 @@ static ssize_t path_listxattrat(int dfd, const char __user *pathname,
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, filename)(pathname, at_flags);
> -       if (!filename) {
> +       if (!filename && dfd >= 0) {
>                 CLASS(fd, f)(dfd);
>                 if (fd_empty(f))
>                         return -EBADF;
> @@ -1127,7 +1127,7 @@ static int path_removexattrat(int dfd, const char __user *pathname,
>                 return error;
>
>         CLASS(filename_maybe_null, filename)(pathname, at_flags);
> -       if (!filename) {
> +       if (!filename && dfd >= 0) {
>                 CLASS(fd, f)(dfd);
>                 if (fd_empty(f))
>                         return -EBADF;
>
> --
> 2.53.0
>
