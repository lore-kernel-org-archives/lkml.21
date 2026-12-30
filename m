Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656808;
	b=yaaZsYEkKnPzx+SHnn88P2dTT4oJrs2cPNPhB5z/GrKeDBD41vRyRQ6S4jXGJwrFxuZW
	 TVM/xpWSrsaQFKggZ8CTdUwyvT/iXaxmMg1W1NNV8Zaqh9op4BHyTW4//xulm2Ya93w0X
	 /1mCjDZGLENliQa5pYo52P22sWulXqo3Yp7nGbuCbqD1YJPUgCtdVfVOh1m+jjZUWsvdA
	 3Z/dh5sWk5pwqlO1JYb4Bpg0nbfocq4nFE29L7QQom8uRdU92NuXiZTaNIM1PegLNzRQQ
	 R4douzw/HvM0z1/0NIRbx4SeK7QxAUycdhGqSjhE6WpA64WTLjgyPVJF+7uTNC0Y64A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KuV2CJ36B36gF6YsKiz2gwotlpuBaJqVTexupjMCfWQ=;
	b=1EN1ygljGLpQLZx6GT3PAdCOPc9B+P6j6I1sbutmXleRSIlc94nLMLh4dh/zIvrlZPul
	 5RoU3vV3q9BTatZ21yaQ2zYfE8vXnh8pyZdCQPUxi/HOfxQAufpekEccO/AdKyI9nVA1J
	 an9Wn7+IgajL0/FnR1aFQ0qzphb//U88WjgUYOz0z2eLcRgyfTna3MG7mzcbMoQTfd7vK
	 6fMvC2ZWlyIvCxsLlA9FYDpYx5eIVW5/mL6hS2vHGLlHHP3Ohdbl+Kdbfy8hD4BE5tU1f
	 ytCgQ/9GvuBzNqZx8RAl7esRlmUH0XTt5DDrjLr6TAdU6OXW4KeZLrwLfoisbsLjtsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHrC8pJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A08606A31F;
	Wed, 30 Dec 2026 18:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHrC8pJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589861F000DA;
	Wed, 30 Dec 2026 18:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656808;
	bh=KuV2CJ36B36gF6YsKiz2gwotlpuBaJqVTexupjMCfWQ=;
	h=From:To:Cc:Subject:Date;
	b=MHrC8pJCoLILQszR/CAYEx//j4E9pkTWMloEB1tnoft/T/yXKEh8niWSXbrpmZeNZ
	 WzWvqE5KHZtB2nZPctPJYT+ADCjdqrzp7p24GbFmSYYemEoaYsIKjUCppGkFNrTunL
	 xx35MgG2oeH3ZbAmJ6HcarVBQRjn5A5SUVRpWDtjpXh9+zrGm2iIk249K11M3VSWuN
	 kcR/J131m8cQy3achzYc98oVFqXh9pwzaxqjbHRKxNdR+FALhVjUjsCQlFFsjUM9F5
	 gZiVXxqGQlZRPSjwEN0F+m1LoJOanrdM1mTUb0U5oO+RPMMCIlp0y7JpN7ms1hG8o/
	 XwTezDJHmg2cA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 0/3] kho: fix FDT property access and stale handover data
Date: Wed, 30 Dec 2026 13:53:22 -0500
Message-ID: <20261230185325.3308678-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

A couple more fixes from working on kho-ro series...

FDT properties need only be four-byte aligned. With
CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
showed up in memblock. The first two patches use get_unaligned() for
these reads.

The last patch fixes a separate issue with successive kexecs. A
kernel built without kho support can reuse the memory described by
inherited /chosen properties, then pass those properties to the next
kernel. Remove the stale properties when copying the device tree,
even when the current kernel cannot provide a new handover.

The x86-64 QEMU tests covered kexec with and without reserve_mem=.
Host tests using libfdt also checked that the outgoing device tree
drops stale properties with kho both enabled and disabled.

No need to backport these to stable, so no Fixes.

Changes in v2:
- Patch 3: check IS_ENABLED(CONFIG_KEXEC_HANDOVER) in a separate if
  statement before checking the handover fields (Mike Rapoport).
- Collect Chris Down's Reviewed-by and Tested-by tags on all three
  patches (kept on patch 3 since splitting the if does not change
  behavior).

v1: https://lore.kernel.org/all/20261224222938.811248-1-tatashin@kernel.org

Pasha Tatashin (3):
  kho: read 64-bit subtree properties with get_unaligned()
  mm/memblock: use get_unaligned() for kho memory reservations
  of: kexec: remove stale kho properties even without kho support

 drivers/of/kexec.c           |  5 +++--
 kernel/liveupdate/kho_core.c |  6 +++---
 mm/memblock.c                | 16 ++++++++++------
 3 files changed, 16 insertions(+), 11 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
