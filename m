Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776847;
	b=wsHzOTIlyEU+btz1FqI5U9HXwZtbC15RMWdH9Sc0FLo4nbo+H+Evfr3/fdvv9w3doOtI
	 olPTtTXr/arP3OuxK7R/n+hqP628LEGQFNG40y7x1aytsYdxyVAqb7bPro7vU4bvThu9Q
	 nW37ET5K7QLXmCH+TerJ8EYu96zVWpehsKyfvYrmfEjtHNe9Q9nmTafV2sji3EQYI14cy
	 G9cD0oDw5hOJqwisBX/87KNzee+jNEMdge82nqHXt+cDxcB01Y/y6vn2VycRH/I7LtYki
	 o1Hd20+mGeHtwop/Xgr79K23GYTohKibA9pREJ9KBaY7hLw0aEcMDpVGD5IDoH4+1tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G1ao4WETT76BVWMj5vhYY/SuSTJQQwbAV99QAzW4yi8=;
	b=HDx0oAnhOVx1F43Hgv3TYjU3sCtGccVeRQBh0gwWDnIeHiGiNvhNCDXiVLlqlY8TwqFo
	 KrAOL4iLn+GRuehAVPtlk1jXge5KPGirAV23N92/dNpytpYQUqwOCZvdb+VC/bR8OkA3y
	 RhDIf0GDOEDynBjmCl+7dc/kODJ4S/3FwbGSxjSn2CHOqKtHZ5TNmd3LGpvu1wwCQ30yd
	 2ZkPspHVzsTWQuljBesUqFPh/NSWBF3lYRX5ugMZn8zC3AtfaYS4UQwsRIkvu6ciABJJg
	 Aly3Z2AUQB8CEzNv6iTWkALyAnRtMNXj2PEinSCMpJMWvkENQieVVxtwQy/NK48WhKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TT8yvVR2;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33F6606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33F6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TT8yvVR2
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f717c96531so2628295ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797776846; x=1798381646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1ao4WETT76BVWMj5vhYY/SuSTJQQwbAV99QAzW4yi8=;
        b=TT8yvVR2Pxuc0Y3PMNnVmHb7DtdhzNEbVWILtgRQrUZvu3avYgyjDMrz/J1I65SZbd
         wEn8JvkydGsz6ihIHKW1V70ZNy9WGnPXMHiPfqRu+wMGjEEBF95tVNF1D4n1lGxyhC8o
         zNE0cNYF+K5aozEePJc9BdS+tkxyafQzuo0DQEQYuUdCwwEB48Bh2riOarqlOkyrHMYs
         EwqS4DKJqk+/Xfozpl269zNRjHjdaQIuz6NPDGqX78zqtUC/ezT5bkeB/dn2fSs3M7Fs
         YiBussi8rCvilEIIAzB2Y0spnoN0mSib/2BloEwQXoZX0YVLcca84VQIn53D5HdQnpxd
         H3kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776846; x=1798381646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1ao4WETT76BVWMj5vhYY/SuSTJQQwbAV99QAzW4yi8=;
        b=zT1HlKyqyHLqcLVWdgR4edqwNv8yCBhNTa13a/Ef8XsQfHxWBSxhkkmjZjo51JB0Sb
         AcDBaP80yfSZLWL6icjdrWgbgDG3wC0P54XKFk7z3TgjhR9+2CLrcIWBh77EX0s5/wVe
         HyOBREQoYRNdYf2+BygpRlYS7OPAZWcc8psvf0IDkr2z+IoRipA6d9HOheHgr2jx05yx
         Ku+7Qkmcs/5sDY6gNT92PmX/ksQtJweFu5Ge1Ml+qfCEkrgQ9Dpp0XDfJHerk76JprOh
         m9QvWWIiVnbozJvgZ5kEXi5hbAWW0nLhJrbKSHIH4+zSTBDOl0L9kRknM6yNaTkixCPQ
         OHXw==
X-Forwarded-Encrypted: i=1; AL+hErFbRQKjv+tfNEtTZ1OnTtguB8mnQ3twwQIM4xFDX47ndDGBnREN8RWPAE1Oe1/6IESHPQYFvUGwzvmuK4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYOkqABUpi5Ly/RtwypmQESKueQ960R0DtUsmQLKJM3ilwd+10
	bHXtxA7VblV6gBdFNHOv7/edC1s04ZPPaZDN6cayWMxdVdqN9kW9EL02
X-Gm-Gg: AZFdTZcWKYMyCxXejvMcWCVUPkjT9kGyUNmjQyA9muz0QlfF6mkeZk57tL1epNjGnjW
	00WPK3VoR9RLeIbpQKc34kTD6NLOcE9zYRqTrdgpH5UETPRmRyN8gZVtSBKalAJ+GACIR84WTdY
	0tyZH875/Bf5KbhJBJkpURndO0uSlL/THFxeosuvBMD0KQDfZSjrCZ2PDMEBI5NU7lYn955QEef
	0RSrbQvS6l9AofXcF2wUbs7JzQeqoH/H7ZMn6FPnJuauxn83KdCRHM5BmHbQFibdkxfCtBHLSpm
	ZwPm9hSJ8UZiZYoFK4VrgKZsiDqe03gKxcsW0M5eNIfzRzsn08St+TT6f7z5F3JxrtS85kBWVAc
	uBQnc0yeZwh6EwBrGMoAtB/uvGiSTLudd6PLqZiO+q7kuNvIqBTpF34EguoyxLiYbYNbkiGAFnP
	5it4FFZPFL+yeaEzQS26M1wiyu4lnIZS28ejCdRIRQHASN3+dyI7vplIqgDSl6xQSt3s9XMajGm
	iqDC7ZokGTk+Agbgw1uQ7ANjr6H4G5W6P1bvSU5i+RbRk6ql9X5kn9hIff7mc2S119CB7FuQv5z
	MD7km7OkbxBQrWyr4MgzxVhvOqiBPd0HBnD9VHYYJKt80PAlx0quEEWM5+CJHBUdwqVd+AZJ2vL
	+bYvaKQ==
X-Received: by 2002:a17:902:c94e:b0:2f7:202b:1da8 with SMTP id d9443c01a7336-2f7202b2519mr8822725ad.22.1797776845985;
        Sun, 20 Dec 2026 06:27:25 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59ff74681sm18474875ad.50.2026.12.20.06.27.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:27:25 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/swap: mask the off-list bit when checking whether swap is full
Date: Sun, 20 Dec 2026 22:26:52 +0800
Message-ID: <20261220142710.2727-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If try_to_unuse() fails before freeing any slots on a full swap
device, swapoff calls reinsert_swap_info() while the device is
still full.

add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
atomic_long_fetch_and_relaxed(), which returns the old value with
the bit still set. Comparing that value directly with si->pages
puts the full device back on the available list, so subsequent
allocations can keep trying a device with no free slots.

Mask the state bit when comparing the page count. Keep the existing
cmpxchg so that a concurrent free can still make the device available.

Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4df@linux.dev/
Cc: stable@vger.kernel.org
Acked-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
separately because it also fixes the current plist allocator. The
one-line change is the same. The commit message now describes the
swapoff error path.

The xswap v8 series also includes this fix [2].

[1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.1795439990.git.lianux.mm@gmail.com/
[2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.dev/

 mm/swapfile.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 29a53951b628..3c79ff7f53ff 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
 	 * that updater happen to be here, just skip adding.
 	 */
 	pages = si->pages;
-	if (val == pages) {
+	if ((val & SWAP_USAGE_COUNTER_MASK) == pages) {
 		/* Just like the cmpxchg in del_from_avail_list */
 		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
 					    pages | SWAP_USAGE_OFFLIST_BIT))
