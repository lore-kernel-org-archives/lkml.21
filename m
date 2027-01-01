Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782400;
	b=YZftyLrJy4zqseJdFCKeH6WD61Hacn8EXa9lrGwufYaEHSCA1zUvK45NDmvB7xa6r4mv
	 z/UjLzwFEeb08tUlUTpeRSX6axdlXwUgxZcwLbcPq+FnptBzwIHGoD+HOt8vzz8wCz0fc
	 U0QQQrwa7sGv64Oh6NIu6qFMRM8hr6RQBtUxoI2ObH13nHRHr7PN+z6A+8mqCy2b1UOSq
	 gHMh7oz5bJ1OwyDTLcWtphUsS/QKP6NH6H+BF1a9PKEfBRs6BT0ZIvSg5j+gYch7jB/zL
	 7Orsj9q+xMHNQHk/I++pfxgbNMP3a/VKfmWin0mLR3EKds/axrv8SJNjy2YJK8SjjAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782400;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=cpQ/CdwONQvGBCRS34Hkq1sKm1dNTaNTjV4X+DZcwvk=;
	b=oUw9rRhNYX4zwu1pjKgxd0dlT5aF+7IPFF0ydDr65bZHX2QESEVLh+cGlyOYenD3KB5W
	 ihXkfHoC1L44rZ7RiKkSmsNOCzwmnKgMvIjtjSbV/quAuA0jfts726aat4AM7w5DluBf5
	 f1Mu8IqspN3+rXjNeBoFNQJIHYHlDGIFUp8bnYUQ6kZijaXLrQSnY1Zv2AQj6s74JWJ9w
	 SbwuTuOB0QUxharH98Sof6ixhe1v4iO1Nc2OQ64tEn9nG5b6IClMIhljNjEJ94W5Oh6eF
	 xQD+iiawLre5mDXJKLKP1DlDDW4u4GCh1YnI++T9h6hNOHrvBid3q8gNb7/r05vadCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=104.207.68.14
Received: from out-93wp-a14.jellyfish.systems (out-93wp-a14.jellyfish.systems [104.207.68.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFE2606A68C
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFE2606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [64.118.140.61])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k0t8q0S8bz8sWR;
	Fri, 01 Jan 2027 05:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798782381;
	bh=cpQ/CdwONQvGBCRS34Hkq1sKm1dNTaNTjV4X+DZcwvk=;
	h=From:To:Cc:Subject:Date:From;
	b=nyYfszFjtLDn4W1rwJOpTq3GpAqFMJ4/7mjesAkqefLugHwbx/tFNuRCJPy2CSFyB
	 NVFwiIoHN2v3Jh5kscGhV5K3XAV7ElZ09RZT7TRh/qio1hk5mbqCmukg8EENki74tI
	 WBFmjaDftDhsFPldXneDobZjiJuJ4zL6cwvfrEpKAcWgnRUbwRVx3aGO5Q8kjn0q8u
	 inWwuw8Jixy2K0BfjjWw2u8wdMnJFtYIwulo3aO+xu1oQ26QuASTaak4bGzbP5ZAuy
	 m3kq/wbEXAZTxlQ5q7Z3YOzdvRwim8bus2dPXTnbMmCRCDhPq/q5d5pQ75S8wlxgYy
	 qVTJQEQ9sVnhQ==
From: eltavine <me@eltavine.com>
To: Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Marco Elver <elver@google.com>
Cc: Bart Van Assche <bvanassche@acm.org>,
	cocci@inria.fr,
	linux-kernel@vger.kernel.org
Subject: [PATCH] coccinelle: locks: Handle lockdep_assert_held_once() like lockdep_assert_held()
Date: Fri,  1 Jan 2027 13:46:16 +0800
Message-ID: <20270101054616.14627-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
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
X-Envelope-From: me@eltavine.com

In include/linux/lockdep.h, both lockdep_assert_held() and
lockdep_assert_held_once() test lockdep_is_held(l) != LOCK_STATE_NOT_HELD,
which succeeds regardless of whether the lock is held exclusively or
shared.

However, missing_must_hold() in scripts/coccinelle/locks/must_hold.cocci
only checks for lockdep_assert_held() when reporting both exclusive and
shared annotation alternatives, letting lockdep_assert_held_once() fall
through to the else branch and report only __must_hold():

Before:
  f() asserts l is held but lacks __must_hold(l)

After:
  f() asserts l is held but lacks __must_hold(l) or __must_hold_shared(l)

Suggesting only __must_hold() for lockdep_assert_held_once() can mislead
developers into annotating shared-lock paths as exclusive, causing
context analysis warnings in callers. It also produces inconsistent
diagnostics alongside lockdep_assert_held() on the same lock (e.g.,
_mpam_read_partsel_reg() vs mpam_msc_read_idr() in
drivers/resctrl/mpam_devices.c).

Handle lockdep_assert_held_once() in the same branch as
lockdep_assert_held(), consistent with the design principle discussed
during the original review of must_hold.cocci.

Fixes: 88e55a447038 ("coccinelle: locks: Add must_hold.cocci")
Link: https://lore.kernel.org/591a87fb-042e-417c-b9bd-32e3b9cb645f@acm.org/
Signed-off-by: eltavine <me@eltavine.com>
---
 scripts/coccinelle/locks/must_hold.cocci | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/coccinelle/locks/must_hold.cocci b/scripts/coccinelle/locks/must_hold.cocci
index a393d229d2..db515670c1 100644
--- a/scripts/coccinelle/locks/must_hold.cocci
+++ b/scripts/coccinelle/locks/must_hold.cocci
@@ -73,7 +73,7 @@ def missing_must_hold(f, a, E, pf, p):
 
 	if a == 'lockdep_assert_held_read':
 		want = "__must_hold_shared(%s)" % e
-	elif a == 'lockdep_assert_held':
+	elif a in ('lockdep_assert_held', 'lockdep_assert_held_once'):
 		want = "__must_hold(%s) or __must_hold_shared(%s)" % (e, e)
 	else:
 		want = "__must_hold(%s)" % e

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

