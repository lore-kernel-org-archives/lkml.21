Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728730;
	b=Us9Ps4FhSWl+/v1vNfa0ohGx2hytcXOlqhKCT+0E9aFs2xefFSw32nqk4OgnbJkTiPLC
	 06Q7Q5ZmdK1zCYvG8jZQHe/WTTx9cm0hBPmhljguMiYpfLQX/QRXGXvw6UDayULXuoNxk
	 Tg2qbaZxUb0qPaLZgn1mOr8/4aL92RQzgk9pDmMOOGWdBQwZpE0ddNDctA1SnhVRIVgua
	 B3P/aN5hnVxpz3dN87vVwMR8KsQOlwFXee52I08fdPBKVKlWljucfASxPhjzSQy3QU93+
	 mkZkfiDaaYx2fwDbEyJCV9V9CMW5tQIcX5gdMDOfhhbhFC3QJpa7baFJXzRPM6QYwsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728730;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y4D0k9c3SaVBMIv4H23IXbxeupmDO1Izd3ALqnwIvJo=;
	b=V84PeXh1IBiMWB2PfXnSbNqpGAPt9oOLIePLpEImKsYh8XWHIkb3lO+R2Ua33L/KiT2G
	 XAOeajr4qetDhY9lC9hg3qdFJPbwX+5vAcloM7du1UgkehLcHGLYMaJRom7ij1OZy5SFA
	 Ne9izBi57+cys3gBb9JoZiscijGsTRFsZbAygEbaUh+k6Rljk5jt1S81fCk0Q3NsCQa8Y
	 eT14zhx+IvHMlU8tmjQAauQZpHReFe4AbrphYDbbJHkI5uFmywO/a7QUKp5Db24/ylgu/
	 kIyQAawoHgQfvTntFyi9Z01lookQcnZtBn0kpbHTHW8m3SmsBjgBn7lIrp6PZ+IHaeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIENIJEC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641BA606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIENIJEC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728730;
	b=vtaXLzVFhEcCrhHyxBfhRd+amSiXbisQ3Jd9hotYU7jQsJkVdDl1tCYt/UzFuvqDd4N4
	 aqzxvm2vtQRGmLxT6zaRZq49s7xSUd3eKBk0C1o3fwRtQpDtT+ppAtLK+yXxuI6eicuiR
	 OZRZoXqBChlIP0x649pUnAVuc+HKKMatvWIZFedM+PDUr/QXYVXpfn9xncuzuM5a7klyr
	 zuxuowrRdbFIzZMn0YokKWN0hstaKubIxNJ/tfkdhQ8otAWhX23lUj0tFPajLCJEDraSz
	 ngmsFlt4fIK5luX+hl80Le5ipo/93tUR9NjxQamzhuoVTMMoWzTbpss1eDBi0zJChSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728730;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y4D0k9c3SaVBMIv4H23IXbxeupmDO1Izd3ALqnwIvJo=;
	b=unn82luJQDCQk/PgLoI8VJmbprmRM7iGqdL9OqLBHJXBikya+NgX96iVlwq9y0HPCAkC
	 Cyj/Lyjr6/uZUaHI7N8zpmeShDD/XeOXY9PasDy+Ob8peDZYNR5Wm58a++za2PvFZJA+X
	 J6s9JINRYJAJNBKdy5wYoaab2REF4fcRjOHoldATx/qx/Hm6aWGLskEV79HrILk7f5ZCI
	 U54MDjHWF+a73oSxuDYqMY9jeBl/iB254OSG2AnW4iQjWN1zHpNFlE5e/bp4v9KdFTg+Z
	 fKck/JNiZIZonXShedFtOwIojAwEzE7ZfBM3rZv6NgxMTkbNNEyS82k2CBUAt+wxhkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1B051F000DA;
	Thu, 31 Dec 2026 14:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728730;
	bh=y4D0k9c3SaVBMIv4H23IXbxeupmDO1Izd3ALqnwIvJo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cIENIJECL4NkKoMKsi49A7UntWU9lhI9sHGkdJEP2DN6UoY/+yrFl3e3BKpF6BfKn
	 Wtcuj3BdZtClJJdqmWNn8G5OuIv4oMjSEkstX0Z3h/QmSB/gS8xuIF1bDW86mghN/M
	 wokR7Gv0S3UDofJMiCPgZ/rcgMRCVejrZITKwlj3ER7ERAvnarNLT9An2puXkNp2QA
	 Bc5Aa1i/UHhNJDR0a5NjoTdiKyJNOBX/v8pvaZSBl7xJHX4RxUzMNf7YrM7yvPcmKI
	 ggEXAUvaEEIXohz1+6Xo7YJCSboYrGP3BRQtrggM5VmD4GmMBa/Buk0iw31KtUkq7W
	 FnAwVRB4gMsgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2201158EC7;
	Thu, 31 Dec 2026 14:52:09 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 15:52:03 +0100
Subject: [PATCH] futex: Avoid zeroing the wait vector in futex_waitv()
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
Message-Id: <20261231-perf-futex-waitv-init-once-v1-1-9b658028a727@gmail.com>
X-B4-Tracking: v=1; b=H4sIABNsNmsC/yXMQQ6CMBCF4auQWTvRTpWoVzEupmUq46KQtiAJ4
 e5SXf4vL98KWZJKhnuzQpJZsw5xD3NowPccX4La7Q10otaQNThKChimIgt+WMuMGrXgEL0gcUs
 d3y50tWfYgTFJ0OWHP57/zpN7iy9VrA/HWdAljr6vU7WNPdYVtu0LlcSWbJwAAAA=
X-Change-ID: 20261231-perf-futex-waitv-init-once-2a62da952834
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728727; l=1416;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=2XZY5vdSkAv0UpsKJlKN8hCXdSPBt+IM47R1tuTNUzQ=;
 b=Hsai0YZ5pPW/WYFpr0EKAp2KmEhRE5LAvG/QLYclK8rEFY1pGNkbPrWen41NR6MYvAz4ohKzo
 4L+dxWWfLhqBqePZYA+mwcnvy3/iukum2XKZ1Yuewf5t43c6K5ANbUB
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

futex_parse_waitv() initializes each queue and all fields the wait
uses. It checks __reserved in the user copy. A parse error frees
the vector without using it.

Use kmalloc_objs() to skip the redundant clear in futex_waitv().

I measured a mismatch on the first private futex across 12 pairs
of single-vCPU x86-64 KVM boots. Median paired time per call fell
by 13% for two entries and 9% for 128 entries. With init_on_alloc=1,
the allocator still clears the vector. Both median changes were
below 1% across ten pairs.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
OpenAI Codex assisted with coding and testing.
---
 kernel/futex/syscalls.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
index 2fa19d9d008de9..59f6a4356d2c51 100644
--- a/kernel/futex/syscalls.c
+++ b/kernel/futex/syscalls.c
@@ -336,7 +336,7 @@ SYSCALL_DEFINE5(futex_waitv, struct futex_waitv __user *, waiters,
 	if (timeout && (ret = futex2_setup_timeout(timeout, clockid, &to)))
 		return ret;
 
-	futexv = kzalloc_objs(*futexv, nr_futexes);
+	futexv = kmalloc_objs(*futexv, nr_futexes);
 	if (!futexv) {
 		ret = -ENOMEM;
 		goto destroy_timer;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-perf-futex-waitv-init-once-2a62da952834

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


