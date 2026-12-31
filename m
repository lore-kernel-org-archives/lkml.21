Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721190;
	b=L9aSADG2b1q9euZHajNQqXHDgSd9XjdH6zUi5az2gSf84gyCdpqd02oH7mWFeemnRYQ0
	 p7hXLVgXJKSiDwR0Dv6p20T73ZaitdMO5VJ7WBZv7oZZ2oO/CKc2fLxxL7a5hGBh+ZmoV
	 9Fvq7dR37eFxBXETiNz0zKnswJ5IYyMjPr0PtVLbwihZ4hhzuoOBlexKzOsyAVL0VW08t
	 l80jCk3maYjv4y/TifJZaG3uU1uZbG4o+pEODTJUYzonR89VFn7egJFJ7DEjFqzE0MFJ9
	 nyyuryeNvwsll2LFF8sC+wYyXGX5JquLoIBrriK+LJhdoFlfa6hLDr/YpuDTmDWWa6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
	b=JH1JIVg8NHPOWvCOoPRe1AQ0WMaG/DEB4QCcyDMOMdbAuBnIcs1hVupH9Nv/8nHAMIct
	 CUpSSti8Zbc8dgUEyJBlaEOjM3amJk1s5ZHIry6x8s6J3P7sIkPDCsY3uOWTRGkHJR/St
	 4wFI6MbaLwT+OS2x9DGZE7WgkJya4BRIuIo6DMtWsD4XboLPCu48IRvePZ27PHevvv4eu
	 rAGRhV7kVBcJLyK/WQJTHmfinSteMYMnX5wZdvIloZnzMSQPs29QX6WvVhvHbzX/rQ2pr
	 Ya9epk8JZO5MXI46j8P3qE0hGfu6iZF0XowucIjZPEKmz/2jY35wcLvan0NADDC6+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGeyuvEa;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F652606A69E
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F652606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGeyuvEa
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5a82078eb6so290903766b.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721189; x=1799325989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
        b=NGeyuvEaNA91icFx4KtPSMsf9sJqBNWNxDbKnIs3kX8AZ6w1HV7yoVmgVR78KXRjqL
         /MA5LPebg1twXG0Wk8FeHM20/ECkKRLhVNOVRZJzQ1gV4SGmuvk45iWzl1k7Mbcjr6oB
         IKXY3E5oaTnt265uef35fgZ4W/qs0/496Rfe8X7HGYCceyrdX2CzM+9H6bzNnKbsyTuz
         NiBhTzDxYDxhkcObwbl0lNhumcbMCtUQyqLw45epTuMCOMnEcVD7+A1+SM0MTOkl5BOj
         +wA6JoDewcinb88dEdCYxqbYfHoOkAu7j0S0L9g0rbC4BEBOmtNaGQLfTVC2ZHS2m0fH
         FiHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721189; x=1799325989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
        b=f4INEWLTY8//WmpbEUzM4GaIt9uGh8OwUb0+5UAFWskNcdgqZE3g82lEq9yU64Lq3o
         MtmBfiPPnEiFWK63w6SioPguTPcCFcFzhMlvrjCkdb99Wj24edg6TS8E7RI6LQjRr1rN
         FgYg42+0R4qn0UjE+QPgJKEb3hNKyj28Lr2CxUR+jfxZvxmKE3ps+bozFWZog5nyfW9S
         P0Eaoakczo5MC3sCbPG95tons2PkXcaEv1D2dP+eoBEOn/Sb6K/r6KK28AjYdKkqJQUM
         d8r2KVaN0B/tTpFQsTcRCWXkJcKD/E8R9rzb+JJSPHlrszMziEokBIPu5sVOufryLzu4
         p0rQ==
X-Forwarded-Encrypted: i=1; AL+hErH/SK6O9BosBy0YBnK7heprawJOhW9j/jhEfFMwCfMxwyXlkHGIMU9Awai4SjOFiN3wqYV8YYxjtNmokAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkLN6Hg1SlbOXGm4qDmd3VQ4ZJ5JtTFolEIVbhiBmK6sLo8UKZ
	jsuanCSK8Rwcnx2b1u6wPxlfYasYw41hUbvx3wso+EFmvhvruaDbrYag
X-Gm-Gg: AZFdTZd/aThCFTDX6kS/A9OaZ7POjte/8aTZ76ujfCjDXiHjW0vKbZ3KY3D1j6tnYA8
	wN5g1yUFZQy/BDoWLkXhYd9+i8I6Jj/YgVZPYJQ3uuhTv3gpcLSnEGhI4HATGVpn4tR0Wys19P+
	wpej1EQuijWmPn0cWXnup0que5HNuJ8eYXJ+tlCmBRGrV8RdlIifeAhoxI6j2kGKbz0WmkWaxKP
	GCmrqAn31He1Z0SuKzPTr8dsxD4cdnAPgpRhHTczwt788e1TZ6FUzEMbm37OI3OHHvsHTIRpqAu
	ezZ92Ufk0gDGRACyrtA75PR4blPtopoA2s7cBxOP3b8TeF7eISC8HPS/M69m7K+7QSIEvHKgh1e
	4+QILrwcvwTRfvopEzbFsP6jToYt5XImCFj9NcKI+2+OrzqLnDTZqdJ0hqT4Me9XqFb10PpYvR1
	nvfpx+AUxyjk7SjvAggb9mjafxpVryCImXZe8e/DZDbSha+MD9VVyhUkkJulInvVSdeDjwgi5MP
	2hMTMHJpwIWLy/R4HC9PaxV5/wUwnmFkzLIof9OptCCvUxenWtC2kjQPbWBM9bITHYOM4Y3VLUa
	RbBj35HvNH3JjEyh3gmVnDzBeIzjujn4PMflzGL9GDe89VZEk7Mf22eIjZLJZDRvNXJPRL/z+RA
	Xza+jd3WWK/FdAJiW
X-Received: by 2002:a17:907:2d2a:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c59ea7f87edmr1757327366b.12.1798721188874;
        Thu, 31 Dec 2026 04:46:28 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:28 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/8] alpha: fix unaligned clears in EV6 __clear_user()
Date: Thu, 31 Dec 2026 13:45:28 +0100
Message-ID: <20261231124614.1639465-7-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

When the destination is unaligned, the first masked store clears
the rest of the first quadword. Adding eight to the original
pointer leaves its low bits set. The unaligned quadword stores
ignore those bits, but the final byte stores use them.

For example, clearing eight bytes starting one byte into a quadword
should clear seven bytes in the first quadword and one in the next.
The byte loop skips that last byte and clears the following one
instead. If these stores run into an unmapped page, a read can
return a short count even though the whole buffer is valid.

Reads from /dev/zero reproduced the misplaced clear on an ES40 and
under QEMU. Under QEMU, 516 of 1,600 valid reads near a page
boundary returned short counts before the fix and none afterwards.

Compute the base of the first quadword in $2 in place of the unused
tail count. Advance from that base after preparing the masked
store. Short clears that fit within the first partial quadword
still enter the byte loop with the original pointer.

On both systems a user-space test checked the return value, the
cleared bytes and their surroundings at all 64 offsets within a
cache line. Mismatches fell from 56,280 to zero in 72,768 calls.

OpenAI Codex found the problem and assisted with the patch and
testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev6-clear_user.S | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/arch/alpha/lib/ev6-clear_user.S b/arch/alpha/lib/ev6-clear_user.S
index 35f8f8b58055..85a6fe038462 100644
--- a/arch/alpha/lib/ev6-clear_user.S
+++ b/arch/alpha/lib/ev6-clear_user.S
@@ -54,9 +54,7 @@ __clear_user:
 	beq	$0, $zerolength # U  .. .. ..	:  U L U L
 
 	addq	$0, $4, $1	# .. .. .. E	: bias counter
-	and	$1, 7, $2	# .. .. E  ..	: number of misaligned bytes in tail
-# Note - we never actually use $2, so this is a moot computation
-# and we can rewrite this later...
+	bic	$16, 7, $2	# .. .. E  ..	: base of first quadword
 	srl	$1, 3, $1	# .. E  .. ..	: number of quadwords to clear
 	beq	$4, $headalign	# U  .. .. ..	: U L U L
 
@@ -67,7 +65,7 @@ __clear_user:
 	EX( ldq_u $5, 0($16) )	# .. .. .. L	: load dst word to mask back in
 	beq	$1, $onebyte	# .. .. U  ..	: sub-word store?
 	mskql	$5, $16, $5	# .. U  .. ..	: take care of misaligned head
-	addq	$16, 8, $16	# E  .. .. .. 	: L U U L
+	addq	$2, 8, $16	# E  .. .. ..	: next aligned quadword
 
 	EX( stq_u $5, -8($16) )	# .. .. .. L	:
 	subq	$1, 1, $1	# .. .. E  ..	:
@@ -79,7 +77,6 @@ __clear_user:
  * (The .align directive ought to be a moot point)
  * values upon initial entry to the loop
  * $1 is number of quadwords to clear (zero is a valid value)
- * $2 is number of trailing bytes (0..7) ($2 never used...)
  * $16 is known to be aligned 0mod8
  */
 $headalign:
