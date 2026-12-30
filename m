Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652803;
	b=A4V6uc7XOFIf9DpOU2nc6A4DDUaskW3/wbxqO4AqtUoG+Hu2TpHKjbbKtxHXi4Xn/oMo
	 bKrnYN8zTO41XQFyYCHtiu+40I/jPYqzXiO6efQqdf/aC86WcGRIwCcDErLatzXH1CfNv
	 Ol7D7bhjoa+yut7iqazNYFYnFj3hFyDdHooZR6Y96nN/uS4rdJVrhyUgVDreMS4qp72WF
	 SmvL/Htjp3W3Y6xUVlOYOSKFxzHR9ogTrUyG5OlppqkQeEbcJrUb6o4/eL4VmEsP0wzpg
	 L8nYm6sG6cz06Etn4gIyOSK6nVvS1XuSIg7ml3ieQMqkIwzNXyxqZn4Xx5HpbXwKOVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FnoqBkgaw6UVC6U3+fqBNiT/y64UtjxopeVkSV2Kr/0=;
	b=3qEbVIgxSglPG9rRnUnEtJ8zLEZVgMNjjTUAfu8A0E4Hx9Wk9h+rj8iw0xWhIPSF3vOD
	 d1xKTig5gw263I+rY/Ch5/G+whIgVLNe47JVBc6epYP3M4yW2kFvvFEWfsR/NJddITFbK
	 4nVxgowBOXoDFvQQMee6CC3uWyVaxKsBwPfa+1fFUh9gyj1y89xZdwvRJGM9+7oSBFGWq
	 E25tbZHnn+Q+W6yZ+5PB83fyBCRWvT61NZ9XBeulGuGsKrTwBjCUgR80hok6x/k80SSaG
	 iwda+WQG7qSxgX4hBuaXYblU5duGqThoirmIdcZcf11fZcAHZujxkJm8xqeWk+uQ9fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikXwbdSz;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A26606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikXwbdSz
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so14652155eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652802; x=1799257602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FnoqBkgaw6UVC6U3+fqBNiT/y64UtjxopeVkSV2Kr/0=;
        b=ikXwbdSza6jhY4iCda3lDwz0EU7xqCIwjteO38BFuKMJafosMbMzXdUCXitouoxaAQ
         X6kMIr3q2FfuujWt0FENnQ/CEOqKiTRyQZo7r/TlbdEMvwWqm5WgWH7307DqHpeKOMwu
         N7MVA3RJ/cZUCA698mHp4J4G/oLkjcsMHOwgS7FTL+5Yj42R4qk3IPgEKN7Q1uu32RnS
         l15cS4/ZikyojKDIaK7B7JAjiJtuM5olW8yU565AtB5cWcgE+ScI7TXnEX0lgXdUOAhK
         cu90LPkCfFh+tWEDVQOcImiCk+Z5RJFVYzdlYok+wk5B110565UuHqRj8rvMkZSVPVNH
         17FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652802; x=1799257602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnoqBkgaw6UVC6U3+fqBNiT/y64UtjxopeVkSV2Kr/0=;
        b=sOQIIzy555TfUoWT2WqJpLo1sFUG+R2UcEbs7ezmdayJY3C8WzOP7dTYr/0AMlv/h5
         8LRDBuUwlLDBVNphM3UvRlwTXptqVHLmd8otc0lPaSgJBFI7DR4Ngjcq0XOzj0P+mb7C
         e0XqwsYvhruF8MWIzKWB4koLNaRinEX9TvXnIib98oZRSAepcHAZSuaiOKqZI0rsDZMx
         dKPpgEL2tCVjqpNVlKSfl7Wp6X5um53e/BtkGpg//cCZc100xRo3zvUZ3TuYJKP/BBQk
         BVMHx2m9sxee4mS3yUdYlcNoJ1NPjV5a1BXjMXZ395ztvkswcn4GnfwLJIa5HU8Ey+Tv
         E2ww==
X-Forwarded-Encrypted: i=1; AL+hErEPTMlcBTHVDJRu4JNd7LUo1wFz2UogPvFrvxd9pkr64RrTQ0TQnBT2xdOjO9/Jda3l19cu5/ukG3qFwiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG00KJo9vz6C3gHlK7EQjNqSCDFhavZjGmsot2kCfik1di7q+Yg
	tbuCu48HnfUgqjGKzwRYFMiEura+lwNScyybexSpX/BrI1Pz6Hpg8MZc
X-Gm-Gg: AZFdTZcDe/pWk+6os0KssRj129hFrtEbajiiWlE9aM8eoboq8vzMDmy1rGlPWGp41zh
	Da1l7o03pQJnwVQvZ4Vpdq614aPeQuQLovGJ5zYzGoXxPKtY3zS8Fqj3AvASBbYvmtkrE+3TlCM
	dhCj3hs7gz6Hp9x7S9hzEudaQbag8g3+0s4J93r5IF0Hf4ZhlnEbi2ti4RVKRlo4AI0M3b3BUSl
	sYinXObouvIpBYCp95t8sVTokMy2Fz2Yi2PjBklAqtRwWQrLMwuWe0hEN6is7sEvpG1Y8WIghat
	/RD9bra+BOEB+tSy8qLFiHwzqCbdHWD+riJM3b+qb5gXjcn/lkLyvzRNc7PMhDukHN9LubG8/4W
	DnZ2WMRDkPH41I6OTMTnRM75MaIXrA1cC7uqnVH7Rw9Gn9YdAAW0aviNswqdKMHEGQdSu1eEP+t
	IEdOgAGXO3xA9dxAoRkCmSfOBfFj43fkC1DweE3TZQeksrknA3low89ZSWh2JyhdAT9eYEmhrc2
	SgpH8MHq5FqeZaa2/sqvbDLjeSq6QbcsgF4i82iAc3xVi9Ktulj9RNg9zzl8Bw74eeKvklcy9i+
	YqkOSX6BUZI7a8gCMOcKuxqH+Bfx1A==
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr37285132eec.19.1798652802291;
        Wed, 30 Dec 2026 09:46:42 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm46576292eec.18.2026.12.30.09.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:46:41 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org,
	Yury Norov <yury.norov@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Ralf Baechle <ralf@linux-mips.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	kaloz@kernel.org
Subject: [PATCH v2 0/2] MIPS: Speed up IRQ-masked bitops and add benchmarks
Date: Wed, 30 Dec 2026 09:44:57 -0800
Message-ID: <20261230174459.1131808-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Yury and Thomas,

This series speeds up atomic bit updates on MIPS CPUs without usable
LL/SC. The test-and-modify operations now load the bitmap word once.
Moving the fallbacks into mips-atomic.c also lets GCC inline the IRQ
save and restore helpers. The LL/SC path is unchanged.

Changes since v1

* Add a standalone patch for lib/test_bitops.c at Yury's suggestion.
  It benchmarks both sequences through the public bitops API and
  checks the old bit values and the final bitmap.
* Use a local raw_irqsave guard for all seven MIPS helpers.
* Preserve both sets of copyright notices and copy Ralf on the series.

I also tried Yury's suggestions for simplifying the fallback. The
public bitops compute the word address and bit offset for LL/SC but
pass the original arguments to the fallback. On a 64-bit Cobalt
Qube 2 build, removing the split moved three address calculations
inside the IRQ-disabled section, so v2 keeps it before the guard.

Inlining the IRQ sequences at the call sites grew .text by 53,952
bytes for set_bit() alone and 120,720 bytes for all six operations.
Keeping the fallbacks out of line costs 96 bytes on the same build.

The Qube 2 timings in patch 2 come from the original hardware run.
All seven helpers match v1's instructions and relocations across the
nine original configurations.

The new benchmark passed on QEMU Malta with MIPS32r2 and MIPS64r2
using LL/SC. To exercise the fallback on a Nevada kernel running on
an emulated 24Kf, I used CFLAGS_test_bitops.o=-Dkernel_uses_llsc=0
for the test object alone. The module also loaded, ran and unloaded
on that configuration.

  QEMU -icount shift=4, virtual ns per sequence    Before    After
  Test-and-set-lock, change, clear                2573.99  1695.45
  Set, change, clear                              2166.79  1499.25

A separate PREEMPT and lockdep build passed checks with IRQs initially
enabled and disabled. Both the baseline and v2 reported the same
smp_processor_id() warning sites in signal, cache and TLB code.

Florian Fainelli (2):
  lib/test_bitops: Benchmark atomic bit updates
  MIPS: Speed up the IRQ-masked bitops fallback

 arch/mips/include/asm/bitops.h |   5 +-
 arch/mips/lib/Makefile         |   2 +-
 arch/mips/lib/bitops.c         | 162 ---------------------------------
 arch/mips/lib/mips-atomic.c    | 128 ++++++++++++++++++++++++++
 lib/Kconfig.debug              |  13 +--
 lib/test_bitops.c              |  89 ++++++++++++++++--
 6 files changed, 217 insertions(+), 182 deletions(-)
 delete mode 100644 arch/mips/lib/bitops.c


base-commit: 6db33d71bbb2f4c6e379c2291ae7640bf58ef09a
