Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000415;
	b=kRj5AoFANxaPL996kN5ma1orxHA9+pDn4xW5rq9DjhXHf3fFHd1w+g+jVA5FgFZb8CoQ
	 weQ2uDu/xeBcsCo2bBVX4JCxyELc0bwwQF0TnOO6phU+3/uNmzN9MJuoh4ZfwgXNZyq/d
	 ta+HqN0INCi6l9AQ/GliGaHVtwnd8OMLu43H6wKr5K61wPoXIRKoVK0o6TXIjc390EZhY
	 F30tFfLPg9RjY+4QZ4R8f8rthQHukHW5mGRn7ijwLaFvV37fgDl0J1dOnzmXMW0IzxkM1
	 HDhsXyS8KmPCEUuUZOvZlWIb0BSRzhw/OUUFXbbgitVfDyqMuqeqXRmG6Ekl+UxKu6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
	b=fAMgIizfKmpPCWABOwXXQfrXcU+BEAqZ9ZzLAHupX6Zq9Nx/+1i+dvu92rfGGKq74fDx
	 wbSVmpVf35XHPgaZ1Sj2m/F6TOzUHXRJ3aWbeoYdmxsQARcJm380n164WstQtG8sWQoZn
	 YZPR9Upy1J1ZGi3dZzKjwCo4BTqfiMre5PPBvhtNT8HUb7x67dv5ncTnT8gfUV/gRTceS
	 2Lu7pjUf9TI2gNdKgMIS0G/yd8fjRPNir6DhFNVZptW4g0jbD++ov0JgQjuBFxeeqy+IQ
	 fqaiTzYdzemnbGUYOix5IpOEkz8emOcr0TBtzmYO4LCqDwU0KwOU3yaLk7RDoYOIjug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BQ1OuPTg;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0A7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BQ1OuPTg
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so8268275e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000412; x=1797605212; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
        b=BQ1OuPTgIzYPaDfAUC2AhcxcMxU9h3F+/BNl3RVrUs5eYkyLJkMHrxe3zOjCHV0OSQ
         2vGMjzG4GK1fPc8otR3ZR9v2ValmLUz2/jyg0cn5wYJIXVr9Lz7db5d1OtqrX7DZAdnN
         181XbOjqbD8xzmHdv7gQcfWapVKilUtwHEGb3ooxL1m47/51NYEaufgpedYb9qNVwQOt
         HnOX4j8yZYqYvfvdDzRK/gX0b/+bJzl8IJbwpRLRPkqZn6HDpoUBbkYbGg1VvUeIMhO5
         RCrUg7Us4MayqlpkzrVNfdCF2SaJCp+m7uJF45jgg+TOqOP0OYsEmyJNOxDIUK++1LJs
         fz0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000412; x=1797605212;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
        b=yKFWE70d2mP349Ee0p729LuC3SH7ZiNohtXJscqfsLVXAsxT3HvH2ffbKnOiAwyBfo
         5b/rWLwVicrowVFnNDNLyCfh7ld85UAMF8QjFUBXA4wjTK+gHkhophHTt+4YC3txDYbT
         Y/omqQ+jtR5s/Pi5kQI29R75rNYSU7pP/n/C8JEz8bak6bYJ0MUyUzyuy5RP9eiK6J0Q
         xncNwnhPwZN5gSHGC4bn5stWsUbE/IEWhRtIP7MjlFUys5J/NNGn/hveruSWGA4lHQeM
         Tg7rDbEhXbqQYmWkPxDIvXXiBsA2Cok/R6ME07rLAnd3mF4aorIAYGyLqqyJBVzJAeNN
         FFWw==
X-Forwarded-Encrypted: i=1; AL+hErHwCjNU4xVUD/vVQiuOE218RyfMCBZm3jwgpE16N3w5Gg92W/zExZbqplkqayJxlEtkUWsMDhvJproHHSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cmSIhKspkvc8yQHhFgvB8D6cpM/O5u7NflFOPHn+qMbNMWrr7
	kwXSnr640rZ///DAskWZJ+cKUzct3D3bb5OweHF9k0EHh0dEbvEpj8YSgNwyGFmB+l8=
X-Gm-Gg: AZFdTZeVk+aLyvKEmzlN4oMpj1Mend3LSkzAEsNDIIxq2mXjuuN6TNVjLazTy3nzW2B
	E0+S5q885E16rI/0q1VruOtg+rhyXR4czpKjsI7bZXZsFI3+0WeFMzk5G+6OSRUGnSC01aLprDy
	klq08LwB9TRNh+OEEMwFPSEEFw712ZPypB/9wOynDO61MkZqINhihSVjFSllAoC4EUV1xMZGfNd
	QMo21jFklBzEVWWj2qKjTft796DpvJ5j+IKvPLVADIvUPvlFaAexCgAlUeuto0qhVFwJYwuyPnf
	BpXM0nb+UgtYNyBknd4gQkZQxbPdXmLe3ksV1Dao0IFGfSCozCgxhLt18s78X0cLH/qnPuYVuaX
	FnesZ8dRJHwi3AfpgYs+nair7hONdESQqBXOJ0kLu3Gb4Ta4BEJAyCbYeW1sLCLWA0zh09BbeFf
	tFchQ4BQgxaXA+4oDmV0GgP9HftJaQdGS4vLWuFgrx8d1qAMXmc5OolLOJ+PwDhADbEb+GQknXv
	LECy/ybS/zvrdrMhKmqrDneVQOb/JAI266EP7picL65H8511Px1sc871FlAoLO3rpyk89kSe/Lp
	Bn4ZTleIy+GEjhWE0kEodIpz1CnFQnH4St1iA/7JEEznCgBel8GRm4gjsDkuukEaauac6q7Z5Ti
	DtWo8lblx3wLL
X-Received: by 2002:a05:600c:1da2:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc277f0b4dmr62287815e9.0.1797000412307;
        Fri, 11 Dec 2026 06:46:52 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:51 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 0/5] DRBD fixes for 7.5
Date: Fri, 11 Dec 2026 15:46:50 +0100
Message-Id: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avIrBtoJC27SrTInGo2FgoRhHdPW
 r7F/y9kTsIZRvVC4luynLGCGgXrscSdUUI16FZb0tSi7zAkH7BHg4QDGeqCtc6tHmpzJd7k+X/
 TXMoHkYsJn18AAAA=
X-Change-ID: 20261210-b4-drbd-7-5-1-81514d6699cb
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh, 
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
X-Mailer: b4 0.14.3

Hi Jens,

here are some old DRBD fixes from the list that were never reviewed
and/or applied, collected into a single series.
They fix the in-tree (8.4) driver and are based on for-7.5/block.

These will conflict with the DRBD 9 series currently in for-next.
In each case the resolution is to take the for-next version.
The next revision of the DRBD 9 series will be based on a tree
that contains these patches, so the conflicts will go away then.

---
Bin Luo (1):
      drbd: shut down remaining device timers on teardown

Linmao Li (1):
      drbd: reject out-of-range sizes when draining data

Weiming Shi (1):
      drbd: keep discarded packet size unsigned

Wentao Liang (1):
      drbd: Fix double put_ldev in receive_SyncParam on fifo_alloc failure

Yehyeong Lee (1):
      drbd: reject an out-of-range offset when decoding a compressed bitmap

 drivers/block/drbd/drbd_main.c     |  2 ++
 drivers/block/drbd/drbd_nl.c       | 10 ++++++++++
 drivers/block/drbd/drbd_receiver.c | 25 ++++++++++++++++++-------
 3 files changed, 30 insertions(+), 7 deletions(-)
---
base-commit: 107866d58005cc114a17d67e10131c1ca3461479
change-id: 20261210-b4-drbd-7-5-1-81514d6699cb

Best regards,
-- 
Christoph Böhmwalder <christoph.boehmwalder@linbit.com>

