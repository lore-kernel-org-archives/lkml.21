Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517719;
	b=TWP3R3BlwE7G7dt9FzgkSsxSYYn7GOckZTDZe7H/xArbue3lCSZj3xiRNBfnYJQbq7du
	 cdvMBfoD+Aq6vumZnsuhpJ1HrMVomJ2BK2Y5PM1mYZscjh80BHrimwoPNhaQ2TsnBftQ5
	 slfDitY403TqgSuISelRvh+i1kOOULOuziJzXinuOJA1N836R+uma/sEklF64AauOryaT
	 55Wx3tTwsyrOMqTlsHVjZ4u20zjgUkxx/mfmnl052ojvRqmdJYkSuNz9S1vaUEEbPXrC7
	 8ixugjXja4bL8TciUGKzxiy48Qexuvt1MuqdghhqIrr+QbBCiSMWVnqr7rrWRgvWMPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517719;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NTghxZDgR0U89iWqeMQIyALYsikqKXuhevr9LVKVriE=;
	b=KVR7iOuUgWDSXhOlNUT9RJ0DTroxOEAgOYyTl+FjcUpBEyxVbJWHBTEN9c4PCAtypgEX
	 EfMJEr1CbNrOui1Qz7tOWDdbt5lq0CKUTuVmOeIpa0JvXRRTGdDEEqgsdJK9lgm+uNg5O
	 PGv5/boyQMasNoDmfecOYBtq9daVIchKdx0eWIsIlTnUvdBU9ZKTdsyK+pP+aCzvPApIa
	 r+LOxMXL0L19/2+v+Suat9HnJI0R0SfBj7qmsthY1IUAUDm39j3ZRQPqpH/ohteQSpuT3
	 d04SWGFNOYjAPH8h6NGUtIFKnh96Do99A5H8wEz+kQJpnt9DI+lLwqFeKRuDCo+N0vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	dkim=pass header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=TAmcTL6G;
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A07606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A07606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=TAmcTL6G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geekplace.eu;
	s=202612; t=1797517717;
	bh=NTghxZDgR0U89iWqeMQIyALYsikqKXuhevr9LVKVriE=;
	h=From:Date:Subject:To:Cc:From;
	b=TAmcTL6GlYYpBn5rx7Nu2fq6pk4xDNIK/g3Ac9dy/AHPr1e/rMO363zP4FkGbU86v
	 4Ciat7Sa5DOG4xF3R9kkkmVxe673+uMCt+EwWMuCuAs8wksu8Ru++5npjV6TnXshs7
	 fUl+xmbGM1qdUS/ww/burGf6Hm08doNESaCZ/KyjLaVSv7khlB06D8UWuKQdleVbGl
	 rEmBMkh8Aa5kwHBdxfQwKIskVwGkL2eoCaUeGfIV946prJWIl/bi99ww9VGjN8VHuw
	 H4gF5Nq/gsemYFUpxfmyxkzbUKstYVtY8E9H8o2fqP7B4l2PAczC8fYEjmedCzEyBU
	 YLag95+0z++XQ==
Received: from neo-pc.sch (unknown [IPv6:2001:4090:a245:86a3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id D36FA4A002E;
	Thu, 17 Dec 2026 15:28:36 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Date: Thu, 17 Dec 2026 15:28:35 +0100
Subject: [PATCH] arm64: module: Use generic cmp_int() instead of custom
 cmp_3way()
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
Message-Id: <20261217-arm64-cmp-int-v1-1-135a62b79878@geekplace.eu>
X-B4-Tracking: v=1; b=H4sIAJLxI2sC/yXMTQ5AMBBA4avIrE2iVT9xFbGoGoxESYtIxN0Vy
 2/x3gWeHJOHKrrA0cGeFxsg4gjMqO1AyF0wyETmQooCtZtzhWZeke2GfaqFVCllqiQIzeqo5/P
 71c1vv7cTme2dwH0/0/7eNXEAAAA=
X-Change-ID: 20261217-arm64-cmp-int-f3a1243e548e
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Paul Walmsley <pjw@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Florian Schmaus <flo@geekplace.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1974; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=5iSIhgjm4gAkYbIOEhJCP17+t0843IPaM9d4vLJ+aaE=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNnKH6cYfLt/U2/2lymeyzcJc/Cuts2ovDFz161uM27hk
 F/vHx3Z1Mm4noWBkYthppgiy/RS1vlWinceZj/5vQ5mECsTyBRpkQYGIGBh4MtNzCs10jHSM9U2
 1DMEMnSM4iFyegwamcXFpalFumkFRQ55+SWJJZn5ecV6+QWpeQXpBXppmWklGRn5RcWpQCP08lJ
 LLM3NTQ1MLd2MHY0MXZxdDc2cXE3cnBxdjYyMLR3NXS3cTC1MjQxMjRi4OAVgrslJ4GCYs/fW/3
 uLRBwDbuv8Ud4cEbFN8LRvdusdF96PsYFWnpOermR8o31aJY1v3t8p6rY2e697vvsUq5LZ0/Rry
 6H4le1Lsm6snjhHoarG/lHny4Ob/Tp/5P6IXvo7vHzK4x4OFc+NXKfvaQq+VNaMqDX4JX4rQrmr
 dqvzFSU+rUt/Jh7dUq3i8nyaRoIVT7P3p+ovPbJSaeHHvle8SRX4fSPK0Elf68GLSMHre5dmsVl
 5HJq96jC76z3l9fz2sdUfxG3DpwdI6p6d09x6ysXozTElnxv7XdN5lvws0Ci/ctkzZY6tkuGlmK
 43vbqf8u5OmPi/SzRec2lF1Nd9PapbOPTz3c/1VaycLPOjr4ptzzwA
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35

The module-plts.c file defines a custom cmp_3way() macro to perform
3-way comparisons during relocation sorting.

Instead of maintaining our own implementation, use the generic
cmp_int() macro provided by the already included <linux/sort.h>. This
removes redundant code and relies on standard kernel interfaces.

This is similar to commit 3e17a4b443bb ("riscv: module: Use generic
cmp_int() instead of custom cmp_3way()").

Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
This follows up on Paul's request when applying the equivalent riscv
change [1]. LoongArch was already converted in commit 4b5b0b79d1f8
("LoongArch: Use generic cmp_int() instead of custom cmp_3way()").

[1] https://lore.kernel.org/all/f0796b8a-ffc5-234e-bb9e-79e8deedf908@kernel.org/
---
 arch/arm64/kernel/module-plts.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/module-plts.c b/arch/arm64/kernel/module-plts.c
index 758b2ec0ebc3..8240cb4e0ff4 100644
--- a/arch/arm64/kernel/module-plts.c
+++ b/arch/arm64/kernel/module-plts.c
@@ -139,19 +139,17 @@ u64 module_emit_veneer_for_adrp(struct module *mod, Elf64_Shdr *sechdrs,
 }
 #endif
 
-#define cmp_3way(a, b)	((a) < (b) ? -1 : (a) > (b))
-
 static int cmp_rela(const void *a, const void *b)
 {
 	const Elf64_Rela *x = a, *y = b;
 	int i;
 
 	/* sort by type, symbol index and addend */
-	i = cmp_3way(ELF64_R_TYPE(x->r_info), ELF64_R_TYPE(y->r_info));
+	i = cmp_int(ELF64_R_TYPE(x->r_info), ELF64_R_TYPE(y->r_info));
 	if (i == 0)
-		i = cmp_3way(ELF64_R_SYM(x->r_info), ELF64_R_SYM(y->r_info));
+		i = cmp_int(ELF64_R_SYM(x->r_info), ELF64_R_SYM(y->r_info));
 	if (i == 0)
-		i = cmp_3way(x->r_addend, y->r_addend);
+		i = cmp_int(x->r_addend, y->r_addend);
 	return i;
 }
 

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-arm64-cmp-int-f3a1243e548e

Best regards,
--  
Florian Schmaus <flo@geekplace.eu>

