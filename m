Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197166;
	b=tV6sT/jvnVv1rSoZoFIzccEsr4O9EheiGcTZBImaqH3v+ZGKCiKEe7BT5ETICHh3nP+t
	 unXroTn9CMlx/oY9df+wtGShpUnuZp1OUTmT8HDTKo7YWwejI4MlFOWJjlQDMXsfyHLif
	 4xBXYZlQt4Lr8Tokw4L4FiXTHtkH3Ic/McPMRZXHq1+0XhY5hIIcOgv+vpd/sQ7CMkwkv
	 PRdA/ZYNvhDe23robSjiyxzokzFTMA9IwWa69P80AMBR1p1itmxWU6+NazVIFI2dRVdqm
	 jTXHEeij+2U97Ol5KaAidt4Ygp51umUIyS8SW2Ghhk3lafBD0xWaSuGSJAnLT+270gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zwGsLJOD8yqwJh9IZMvjLdd0BJ/y7dq1eGltTfANAA4=;
	b=L4y5saQ3JTJOn/HNTbTkVY2xBemizC3RB/AewDZtQjOWxQEKXf1Kkhm+BxjvGoYGsyVs
	 lA9MHJL53pcG2NReNIviRkhm4utrqov4ShWpWibyrRPlDDErAvW1bD0MB1erejPgeg8Ax
	 Ib5rf0U0TGcbVzyp9Qu6Xyxk3g8O186BhRN3wZo15OyALb0tvByQz9WuzUVWyCV8abbAl
	 rh9JskbdZ2vt4gHaDuOX2+wiFG4W85s8UsblP+MnoDV9NFLCha0SDQF29A67OBg86r7ur
	 uKDLvDvM9wPZvyK7Hk2IPRQF1dRTx2pz3awPfaWg2zIVux/y0bbSrrPdvOUy7GoSS0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPPjKy8w;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5F0606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5F0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPPjKy8w
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b471f641e1so10976351fa.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197164; x=1797801964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwGsLJOD8yqwJh9IZMvjLdd0BJ/y7dq1eGltTfANAA4=;
        b=TPPjKy8wIvWWPIdDMS/MY2fTEQrEewHZ0S0bVBKUeT6umi1EbjICY0XgoFCndGBJYK
         g25MaIM7Vbivm2X8iUAVazuXIBgaJ7ZPnmrYLG4zJGThY98bfiY27ZKp9gIyuJSXLPPA
         8q7cIIfew8uku89AczFFYdBrj+qJ7oHcqAW1Lo4zHXzIkix5RHiu/qHe/VOd+GHoXRZk
         t+nzUIz/t1bYGJgzW7Nf8Ea23oyQtcG21o1wxaxE+l7gN7cV/IM7c0mWM5agtX94SE3K
         CP+jnLM3Z8KRaNbTQin12jd46vNNuHfL9TqO2DttU6MHqwdC5chQJvTkdi/Z6kjIwu8L
         e6EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197164; x=1797801964;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwGsLJOD8yqwJh9IZMvjLdd0BJ/y7dq1eGltTfANAA4=;
        b=y1G5259AAqi2QF2GXCqiBUcL2TwxMDHI4iRRQpSUgH4nWECDgUk9QWWQFOncVIaBty
         YAUXitWO5TLPf+spPBTvgdaaL8O+YyNBtwUslgoEK7wjF2FHNdtA0O/vJ5qEnAUwNCTj
         q5l1m7vGHb9g4tKgVjlvb/DNIxPo0tGt32YUGEwoJSrAXC9/uFfbEfZIQDaPgwRRWz6O
         vfaWK4OTXypMLhETEQ+sogGUxsnPKqlJH4r2mpC8g/529oWU01h1L8nlyXEXqMFrKmAz
         TcbHd3IN/nbyUXnTB+EFegw12RFRFTvXZPf0La17xvLGF4cDM9eMyfOFICGN6VW5JjkP
         Ilzw==
X-Forwarded-Encrypted: i=1; AL+hErEtx+9oxSP3vbag8ZN50wlo+5MTc2k3FpZdpHm/b/8nqUhyi9OOYpjvm8923tWkZkkIJGjg4zpCyoiecGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhdFYt9aXvs0+NqM3zDdaIThPw8NavGRUALeY4WDGjTqzYX/Md
	pexQHHgv9KUsnSwQfFlXU+EBilmsoU8jcptlFUEj8IoWIbc8/gGP94lF
X-Gm-Gg: AZFdTZcE3y9u1Qxh8ViLZMwCFZ+FTX33++5YEwdfyuu5eXHPQ4ERYMEB/QVeE6pApSM
	4QkOvp8VevaotCv9igr+7VxdzeEYyY+2t/u90YXdaQ4t/VlQSqnONDb9uOjiD4gml60yyk4T36G
	BpILgCQ8zSl/zYdweJNwT3RrJfzGVCZxKTVBJ9ES2tFgHL7h4nXg6jjgVAlyyOmMpTS4V6s5aDA
	VoANNPfWCRHIyUb9ZpopXmSs3rRRdkM7UJ4GI+JYNYjep1+DElHwvotSc3RQTmHv52nuSmUPWv7
	65dZYqvpdJPtVJA6Ry9yZxDg3d5d9FSxelQyCSIs74UGwNuWn+ta83VB1p2vz/03ZlVjsY4HNkx
	/BX7McbKtNe12/FVWCNdtCOm5B5S5MwY9mkpiYEO4NRlMoevsqz/ulo6YESJxbwmW0JAlzXKFAf
	xieVhn4ROVsXMm1hi2slgc1pCEiVJgWYtOVJzYGfIqCJVqP1F6MbavA5eAxvry3M2ZZpkMoDd00
	QLwPt9oFzSbAAPIXMfw5eZ0p8WoG7o7wn+bOiQAaDoEnDVGDgxhoRvzGjcDjmIGrz9igfZ/22Yb
	3zm3/CgwYg3EMUwY/MldbyH8bzQwhbDgkFQ9lWeblNZl55IyEciMXmhagCHfMTO7tKnd2t2KJG2
	e7MV3zhVprRZ/N7Lf7l24Ow0vLFfWpfQw9frorj8HodZhRX4ADIXzWs1P/iWVYvOjww==
X-Received: by 2002:a05:6512:128b:b0:5c3:7f98:6db8 with SMTP id 2adb3069b0e04-5c5189db573mr919165e87.66.1797197163417;
        Sun, 13 Dec 2026 13:26:03 -0800 (PST)
Received: from BlackArch ([81.198.238.206])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd328dsm859589e87.63.2026.12.13.13.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:26:02 -0800 (PST)
From: davispuh@gmail.com
To: miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	linux-btrfs@vger.kernel.org
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
Date: Sun, 13 Dec 2026 23:25:45 +0200
Message-ID: <20261213212553.43715-1-davispuh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On Fri, 11 Dec 2026 09:31, Linus Torvalds <torvalds@linux-foundation.org> wrote:
>
> Now, there's one subtle reason why we might accept more than 255
> characters: Windows.
> 
> Apparently windows also has a 255 character limit, but when they did
> their (completely broken garbage) UCS-2 thing, they made it be 255
> UCS-2 characters.
>
> That's not the same thing as 255 full unicode characters, but if you
> translate it to a sane format (ie UTF-8), it can become 765 bytes.
>
> Put another way: I think we at the VFS layer should limit path
> components to that. And because 765 bytes is such an odd limit, let's
> just make it be 1kB with the terminating zero byte.

Yes, please don't enforce filename limit smaller than 765 bytes.
My use case is that I have a lot of Unicode filenames/paths on NTFS
filesystem and I haven't been able to copy them to BTRFS filesystem due
to `BTRFS_NAME_LEN`. This is why I have been planning on submitting a
patch to increase it but never got to actually doing it...
I don't remember if there also were issues with path length limit.

PS. This is only reason why I still have this NTFS filesystem and I
would rather copy files and delete it.

Best regards,
Dāvis Mosāns

