Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833877;
	b=u2xIXFIabsyX5gWMLBAa3tPLjn4gHiN4YBxDBVJexDXJKSUBlzPbR5TDhzaWW1AVfLW1
	 9MW0VhG+aWjQWyiMI746yOiH5u6JbDhd3qbvTCs8o/FYZTH8zsqcoDaPKvaEt8atfASOV
	 fwxC5sQWSvFBoeo9x9YJdTz4O7NVlng84RBOuRs79fSu4QPPIUixHOn08VApUGzuxCKvP
	 uxG+wwXcabH3vc4i0vQ6VH7iSczJC8s9KXmePCDC2w6E0vWU59ONcHO4fXjumSI2gOd5w
	 DTQeWmpWR1T3LmxKAObuQZrtaxE/NPp40K5qrkAw7MHPwhvrXMgPVwznI97p4vM0jbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833877;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EoR672WBB5f3IfNXvkoTvE7Vrn8EfJbxDnLrQAFP5Kc=;
	b=Px9N+M140u5zqDDyLbvNB9/yT83gSvfA/YDwlBBGESPmbyYQZRbAvgLpREO/Bpsq2XWi
	 ZViFQTHGPSW7S8CdZ/lnbcSE8dmdUWy+tkwzK+1RDnpekuo1NmHvje7K/wbtpJj6iaCuo
	 F3wIO6jJeE6YNw4Z22w22EngbaUjKD2KE1uT848iBecGvsqIrYeqKwkLHCDC584cc+RyX
	 Jf9Tw47TAgemRlYHlgaCnFQz88G283HNK3wkfrAv1H5nXQgD4daV9SStHwGwr/noNR4fe
	 BLjLUBqYYZYzI9qTCmhq1ZtPPStTP8peOB7ooytMqhWEVJGCZaSXp/5qUs8pgYULv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeLOmqa3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4570C606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeLOmqa3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4E61F00A1B;
	Wed,  9 Dec 2026 16:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833876;
	bh=EoR672WBB5f3IfNXvkoTvE7Vrn8EfJbxDnLrQAFP5Kc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XeLOmqa3+JxSeDg7agzphUtoT4VmjjrOkv9f0oQ4J7SDHI7swqIyxMkprJF1IgmuG
	 gFqXr5KQnJhWgNAhDcIxsp/ozWs/x4LjLqn1jBFt1R8w3hkuKaRB0DL3o/o5t0xC1u
	 KX8EaiW99Na6D/zm2NqNy/j7XYkr4YmTa9KnmtA4QaR1IzMBO+Poo+ID+Jpr29aQfm
	 AsVGejbhzIB3LC4GYTbRK/X2na70fgEpCfslKkeBC4f4K2r9xo/gjKZ4TOLlsoFCQW
	 S0BvvDOgHjwm7+x2GRZVyuJdWqe7ItSoSzgiaF5pvFibV9ifB610wR+K0t+CSKDj9N
	 MHS8vMslin6+w==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.phl.internal (Postfix) with ESMTP id 08925F4006C;
	Wed,  9 Dec 2026 11:31:16 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 11:31:16 -0500
X-ME-Sender: <xms:VIIZa_-o7cf_miQwlwjuR1OHQOV-5PZAgpefFxXCZ8tUXfDSOHAllQ>
    <xme:VIIZazkZxa1R8kCqI895mcA8RT9KVztNUO1kynOqNhN4seuu-wrRS8UHJF3TlSSHP
    F7gAti14-CdnmF6WOoU3holtdC_6VXi_MGECUVy1aFfOcquqXmPrg>
X-ME-Received: <xmr:VIIZa8ZS1HN9ioXfn2qfrqAj_7wLRK7NldQI_3-b-gBRZ3AKQb62fOqHJDrwz8lbqIDGRyaJKTYNkLT0xlhM42yVeztFzwzf>
X-ME-Proxy-Cause: dmFkZTGv+9p5TuBGwYgDs4QGHRQVNqwpqnS74UiUpoO9MdkF0mFfl1ODH47RSvIK9gh9+x
    +9BQw8BLvpscATBQvr6gT93tSEgekOtZpoAJ0xNBo7xoiMPj3t7spPakrVr3cufJDgXijK
    ZVmn2McjoBH84EKe44zKTEAESBd5+5A+3wVtQoN67ZGkOLn0PEBppN8T4abp8xNilHJ6lV
    iDcExcfFuUHWjwpIPsvk0OA1aMotWvFdMNgT4So0JT3SSnY3t7pdEou6BKEPOeXPbkx0bF
    x9XkR0e40LL1k0BQ9rDm2Pq/sRwRD3S3jJ6Bkl7x7hgy8OucG6DU/f4K65O34ncR8b5JE9
    9iREUOo7oIOZyFnO66ITTlOW3yY1fMP1JieMUKf5rmF4dKzUZyc+D9iGcm+OzLlZtAFNF+
    EIvo+MsagoypDMwnSBkI8vlWoT3AIzaYzK+VAeYOpjEa0QYbz9IJn1zH7fByC+CXVTxR/n
    Q214XRK0HritRi5Jt9fEMuL2KTS6+NcZxg/FPkdXB8i6bI0tGzCrFXiPG35gbI/E3GT/Zu
    JQFy52V7umWLJERu8tioF2FDunnvpGvpcSu0LeZTbvhPi/wGKHRrF33BpmM2GP2ccbGIAn
    zVrisXX9rLtky2YyafP44R1nJMbZ5lHRepHQ1z7+NIxmb5zZJFKqFS0zM0bg
X-ME-Proxy: <xmx:VIIZazOqniqjWYVnUMZH_h9hPVm1_XTtdFsvROjMmjCLjN9rSTJ84g>
    <xmx:VIIZa8eHArNjvSWLXx6LyMKzz5FwKrc2g9F3b6rGP0XQ0aeTcWGn3A>
    <xmx:VIIZa5G1gLFpKP_lWvIdfbGS7wX7wx5-XYQRbTFOnVfh8nf7q3ympQ>
    <xmx:VIIZa3vg_ydLvLf90UCA0iD9wO5tBzcagTFIAdM5ooprFzhWecszng>
    <xmx:VIIZazpUBFfuszvCo-k-AFmFoI9ux_RzMTyt5Z_vdBlbX4sbYTcdBr6B>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 11:31:15 -0500 (EST)
From: Boqun Feng <boqun@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: "Ingo Molnar" <mingo@kernel.org>,
	"Will Deacon" <will@kernel.org>,
	"Boqun Feng" <boqun@kernel.org>,
	"Waiman Long" <longman@redhat.com>,
	"Gary Guo" <gary@garyguo.net>,
	"Alice Ryhl" <aliceryhl@google.com>,
	"Lyude Paul" <lyude@redhat.com>,
	"Daniel Almeida" <daniel.almeida@collabora.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	"Miguel Ojeda" <ojeda@kernel.org>,
	"Danilo Krummrich" <dakr@kernel.org>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>
Subject: [PATCH 1/3] rust: sync: Export lock::do_unlocked()
Date: Wed,  9 Dec 2026 08:30:57 -0800
Message-ID: <20261209163059.79810-2-boqun@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209163059.79810-1-boqun@kernel.org>
References: <20261209163059.79810-1-boqun@kernel.org>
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

From: Andreas Hindborg <a.hindborg@kernel.org>

Export lock::do_unlocked() publicly. Add documentation for the method.

Reviewed-by: Benno Lossin <lossin@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
Signed-off-by: Boqun Feng <boqun@kernel.org>
Link: https://patch.msgid.link/20260929-export-do-unlocked-v3-1-f7000684178f@kernel.org
---
 rust/kernel/sync/lock.rs | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/sync/lock.rs b/rust/kernel/sync/lock.rs
index 10b6b5e9b024..edfff9e10199 100644
--- a/rust/kernel/sync/lock.rs
+++ b/rust/kernel/sync/lock.rs
@@ -238,7 +238,31 @@ pub fn lock_ref(&self) -> &'a Lock<T, B> {
         self.lock
     }
 
-    pub(crate) fn do_unlocked<U>(&mut self, cb: impl FnOnce() -> U) -> U {
+    /// Temporarily unlock the lock to execute the given closure.
+    ///
+    /// This method unlocks the lock before calling the closure `cb`, and re-locks it afterwards.
+    /// This is useful when you need to perform operations that are not allowed while holding
+    /// certain locks, such as allocating memory (which is prohibited while holding a spinlock).
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::new_spinlock;
+    /// use pin_init::stack_pin_init;
+    ///
+    /// stack_pin_init!{
+    ///     let lock = new_spinlock!(())
+    /// }
+    ///
+    /// let mut guard = lock.lock();
+    /// let mut buffer = KVec::new();
+    /// // Temporarily unlock to allocate memory, which should not be done while holding a spinlock.
+    /// guard.do_unlocked(|| {
+    ///     buffer.push(5u32, GFP_KERNEL)
+    /// })?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    pub fn do_unlocked<U>(&mut self, cb: impl FnOnce() -> U) -> U {
         // SAFETY: The caller owns the lock, so it is safe to unlock it.
         unsafe { B::unlock(self.lock.state.get(), &self.state) };
 
-- 
2.54.0 (Apple Git-157)

