Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255421;
	b=hAYLu7fEOATpoDshydRBmXf/Wez/+y9AJvCCFPe8RsMjHuYAdRzxfZ14gFrJIFpLX0Uh
	 EloLYNbpQSLsEFe7Z0ojOxxURaCguTFp4Ed+evj/N0tWR4a1KOQP7X+QkmIPv6W/xSB5b
	 BTQCUeO9G/h8HIzpPkpO2FZ7STrTtMqIogi6DaKGQG2N78WMPrX/xy3jhGxQZSSxsVgx/
	 wVCXSXyaR0By2O9iifbqHubhp+vf3ukHVG/Kwr2GTmyTGW+m5tPxdkqn5KVRSxznxbCqv
	 dEiEvnM2L70yEd0Zh0NfWe1PhaHYlAR9iEJ717vLiDbmk7snFLu6mqkMwaC3uIpKkXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255421;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o1yyh/Wakc3BVP6MUzcgspMBvze+roDdXMPvZIifeD8=;
	b=W+P7r6iuHr8R7d+dNsq7ULaPH7wLUzGrB3TaUL2J5UkVsiDknkApR7sSCj0g6obpTFPH
	 KzA4MpNXkv2155e/rIr2NEaX3bM7GfA7pKAdQ0HUh3VpsUhWNu61yPR5WXsOyVaHYbo1S
	 HP2HxStfihjsfEzOBgaNyVugIbaBK1OJJhBziC4kOv2l5BUO5lcKHHh1yK6epJfz1O27c
	 MEahkKieDRmTFuG8QpH5VTOQ5vzfI03ZbMd2VMCWTGP4X7N3lVtkTtPMqQI/+NUvB/vNN
	 mOZ1+T+puTVZ2gyRumCWH5wH9NOzQZ10jhOzP+mUc8W3zFcO0i+iBfVYVIINJIne5LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FBMEX+3r;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF6F606A682
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF6F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FBMEX+3r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797255418; x=1797514618;
	bh=o1yyh/Wakc3BVP6MUzcgspMBvze+roDdXMPvZIifeD8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=FBMEX+3rf70Ecv6RQu5lFkX3jIdtUltTVxd3owc4i908eLQ7n3/N5T98XZkep4eyJ
	 Qnb2BlVOyye1hO8bshFjAwayzwbIez0c7pmhrjeNLFlf0lXQcXcg7Pn6ojOiGJnAMy
	 g+2JXL7XzFngXO8WItd7AcclzRrRBvB22pRBpmbx2SRlka/03AApx6vgKuvkQ1pEKI
	 iJSLLIto7n5d2wH8YzlVYpcp/qO0WlYgcyA8V8d/kE0/ZnJmxuJbRCxHEFn32CXklz
	 zkJBy2jYUK9Jnz6OovLGxywp2jvLzLjEVyW5VvCsKGVO9Jrb4cHB6sb4dn15LH6+Pj
	 Hfg53B7eTKsIA==
Date: Mon, 14 Dec 2026 13:36:50 +0000
To: "axboe@kernel.dk" <axboe@kernel.dk>
From: contectforbusiness@proton.me
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH 1/2] sbitmap: fix batch allocation skipping last-bit-free word
Message-ID: <r4v-xTtD1FbRGAMQbk5NO9waOnjL2JXTmyYeNPfj0Zej5JxsHzQQ_mYjP00pamfl7A3nd4uDJ_qaAJPs4GDOJB0ldM6rt0vlF1FEFSRr6kw=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: b56e7f52bc7a90bae395b3d8fa5460de1b5dcb5f
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

__sbitmap_queue_get_batch() skips a word whenval =3D=3D (1UL << (map_depth =
- 1)) - 1, i.e. when every bit except the
last is set. That is wrong for nr_tags =3D=3D 1: the last free bit should
be allocated (mask 1 at offset map_depth - 1, after the existing
>> nr normalisation). An empty depth=3D1 bitmap therefore always
returns 0, and a bitmap whose words are all in that state does too.
Delete the skip entirely; find_first_zero_bit() plus the existing
nr + nr_tags <=3D map_depth test already reject words that cannot
satisfy the request, so semantics for nr_tags > 1 are unchanged.

The same function computes ((1UL << nr_tags) - 1) << nr, which is
undefined behaviour when nr_tags =3D=3D BITS_PER_LONG (reachable when
nr =3D=3D 0 in a full-width empty word) and for nr_tags <=3D 0. Guard
1 <=3D nr_tags <=3D BITS_PER_LONG up front (returning 0 otherwise, which
matches the previous outcome for nr_tags > BITS_PER_LONG since no
single word can hold such a run) and build the mask as
(~0UL >> (BITS_PER_LONG - nr_tags)) << nr, whose shift is always
in range; nr_tags =3D=3D BITS_PER_LONG then correctly yields ~0UL.

__map_depth_with_shallow() distributes a whole-bitmap shallow_depth
over the words, but its per-word remainder test
(reminder >=3D (index + 1) * word_depth) loses one bit for many uneven
geometries: e.g. depth=3D7, shift=3D2, shallow=3D4 gives allowances
[2, 1] instead of summing to 4, and depth=3D100, shift=3D6,
shallow=3D10 gives [6, 3] instead of summing to 10. Replace it with
differences of floor(cumulative_bits * shallow_depth / depth) at
the word boundaries, which telescope to exactly shallow_depth for
every geometry. Only the distribution of remainder bits changes;
the whole-bitmap total documented since commit 42e6c6ce03fd becomes
exact.

In-tree impact today is limited because blk-mq falls back to the
single-tag path when batch allocation returns 0, and affected
elevators are at most one request stricter than configured. The
API contracts themselves are nevertheless violated, and a direct
caller has no such fallback.

Testing: new KUnit suite in [PATCH 2/2]: test-only kernel reports
'# sbitmap: pass:2 fail:5 total:7'; with this fix
'# sbitmap: pass:7 fail:0 total:7' (QEMU run
https://github.com/thisisforlearn/kproof/actions/runs/48776777043).
checkpatch --strict: 0 errors.

Fixes: 9672b0d43782 ("sbitmap: add __sbitmap_queue_get_batch()")
Fixes: 42e6c6ce03fd ("lib/sbitmap: convert shallow_depth from one word to t=
he whole sbitmap")
Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---

diff --git a/lib/sbitmap.c b/lib/sbitmap.c
index 4d188d0..2e647b1 100644
--- a/lib/sbitmap.c
+++ b/lib/sbitmap.c
@@ -212,20 +212,27 @@ static unsigned int __map_depth_with_shallow(const st=
ruct sbitmap *sb,
=C2=A0 =C2=A0 =C2=A0 int index,
=C2=A0 =C2=A0 =C2=A0 unsigned int shallow_depth)
=C2=A0{
- u64 shallow_word_depth;
- unsigned int word_depth, reminder;
+ unsigned int word_depth;
+ u64 start, end;

=C2=A0 word_depth =3D __map_depth(sb, index);
=C2=A0 if (shallow_depth >=3D sb->depth)
=C2=A0 return word_depth;

- shallow_word_depth =3D word_depth * shallow_depth;
- reminder =3D do_div(shallow_word_depth, sb->depth);
-
- if (reminder >=3D (index + 1) * word_depth)
- shallow_word_depth++;
+ /*
+ * The allowance for this word is the difference between the
+ * cumulative proportional boundaries at the end and the start
+ * of the word, so the per-word allowances telescope to exactly
+ * shallow_depth over the whole bitmap.
+ */
+ start =3D (u64)index << sb->shift;
+ end =3D start + word_depth;
+ end *=3D shallow_depth;
+ do_div(end, sb->depth);
+ start *=3D shallow_depth;
+ do_div(start, sb->depth);

- return (unsigned int)shallow_word_depth;
+ return end - start;
=C2=A0}

=C2=A0static int sbitmap_find_bit(struct sbitmap *sb,
@@ -522,6 +529,8 @@ unsigned long __sbitmap_queue_get_batch(struct sbitmap_=
queue *sbq, int nr_tags,

=C2=A0 if (unlikely(sb->round_robin))
=C2=A0 return 0;
+ if (nr_tags <=3D 0 || nr_tags > BITS_PER_LONG)
+ return 0;

=C2=A0 depth =3D READ_ONCE(sb->depth);
=C2=A0 hint =3D update_alloc_hint_before_get(sb, depth);
@@ -536,14 +545,12 @@ unsigned long __sbitmap_queue_get_batch(struct sbitma=
p_queue *sbq, int nr_tags,

=C2=A0 sbitmap_deferred_clear(map, 0, 0, 0);
=C2=A0 val =3D READ_ONCE(map->word);
- if (val =3D=3D (1UL << (map_depth - 1)) - 1)
- goto next;

=C2=A0 nr =3D find_first_zero_bit(&val, map_depth);
=C2=A0 if (nr + nr_tags <=3D map_depth) {
=C2=A0 atomic_long_t *ptr =3D (atomic_long_t *) &map->word;

- get_mask =3D ((1UL << nr_tags) - 1) << nr;
+ get_mask =3D (~0UL >> (BITS_PER_LONG - nr_tags)) << nr;
=C2=A0 while (!atomic_long_try_cmpxchg(ptr, &val,
=C2=A0 =C2=A0get_mask | val))
=C2=A0 ;
@@ -555,7 +562,6 @@ unsigned long __sbitmap_queue_get_batch(struct sbitmap_=
queue *sbq, int nr_tags,
=C2=A0 return get_mask;
=C2=A0 }
=C2=A0 }
-next:
=C2=A0 /* Jump to next index. */
=C2=A0 if (++index >=3D sb->map_nr)
=C2=A0 index =3D 0;
