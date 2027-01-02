Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798861386;
	b=quK/AzeaUnK34BNsE2Gp5hxe3OeRs6PpNT6dGIdzBS2JWAhAwWurRylLFuiB+JejY1HQ
	 sB1lmBHJ4r+uUR37Lh7dZLBo8URUPfkTOcrKESlDVph5c6ZYbfU8CS1KhZw+BWxxqxNEH
	 C7cldZ895yQfajxPZdRVoIFqMbvhozMmWRZwzRR1xZUFMgRiwABAG9/6rzrERmFFBGpLm
	 M/Bmk3/2h75DlfNBqrZz7tD8e1EiOj02ldh9dNGeyyv7VezGttLXCWOd/b6K5eRDJyURP
	 ov7Wsw6GjeQWaXBGuMAZ8WEycRVlDlptIe636WtobagucqgHrb7vodzrKq3k2X+p65g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=A4768PoZ6vJVgJEebYuOZ2H96e9oOYIOBRJz9/riZwg=;
	b=IP71y3D17ojTevyBqK8Y4nLr78K+BMnDaLer3wYh8PgZ5Oqwb1IHj68TflnEcCm9jaNz
	 GKDrUG+Q7tzQYNHk838qreZ19tQeM4WCDDlZVcAQpDg8UKTOgNMGdKyFCftuLGzp2xt7+
	 KoKOtD24yjCZZ3M/a2htVyRv73y85yNmS1brQ7v8HOoHSXzUpjCF79HlU52TXGZVL+QhS
	 gYtO1Hf+68JzpWH1E9k/U9BBzVDnoYjxVXHYTnumGHdKdrb4NOskHcGSHks7OzMXlnpZb
	 U9vtGdxq2bwxsehFVHvr1XsYEv0ii4YMvD7Zj2YIUWIQwfl0iO79W+9Vj/+4SEONegw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFZXRqeg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79922606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 03:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79922606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFZXRqeg
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f35d48c374so296338e0c.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 19:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798861384; cv=none;
        d=google.com; s=arc-20260327;
        b=QvBZsAN8GfOf1EdR2H+qbCGRkW3tGvZ3PJkCo6W/54qHnwsei3v33osxN5z9akyyYy
         SRfJglLvQfz3ND7gxBL3iMnkiDeZ5Q3p5KQ8dK9GfQ5RqRU2X51n+t5owIAWOiO8lMlb
         3zZlPAcfDQJU7KzY9SEQb6V4YjBCBRG6oVtKqeI4FCHs1nlGErMY4tbEtkxyGlXHrxOC
         rR1Epfeg11sg0ZsWuumMufq8C9/p6QMDbGx4dwXHPWA8isyATJEIVucvcxrbvP/NgC/Z
         iw92mltB1QFeZCHkwNwYVdwbLS/8lHqVxixHMeod1d023GgziF9IAPXpHlQnkcL60k7Q
         mF9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=A4768PoZ6vJVgJEebYuOZ2H96e9oOYIOBRJz9/riZwg=;
        fh=jN1b7iqB1TTc4d4BbDzzJ4nwEz699EdHAOAx6WrZJIk=;
        b=BN149wrgzYUJHZIc1oxcc+YLqc3Ms6Qi0K0oMOxSr9J7synhFsf5DwyuSFKYsDJA3I
         1fhevamzQk4OPEniDZe/iBVQ+/IjTrlF9SazqHTR9QF+6INb4NZ+uiHmKH51HBrUn4lY
         cZAh/3OidAHdDrvQT7W40TFSFB9RW6qjG/3rUUUDuwowUokKa6Q64OOddMsAXJpZ3r8I
         kv1GW0qXxOOEPP84AMy9OIS4NzDiHT/+e/fPpnCkd1zm+O04OA/VioTaPravXEHgwBIE
         tjL4hO0lLNyipkmpKWDhJqEVr8XUE1Q42wao4FkG1Be3hvd8EUTLVbA/dCn1T1qYzfJl
         JxzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798861384; x=1799466184; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A4768PoZ6vJVgJEebYuOZ2H96e9oOYIOBRJz9/riZwg=;
        b=hFZXRqegHZ1bxXipubJ66Of6XkUayEL6q80/zg4Yt0+jwT9kowXyFfIkLBkJefk7xh
         5qusEIFLOLdXhnpKqWdh0yohT7rRYxhi7JCbJ2Ae8o/AAHoyYOKdf855M32u/AqgnXBj
         0dQBowjDnCuCiK4RGbpK/zYBYeRdyavp5+ocVZlYTE2pgkc6ftxlFAlNmfyxGvBSWL8O
         alNAl7/cpMvTfb6v6fWqlK2VddRf2eQt3MgSDfs70IzLrNjO+E6fjIYitGLGoVou/eyt
         h/B9Jll2/hOGm94Ugqtg9ZMpBSPkBtGXdcFK1zjRmQVyQtIQrWu4DkPVNKpgjoejDt0j
         e9ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861384; x=1799466184;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A4768PoZ6vJVgJEebYuOZ2H96e9oOYIOBRJz9/riZwg=;
        b=E4eAMaJSxzAPbqCRQzRAuQtCjpCZHG5ZQJIY7XpNrc/T+p9kwIJpJvFV2PilwQaKQt
         1vwAyB5JLF8WmUoWK/Oc9ANyuW6JX6e8eeSGnuMNmPc0Du7yeohPUFPUnL6DoucABOHx
         Y9TSdkS6RlWHewS/SdeggHC4ak7tTwt9PCIXpgndLYJ/qMENElT0hJGy6s6+GY13Pbvq
         VqudmmLHZQQcfbTNWDIFHq2W1SulE7bZWBUf+MwgSAxcbMH7pBdG7iZPyGs02v/zpUrq
         cfiKeY2NvJSxcuMkt39aJ1uCna1VZOhGJBpOxTpxY9yAvfPRXGkfuPEqyaY3gulZIMDo
         viEw==
X-Forwarded-Encrypted: i=1; AL+hErEPlhXh5EtpkHJ4wUcKL8JHlm5+59rquFlz4MpOQ9+4ZQR5QT9yIfGVg5adwyrKeQDqdoWXmkcWqCSXLGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhbWZf4R7nEgwhVYFT+xDwTdR8iHyinO2ZVFzS4m761sQIzFoB
	8IpGqWEQPj/wUUHp0gK7ykrptSFE7ss3l/hLzHonj/kA43sLSj0iA4G+LFrNftBxwCkkNTEr/NW
	KAG01hmvws45rsQ6H1W5l9O3pRgGZ0pM=
X-Gm-Gg: AZFdTZcMGm+2RP97Ic7inX2/fsekBmQmQW3juIrySx7JWWNsJjaKOhw3bcZ5uyH9FEF
	ivzzoCqDCE7NFCcnCIV0GYrWvdI8xEVNa4k+HS9iyHRP/6duql5lLIUXGDQDuSTMH9G9G6VbaSF
	RgKybVLKPcjs2FYti04XvEPfSppUnzkGN9+baN/GmkA9Q1pCD4iO9BeG2QRX52xI3G75SFZK+gi
	Fs++ZUZQBMo+P9c+2HQcV8tp3wGk496wA9pqrboesCpoovpOSM6YSZOBtY9fFou4ZZCrrpuHArV
	w933PxO6qyfY3GRkIWXsf1Evqqa6HgnCYWaJTVmA+4EWlpHSkIlr5Fpm29aOXdNT0cgucyTLiao
	igR1CDxJwVWXoONDrhRea1zOHLmlPuvgqBDjvi0C2BQdY5ILOaf7FRmWtNA==
X-Received: by 2002:a05:6122:3291:b0:5f1:cb48:3f54 with SMTP id
 71dfb90a1353d-5f1f4be1722mr10681217e0c.16.1798861384393; Fri, 01 Jan 2027
 19:43:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 19:43:04 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lorem CDMX <ftruncev@gmail.com>
Date: Fri, 1 Jan 2027 19:43:04 -0800
X-Gm-Features: Aa3M54qjf72jUjpKMQ3TVY1jzKpRx1WxtT8Yu-EEOoGCmd6nWpsYAy5raA1FBig
Message-ID: <CAMNKhA4AoWSr-ComQtws-8S7mH_err1AZWacMbPLQcDKaDGQ_g@mail.gmail.com>
Subject: [PATCH bpf] bpf, rhash: drop broken rhtab_hashfn_long() causing
 -EBUSY and HashDoS
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	martin.lau@linux.dev
Cc: yatsenko@meta.com, eddyz87@gmail.com, song@kernel.org, 
	yonghong.song@linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Fedor Truntsev <ftruncev@gmail.com>

BPF_MAP_TYPE_RHASH specializes key_size == sizeof(long) using
rhtab_hashfn_long():

    return (u32)(k ^ (k >> 32)) ^ seed;

Because rhashtable indexes buckets directly via (hash & (size - 1)) with
no post-mixing, and enforces RHT_ELASTICITY (16) by rehashing with a new
random seed, XORing seed after folding breaks both hash distribution and
rehash recovery:

1. Single-threaded bpf_get_current_pid_tgid() keys ((u64)tgid << 32 | pid)
   have pid == tgid, so (k ^ (k >> 32)) == 0 for every single-threaded
   process. 100% of these keys hash to the exact same bucket regardless
   of table size or seed.
2. Aligned kernel pointers (e.g. 64B-4KB aligned addresses within the
   same 4 GiB range) share (k >> 32) and have zeroed low bits, similarly
   collapsing into a single bucket.
3. Because seed is only XORed after folding, changing tbl->hash_rnd
   during an elasticity rehash is a bijection on bucket indices that
   preserves every collision identically across all 2^32 seeds. Once a
   bucket reaches 16 entries, rhashtable triggers repeated futile
   elasticity rehashes and concurrent bpf_map_update_elem() calls fail
   with -EBUSY (as well as enabling trivial unkeyed HashDoS).

Remove rhtab_hashfn_long() and leave .hashfn unset in rhtab_params_long
(and rhtab_map_alloc()), keeping .key_len = sizeof(long) and
.obj_cmpfn = rhtab_key_cmp_long. With key_len a compile-time multiple of
4 and .hashfn == NULL, rht_key_get_hash() still avoids indirect calls by
constant-folding directly to inlined jhash2(key, sizeof(long) / 4,
tbl->hash_rnd), matching rhashtable_init()'s slow-path rhashtable_jhash2.

Tested on Linux 7.4.0 x86_64 KVM (AMD Ryzen 9 7950X, 4 vCPU, LOCKDEP=y)
creating a BPF_MAP_TYPE_RHASH (key_size=8, value_size=8,
BPF_F_NO_PREALLOC) and inserting 2,000 keys followed by 2,000 lookups:

  Before:
    pid_tgid (pid == tgid): ok=361,  ebusy=1639 (first fail #66),
                            insert=33.16 ms, lookup=5.71 ms (found=361)
    4KB-aligned kptrs:      ok=406,  ebusy=1594 (first fail #68),
                            insert=35.81 ms, lookup=5.21 ms (found=406)

  After:
    pid_tgid (pid == tgid): ok=2000, ebusy=0,
                            insert=11.98 ms, lookup=5.27 ms (found=2000)
    4KB-aligned kptrs:      ok=2000, ebusy=0,
                            insert=8.55 ms,  lookup=5.05 ms (found=2000)

Fixes: 9dcbb5045fe5 ("bpf: Optimize word-sized keys for resizable hashtable")
Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 kernel/bpf/hashtab.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 5b86366..fddd12a 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -3026,7 +3026,7 @@ static inline void *rhtab_elem_value(struct
rhtab_elem *l, u32 key_size)
 	return l->data + round_up(key_size, 8);
 }

-/* Specialize hash function and objcmp for long sized key */
+/* Specialize key_len and obj_cmpfn for long sized key */
 static __always_inline int rhtab_key_cmp_long(struct
rhashtable_compare_arg *arg,
 					      const void *ptr)
 {
@@ -3036,18 +3036,10 @@ static __always_inline int
rhtab_key_cmp_long(struct rhashtable_compare_arg *arg
 	return key1 != *(const unsigned long *)key2->data;
 }

-static __always_inline u32 rhtab_hashfn_long(const void *data, u32
len, u32 seed)
-{
-	u64 k = *(const unsigned long *)data;
-
-	return (u32)(k ^ (k >> 32)) ^ seed;
-}
-
 static const struct rhashtable_params rhtab_params_long = {
 	.head_offset = offsetof(struct rhtab_elem, node),
 	.key_offset  = offsetof(struct rhtab_elem, data),
 	.key_len     = sizeof(long),
-	.hashfn      = rhtab_hashfn_long,
 	.obj_cmpfn   = rhtab_key_cmp_long,
 };

@@ -3076,10 +3068,8 @@ static struct bpf_map *rhtab_map_alloc(union
bpf_attr *attr)
 	params.nelem_hint = (u32)attr->map_extra;
 	params.automatic_shrinking = true;

-	if (rhtab->map.key_size == sizeof(long)) {
-		params.hashfn = rhtab_hashfn_long;
+	if (rhtab->map.key_size == sizeof(long))
 		params.obj_cmpfn = rhtab_key_cmp_long;
-	}

 	err = rhashtable_init(&rhtab->ht, &params);
 	if (err)
-- 
2.54.0 (Apple Git-157)
