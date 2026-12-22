Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909419;
	b=shxkNxuTYZ1+q7u98w+YDkZoV+Y1M6ELTZ4sX/Z6RRzr0uJHDlQTUJfDmPWWOtyEVJ2K
	 iea//mwAOxTcz5KSpxU4Nc881tcOvohoNo4p6oSkXJcu8H414i6SJQ1Zvf8k5dIyfAnuD
	 1+LpDWc0Vs1dpv8mDg9dUffYR0+TTIlcWwDVmFnilBJdBMZG+y7/zWGdPJU+g6R4OPUJn
	 jtuF2D8ZmJLrDKBLa7iy0nzqPMUgVti2HSdeJrWcmnQc30JfBxDDm/3KnADhaTgExfQ4J
	 nnbauwmDs8G5fOBVgeMxhbtbqK26MBAitz1DyK88w0L2ROlbrpJokIjy5SdS25yzknQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909419;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ej+WTo+y3xTkkktPLxd9ilx9EAswI39N7W0mnW651wA=;
	b=2g7/yq+EGDC+2SXOdCbkYxYswyMIUTBw6Vn+p5kfcn7i7Kn9+z/78rKtKHgF/N16rYIv
	 jGwYz8Lh9ox9eyJU8i8QgKJRR5NXAWYwXVEGzGiuZNM5OuAGlx/vtSKAmwUk9vIotAMas
	 MASxf+Ztk2wukpVa0HmkTpEUur5GlqNIX7tx8bhmL5A/cdr3mUzSjasWZC1Iq+LQpeYVz
	 0CaCvsle84b2YsOdUleMYnntDyTUyJnzfkq0gk5mzzSo/h+LNtDQAM5OznoiywxuaC8ze
	 6H4qgw2lUku7xDjHfwvBBoWHMc73nznJIf9dKNFPxZnjPPmUdf3nLyNtAgeBkRszpKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pvYoz7s7;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D29606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D29606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pvYoz7s7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Ej+WTo+y3xTkkktPLxd9ilx9EAswI39N7W0mnW651wA=; b=pvYoz7s78alJ6lJvyXVL3gGxpp
	Li8wuBy0MLkc03oQU82JigrX3A4gPN6NFKQNLJQgiQnCbwxFXrgo81Pr3SwUev0hMrpZ6Jw9GE3Gd
	arngjwPyjJtHw1aWWd1w3qeMIQDkJZ5GVRUapilDI9mhQaeoW/OVbI9VfRpTqVZm4SWGyLwOd8N1V
	idKqdlBDYCQ8EUsiJa5b2p9hApaXvksWUH9nePvHG2W9im8tw2K2w/BfvMD40Mgov0NI4zEKHrmEA
	4RbAJCAP2WNcfaNLrtjPpjumKwCxeVkbuuJzQo2ZP9nSKDloeuUGhdtqFEtpsErcbG8MfbT4Y0ApG
	GDIXjF9w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqMz-00000009YH2-3uFH;
	Tue, 22 Dec 2026 03:16:58 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [PATCH 01/45] tools/testing/shared: take the word size from the compiler
Date: Mon, 21 Dec 2026 22:15:53 -0500
Message-ID: <20261222031645.121343-2-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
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

The harness defines CONFIG_64BIT or CONFIG_32BIT from LONG_BIT, which
shared.mk reads from getconf when it is not set.  Where getconf is
missing, the generated header says CONFIG_BIT and nothing selects a word
size, so a 64-bit build takes the 32-bit slot counts with 8-byte pointers
and every maple node comes out larger than 256 bytes.  The kernel test
robot built the vma tests this way.

Ask the compiler instead: __SIZEOF_LONG__ is what the objects are built
with, and it already follows -m32 for BUILD=32.  Stop with an error when
the word size still cannot be determined.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/shared/shared.mk | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
index 5bcdf26c8a9d5..4d3c530617856 100644
--- a/tools/testing/shared/shared.mk
+++ b/tools/testing/shared/shared.mk
@@ -34,7 +34,12 @@ LONG_BIT := 32
 endif
 
 ifndef LONG_BIT
-LONG_BIT := $(shell getconf LONG_BIT)
+LONG_BIT := $(shell $(CC) $(CFLAGS) -dM -E - </dev/null | \
+		awk '/__SIZEOF_LONG__/ { print $$3 * 8 }')
+endif
+
+ifeq ($(filter 32 64,$(LONG_BIT)),)
+$(error cannot determine the word size; set LONG_BIT=32 or LONG_BIT=64)
 endif
 
 %.o: ../shared/%.c
-- 
2.47.3

