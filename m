Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772779;
	b=rkewxL9ftWO3ZKQAjwem0EkJR97CZe5UbLnyKdjirN/ctsbG+b+/64Tt/ovBKWGvQIZB
	 2v6UYIV5Jxq0+Xjil/lhoCZJjOSwsuo2xo3SiAwCjvgHdOjXlkcOVZI0r0TX4bvoaIDLc
	 tNh7U7hT5QGQf4W5pXn9Ke12J8Up75t4t3K2d+RdnR2YnPKxsmeQgK5Tz1ig7PnNPYvRq
	 1wp172RLGdFxQ5N+52C6+Cf5bCvp0JkL9WRH2tA2MUXIsYATmjtuLfR184n/gGvRmA6GY
	 lIHqEQVMxZT2W2B9pPNSwjAB4+SIbTykBjVxGp7fRYjKtTqdLgs4WChp30ObuX+MfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/BkyMiaSA26lRu+qPSQPBLIpBJEVDWzDObXuMTZOXIE=;
	b=KIxQSm9y0bXW5mwtql6fRAW9BX2YMUZMogPN0te8qaZ6tGtgbDyj4s+YjkALv2GhfDZP
	 og5ntPQVsRs8Vhvs0+pbARZST1jrCqJ5JYSAQpjEMjCoqssHeUvWNZ2dEaCLbthFHv/yP
	 TDb3VFf/b5JBUa5qODRopP/+ax97q87eg/Q3CpxsmgHitsbMZDiPhAjYMbX1l0xR1uMi6
	 U4hJiJXZzC6mx5LsiP/qFnmKeg+EzIflBFhsXM07duBEfdNBLRgXhUfrXuOLoF8A5Z6GW
	 Th+2bdFP1ckBEBy3zDImByy5GnVxgTQSBqg9BSd93czf+FhH4/zBE5TuKnnwR13fOtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHuUGRIl;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A85606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A85606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHuUGRIl
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-469debb526fso340600fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772777; x=1797377577; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BkyMiaSA26lRu+qPSQPBLIpBJEVDWzDObXuMTZOXIE=;
        b=oHuUGRIlq8NXVkseCkTb5lI6OruNpQ5ZiULpiEkIvInxl5uszg1kexrA840IzgULlz
         ByPi4cRtKl9CQX38LaerhG/pyjzeCeKpKaYR4JDsI0aasuksD8gU22Nw7lw19h4NHgjL
         xluMLBMfV7WmDO6jAaGptoV2YETqtivg0xncs+wMnjepuYAVfaIM5iSEUFiCV7OGansn
         6Hv57raLs+JS7sXaSaJ2yDkM+1SlmMJBy6IcFYsMzfEZ6j3dDaof9LsolgzW6ZVfY38V
         dsXPQ02lbF7um/IgH4q0zalMKcIb9J8PXI5dgdhwdBF2ep1L6ZqjXd30lBnMDd73HGgx
         X2Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772777; x=1797377577;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/BkyMiaSA26lRu+qPSQPBLIpBJEVDWzDObXuMTZOXIE=;
        b=GQuxQ8Wf9rSgjoEj4NyVV2jGCYQTtTI61ATiwiB1xvRv606C6C/aMYO07sGK+d24KR
         96wcddeup3c6I3kGxWsqFvexIq3SjkNTpSucR39FlEAacotNbr9800q4oi/qEj87u4H+
         H4+VLZeGga1tIdOa12Z3TvFqCaWaU83Urx0WruuCRRvzWH09p0pX785noytIivE48thW
         sBJanGDz7+iuewLPVGhFPDnPNwCIfBj8o24g2hZ3gzLelhz/+EkQ6aDvRAcvG+3G6OYo
         U4IeuQzlVl1cp+gSwPVlVUkenGXQE8gtiCvJHTAORxPKJKAuWGKMq8P9rBuxc4veJSPS
         GdFQ==
X-Forwarded-Encrypted: i=1; AL+hErFXjD6szj03u0vUiA4GjUYURfhaz/lgUBoYJ6RbxZUMZe+GjqMhYI06pFmCCI41JtstiNgHXE7l13kZAPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JtNe+StSVrzBAc4sD/vauLdx4N9OxxevSUGy+4M/M9eyMQPZT
	AGvCrMV0LTH3fORZ74/eJS4yMG14buvqBSTSelswWATpBjVlPCnz4hKEVCzdjjECcNeouoLSLQg
	m7w==
X-Received: from oacgd24-n2.prod.google.com ([2002:a05:687c:22d8:20b0:4ad:864c:9c16])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:b4a6:b0:4a6:d647:9bb3
 with SMTP id 586e51a60fabf-4f516215b31mr453604fac.57.1796772777098; Tue, 08
 Dec 2026 15:32:57 -0800 (PST)
Date: Tue,  8 Dec 2026 23:32:52 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208233254.1891985-1-elkin@google.com>
Subject: [PATCH v2 0/2] media: s2255: fix marker scan and bounds checks in save_frame
From: Elkin Cruz <elkin@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Patch 1/2: define S2255_MARKER_HDR_SIZE (5 * sizeof(__le32)) with a
  comment explaining the 5 header words read by save_frame(), replacing
  the magic value 20 across the series, per Hans Verkuil.
- Rebased cleanly onto next-20261208.

v1: https://lore.kernel.org/r/20261125222102.1430675-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  media: s2255: validate transfer size, payload, and offset in
    save_frame
  media: s2255: advance marker pointer and use unaligned reads in
    save_frame

 drivers/media/usb/s2255/s2255drv.c | 84 +++++++++++++++++++-----------
 1 file changed, 55 insertions(+), 29 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

