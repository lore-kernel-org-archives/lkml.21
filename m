Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132647;
	b=xcYuK3yv2EC1lTER95Oljg9oFri6iGfm+pkrep3IvyW5BvkZ2JOqwCKrx6nlVO21sPMw
	 gZiywb92C3TXb0iIer0Ra2gBcl0hPgbud+R5QaXuV168qknf50d+wmvkHsxd5pUhsGpp+
	 wTClOfE1/vm5uk+GmIswNs2ZwSiLfjCx9afd6VQ4kzhF6eV1fGA17WDv82QjPOov+bz91
	 TcQSqHngkQNFWV5JAENTsZ79t8kOOZ+ivnr4SyazYSa2krVy4JfvudBhsTUktAUFo7PA3
	 2q7pcX/zHMc8vZ718RG8is/F/Y6VjdbTKLEvt1f1lTvc8e+nixV4aAOFX8YCcKV/ugw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132647;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
	b=JRq/Xru/ArRmFzI2inrRpCgbj36UBqVWa3Ai59OUZ25mwWk0m9vWhDVNIQfYaRvQbRT4
	 t2yo45PWBVcrNSG/y18e6SglWKkVbaMIiJbFugyG+byqnM2nhv7eenkZRnqUBAj7rKKcc
	 KTfaJ3TAWyfzjO2BRa8k3k2oiSw4i/U6FgKACCqNkAkK5y/Ldsz0avH319T8Lh9wfDGKI
	 VUHH11EoToGCc4zaZuJl3wZ7nFDlKaCZQUaI+t9NcVxfzCaljILsi6rLGFH3zQx/Rl6AW
	 38n3Xb3W4wznD/QOKNHc+NN9h2MTaFaJ7CrSiqg3FDPc/unWFmdLMwSLyPCHAbDuIzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tt7nVQu2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rFEEEPgD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD30606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD30606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tt7nVQu2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rFEEEPgD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796132645;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
	b=Tt7nVQu2egv3OKYeQ7ae5H2KyFZDYWf5i5ymTtnCiZPYkznIWoQBykh8kiFiP6hL09P6wr
	oomysdIIis2LysS6tolK+Q2MBh0TKgaXM/Ntz1C+VKtkmrgXRhkRZRjPH+WwqQrwpMd2nS
	HnN9eIBe9xkiWJvM5q0flZlWXNDENiM=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-586-rj_GZVIJPrWW5xCqcP8keA-1; Tue, 1 Dec 2026 13:44:03 +0000
X-MC-Unique: rj_GZVIJPrWW5xCqcP8keA-1
X-Mimecast-MFC-AGG-ID: rj_GZVIJPrWW5xCqcP8keA_1796132641
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3ab32495d61so62834921fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:44:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132641; cv=none;
        d=google.com; s=arc-20260327;
        b=O3u22inHGseD1XGalBIXoasMS7JkNek/gSF1GC6YxORocR1Lyj5FFKwEbUZeyk0Zf7
         SohJRntbDrKk1EU76I+XlduMqkO8OdFYWovQ/eZXbCdCxNrV10QxngX9JoiqeI1ZZ2WZ
         OQyMd4k6ToZWhc+p1JY9M0zA0ObxoFSzHpABbfa4KsG5UbFOP2jqXPRu3Sds9MD1W31D
         HTzQfMi8Z8FUEN/Pt5w2HV6K0RHJzNKsuNURlU/HBxyHL5hlJtI5f7YgBlYYpe1Ar2Yd
         0vaHtBTc4n88k7PIGp53pdfCugu75wEyc9fPSg19gF5tjeKCNa2CCYT08QSUrTPtK/wS
         Zhow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
        fh=QkBEFbSZbgxGhjzRIQnO0hjM2eHPCTX183zVvzblE8k=;
        b=SY5mToqVjtmAi0cEGio1TychmLYfFGmVitrISzTKeHSgiwLWcgpcmcePHslsQur6g3
         +fcNaJQAcERakbYUw14oHbkdnwcwcUH+19R8qwnxQgmUX2u/mXDy1K7k+j/Vqkwa2tUc
         DdiVHAxLCRmHSAa50LFkXy77x/PiN8Ft9NVhxDIp4NiyhepB3EdEg/EoEeATdU1b44ek
         VcSylFMvStrxxhgdy+IsF3W30P4xhcQf+lMd6n7MArDESdKB8hFWrCIMONSalFKRGmIP
         aBwfKsiAEEMJRm4Q72CiNvF5iA3RWzxaoUSTiNmF8AGnu6vJlQFvgXMqksD9pENy0wPR
         oOBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796132641; x=1796737441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
        b=rFEEEPgDWaK6Py5dqcj8wsioCZmiC1+rl2aU9sYPQSXhJSrwYLjV2u4guqeOENMLCX
         w8PfMJ1oaxnIcuZB6Fveib87Tg0ZWkfxnOR2QYebOOJuF67LLl8s+z7uiTVYLVmSIH4+
         lcg51jZKEF72v3vtSWKjKm24CjI7+onQRpdAMWUNvgnm3ExUtGvbQ2yGMO/l2x9QPmhJ
         ymMG2NlBzBMEOroXwKAMwf+Dx+DUiiEvBwKoKVA4Qx4ozzgjudp67HrCgTcQGtzH6dks
         3vqmqUCnbxiv4nX6ga7BIllC1ZZGBo06zf0KOESGLmgLCCGMTKTIz3WTl1xo9TnlKNQn
         gOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132641; x=1796737441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
        b=s6UCbys3GErSa3LSxR0nCvwRkUIt704CMVnOHQ5AotUchJLL+9zSVYv+HGOtHyBnyj
         U1YzbdeLe+WGGtM6JYQKKgFYtapCifDQeq28L3YfwV2L/5+Y3TeuUMsiI8d64UQ8my8R
         i1becF3y4a6exCucmhaenSpM88qUfkdrnQQ01SAvPQB6MByxcj+Vh2kUD/T8/S8vOj82
         4TjiFgczOftUXknCj9Xf7XMnhCnvGA5YWEQxHaSDkMHuqozHBgpaDED59IQzE/iMuH8I
         IrRK/3Dcn/zmpp/NgQIiaRxPH/SSD8sMd/6XA4xB8B5P6Mqhj2s0ND3wvwfXIBn7xtLt
         Hbzw==
X-Forwarded-Encrypted: i=1; AL+hErFazUJSL1FOCSpgrTwIZMrVSQ3J6Ic0XHtGVydmFEw9Jd7BUjpIAyR7JHaP3d3a/zfU3DM7PJHJeK1jwd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8e9Fwksy9xV6PMwjUPT5BvpWuLchWZXYZDN5pSz0gYJ2w0YFFF
	1CtPy6RRwEDhn4pszT4zTyYYRBI4P2uRiQJjpKp8lO2qSUbHKYsuZMOU0RlTCAA0iUpXLEaB6qk
	YUOBeekAWARtHPDzjeYJRxNpgidb49pVaUzolHrMmyyE+4aA3E0rk5qzyRDZdma1qnhxdHVVKjc
	rLz8IiTF04afmDwzJfVKkrCmquL9Ft+8NfvH0bIS8=
X-Gm-Gg: AZFdTZf1iY5ATbZnmOAGyjcDUHdA+Qm5H1qbJIJjfr5/9BGLywcmb9oe1kqfd0ZCPLV
	V0n774/hs9PXuDD/v0IRxR9qDebvA3j15GrZ5y5pdRTSHKTqzoW/wI4FhTibCl1rUVCjUTAbURd
	gTg8eITivYXAlI/tpK2a2K11g36SeHm6q2Sj3vnOMKFTj8NVlDtE4i5CVj8fhWn7CGp717cRTDE
	UX0J0q7mwG6yXElYpBuVE4DLouuvCf9gfWR7ebsnhyk11g4jaM=
X-Received: by 2002:a2e:a98d:0:b0:3ae:7eee:15d2 with SMTP id 38308e7fff4ca-3ae7fa63ad1mr119760951fa.18.1796132641461;
        Tue, 01 Dec 2026 05:44:01 -0800 (PST)
X-Received: by 2002:a2e:a98d:0:b0:3ae:7eee:15d2 with SMTP id
 38308e7fff4ca-3ae7fa63ad1mr119760831fa.18.1796132641104; Tue, 01 Dec 2026
 05:44:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130182704.2728591-1-den@openvz.org> <20261130182704.2728591-3-den@openvz.org>
In-Reply-To: <20261130182704.2728591-3-den@openvz.org>
From: Ming Hung Tsai <mtsai@redhat.com>
Date: Tue, 1 Dec 2026 21:43:48 +0800
X-Gm-Features: Aa3M54pLY3YHeaB-Fy831fC2b_BeRlMXpZDLrg4RASiYVWotydjj9q2SWz2PgIM
Message-ID: <CALjSBEvjx1AJCiEp2pvY_9uU0HNsCd1SoRwMUfGwmVpCCq84jg@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] dm era: refuse metadata rpcs once the target is suspended
To: "Denis V. Lunev" <den@openvz.org>
Cc: agk@redhat.com, snitzer@kernel.org, mpatocka@redhat.com, 
	dm-devel@lists.linux.dev, bmarzins@redhat.com, thornber@redhat.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:33=E2=80=AFAM Denis V. Lunev <den@openvz.org> wrot=
e:
>
> From: Denis V. Lunev <den@openvz.org>
>
> An rpc reaches the worker in two steps: the caller puts it on the rpc
> list, then wake_worker() queues the work unless the target is
> suspended. stop_worker() raises that flag and drains the workqueue with
> no ordering against either step, so an rpc can land on both sides of
> the drain.
>
> An rpc queued before the flag is raised, whose wake_worker() runs after
> it, is never served. The caller waits for a completion that only the
> next resume can deliver, and it waits holding the table srcu, so a
> reload blocks in dm_swap_table() and the device can no longer be
> reloaded or removed.
>
> An rpc whose wake_worker() read the flag as clear can instead queue the
> work after drain_workqueue() has returned. The worker then commits the
> metadata beside the commit era_postsuspend() runs in its own thread.
> Both commits allocate from the same space map and take the same block,
> which corrupts it, and every commit after that fails:
>
>   device-mapper: space map common: unable to decrement block
>   device-mapper: era: metadata_commit: pre commit failed
>
> Add the rpc and queue the work under the rpc lock, take that lock to
> raise the flag, and refuse an rpc that arrives once it is raised. An
> rpc that made it onto the list is then queued before the drain waits
> for it.
>
> Userspace sees one change. A status query on a suspended era device
> used to block until the device was resumed, and now reports the target
> in error.
>
> Fixes: eec40579d848 ("dm: add era target")
> Cc: stable@vger.kernel.org
> Signed-off-by: Denis V. Lunev <den@openvz.org>

Reviewed-by: Ming-Hung Tsai <mtsai@redhat.com>
