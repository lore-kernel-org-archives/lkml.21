Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229806;
	b=k9gJIcIZg7JXT0UlmOyBiL5pj9zoIfMR8ig8cFjTOZe/flRPdxPXNLIQIH+H+zbtQ1xC
	 LT3bQ5R5Us+2XYXotDqyqkIPFViWWO/RWIeTytlBOBMFcKKOOrqnQpHBWG9olh6oaY0fA
	 LKbkwPpfLDmVsNDHn8PELzZDT4Wp2Rj2oUsJwkMuz6ulWcA7lqxk3IOZ5ZupLBz+d26yj
	 ulo21qZ80Uyd0lmSF9CjCOJ2kN06/1ZUuyW6g5vjUMDDMkc3bsDZy9hVQ6Okyd0VAeL46
	 AuPsm6CTDbirn30l9kqpY9OrZZu3ZwamRDSTRDNLRKj+WowNAGRGSU+OxJePAapt3xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UvZuOUqaEFft312khLR59Y5ua/fqoPGKB6JtRe+5abc=;
	b=Zty94DkC3rnB1tlymNBkPRUxwZMgwJGf/GoKiyldVaw37/TLRSwRZwORjQwZjOGRLxSG
	 YiuVZqhSdCqHWB2/c/O6caIRh6aUr3t6vDT1wpTlhqkAuz5Fa0Cmm3B8yjZeBGd2Rq1LT
	 sv+fpcRfsCoDNBFtXZjlbgl8M/zCmSUeFtEFJ5SRDGbPqV1cabNxlaGxEgTaVV3jbjAE0
	 KmIz9gOTbS61YVvZ00mTe7Xzm0xPrvO+ZfiGVX1FJqCjRmvrk/cuqKm9BclzO8lOlOlDi
	 DOBRCKOo1pnopwO6kYz4qwmnJGK6noJ/d7geHToT2eKubyVrgl/tqsnnf0+DCOnJO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHUNpkga;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43281606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43281606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHUNpkga
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso7748361eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798229804; x=1798834604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvZuOUqaEFft312khLR59Y5ua/fqoPGKB6JtRe+5abc=;
        b=lHUNpkgafm2uNYNBCAl1FSZaqa7uZ3VvsZY7LLxc4vind7xe3X9C32kQd4ss3WZSCT
         7sOAwC/gah6YbVIgZVd6nYKKWMDPY0kyD2QZtXNK4zN+VAcpCU60I7+a5T7DEzOHZeN/
         QXSqnlyJFU/GhL53N6q7X2J0TyYwpZlioju6reL1rtoslPVx31WcqdZzQdQp960gakza
         sedaFL96bQYoU6YC0+QDSGng8ctArB8Usj4QW/zxVfu1DsrmpcfjhdVLf/o4oqcvQFjH
         vUQLh2ZYY29NfgGBaqEd3sbEG0raHUyzno0weP0wiesAgq/RbNPFwQQAV9fGG2Cc5XXd
         +G2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229804; x=1798834604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvZuOUqaEFft312khLR59Y5ua/fqoPGKB6JtRe+5abc=;
        b=Z3z+jAuydMie71hoYtI8XCNg9Y4Z+LQafYERPEk58K/fUbLC/8YV0MHchVkrYZem22
         x3wHEB4U+7fPqubS6VQVMgi5bOaB6Y4Fbu15PxoJ1JLNsOuYoCJEA+9gaBvlCwXdFLZy
         5+au/eNnx1WBr5MyI9Uj+fZjbB/m9A78uaKVeHnGzrptZmD+4iMnrxBFWy9vkXEsEdbs
         X6jEjrlBK93ef7TZrNUrzf5F2q4xytRSbf/4sAAA7mJjfde8KsvFLKix4cWBvnAkWQY3
         /gISmieNVvsmOTXJdKnKRyy4Q7r26dawHSFEII/W7unNmde1F7uzXA5mJNxmCXNlNmdU
         XvdA==
X-Forwarded-Encrypted: i=1; AL+hErHZ35o5MHZ1QokPwDvqrO2p2egvMA06Em6cuWP+PsGOs/oMSXUhKRjzT2JbKr58faW8Q5k2VGDu+wzQlcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2y9rtzVWqZUW4328TKYcUJaPpQdHHkil7Rbm/ZQx9U+T2hSXT
	sWAEsaXgv8rd0KaLeBfk9AFl2cD8vbv03ddWx0lIkrRiS50kurBJPR8=
X-Gm-Gg: AZFdTZdl7SZzq98eo/aIjXCKMw9C2BzQIX6Yi50oLKCykqNzAzNSA8/Atm4oJyR8RSQ
	f7WOcOWc7DOy6D6uR7t3bliJVr62Zg0V0741RIGXad/ja3J07stDGK7C4swSU54Vwx4OSiFG2Qe
	iCrH7O2B8i51fABGghdXsfkz68Z22LBxszeR5qJ6hCvGAztVNmObHj2viU35ltEbxRdSSUQgYwU
	yP76Rm4Fd+5Wdit9ogPfKFLKcZRGe4wVPt2aRSQ+u/OQuGAB5ICmE5fa/SW+ccESaAsfrl4ltmg
	na+nfjfTv7laOW1Nkra5as1Tm4RrltR/BkrVI+GLFC4XHc2rrm5/qICqJ5O/Z7P9FK4GcnF8Ffb
	xPrvwJpoWxi4u5sM9tGO6LW99TxXUXYtNldQJWBTPZjvZoLeojxkk0qBXpySk5ruXUwIDW6+QQO
	NJP0t54bQk3G6o0gL1SHqA63Qr7jVY3i1j4bspo95bSqmpcpZRmhCKsk9sf7Mgfe6Twz/RsJnDu
	JSvVLnbnGBdWnY8hS+Fu3bmw55+Bcq2OBEHbp6ignoVd8ikkbJu/5C8gAU0e+QNF7zdHoeS7EqG
	1qukpXd0IOth7m7BsTsDTlQm404W0I+iRkFNAeLzYNx6gmtE4Joqvqs1nSr2qYk8eawfxHyHES2
	UyoXks72See7y
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr18333958eec.1.1798229804243;
        Fri, 25 Dec 2026 12:16:44 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm31044718eec.1.2026.12.25.12.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:16:43 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <tom.leiming@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] sbitmap: Fix out-of-bounds access when racing with sbitmap_resize()
Date: Sat, 26 Dec 2026 05:16:39 +0900
Message-ID: <20261225201639.1058200-1-malhyuk97@gmail.com>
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

__map_depth() uses sb->map_nr to find the last word and returns
sb->depth - (index << sb->shift) for it. sbitmap_resize() updates the two
fields one after the other, and scsi_change_queue_depth() and kyber call
it while bits are being allocated. When the bitmap shrinks, __map_depth()
can see the old map_nr together with the new depth. The subtraction then
wraps and the callers treat the word as almost 4G bits long.

With a scsi_debug disk, root switching queue_depth between 192 and 1 and
uid 1000 reading device_busy from sysfs:

  BUG: KASAN: slab-out-of-bounds in __bitmap_weight+0xc1/0xe0
  Read of size 8 at addr ffff88810166d300 by task exploit/76
  Call Trace:
   __bitmap_weight+0xc1/0xe0
   __sbitmap_weight+0xa7/0x1d0
   sbitmap_weight+0x18/0x30
   sdev_show_device_busy+0x18/0x40

If the last word is full, sbitmap_get() can also return a bit behind the
end of the map, and freeing that bit writes out of bounds. With uid 1000
reading from the disk instead:

  BUG: KASAN: slab-out-of-bounds in scsi_device_unbusy+0x171/0x310
  Write of size 8 at addr ffff8881016bb340 by task exploit/113

The per-word depth that was removed in the commit below was never larger
than a word. Calculate the depth of a word from the total depth alone,
limit it to the size of a word and return 0 for words behind the end.

Read sb->depth only once per allocation or iteration, so that a resize in
the middle cannot make sbitmap_find_bit() give up before it has looked at
all words.

Found with an LLM-assisted code audit.

Fixes: 3301bc53358a ("lib/sbitmap: kill 'depth' from sbitmap_word")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2:
 - read sb->depth once in sbitmap_find_bit(), __sbitmap_queue_get_batch()
   and __sbitmap_for_each_set(). With v1 an allocation that started in a
   word behind the new end could fail although the bitmap was empty
   (reported by Sashiko AI review).
v1: https://lore.kernel.org/all/20261225193303.970026-1-malhyuk97@gmail.com/

Tested on a79543c10b20 with KASAN and PROVE_LOCKING: both tests from the
changelog run without a report, and the sbitmap KUnit tests pass. I have
not tested kyber.

 include/linux/sbitmap.h | 32 ++++++++++++++++++++++++--------
 lib/sbitmap.c           | 33 +++++++++++++++++++++++----------
 2 files changed, 47 insertions(+), 18 deletions(-)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index c06c4bd92..2f0322722 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -170,12 +170,27 @@ struct sbitmap_queue {
 int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 		      gfp_t flags, int node, bool round_robin, bool alloc_hint);
 
+/*
+ * sbitmap internal helper: number of bits that word @index has in a bitmap of
+ * @depth bits, 0 if the word is past the end. sbitmap_resize() can change
+ * sb->depth at any time, so users that need more than one value have to read
+ * it once and derive everything from that.
+ */
+static inline unsigned int __sbitmap_word_depth(const struct sbitmap *sb,
+						unsigned int depth,
+						unsigned int index)
+{
+	unsigned int start = index << sb->shift;
+
+	if (depth <= start)
+		return 0;
+	return min(depth - start, 1U << sb->shift);
+}
+
 /* sbitmap internal helper */
 static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
 {
-	if (index == sb->map_nr - 1)
-		return sb->depth - (index << sb->shift);
-	return 1U << sb->shift;
+	return __sbitmap_word_depth(sb, READ_ONCE(sb->depth), index);
 }
 
 /**
@@ -237,20 +252,21 @@ static inline void __sbitmap_for_each_set(struct sbitmap *sb,
 					  unsigned int start,
 					  sb_for_each_fn fn, void *data)
 {
+	unsigned int sb_depth = READ_ONCE(sb->depth);
 	unsigned int index;
 	unsigned int nr;
 	unsigned int scanned = 0;
 
-	if (start >= sb->depth)
+	if (start >= sb_depth)
 		start = 0;
 	index = SB_NR_TO_INDEX(sb, start);
 	nr = SB_NR_TO_BIT(sb, start);
 
-	while (scanned < sb->depth) {
+	while (scanned < sb_depth) {
 		unsigned long word;
 		unsigned int depth = min_t(unsigned int,
-					   __map_depth(sb, index) - nr,
-					   sb->depth - scanned);
+					   __sbitmap_word_depth(sb, sb_depth, index) - nr,
+					   sb_depth - scanned);
 
 		scanned += depth;
 		word = sb->map[index].word & ~sb->map[index].cleared;
@@ -274,7 +290,7 @@ static inline void __sbitmap_for_each_set(struct sbitmap *sb,
 		}
 next:
 		nr = 0;
-		if (++index >= sb->map_nr)
+		if ((++index << sb->shift) >= sb_depth)
 			index = 0;
 	}
 }
diff --git a/lib/sbitmap.c b/lib/sbitmap.c
index 3ec95c95a..84404b46b 100644
--- a/lib/sbitmap.c
+++ b/lib/sbitmap.c
@@ -206,18 +206,19 @@ static int sbitmap_find_bit_in_word(struct sbitmap_word *map,
 }
 
 static unsigned int __map_depth_with_shallow(const struct sbitmap *sb,
+					     unsigned int depth,
 					     int index,
 					     unsigned int shallow_depth)
 {
 	u64 shallow_word_depth;
 	unsigned int word_depth, reminder;
 
-	word_depth = __map_depth(sb, index);
-	if (shallow_depth >= sb->depth)
+	word_depth = __sbitmap_word_depth(sb, depth, index);
+	if (shallow_depth >= depth)
 		return word_depth;
 
 	shallow_word_depth = word_depth * shallow_depth;
-	reminder = do_div(shallow_word_depth, sb->depth);
+	reminder = do_div(shallow_word_depth, depth);
 
 	if (reminder >= (index + 1) * word_depth)
 		shallow_word_depth++;
@@ -231,11 +232,21 @@ static int sbitmap_find_bit(struct sbitmap *sb,
 			    unsigned int alloc_hint,
 			    bool wrap)
 {
+	/* A concurrent sbitmap_resize() must not change the depth halfway. */
+	unsigned int sb_depth = READ_ONCE(sb->depth);
+	unsigned int map_nr = DIV_ROUND_UP(sb_depth, 1U << sb->shift);
 	unsigned int i;
 	int nr = -1;
 
-	for (i = 0; i < sb->map_nr; i++) {
-		unsigned int depth = __map_depth_with_shallow(sb, index,
+	/* @index may come from a hint that is older than the resize */
+	if (index >= map_nr) {
+		index = 0;
+		alloc_hint = 0;
+	}
+
+	for (i = 0; i < map_nr; i++) {
+		unsigned int depth = __map_depth_with_shallow(sb, sb_depth,
+							      index,
 							      shallow_depth);
 
 		if (depth)
@@ -248,7 +259,7 @@ static int sbitmap_find_bit(struct sbitmap *sb,
 
 		/* Jump to next index. */
 		alloc_hint = 0;
-		if (++index >= sb->map_nr)
+		if (++index >= map_nr)
 			index = 0;
 	}
 
@@ -513,7 +524,7 @@ unsigned long __sbitmap_queue_get_batch(struct sbitmap_queue *sbq, int nr_tags,
 					unsigned int *offset)
 {
 	struct sbitmap *sb = &sbq->sb;
-	unsigned int hint, depth;
+	unsigned int hint, depth, map_nr;
 	unsigned long index, nr;
 	int i;
 
@@ -521,14 +532,16 @@ unsigned long __sbitmap_queue_get_batch(struct sbitmap_queue *sbq, int nr_tags,
 		return 0;
 
 	depth = READ_ONCE(sb->depth);
+	map_nr = DIV_ROUND_UP(depth, 1U << sb->shift);
 	hint = update_alloc_hint_before_get(sb, depth);
 
 	index = SB_NR_TO_INDEX(sb, hint);
 
-	for (i = 0; i < sb->map_nr; i++) {
+	for (i = 0; i < map_nr; i++) {
 		struct sbitmap_word *map = &sb->map[index];
 		unsigned long get_mask;
-		unsigned int map_depth = __map_depth(sb, index);
+		unsigned int map_depth = __sbitmap_word_depth(sb, depth,
+							       index);
 		unsigned long val;
 
 		sbitmap_deferred_clear(map, 0, 0, 0);
@@ -554,7 +567,7 @@ unsigned long __sbitmap_queue_get_batch(struct sbitmap_queue *sbq, int nr_tags,
 		}
 next:
 		/* Jump to next index. */
-		if (++index >= sb->map_nr)
+		if (++index >= map_nr)
 			index = 0;
 	}
 
-- 
2.43.0

