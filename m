Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061957;
	b=Nt5mCQsAmhrwVU3I/aR+mMLLb4PHIpAPqMjIIhYNafTLgHweRUOdlLaLaUMOPb6/oL1i
	 fiVwl89vaDhAeEuJXBQaAAlBd5TL8HJIf9oyQ2esTsaf9c3Yh6auzgsOCNgUCsIhVnQfL
	 r/l5NbkkOA8ZsaG5lb2feFgMBluyjYD4mbkqdPaR2K/KkxIxZCqAZ9SXqr0Wul/gZyAwK
	 JcF1pXgfE+iu+2RNc1zpji1+0xgAHVXi8F0b+EpAG6r1yaKVIg+3Mea+bG/uHGfpLK2Ne
	 3mbqeocWIVvIiCydkLF8H2x4JRRnq1E9LvY4ZgpWlvd1LzfRtYEQAdfTigQ+oF/3KMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061957;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
	b=l0QRyBLJZJKOxzqDb7D97WEExPXy/CDorAF6RoXkPgtQSLuBzJN3w3fWSEZqcU1uBBMX
	 JMHFT64PjzqXy8E6G0nJ9n7cU1o041MAfwlKlxp7aH4O9cjLATn++hIeB0x1nUCf+GcT5
	 fr73z6mG8SPB0AyxENPXl1k1ORsH2aHaHlK4f+zuGSGe6jiaLxK2o+jvTm3jZd7GsmYKU
	 QDMY1nTA7AZXk1O2vnin8VqAlPG4sKZITAgrDtIcaGoxoyA35y+71MJ9UJZEfQOsC7L4t
	 7cvj7O8sbT6KJKtpp0cWYNtcNcbnmM0xRrjlLb/ZqKbqajg2gdGLsUUgyT9hT/WkSEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F+brs+B9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m63FF19E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF095606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF095606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F+brs+B9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m63FF19E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061956;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
	b=F+brs+B9tSnpn88NA68qzPTEMUlkMM3Rz+SdFTQhpvz3MRCR92910o4L+ah+2XrVwBi59F
	qexpn8QLVvBIzB6lbkxSFx+r2reaeOjrFoHxaH7P0ZIrZ/jKxTdIYQqjtWR64cWcEPmWBi
	KB3Yb8M3cbbWnqeqYZLrHK2vMde87Qg=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-eUNC3fqQN4uU_trYyNoQcw-1; Mon, 30 Nov 2026 18:05:53 +0000
X-MC-Unique: eUNC3fqQN4uU_trYyNoQcw-1
X-Mimecast-MFC-AGG-ID: eUNC3fqQN4uU_trYyNoQcw_1796061953
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4fc2d32caso150208867b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:05:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061953; cv=none;
        d=google.com; s=arc-20260327;
        b=a/Wca+pJ1U3WQh9V06XqGZp7sLNpNPQUOGbcpQLsjTNDm7MeCt3g8tm5+4Hn9iek9F
         oLzOSN37YEWsow4Ntd7/LNbt0SDSUvNlqoox9hrLoEkT5EqgoXzHh2SZECCY2llSBuze
         Gt96dTGvZCVhChmBCxhzESZPjH1ZcLNxP3+pT/TjAhqYacamK4ShmRkev0WLUPGjxcot
         HfEfkoy/l1DvpiRaeDB44V9ElQCxM0oCpon4Wswbfk4xuiEP0//k37zqQlIXidpQSt+F
         NM2AvDdFx6y8RGqRB2NcEwWJPJeddFOQ2DRLQwrVH1sPtB6fsR58XCdVprcKsy/CyK4a
         BnhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
        fh=SNtyoQpQG/7wbFj3R6R345fZzNHC6gOKfcspHVqvGr8=;
        b=F4+kC6WlF8ZO9xzHyugqbIe3A5N4MAjIgh6MPXC5tDI47RgthSwbgBB9X15jWeDNCq
         +QE7ppQh4TkGWypw4NlwjAACh3bajTkftDRKtKGb+80HJLgvrrFQpyFzdwpdL+zfY6Ys
         AeRkb0xuCOyIENva9pG2vGlkEzOcd17rIVItVXpyta0XlI+63bb2aXkwwd0mP8CbsQYj
         QNSXUgTrfYiiwjWQWv75bJBMQbs4RuUdamvAGuCtn4Si+a5u0cvTYHl7fM2neXoXa7Zz
         NIlynvs2K7UR8r0Tdwuh30XzcRkTqmCFPI5ei5T9GtnrqpySH+a8OiwSXtKvciy4wQZ6
         q6Fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061953; x=1796666753; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
        b=m63FF19EgNBhDX2sAzX1u7V/+xbF0TvaQCQ64qmlyhdrhXpI9nS1P3SLchyLdvODGw
         tVZfghIhzzj6V+DUNqsNb+kQ/qjrdr49ILPABID2WMkkj9Y39ovUAFo7J/ZqTdw7qem7
         pR7FQbdCdN2UhHI2mVtMD/0ZG48dCLkjy/fpeEl0yjNbeYI3w3b9FLc9/J6aXQnWDjUR
         CYVorF3x+mzV5EzstiTbJOgd/AdxKpQgArrT4PGzPzVMG1HIsfNTCsQYBedAky2kk+Fe
         Tll7IZQygY/0v3MaZAEb9zcePCJQXbu1pE0U74Fb+oKgeWVswMun92XTyDguPX/s3bpC
         KiBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061953; x=1796666753;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
        b=rMWL+JmiyyeAlzHu3e66cEUgXS9q3JiBXWfvhh9oVyGd1BNZcoGq8b5SNPGMnIRfNV
         8IEpSYuY/nByFq7wtVXVU4odY7cu/ubBSJJjmKY1yR7glcCZfJWWevFyjZiER4JP6gTJ
         KiogmZ8bbs6lxEbdzZNAdkm6cdT4o1hRKwDbRdRMMzLnkE0s64R6HxuPMluBVZHdSXKs
         9doE58de7Fg2H/hXtZiqCZxY07aJwTrchCnC0aoYUnbvTj4PmnS05r3hMJXPEooR8q2k
         fn9ev9/iEk0XzwiRzqaQUCg/qiG4SRZtMCc1RHY8D+QwJMOpN5VTJVFH3YPEb/ZYxd/n
         02DQ==
X-Forwarded-Encrypted: i=1; AL+hErEloXJ1pjuJi1llJCb09TEXLnS43j8c85po34KA3CfYLBVIlieTnul5goy+GBJv8KsD19XROqJtXhdNpMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+W+Vc9478lH3Ilixcl6VDLEOIDaLZnAWaSDHF+/PiJbH79QFl9
	9TK+ppcUMFQyYkQ5niEqwUcAqxizozqDsLBCcgjoYrMxthNxcEf15NxVhCtvu1ZmuKG4+ogjvdD
	ew30OI4MUhJy/98A5wxcBLx2Y9h2uDD5gPkoZL5r1z0o2QbA6PnxLo29dyFC6mXKNu/nkUcbiTF
	p8DWRx623j809AqEZcvfVYbv46tgt2T8Txn/dPQp5i
X-Gm-Gg: AZFdTZeCWZXHi7zJpzblFmfOi+z0Ikw0tEwNxLjJ0L4i8l/rvQx/rKWQ85Z8WgpPShX
	mflGOZNbsr4RWx+lDoT7rT7im5mnova3IWlh4c47bWbDTJSBBPAywoeX3Ctco85ZyNAF8+6rF1O
	nhj2bxNZvT+0NbEswoBdfdmX7jguN4xugI881RgujzUwjvqYeTz7bkZBxx/2J+on/ZA8DCim9xn
	GymC9PsygoDB9n9fyuS3dK7VsLOPzmw0CAxighXYn3D0g==
X-Received: by 2002:a05:690c:4b8b:b0:8b5:6873:52d0 with SMTP id 00721157ae682-8b5687359bbmr80397097b3.78.1796061953027;
        Mon, 30 Nov 2026 10:05:53 -0800 (PST)
X-Received: by 2002:a05:690c:4b8b:b0:8b5:6873:52d0 with SMTP id
 00721157ae682-8b5687359bbmr80396687b3.78.1796061952601; Mon, 30 Nov 2026
 10:05:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:05:41 +0100
X-Gm-Features: Aa3M54pD_ONIs742EzqzjnMyazCNAMqauYh3xnkIvZVjoiDK7Pv54Clt0bzAksg
Message-ID: <CAHc6FU4Fyg5qaNg6W_Hw53mq0-UfbZVrNg4t+2YokTbvjrFOSw@mail.gmail.com>
Subject: Re: [PATCH 0/4] xattr: fix AT_FDCWD handling
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Two bugs in the AT_FDCWD handling of the xattr system calls while
> reviewing Andreas' patch that lets *xattrat() accept O_PATH file
> descriptors (cf. [1]) surfaced. Both predate that patch:
>
> * fsetxattr() and fgetxattr() operate on the current working directory
>   when passed AT_FDCWD instead of failing with EBADF. They're
>   implemented on top of the *xattrat() helpers and since commit
>   f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in setxattrat(2) and
>   getxattrat(2)") those resolve AT_FDCWD with an empty path to the
>   current working directory. That's a regression since v6.15.
>
> * listxattrat() and removexattrat() fail with EBADF when called with
>   AT_FDCWD, an empty path and AT_EMPTY_PATH while setxattrat() and
>   getxattrat() operate on the current working directory. They never got
>   the same fix.
>
> The f*xattr() system calls now resolve the file descriptor themselves
> like fchmod() and fchown() do instead of going through the *xattrat()
> helpers. That fixes the first bug and leaves the helpers to the path
> based system calls. With this Andreas' patch doesn't need the
> fd_maybe_raw class anymore as the helpers can simply use CLASS(fd_raw).
> I've reworked it accordingly and it's the last patch in this series.
>
> The new selftest covers both bugs.

Thanks, this is all looking good.

Andreas

> [1]: https://lore.kernel.org/20260722151023.1308069-1-agruenba@redhat.com
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Andreas Gruenbacher (1):
>       xattrat: accept empty O_PATH file descriptors
>
> Christian Brauner (3):
>       xattr: don't route f*xattr() through the *xattrat() helpers
>       xattr: let listxattrat() and removexattrat() handle AT_FDCWD
>       selftests/xattr: add AT_FDCWD tests
>
>  fs/xattr.c                                         |  73 +++++-
>  .../testing/selftests/filesystems/xattr/.gitignore |   1 +
>  tools/testing/selftests/filesystems/xattr/Makefile |   3 +-
>  .../selftests/filesystems/xattr/xattr_fdcwd_test.c | 265 +++++++++++++++++++++
>  4 files changed, 330 insertions(+), 12 deletions(-)
> ---
> base-commit: 4a3b05a191ed84099d4ffaff7d29f73f08d27408
> change-id: 20261130-work-xattr-at_fdcwd-misc-7b6ba7c0bc79
>
