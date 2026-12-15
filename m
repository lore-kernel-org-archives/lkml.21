Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322040;
	b=V0tDVkMNepZU2xiD/Q0qQkvE3FDiAs0K7DpozPBImrgWzDn5bHm9Rj3iitqUisShOZ4H
	 kN+joJFi6tdYxiNA0/4h8b2Um74fNofQ8TwSoFL55scXCvWlA2UQluPyDFErWp5YIZyxN
	 23iTiDcx5Ms8Nz9CjxjcMkrdooGS4mejBPmjfL8x4yfGN1Q0JbBa84bHzkpINA7s3DVG0
	 9qFDQejuO3PWnBf8B/3gXskMqokKZ9As+xjcBtkaDd0usnhyMs9YlqmSxhdPv15PiTFIv
	 2RTybtXzxyrSIuYZrl/hH16aVgLsyp6hdV7eKRYKgNXOPYpW557k9qj6MyqoZ+Z0ccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322040;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=4NxdIyO1/QBsHczjoK9POvIrDuEPSIwgqpJrX6eKQLg=;
	b=5kBWSgOdqSktd/aaFA6If/ZtD49jMcsd4dudyPfRMzJVl93douRyBrsnxS8Cl8zip7xx
	 XwsksBC8cbwjpZ6Mt1bJP6XirRK92950PT2JPMd2NcMjJu5YuifoDfc4URAUm7v+UmhyO
	 EEtLS+Pcvp+xyDumVKtY+DWA5DcUy9G7OXf5JurRoUpcuMN4GEIWZQiW4dU+CtfKEvIbo
	 1Wtr0Qa6LlDqmr+3KbBl0xETVPU2dtdwLRzgy4hkmgsAcb0AmgasBDir31SM/n6SfnJsS
	 H630r/yZVkWvyxs2F7U6BIf5tRbAIDctki2RU47vtxdxLOEhvsD2/8aAELnVedGBjLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="bkB2/ReD";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PkuGtAta;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E043606A324;
	Tue, 15 Dec 2026 08:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E043606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bkB2/ReD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PkuGtAta
Date: Tue, 15 Dec 2026 08:07:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797322037;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4NxdIyO1/QBsHczjoK9POvIrDuEPSIwgqpJrX6eKQLg=;
	b=bkB2/ReDpadeZINz3QMGPIFqr19xz1x7mRfIR1gsmU3R58lOSQTRIh6WnA63O99vSPIGDy
	PSkbV/PxJ/3Fxbi1b4QsEFYf/kUHGqkQSGTiH+6ChLCb0oBlos0yo88C1y5lthThymTaFP
	sfE+yknUlYiGOLu64zsaOBtPCJaQ4r7viAg/IA9Or4UeuX2Jg0Ldl+m5y0dKJ8xlRaAAJq
	kRifTpMBaESysrzqqbLTJ5r9oP/bCTOg1BT5YMMiVzUTvcw8T+L7breGZUAQL9jLob7esf
	JLJCsi57Arsgdfi50ql4V0fQp1d04e73kG5xPq3B3CZPZ5wZpsnE2rH6UpMJbw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797322037;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4NxdIyO1/QBsHczjoK9POvIrDuEPSIwgqpJrX6eKQLg=;
	b=PkuGtAtaLaR9C1AeUiA939evxxzaeMuR6aqJBmUhMptsUIqZ6oVtXweDIZcmmCfx6PENZO
	5S4B+BjIaNCQlZDQ==
From: "tip-bot2 for Andreas Hindborg" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/core] rust: sync: Export lock::do_unlocked()
Cc: Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Andreas Hindborg <a.hindborg@kernel.org>, Boqun Feng <boqun@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260929-export-do-unlocked-v3-1-f7000684178f@kernel.org>
References: <20260929-export-do-unlocked-v3-1-f7000684178f@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732203735.3375513.8034812819788410544.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/core branch of tip:

Commit-ID:     e6f94d835f3a1df966681ae2daa27249192015ba
Gitweb:        https://git.kernel.org/tip/e6f94d835f3a1df966681ae2daa27249192=
015ba
Author:        Andreas Hindborg <a.hindborg@kernel.org>
AuthorDate:    Tue, 29 Sep 2026 16:45:13 +02:00
Committer:     Boqun Feng <boqun@kernel.org>
CommitterDate: Tue, 08 Dec 2026 13:49:31 -08:00

rust: sync: Export lock::do_unlocked()

Export lock::do_unlocked() publicly. Add documentation for the method.

Reviewed-by: Benno Lossin <lossin@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
Signed-off-by: Boqun Feng <boqun@kernel.org>
Link: https://patch.msgid.link/20260929-export-do-unlocked-v3-1-f7000684178f@=
kernel.org
---
 rust/kernel/sync/lock.rs | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/sync/lock.rs b/rust/kernel/sync/lock.rs
index 10b6b5e..edfff9e 100644
--- a/rust/kernel/sync/lock.rs
+++ b/rust/kernel/sync/lock.rs
@@ -238,7 +238,31 @@ impl<'a, T: ?Sized, B: Backend> Guard<'a, T, B> {
         self.lock
     }
=20
-    pub(crate) fn do_unlocked<U>(&mut self, cb: impl FnOnce() -> U) -> U {
+    /// Temporarily unlock the lock to execute the given closure.
+    ///
+    /// This method unlocks the lock before calling the closure `cb`, and re=
-locks it afterwards.
+    /// This is useful when you need to perform operations that are not allo=
wed while holding
+    /// certain locks, such as allocating memory (which is prohibited while =
holding a spinlock).
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::new_spinlock;
+    /// use pin_init::stack_pin_init;
+    ///
+    /// stack_pin_init!{
+    ///     let lock =3D new_spinlock!(())
+    /// }
+    ///
+    /// let mut guard =3D lock.lock();
+    /// let mut buffer =3D KVec::new();
+    /// // Temporarily unlock to allocate memory, which should not be done w=
hile holding a spinlock.
+    /// guard.do_unlocked(|| {
+    ///     buffer.push(5u32, GFP_KERNEL)
+    /// })?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    pub fn do_unlocked<U>(&mut self, cb: impl FnOnce() -> U) -> U {
         // SAFETY: The caller owns the lock, so it is safe to unlock it.
         unsafe { B::unlock(self.lock.state.get(), &self.state) };
=20
