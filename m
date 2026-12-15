Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302239;
	b=GQ7ipgopIFNhuPzg3QkkI+G6S+QX+miIhueF745o076oumfIcajd6XMFKSs9HYAA+3H6
	 GMSpTO7gFCywMqSjeNFpbcDILzt+Oe8yZst7sz3M1wpIFDhlR0V9V3The+cCxOiofxbaa
	 daSquQKDQDOh7yk4J2nRod8QMUlNe/sNqBMXlOFnb5WmsEUyb0+b/Sa6l5pClDSmBjJ3g
	 wxSc1qeVkvo/kMEAIuSZnwRypXi8AknfvC1CfFW4DzEirm3mWhbAJjFFc8zzoFhtT6ibj
	 WIAZvxksMQ6lgnVVT6bb3ao/gveBslG41ZT6uIMN/medLCPgMRXXZ3nTGc/CHYAm4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=FUX2fCsJOl/3EB2399NnsNGaRfOIh3XdCXhBTI1VMCc=;
	b=FJcZGnQTCsnFSdcCNMjQuBczW/Cl9glYYxQkyVcCe6iu5OBDzbvQh8/yLP6XItsu6TvE
	 r0wsKbL7pQrd+x1bmRq/7bDINw5VvYjJpQr8qWudJZtkIemXb3pDluqTG4wc+Ri+5Yc19
	 XgPOSHi2lD55Ot/kSogbDPF8vXP5hwewYanOb4V/LJwG+yZwYIgsKGGxOV409KfCwDw6Z
	 qkYrJEQWpyy282Kg7QRNU4eibZ4/PBEu6Nb9TJ+/87TApz21xj4hIN6GijvRPc6qnACy1
	 V7PThLl6NCik1v+wbtIW2tXEKyvmtx6J/+q9FIIaCoIpstSYg9B4XgVAyWoMwTA11pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L05pnC5J;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5306A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5306A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L05pnC5J
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so2580495e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302238; x=1797907038; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUX2fCsJOl/3EB2399NnsNGaRfOIh3XdCXhBTI1VMCc=;
        b=L05pnC5JJnOz91t6Y5jeBWnwvucNMLJHff7Rc4p+gD9qfHo/30xLwpWIR+DlOVBaQ5
         31CYtddmmsvTNLiXMSji4u2PmPQMefQTqRFLHaq//JAUEvevpc7/XScojmFn19ub2+VD
         0BHnYGd59/uN1dSyiBy2jTUgilGbnHwWTytRI8pLPDMrIZe8IE4tTckp54Wb8/ATvNNb
         IWF7ta/IodgkcgtOC4A6h9ZkZTyFxQUjEVRL0nnx5lnWpiG8lib+p5Fk1irzJHH3Ibtv
         Duvwm7Pt+AtdNAQrYyh26KJ5f6BPPdGpZyjKBosu0LyZcJLO83y4x3c0hEfHdPbu/UQ5
         aTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302238; x=1797907038;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUX2fCsJOl/3EB2399NnsNGaRfOIh3XdCXhBTI1VMCc=;
        b=cRpx/ib6dgdV8yJkvRxOUAaKehnYfJKvzSACEFXcfO0XWHoffQUK2jChawegaTKfdn
         lYCnZqyCD2gfZXegdg2jhXeOKlFgGdi1VNjYycTjEoPnGlg/bIxlhqkwQqyzhiF7N1Cm
         2iQNWiG3kcuWxwoNC7wGEbK279om0OT+8pzXB1tRmPIJSa/WuWJGlECi6MhnMg+Yq0w3
         0HnLXzW6ZoCwuP48oa1iVrUKVhYU5xx9Jm9yJS20izSuoenwRsZE9HSvrTgQgmeH0tGA
         zvbj+fAWhqI/jpMqq5RbmjcA6EyXn0uj4mU892S1OsMkBbphUzuR9DYQ8KPx+o0TP26Z
         6dpA==
X-Forwarded-Encrypted: i=1; AL+hErFjprT2O8aephmDoZdnh+k+c4dClZvyTOJFjzso7FmZ6fLsJHPQ64ojvymC21tnsIqLw5dWLhCzRGuXu88=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jA7P/Ka2aQcTm3Yh8jdeeVVriRolKzRUN/JUlWJ/b+KTIAZRk
	SaerIppqHKik2D9SEg8Na5ZBAw0tlDKZNCWWyO23wQQiFV7/MNHboDlB
X-Gm-Gg: AZFdTZfjS7OR1Y1qnnfimW4kOMJ9VZjOQpSMXkXnletLipez2I7Rqrpw0HY71RKL/mI
	FWtMjhykuWVZHWP4/jTt5dLaBuRmfNDQLjXLN1ZTH03GihW7ocr9KLPs9RA77/Bya8ZPPgCyOaq
	bpw0jpC8C//OxJ5WP4bOb5yAh/yJHy3mmTQw/saPxqeYjQHF/Z5qoaPN7nye+JdtWx9YUJqRFFV
	l81PGOcfZkoP8VpgjuGGrNQ6lsQ2UQC2GSMpqS+t5IUZ5buB5LGM3BxawWMOkSkMr+QNhL6VPJW
	B5Zl4PFqmCgKmuQv8V1WOvzKEUJhFv5EVwcivGLpT++lZ1+X1hDNV5reVZs29lYfejDnCGy5Glk
	4CHnmBvJKt64UgG1PhtwYBr5Xw4ZjKvIqLz6M+nDW96h1D7d8RpT0QGn1BbWxPT8a1IsdbKAamZ
	/GtLRWYV4M2aA2etvNQyiZY6RQLwJvm1DIxwvvxwOT4AtctSImeIZrbD3HmSNeKdkcbnWem8+HR
	GKSJp2mGvS14J2czZXCsebkQd+3Mh0Xy15VFL2He94jCkMpbz3d4qVp5q4xBOgmzRXggkm3WzO+
	5dqaD5F4uc9Lu2KDWfvxNGgMr71YCoHqx17Ap9B+BnbPCaRsgqVQlRIqPh5tBQdFsIj2UFd5/an
	34Lqi0igMe6wa43/9
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr145856885e9.35.1797302237514;
        Mon, 14 Dec 2026 18:37:17 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:17 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Subject: [PATCH v2 0/3] kconfig: fix slow 'make oldconfig' by reverting
 host header simplifications
Date: Tue, 15 Dec 2026 02:37:11 +0000
Message-Id: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2MQQ7CIBBFr9LM2kkKoQa9inExA6NgDDZATZOmd
 xfU5Xv5/21QJEcpcB42yPKOJb5SA30YwAVKd8HoG4Me9VFpNSEbDFRCJX4K3uKKI5+stTQZMR7
 abc7S9Dd5uf64LPwQV3unL5iKIGdKLnSVZK347yucqbogHvb9A6aW1SScAAAA
X-Change-ID: 20261215-b4-hashtable-fix-0b9888a54e4d
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3154; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=gS6ukpb3NoZ7n2puP/nS67Sx7CreJA4CdMAGoRVB4zo=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy+/4ef8J9N2k8iF3Ujrbg9ArP9Zn/ueKvVfpNX2Dk
 e8n0WcZHaUsDGJcDLJiiiy/Vlmm/n7tIS5Y4+sMM4eVCWQIAxenAExkSw0jw2OfDzu+lMrxuH0/
 cf+QU07i7VuB/St4Wk73fOSTPbXgfg8jw6kL/q6maw8eMjThPv/tV9Yr/pS2tn3LpF7tm1S3dfr
 8pawA
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

As Linus noted when reporting the 'make oldconfig' performance issue [1],
when the kernel's internal hash table implementation was copied over for
Kconfig to use, it also improperly simplified these headers.

By passing '(key) % HASH_SIZE(table)' to hash_head(), this caused a poor
hash table distribution due to using the clear lower bits with power-2
hash table size, leading to a slowdown in Kconfig's expr_lookup() which
makes heavy use of this.

To speed up the host hash table implementation, use the high hash bits to
select the hash table bucket, and replace kconfig's usage of XOR (where
operands may be equal) with addition. While at it, revert the
simplification of HASHTABLE_DECLARE() and HASHTABLE_DEFINE() to take
"sizes" instead of the number of bits.

As for hash table distribution, this series results in the longest bucket
chain shortening from an average of 631 entries to 24, and the number of
occupied buckets increasing from an average of 6,316 to 16,382 out of
16,384. Benchmarks used across 100 runs of 'make oldconfig' on x86-64.

Patch 1 is a refactor, and patches 2-3 address the performance issue
directly:

Patch 1/3 reverts the removal of the bit count parameter from
HASHTABLE_DECLARE() and HASHTABLE_DEFINE() in scripts/include/hashtable.h.

Patch 2/3 makes the primary improvement, adjusting hash_head() to use the
high bits for bucket selection as it does in the kernel proper.

Patch 3/3 provides a marginal improvement, replacing XOR with addition in
expr_lookup() and reducing collisions when the expression operands are
equivalent.

Link: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/ [1]
---
Changes since v1:
- remove unnecessary hash table simplifications like hash_32 taking bits
- add hash table distribution numbers
- rebase on next-20261211, resolve conflict with Sasha's lineinfo series
- add Linus' acked-by
- Link to v1: https://lore.kernel.org/all/20261127000015.3662267-1-julianbraha@gmail.com/

---
Julian Braha (3):
      scripts: add bit count parameter back to the host hash table functions
      scripts: use the high hash bits to select host hash table buckets
      kconfig: replace XOR with addition for expr_lookup() key generation

 scripts/gen_lineinfo.c                |  2 +-
 scripts/gendwarfksyms/die.c           |  2 +-
 scripts/gendwarfksyms/gendwarfksyms.h |  2 +-
 scripts/gendwarfksyms/kabi.c          |  2 +-
 scripts/gendwarfksyms/symbols.c       |  4 ++--
 scripts/gendwarfksyms/types.c         |  2 +-
 scripts/genksyms/genksyms.c           |  2 +-
 scripts/include/hashtable.h           | 29 +++++++++++++++++------------
 scripts/kconfig/expr.c                |  4 ++--
 scripts/kconfig/internal.h            |  8 ++++----
 scripts/kconfig/symbol.c              |  2 +-
 scripts/kconfig/util.c                |  2 +-
 scripts/mod/modpost.c                 |  2 +-
 13 files changed, 34 insertions(+), 29 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261215-b4-hashtable-fix-0b9888a54e4d

Best regards,
--  
Julian Braha

