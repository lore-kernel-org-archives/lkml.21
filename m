Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245944;
	b=1AtjI4P0CYZNjbJskI+mi4grdslY9/4Wb6HphErjlnbuXzqhzDt8v4Xj0VsZ7nk4nNLA
	 01xue3k+AI90qQjdHDZ5q7ZciHfVZIoUPKn4yacdnnDRvc0fEGPlsTg/aDPtqzwvOf3aL
	 WRryUSJfWtAuAdP/VUUvM/VgELc0ht1TdjB7K+cEaJz/Ao1IpB62iGpyoWETithHn9Twx
	 v+sh2BO9VEWyO5xBFKsJecuFi+v9YB78waI5vuvOWKP8cGcYBFqjcPyh9roQSb0Opfq00
	 EaZRlElze5WwPE1PKn/HearMEmCJ++dLMvmzU5MkdUfL53Mx9A0yceuyJbVGQXafZ2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
	b=GnvWji8hnHOSWaxaoq8Der8idFSTXWILQhOBLCzY3g4Xx2F40w6k8BKaOZTz4hcvNfQR
	 V0C5eYm09v5n9XvuUY1Ass7oAC3Xzc+c66Nj9nX3uBQdPJgCg7Mlej2VPdcX8QzRB/8VA
	 QkNSK6r5BdymvuAObuoYMr7GTywSUhqLe7K50TL7hpdSo5KvaspPx508XBj3VAEzexxb+
	 e1z2EQjbUClx3OvaVULnckBU4YibNe2xVffS/zJCq3AqXqPd7jUFs35Cw6ZhbrfPzo5my
	 me6aXlN+OyczqKpz8kKsbS+hG+WLSFO6/h6w9XGsieKSAYZ7q/HqJ2qs/ZxLbG9CqyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KCDqSkiX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36AC606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KCDqSkiX
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so7368360eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797245943; cv=none;
        d=google.com; s=arc-20260327;
        b=HD0tWTFBA5J4VHtTd+SBkS1b8EtskTlWBBK1diVznH1VQC4f/uxmYL7AXIUh3CI+Rz
         DDQd8puXL0mBDqbaQfpevVU3T5d6F2fOM2mG8UsM/OrSd6C67CGS3EH8+m31Ct8pVX1p
         Y3WWamgJSP+0dwMajnDS8sulhAK8pRcCSFVJs3pQiK4RsuclmBRjrmJFnv1+JJGcwVKS
         hukmnsIve9fXe1jsclY6vIwzat86wldMkp8VaPYfPRbsb/PuOnwP3fMNAtlgrfcHUKZ5
         a/HKcRtemchY1goY39Dmc2Ss58md5rvLNdVBY70Qn6zZjqUz15aupirOYOQxvShdyam5
         Lu3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
        fh=x4qYjtd1v7sM4n6EAN3q22O/nIlb+TAel6naBKNeyJA=;
        b=Lf0DLF3GBU0cP23N3HRUbMHDlhmDC6dr94CjkumTC0i74SI49xWofEvJ8pZ4/yGN5H
         j3l64KcXCYj+/w/EuwSvqh/VpnYoa41w8R/MHq/XBkqkj8fhefoJYb0uTx691QD4j45f
         K5lK/YjoJqgDvfk9xiLb1HcDnN5JijifYup7YOgz6BP4iE3CZgsbR6KesB8ZlTkZ482p
         4tTsZdXWMqM9RszHnUOwc0VrCFfrYUPSEfYbF3OEF/UD85US3bN6QjWs63INrcpehf/h
         YL1DGQXfYxsCSxdnJZChtw0k4FZRuvfuKKz8+BT0oqkTjaQbKSXOHgkxXWvl9aXCojx6
         a4IQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797245943; x=1797850743; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
        b=KCDqSkiXfwcclqbS/tlDp+O/Doe5+FsKYXv/hFzCUhpXWhl31daOatxqgW1m/VphD4
         pRiTPNyRC9uNeWhtGUuXab/56vVA3MqKvLoIPcWnqe9JIwkayELB5o78Jy8gDA2be8V+
         Lmxsnn5BPiZvpx973bkQoU3rzOeuBC5ebwjeheZ4cnBioaNMERwbC8tDNym4sC1LoV3x
         d53ureDWuikdSjcNDZYYUPpLS5AaPL9gR2kMaMOmoMKPDYRJRnaK8Tnnqty/uWA1Wvlz
         vuRJGTe+2wPnhiHmp5Y54oY7yWuHyQkbNDIEkpvjih7HyCJFxrbOBmHu8MizR/JbArGu
         nCuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245943; x=1797850743;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
        b=WzEYO6Xj5/xrivKvqCpuDkjWWpq3scMdAH/AC635c27HpBeAM7wk6xw/yRCyY0fMO9
         OfFDmMbFfMDyw0J+CF9NSLxfagqhxUK8tfw31H/2h0IAQbNtws+ZTNnZ61oWQm+GXp4D
         kUlUNJ1yWFzJu6NwNuuelZhpKYAvWJ/ZMZde+CzBami0JQdFew6AXsvq7LZkB05OH7wA
         emIDhrk3HvVfc0B1dt0nW4lMcihwdV0luH6inOEzERFASia7iGxB7oIIKVdfLffMKCGh
         cza5ughAka6tqVpsIEF1YIScXDSKw5OB6Dz65pWtdIpWALxMh+3N7ZeID23VoWCH9IKl
         uubg==
X-Forwarded-Encrypted: i=1; AL+hErFgYdehwoMQB4HccXlHbyutc5Z+2EzOOEVF9hKZO1ccnPH/6n8qcvzCaLX4/BO2TEjklSJpnJdQqpls5ko=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3bPoRihIZRsnqP9PouElmtsLrPckYl5Ogy61qSGwrEvBGlysw
	snoHTZV24LeRgtCmQg0axKXYHCo+KjFPhHuwewdt+okq2kX+cfXnxOG+y4F3c6M7MIwBKwu0DHW
	TZcN0cA9TivvPZ7Xd2qO/6EmVfxpsBCxfsGt+rpuo
X-Gm-Gg: AZFdTZdCCySRKYDRPCQ9suBjp5eMp212aYQ1T852iIlnooPgODwnTZPnLDld4rU38Yx
	E8SYU8pKMKKd1RjDV6D74KyKZvhXfu7e2a2bXI7Alk3jMpD3S1nT8fgS++Y1ba7eYIA+FKFjfyQ
	cegV8+JFTtFuImBhOXmWlg8PLcKl9BPRRbfsAqTNfsMVBepIinLPCI8OdUcS3U9hrGMqYR37cC8
	v5OyoKj7S0CIaRfj4Q+bbn7bRYsMVXVy+X47Aye/yb0E9yKKigj90GANTrF6SrMSVyMcANH0VvU
	ZI4uqcWBsCWk20k/qT6yJ80Vq+g/ClzJnPaSA86HkpUsdi8QbKJw00t/m3/2HcnIJkK7Z+IRHYH
	GbzTY6J2i7v+VHXgoGdEghldDL/5C0dU55goqr6Bqb+0uyy29XNfjwQ9We3vfMWtGX50TOgscmL
	aZm/wcbmgmJsloSac=
X-Received: by 2002:a05:7300:2153:b0:387:6eb0:fc90 with SMTP id
 5a478bee46e88-389fc93c403mr7852923eec.16.1797245942038; Mon, 14 Dec 2026
 02:59:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b1f898f.77af066b.f53e0.01e7.GAE@google.com> <20261213223035.f351ec0c3b42dbf9c655cc0d@linux-foundation.org>
In-Reply-To: <20261213223035.f351ec0c3b42dbf9c655cc0d@linux-foundation.org>
From: Marco Elver <elver@google.com>
Date: Mon, 14 Dec 2026 11:58:24 +0100
X-Gm-Features: Aa3M54rbw2G12xY7Ly7_0Z1u6ZxgK9zHTt3_d6WEr3u6kDChA2d2VO8ZXfa8wXs
Message-ID: <CANpmjNOYxkEbB-SWoG7t+J9DEjMshpp2rKgLtZ4ZucVg455E5g@mail.gmail.com>
Subject: Re: [syzbot] [fs?] [mm?] KCSAN: data-race in xas_create /
 xas_find_marked (8)
To: Andrew Morton <akpm@linux-foundation.org>
Cc: syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com>, jack@suse.cz, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, syzkaller-bugs@googlegroups.com, willy@infradead.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 07:30, Andrew Morton <akpm@linux-foundation.org> wrote:
>
> On Sun, 13 Dec 2026 22:15:43 -0800 syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com> wrote:
>
> > syzbot found the following issue on:
> >
> > HEAD commit:    c7e6e95444f8 Merge tag 'ksmbd-for-7.4-rc7' of git://git.ke..
> > git tree:       upstream
> > console output: https://syzkaller.appspot.com/x/log.txt?x=12119d6d580000
> > kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
> > dashboard link: https://syzkaller.appspot.com/bug?extid=3a6ef48975242c6cabb2
> > compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> >
> > Unfortunately, I don't have any reproducer for this issue yet.
> >
> > Downloadable assets:
> > disk image: https://storage.googleapis.com/syzbot-assets/9d876320e666/disk-c7e6e954.raw.xz
> > vmlinux: https://storage.googleapis.com/syzbot-assets/7205595b4e60/vmlinux-c7e6e954.xz
> > kernel image: https://storage.googleapis.com/syzbot-assets/a6b3a010537e/bzImage-c7e6e954.xz
> >
> > ...
> >
> > BUG: KCSAN: data-race in xas_create / xas_find_marked
>
> Thanks.  This should be fixed by mm-stable's 1d67c218bb60 ("xarray:
> initialise the offset of a new root node").

Let's try this:

#syz fix: xarray: initialise the offset of a new root node
