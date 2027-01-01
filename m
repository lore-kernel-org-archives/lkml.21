Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801514;
	b=CVjpIKbSwsZzvR3szz9ThhriMtgm4DAOg6SQ8dR1+yQmsVVS1Pt1+p5eXtHpEmxy9VBG
	 +oAqnS12JLrkMeT6yCuRTcoaYeLzwhc3y2CQ4XpsBJA0tZ8Ribf7amSoaTqZjBIJiWGJP
	 9hlDuREWsbTR1rRTPB8mr3BhY0ZpsjGoG/G+7Y0ELyccILZI+W8JKRB9QIF4ZQ1AodyTR
	 GYTLuGjRTIWsyqqULFxtWpvihC/RgEWpWGYeKDscLIuqX+ipqgpuD1suAf5vtosNy392Z
	 X5vo8Q8APRVre9R/IYIIg6wIOksjZbgKsQf4VLt5rWbjKUe4B0QeHranQ4/2VL69U3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
	b=oQbY+xRO9ExOAgALHblU/uQXM0rfAlJlzInftfi0GrGYCqczsJkjmZBMQm+cHQJcvOIO
	 y63vDFZn74c2sXXz7SQwcgfLHNYY4yv8t1YX26wZdDGwdSpdGWMSJDOcH4I9rIDPZv30q
	 xirewjAePrK1f3SBbj9FyNB7WhJ73HuwQ8vdc8Otk2ENknvVGyi04PvkbsuBspuMBg489
	 bjRO3QIll9Dl9yO2PdB3pV7+SFt/qxP0yBtd1/r4Qu3c4lXDxf0U8wAOp47jHG1Qa+xg/
	 4DoEqGlzQVN18qNgvwN594Nv03mKnCc7MrNnupmp17Jh8t2HQ9lBsliKeQvP+dUyRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEBh2Oqx;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46275606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 11:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46275606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEBh2Oqx
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so73730725e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 03:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801512; x=1799406312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
        b=oEBh2OqxnMLIKu4zRh7EneqmzXfrFD8lV30wSGqJDaYEiZwi6rVmeMikth4yUNBITA
         x6hs8sqvd30k7c0Bt6slyfaHNUB4ogTr+2hpDr8VKK7VQjD0JxLjiMgM+NGsQFb7p+ys
         ha+S9n7GwD1w4fFclQ/qRYj5sPASmmS4mJdWmuI19CHMEs+PX4VkHT5nyBPGe3h4oixx
         vnN3r2ypCyzbX+C8NcevGKVBdiLcJkbuOPPuTNoFYcOsY/WpbcgMbOh7sl+cN3JWWNcZ
         GjlKfHg/WQW4sHLuOu4kLGbywqw5tLYza8XV8ooXLVTi1HQJilSTWbtvJfv++jPypV4f
         ChZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801512; x=1799406312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
        b=XYgDjdF2IZktP1SM2x5FAq3TGC8oVFCghUge+iECiq80KQFDe+dX1VxprM+glsciUH
         l6MCBje4AdMmqbCe/nfC4Ex3zqxZ3Ngbq7/Kw4bzyqfUhaK0L79PHKAc32UH9/z1+E4n
         xpsygRVFRPQfA3chkvGSXu5M/kP/oiSW6TZZzezzCwl8cnigggSNgqcUibiKrhcuuN8F
         Ep8KspvFlhXKqBlNx38cZP3EMPin+Go6ST/eyB7bKCwBEizBvkn1/5/lu0Ns7XY68Ob1
         bLANPfxzuGfvmXVKBn6qYFXR+n0al6xZeH5E3BvdFP4vRgaNnOl9z8vws7fHtiIAKLSX
         j6og==
X-Forwarded-Encrypted: i=1; AL+hErH/5ea2z0D8mcR9pFwg4xgXVmqVtRVv3DPD9F12+WXoAbOf33He9GkY5q8MIWKRyPp7ANzocNmdCOZwpeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZbcGOVJRGXROO+y+RaQzPPciiaYEoaMBlmaUegYvxdfNm5Upi
	urNmCKfO/zo7bxC1/fAh9z6Co9O1fj4TClN8PKWCln/AFs7Mt1qAlq18
X-Gm-Gg: AZFdTZe96cISSn4+sIjhXZe3oaM/llotOoztUqEqfePaoomc9nLrIzbteCfMzqIDGDB
	1X2Y4QzjDelle/o8FDWiOVpzW+7rgeADltmFAktr+4fqK/Dluy+yyrtXq3Wu9OMl13aR1QdyFCc
	0u50DMah5NIyNLZL6AbtYs1YswE1blzuhVnuBvSECQPpCkEK+pWarh3t10U7cJ/0GRmdULd3wPf
	yEOl75+tUqLqKkZnbeBX5jszhtvrCLC9MFBGCFd1360Lv4DPBcUq49yjhDzctzTW/h2B07Me8tB
	2aHLsIUyx2sExQxDVEOdtXDBmvU5EsnTBjRyuDYScBNy5TNiet1N8hanFTSnISSCeLoDT0IIN+u
	2uXoHSB2mouoqqYe5slTIP7Njb80NbVGs901DjyEE1KidmjS1JxMw8ZMtNMGgES8bnbuVOtgUMr
	oSn304Xw+UO+aq3klR33LK/KARvXspGp6iPGSDthOV/WTAJh0wtgVHNdhJHJ7EYFkZhdYYaxKI0
	P340xuvyx4rCahKEEvwazQXhHNTajHvMkobFGN3WmWpIHHMZr83MdbR2cJxgRmyKtTk1XuvlVax
	J5uZY3tcRKdMrbI25UR1+C30LdD0GplBZqtv5ZgPWZ+fumaVLxKu1L3RVXFP7Sk48oULSRwhbNE
	ZmqwV8SaV7d26NP9yFPqqGH6BtMy67HZlsq+CILrr74oT/hU3ScKYUOV558BjunAbrA/m8Q//nG
	0Y6pAYSuUvjp4v5VOZsoIVehhUyEiqR6I=
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr310939865e9.7.1798801512231;
        Fri, 01 Jan 2027 03:05:12 -0800 (PST)
Received: from expensify-bounty-vm.epromvcn.oraclevcn.com ([130.61.113.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1196072695e9.3.2027.01.01.03.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:05:12 -0800 (PST)
From: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Kees Cook <kees@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Daniel Micay <danielmicay@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Date: Fri,  1 Jan 2027 11:05:11 +0000
Message-ID: <20270101110511.2901389-1-ahmedsabri85@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The top of the user stack is randomized by a fixed 18 bits of 4K pages
(1GB), while the mmap base and the PIE load address follow
vm.mmap_rnd_bits. With 48-bit and 52-bit VA that is 28 bits of 4K pages by
default since commit ac9de62b1902 ("arm64: raise default
ARCH_MMAP_RND_BITS for 48-bit and 52-bit VA"), so the stack has 1024 times
fewer possible positions than the mappings around it, and raising the
sysctl does not help.

Use mmap_rnd_bits for native tasks. Its minimum is 18, 16 or 14 bits for
4K, 16K and 64K pages, the same as the fixed mask, so no configuration
loses entropy.

mmap_base() reserves the whole stack range. At the maximum value the stack
and mmap would each take one eighth of the address space, and mmap_base()
could fall below the highest PIE load address and leave brk() no room.
Stay two bits below the maximum to keep mmap_base() above PIE. One bit
would also do, but leaves only 1.3GB between them with 36-bit VA; two
leave 3.3GB. The one exception is 16K pages with 52-bit VA, where the two
ranges already overlap at the maximum today. The defaults are not affected
by this limit.

The cost is address space: mmap_base() is about 1TB lower at 28 bits and
8TB lower at the maximum, out of 256TB. With 39-bit VA it is at most 16GB
out of 512GB. Compat tasks keep the fixed 8MB, because their address
space is small.

Daniel Micay wrote a similar change for linux-hardened in 2017, linked in
the issue below. It has no limit at the maximum and also covers compat
tasks.

Tested with 4K pages under QEMU, by reading the [stack] line of
/proc/self/maps in 250 (48-bit VA) and 120 (39-bit VA) new processes per
setting. Random stack bits:

                            before   after
  48-bit VA, 18 bits        18       18
  48-bit VA, 28 (default)   18       28
  48-bit VA, 33 (maximum)   18       31
  39-bit VA, 18 (default)   18       18
  39-bit VA, 24 (maximum)   18       22

32-bit programs keep 11 bits, and no stack randomization is done with
randomize_va_space=0. A program that uses brk, large mmaps, a deep stack
and threads still works, also when built with AddressSanitizer or
ThreadSanitizer on 48-bit VA at the default. ThreadSanitizer from GCC 13
fails at 33 bits with and without this patch. Other page sizes were only
compiled.

An AI assistant (Claude) wrote the patch, this text and the tests, working
from the KSPP issue.

Suggested-by: Daniel Micay <danielmicay@gmail.com>
Link: https://github.com/KSPP/linux/issues/279
Signed-off-by: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
---
Not addressed: mmap_base() and randomize_stack_top() each read the
sysctl. If root raises it during an exec, the stack of that one program
can end up below the gap that mmap_base() reserved for it.
arch_mmap_rnd() reads the sysctl the same way.

KSPP #279 also asks for x86_64. This patch is arm64 only.

 Documentation/admin-guide/sysctl/vm.rst |  3 +++
 arch/arm64/include/asm/elf.h            | 13 ++++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 18dd0ac9e..a2dc844c6 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -610,6 +610,9 @@ resulting from mmap allocations on architectures which support
 tuning address space randomization.  This value will be bounded
 by the architecture's minimum and maximum supported values.
 
+On arm64, this value also selects the number of bits used to randomize
+the stack of native tasks, up to two bits below the maximum.
+
 This value can be changed after boot using the
 /proc/sys/vm/mmap_rnd_bits tunable
 
diff --git a/arch/arm64/include/asm/elf.h b/arch/arm64/include/asm/elf.h
index 5a0bd3d38..fe78c38ed 100644
--- a/arch/arm64/include/asm/elf.h
+++ b/arch/arm64/include/asm/elf.h
@@ -131,6 +131,7 @@
 #include <linux/bug.h>
 #include <linux/errno.h>
 #include <linux/fs.h>
+#include <linux/minmax.h>
 #include <linux/types.h>
 #include <asm/processor.h> /* for signal_minsigstksz, used by ARCH_DLINFO */
 
@@ -178,13 +179,19 @@ struct linux_binprm;
 extern int arch_setup_additional_pages(struct linux_binprm *bprm,
 				       int uses_interp);
 
-/* 1GB of VA */
+/*
+ * Native tasks follow vm.mmap_rnd_bits, whose minimum gives 1GB of VA. Stay two
+ * bits below its maximum, so that mmap_base() remains above the highest PIE
+ * load address (except at the maximum with 16K pages and 52-bit VA).
+ */
+#define STACK_RND_BITS			min(mmap_rnd_bits, mmap_rnd_bits_max - 2)
+
 #ifdef CONFIG_COMPAT
 #define STACK_RND_MASK			(test_thread_flag(TIF_32BIT) ? \
 						0x7ff >> (PAGE_SHIFT - 12) : \
-						0x3ffff >> (PAGE_SHIFT - 12))
+						(1UL << STACK_RND_BITS) - 1)
 #else
-#define STACK_RND_MASK			(0x3ffff >> (PAGE_SHIFT - 12))
+#define STACK_RND_MASK			((1UL << STACK_RND_BITS) - 1)
 #endif
 
 #define COMPAT_ELF_PLATFORM		("v8l")

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0

