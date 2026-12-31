Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703430;
	b=AYdvgg2UU2Y+jREA/24mbO4As+Ol+oR+QLg0u7jmDhYBM0/xVnhURJXM4AsKayZYfwcS
	 OiaBIepzUn0wLe79pFTLNDdQ1HMvR6tdk7OdX9uyinz4yJstyy3AfZz6L4/0/03b+Rt90
	 2dgluJU5AF/m+4QRlqQK1VIY48fCkmMo6Ka1SzTpgHKWngN27RWHs4nWl6W29y6mewDM8
	 XJmxMJIEZBZa/a0ZdxWrg+SUfg5SC3SgtCqHIFJSERCLiKtu7xs8tdZCG3gq4VrbLEd3I
	 uHVBUxvzDYk8eD8FYif34BlPg3uA8V0RGU53XwOzoooD/8bEDbrjL3tm8JYVM/onneg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L9cJ4LK8m/Pd89aPsLs2jGv6gYqaEXTIV6ZOiVPTJww=;
	b=LgBMunDqzl+u4PEhBMO06OrOMidcdeZGGlAbAt+nTNSC5+TqYblOchC01NAa9gd40cCF
	 BlStUX3E7ktUEEO57/4ojNgYwe1nagB30KThPhIzVqOjtwx0uW2i3oK1jRR9BeqK9s1W3
	 z47E8+wwxK29pTJX5HaKIctuALt80KylCnnV8MMqk5VmhHI3MdqQuZVckVflSXZZqD3AB
	 Xgnf894h9WakfyrkjaUI/41ZTIX7hKm2rDSCO0Gc/gR87UMcL08V8ihinerH+f0LkEBFp
	 Ug+9bmuyduYjZ5iza5zE8WG/Weo3EDNiompShDxm+MFVpgjfI8C6TT1mg6XCwZ6D/Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MF/GI5Sq";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFCB606A686
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFCB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MF/GI5Sq
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so4430972a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703429; x=1799308229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9cJ4LK8m/Pd89aPsLs2jGv6gYqaEXTIV6ZOiVPTJww=;
        b=MF/GI5SqfeA/Qur628fcYJhvOHAwGpvWX8Xni/yLRh+dSEEwQGQVawGR5FusSWNxY6
         Yd/ir0aH6QftbL/wJ4ZCLl31e9InJ4yqQNW4IhDkHRFcVVzXvgACWQ4PKFHsfmCo0WPw
         OE70pQ9tOBDWVXAgKp5Prao57RBvBtAXC4HKtmdMDnp9/mC/TuP+/RSY9VduplOH3VFn
         qm5jbumwex26PmX2n5/L4Jl1zimi5cVLGgceJuIJd9VIviftd0DTTEZ7zpFidaZKzAba
         5af9mbyy3SiMNLM9I3hQ+e4xSV8nhZYmPnPg5s8Ip5QYY5TKAhl3Q68YcByKwIE6BJVq
         g5Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703429; x=1799308229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L9cJ4LK8m/Pd89aPsLs2jGv6gYqaEXTIV6ZOiVPTJww=;
        b=wwseGa6iaC6RAuRnm0fDhOdHHuAYWJEQn6VAxZqJ8mOJHZJ90U/7j1kjD+UrU86LMj
         tH05FDTNBRXQKTEljgJRTmnE/5Tn7DjfLUd2OqXcjH/s9hHdRZEn24rcm2Sk3BOrQBbN
         83mMc1hz9eY8OPvFfCXaTnp0VR5A1Hm/S/1qjGMhvJ04r4aBl/Cnxr7dxG1if6/JS2jI
         T+Qv827ZWev16VOaT+xlXHBBk9WY0Kn6dMAsdRSGqNetXShaqj4CC4PaPCat7oq3jkFf
         fMNyoYwDhuPD8HynvrNIysX2hKSL6rlp3i5byZm4ywOe2PYqabvQKx1VDj5PqL1p1Pes
         bFOw==
X-Forwarded-Encrypted: i=1; AL+hErHKluDMNzhs+WAwTk9IG2n5ehJnVf1XuZG4D83t5g8Rs+Gd9okvi5QSH2Rc/CikCi6zYFLQ51cdeqluMaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvwzmLY2SHbzftSEdYkdec4QrrNubg6JKzvGR4vIfkoBBMGVtJ
	Jj99635IevH4TUWJR1Tddv2CpSLGSwpD6uKgct8TLYItI14kWvzl+LP+
X-Gm-Gg: AZFdTZccegEmUHgwaYy9bNgPcYCDtYNAhereVL82E7PUXZGBQyHp0jzcC0Uc3e59mvq
	a8nthsGC3Y3RxaD9CWZdgFlWP8B0+x9AECghstjL/+ykqZpCO2A7cWJRhND1a1aqJWhnai0G59c
	MAwszXLOpYardJcsEloq6YinJxRcR6ta4L2+7ZHyK1Mkbvbud85EVM1TGNugaVq2avUgBaDCmAl
	npJBLV2pjYv+mnPxDGYZ9cb9AnQwbVj7W0LjMybDe2dL9Lt2jQ2VGD0TIzzIiEqteFftVw3LqDt
	GZ7RyKWYTtpHYtGBWcvgSdoQyyUnw1ww2LAsEGT3s0k3RsqXvfoBIQTNz9RS6Aitc7AhcBffFpo
	zfCUWJK0inkgR9kYTFl8eVvgPoqqjzZ+dCOeKP9akzuDkec15u84mdghEyb/+qbxWUGmLsDQ8r+
	154FxTr9AeGnuUP/WfR9kPeyILiZsD7xU/wSod6PUOXdRsQXqlM0CV2vY+cBaeQcSFf+Wo/Kxnd
	pNfJOkRDhvqayggHxyJuUJB2Sl+JpVWqiT7o97GKj7QVXt46Jzm30RZO/4DqzkRhODJS2c4vAEH
	orbFl8f7dmxE/no88iZn6a8ynff2MMFYy3WoehMzz+0gGWXGRyiTeRfhXZORkw4x
X-Received: by 2002:a17:90b:1dcd:b0:3b9:6a50:d4c9 with SMTP id 98e67ed59e1d1-3bbbb4c6d7amr21164102a91.47.1798703429307;
        Wed, 30 Dec 2026 23:50:29 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm58191804a91.17.2026.12.30.23.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:50:29 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	printk@lists.linux.dev
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>
Subject: [PATCH v2 2/2] printk: ringbuffer: annotate speculative reads in desc_read()
Date: Thu, 31 Dec 2026 15:50:19 +0800
Message-ID: <20261231075019.3311510-2-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231075019.3311510-1-r772577952@gmail.com>
References: <20261231075019.3311510-1-r772577952@gmail.com>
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

The lockless printk ringbuffer lets readers inspect a descriptor while
writers recycle ring slots concurrently.  After checking desc->state_var
and issuing smp_rmb(), desc_read() copies desc->text_blk_lpos,
info->seq, and info->caller_id before re-checking state_var.

With desc_committed descriptors rejected whenever desc_out is not NULL,
desc->text_blk_lpos is only copied for finalized or reusable
descriptors, and prb_reserve_in_last() does not modify info->seq or
info->caller_id.  Any concurrent writer modifying these fields must
first recycle the slot with a new descriptor ID.

If a reader overlaps with that concurrent writer, desc_read() re-reads
state_var after smp_rmb(), sees the new descriptor ID, returns
desc_miss, and its callers discard the copied values.  The race is safe
by design, but the plain reads still trigger KCSAN data-race reports.

Annotate the reads of desc->text_blk_lpos, info->seq, and
info->caller_id in desc_read() with data_race().  Keep the writer-side
stores unmarked so KCSAN can still detect unintended writer-vs-writer
races.

Fixes: b6cf8b3f3312 ("printk: add lockless ringbuffer")
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes "KCSAN: data-race in data_alloc / desc_read", which
was found by our modified syzkaller. The reproducer, kernel console
output, and kernel config file are available at Google Drive:
https://drive.google.com/drive/folders/15nNSmFPHwIJvzDMO74GWF-oQJjx4ghcH?usp=sharing

 kernel/printk/printk_ringbuffer.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/printk/printk_ringbuffer.c b/kernel/printk/printk_ringbuffer.c
index c0cb8aef5bfd..97d18ee93d12 100644
--- a/kernel/printk/printk_ringbuffer.c
+++ b/kernel/printk/printk_ringbuffer.c
@@ -496,13 +496,13 @@ static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
 	 * cannot be used because of the atomic_t @state_var field.
 	 */
 	if (desc_out) {
-		memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
-		       sizeof(desc_out->text_blk_lpos)); /* LMM(desc_read:C) */
+		data_race(memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
+				 sizeof(desc_out->text_blk_lpos))); /* LMM(desc_read:C) */
 	}
 	if (seq_out)
-		*seq_out = info->seq; /* also part of desc_read:C */
+		*seq_out = data_race(info->seq); /* also part of desc_read:C */
 	if (caller_id_out)
-		*caller_id_out = info->caller_id; /* also part of desc_read:C */
+		*caller_id_out = data_race(info->caller_id); /* also part of desc_read:C */
 
 	/*
 	 * 1. Guarantee the descriptor content is loaded before re-checking
-- 
2.43.0

