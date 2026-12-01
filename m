Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132761;
	b=ZiHfZ90HW3lIVnR43toxMWp4p+D/uE5+wYxTwUGje7KAtjWsIB/ZziaGdKyCrLcUai93
	 hqZ5fiamXLzxzm7pVPHQVJh5nLEPmBO91fmESIZ8BOw+j6UgI0/gnC4KkN6g0wJiSgB31
	 GdafSVZKVUJtk5JwXqRihftDHfFeBMUIbtAYEeXzEFJuSSuHwihnNRlk6gNGOt67wJo/L
	 vh8qMGe6da0EAwLJocEn9zJY8ZedX5dCDYeafVfuJ1oATjGrF7phC5rWnOAHNZ0MJfWv8
	 Gwc4ABgH6+fhRsTQ1qpAaBOdj9licWvFS0iR/di0W8ntgyUivNG0leJ9FNl1VhdvVIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132761;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
	b=oAbSeaQXEm4S48BUhwYf1ozUEfIrghHcWVJlo0fceheoaft5MsUnIK6OtiaT2FTO1PYk
	 horqzOV+UKzzIp/gaT5Ujbqt885qO5JvVj2HnYxvuoE9VxC/iCbox3iix+yob6WVmyAiE
	 qGmauB6wxHDGA5Tzv0/gPgSbXOjYK2On0e8oJdERRx1WBL+W5WwGMbcqlt0V+hPH3J4ha
	 s606f9Zjc/dS+HUlr2DMJGrbC3SePyQd5feBXYGbErHbXo2v3zNEUSrcQGwsX47MpsHi3
	 +nN8GAsXogLw0W23zqIQHk1NqRkE55jPlT4ZQ04AI3YU5Re8IAVjGU0/NoF+o+aghYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DwlxXVa+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MHWIBqIE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5596C606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5596C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DwlxXVa+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MHWIBqIE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796132760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
	b=DwlxXVa+Dt+pDOHm3nJKlowcaLqp3tnZmle/HFH2npAQ1k9fg8S52k5aUg0E13lgNCwzWv
	HUbIgdEaBR+6LDhRFcxW0EdqmGS5JsRH43ZlUYJ3tFw6Nxi0bzoraqZjoQ1B+Q0vPD3Y18
	dmmXP47GQaXj6PREufxBJfMzykLmJ0M=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-546-Z0rFZt9BP9mxBClchgazWQ-1; Tue, 1 Dec 2026 13:45:58 +0000
X-MC-Unique: Z0rFZt9BP9mxBClchgazWQ-1
X-Mimecast-MFC-AGG-ID: Z0rFZt9BP9mxBClchgazWQ_1796132757
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3adef2bf843so46610301fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:45:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132757; cv=none;
        d=google.com; s=arc-20260327;
        b=lWjTNPaDMnKvhwwDjgicrRE5un5dN7LAS46TtsqBhdOtjBk3tyPvvVXS/ub4OXXaAr
         OYR3dKNdSEw4XW4pwy8BsSFvegD41pH0Ei4rEJka2UFgiQhMLnwxasFp2cWcdhMRWj5F
         /DcUyGUPwZ/0nxV9I/1BXG36U5xM+2iPOC4sm1sR/VlSoyenkMxPp5BlN4GbEs44BoFu
         zVZ1obmZW89MQx2jOjIVSL/E3B78P7n9qu38H6qoc3CwmQthWmGwA8iB1ollYMrtU+uZ
         pFeVsVeY50zYPNEtS3rv+vbcZ9tIihg9alf/lgkcmms2/sfNN6PyoRTk/mEFVSnEVgrj
         0mew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
        fh=vRUnefQRJ46IJzSehKx3POlML86UAG8PXTuydSLdsa0=;
        b=TfBfAy63ws13o7XWG2+dNfjM7Sr2rk0nXn0uJsWVWrIkvz/ozlcLwj1R3MiQwar2z5
         cLAemGcfCJppKf0v8nH+iVu/Qw4yNcDRwkV0/rVhxMDBJ3OxRk/v6QIUYg1rMfgohuq1
         WuBLKghhdzwe/j3hIAwEg1Si03wDWC05rAklgY48Cj9b4LXa0zA4f3GBD9dgOut4bFmL
         dRfs5FuVIZntpmVqzrMErtGq4wTiZPbpq+yrZ8pvPhrl3E6FJVSC0zmmqBpTa6meghy8
         R18HZsU1VlVoh1LcnjEss4pyMpEuVC45aRxv3BopcKKWZC58W9T9PqdrfOjn5WT1Ar+d
         4OpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796132757; x=1796737557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
        b=MHWIBqIEMZSkbsT6S3BuIf+U0w008cFXKK3u1s3/9nMc3XFr5TROGdUlhEBn02sSPs
         l03M/9FZHDnXmfVwXfnlAGGbXoqf7Jmp0mkj9r0mjFqqmKJHXJqZ6TA1kN4BFrHdRMaH
         EYchorS6Vy0koyh6MY0yCeCWcY04UldBB5HtjZksDyMIPtahYytxs3sGAZ6MODUOKX/Y
         WtxQ7r+WeFq75EqiXyTz18rnXQYujrlmXeeSTTxrG108qh1SkylmlpwBfLz9VmZCs6aE
         gYdnaLH4t/t4Sk9tRvK/Ug+5wUxP+LDl8RJiN8Fnp76/YxCOT8zVU5TFSb1NzDJefMvX
         zNmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132757; x=1796737557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
        b=xXKl9reMoWWI9PAjMAnO1isO3F36NVDM9X3F8GLSRiB0qXbjhYeQhVw6dNzmILP7dh
         bxsXSw0SYn7pAQh9PvuVYOe48EW6aeX0ShbIzuPyu4QLz8fY3eWCLMnhkt6xg9a6Nfeb
         POMah/dT90q1GM3VM4S1g5oLEpxz7IaEwPCDKlM46UQ29LcEGUQWUi/4vJhp/6+NsJHg
         Uspc6dUiOSy0uuCArrrcBZ0/2z1qfuFv6yEUEZBxEJ+DECCZ1tLHI8T0WXtLQDxyzTRH
         J/UHJqq8xuaecPrvBgUOewnWd6RNHmvEyEoMMXE5A5pxnv70I1bcSivVy1wBVfKvdRQf
         VqEg==
X-Forwarded-Encrypted: i=1; AL+hErHt7m1QMXXQJCcF10QjMdw+wgeOA5PNbDe0rG8UvBm0VuGqLvZuNH9xFvdNphv8A/bWiiX16UKJV9Xp/i0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7+88LaZ9Sq4CdTfvX6LbqQW/0pk5a34fNkXQ63SfvxDHbYEXD
	6Mv4IcR/QxZnXozkVA0z493ChAc5v7dU23pRuIH0p7+9aHr6dKWC/Ps9qFUpqc08Dm6Q0kUcFu/
	FZZVSSepFxRRT+ODuz1MNCkdG2p2NfI9KxuHLxc/154OVTQKsfTAFY6STy6LwiUxG6lokkBLoAf
	sufFcVNSxehCJwgTfvCgr74kxQ51Mpgg9s7XoWcXI=
X-Gm-Gg: AZFdTZe1NdYKjaT5nMRNsEdjH+1mEHoCKzHhkjwFC8WRIYxoJDWfc280qb1Fn3RcXjk
	Lccg+OuQvB6WzGe9DJF2+piVf1vHX7FLs8BttX6NXiOYdhzWf63Qq0F8QV+1iFFfZmlGtUVJHdc
	ZX7XFuNDgjZDn/8EIK4TcyhDltKEtOqsXKSHIaTK7wLekyARNpL9yjn2x8a7+WUYLc3XycK35oD
	tOTna6isHrqq69RaSQUogi1qhFen/dqQSIuWjsifdd0il9MFJ4=
X-Received: by 2002:a05:651c:3617:b0:3a9:9eb0:de86 with SMTP id 38308e7fff4ca-3ae7b7e86c3mr85227751fa.16.1796132756976;
        Tue, 01 Dec 2026 05:45:56 -0800 (PST)
X-Received: by 2002:a05:651c:3617:b0:3a9:9eb0:de86 with SMTP id
 38308e7fff4ca-3ae7b7e86c3mr85227711fa.16.1796132756619; Tue, 01 Dec 2026
 05:45:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130182704.2728591-1-den@openvz.org> <20261130182704.2728591-4-den@openvz.org>
In-Reply-To: <20261130182704.2728591-4-den@openvz.org>
From: Ming Hung Tsai <mtsai@redhat.com>
Date: Tue, 1 Dec 2026 21:45:45 +0800
X-Gm-Features: Aa3M54rAyQMufVPwHoLMo4YHlTieaBclwdehb2W5wsym2CfrGVwU9j31FufgYiI
Message-ID: <CALjSBEu2d-YEMq3v1NU7Sk=AsPgbZJkisuWOYVRD97_cjDwD4Q@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] dm era: construct the target suspended
To: "Denis V. Lunev" <den@openvz.org>
Cc: agk@redhat.com, snitzer@kernel.org, mpatocka@redhat.com, 
	dm-devel@lists.linux.dev, bmarzins@redhat.com, thornber@redhat.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:35=E2=80=AFAM Denis V. Lunev <den@openvz.org> wrot=
e:
>
> From: Denis V. Lunev <den@openvz.org>
>
> era_preresume() resizes the era array and commits the metadata in the
> thread that resumes the device, and starts the worker only once that is
> done. That is safe only while the worker cannot run, and nothing makes
> it so: struct era is zeroed, so era->suspended reads as running from
> the moment the target is constructed, and an rpc arriving before the
> resume wakes the worker alongside the resize. Both allocate from the
> same space map and take the same metadata block, which corrupts it:
>
>  device-mapper: block manager: validator mismatch (old=3Darray vs new=3Di=
ndex)
>  device-mapper: space map common: unable to decrement block
>  device-mapper: era: metadata_commit: pre commit failed
>
> Every commit after that fails the same way, the target reports "era
> Error", and the writes it tracks fail, which takes the workload's
> filesystem read-only.
>
> Userspace gets there without trying. multipathd asks every
> device-mapper target appearing on the node for its status, over its own
> uevent socket, to learn whether the target is a multipath map, so a
> target is asked exactly while it resumes.
>
> Mark the target suspended when it is constructed, which is the state
> start_worker() already assumes it is leaving. The resize and the commit
> then run with the worker held back, as they must, and a status query in
> that window is reported busy rather than served beside them.
>
> Fixes: cca2c6aebe86 ("dm era: only resize metadata in preresume")
> Cc: stable@vger.kernel.org # v5.12+
> Signed-off-by: Denis V. Lunev <den@openvz.org>

Reviewed-by: Ming-Hung Tsai <mtsai@redhat.com>
