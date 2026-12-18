Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582736;
	b=RdEb6/hVDHFkGaoSbQ0xzegRe0+cQRohiO34Ky5OJ3JqBd4E37DZAiCyypr91GEbhBgi
	 3JmeDsr9LlEs3O+8riOpO8SGLOabeI8mzXkoij/xA3Q88wmsUSD3mhRlQdvPtiQAqoRTj
	 fgmA0naROyJflsXUT1Y+uWUydNe7RnP1RaldV4h1tFbyN4tttZwVEwi7QZ0ZftVwI4P90
	 84U1QnqsvdUe6TQBHPTbTZ8XD5LDuSZVr8y1JREb651MBLJDAdhnezWBW6JYa+9MkIwMY
	 LdGMC9IHbsMSuBiGcbcJF6xWUZoTCsXHxiW96r4tVEMVyJq9nt78uXmx2cwrQHIJDNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=tn3FVqKe/yKIhv5/FqLZTILdsmjosLVe5Z0M3qQD2pc=;
	b=Ahkq+lzNDiFn1ihcBpS67X8npBbY3aVioYTVzUAwd/ZG9r3XcLypgMLaiO3mZo+fvHbP
	 d0SR8kXfpA0hcPbS5RqwR9ijYRlj7nCvwlo9bYY26s1VX558wn4KnoZ6PntOsSHnV4EuO
	 SQ3muhYSnTRJDZuswDPcaqb1sVr9AtOG5KB9Hz9uV69F1akqN/iyF5kCwz5vHCa9/VJLj
	 59zBn6BfhoO9N0cNQJ3EDoO+B2v61An+tARWG7RIccekATIP3daS/mUs8VI56EWYJATId
	 VGiYE/kS/+1r93vci0XXDgBRGnkaBduyVU/8GRd86jlW2gDwmSwSlkQYCOKkoAvmPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaoPSyw3;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17C3606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaoPSyw3
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1658005a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582735; x=1798187535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tn3FVqKe/yKIhv5/FqLZTILdsmjosLVe5Z0M3qQD2pc=;
        b=XaoPSyw3fioIwsF9rMTQqJ6+a8dwCQsnngjuFtibRi/mFCkzxT3eRh0FHZk/tIncq8
         2SuM72Tl+zWnHo5MsRy9XzDkvF4M37n+fLLYcL98AJTZebftawc0FEN2uVLoXJNgFo/q
         2VnNr1L+wcAnQWY2NLByfF6idyuKe9RWa6eSvOdtlzPvubKUM42guZobBZifwA3kl9RV
         o+GFVvoza5oOQiXpC2vjKKQ4kTH7ibwFpaAo9p9MUoQ7C65b8rCd5D3AqtcQuaw8CFKI
         ZBzwoz+TFhBWAvPsf+yqMdNgc7p+d/tI0k6s/L9YNT5IulrDsZDAppRPKpO9kfD3o7Gl
         ecKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582735; x=1798187535;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tn3FVqKe/yKIhv5/FqLZTILdsmjosLVe5Z0M3qQD2pc=;
        b=fDO/3dZsIH+rQC3kNufByDYyajvUac4JU2gM5CfMrqW6bZWyCKtkyz85o/U91SBrOU
         okS4aWW19zXGRFyMEXLxt2hNvFljaXdQq5LkJF1Xw9f6ahttYr+KzdUOOaLvg68i79LN
         V6bcR0SbqEqYM7pRVKAf+/7BaYkblOIZ+K7lx5toEeXOUcI1pg8PJP1cm72UEOIRfHIA
         Bm5oiZS+X4a8jj2F6MiQiCuQRQsBsn+uFsyeRwACBkURmaJnc7nch7lZEsVnjE9lGX7+
         JrVRC+M3aei/GCTfZFGf4vCtf9+WVSwbYo4VC9KBEWJTr9Fxek7g0vgCvlAa1r56qo6v
         koBA==
X-Forwarded-Encrypted: i=1; AL+hErEnl0Ei65JfUV/M+Ui8A5wEfeNkJQ2374gyEccgPGFj6dCnKTP4LVmgVyA6+wINmAh3oDtLZbjaGAiV7ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uGec7j9Quv4RH0lDvYdlSTapGgvU+dbENqxWHj3cHQPRlGIuw8m
	pIkCwBsm5PZO53C5wVoEwANK1mmGJ1BCc8TyvbjcbRspr1cryGNREHg3
X-Gm-Gg: AZFdTZfgLaJFYd5nDIwjZ0pW6bGBHG0j7mdBgeiVuluC5AK/JUO2+HlQlSTutfMRLMJ
	6k6WscLVtzwUMUtBVyhjHv1fo4glsOZYeb5s42gdsoEyqTvRF0Lda2/UvxFZyIcUzFoqpqj5Xi0
	GWqMGLvGleutT0eBnM58kyw4002MBgexVQNT22/olulCi8w7PceLYIxSp4D4cpcSYBBT/WPhJ1+
	v0mPNUsEQYlIQxobW8U+4YVBp7W7dXv2MWTFmaSOeSn8cxljZ68Taj7kY49/H1fey7ZPK0KHXe1
	SR97uJm+0s3AxVdNH2UgBI7Eky9+UL33gWeSZqGVKiN80hyB1LqglZYKBwu2DW5cbHVKEwNdq9/
	N4xl8gC00pWj8t2eDHxcdHlHw270Cwe8wNem5MGp/ODyDKBIR405X+Mls3MaBLdXsLh5jZxD7g8
	Q84w+sb543YWWV5qvVq09+A6d1YRjKAa8KKic4KkmCo3UMeUrJuVJyZup3Tn5aJLSk7e5JODvP7
	oteQ7LbsZNQJq4FzKNJJ0qOJW4TS3pniKzsl+6kmV6yuDo7cOG355uruEGCzkaSeqMzpnmnwgKo
	pA/Avjjx4xkhqrdsVJCGGVxn64TnxbFUSp57C17xDDocI5nEy6pkqFaH84FOxhpqVNt0FoDFE0o
	8MAx+fz3E0aWi0WERo/sZ1gFdpiy6zDuF3uxTYlDZ5fYzenY=
X-Received: by 2002:a17:90a:f16:b0:3b9:85c5:9ad9 with SMTP id 98e67ed59e1d1-3b985c59b2bmr1736510a91.25.1797582734710;
        Fri, 18 Dec 2026 00:32:14 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:14 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Fri, 18 Dec 2026 16:29:36 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-3-512a2b726c6b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
References: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Rust Binder reports EINVAL when a reply has no matching transaction or
when a synchronous transaction encounters an inconsistent transaction
stack. C Binder reports EPROTO for these protocol violations, which is
visible through BINDER_GET_EXTENDED_ERROR.

Use EPROTO for the corresponding stack checks in
pop_transaction_to_reply(), top_of_transaction_stack(),
transaction_inner() and reply_inner().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/thread.rs | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 71cad241acb4..141a65a11856 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -367,10 +367,10 @@ fn push_work_deferred(&mut self, work: DLArc<dyn DeliverToRead>) {
     ///
     /// The `thread` parameter should be the thread containing this `ThreadInner`.
     fn pop_transaction_to_reply(&mut self, thread: &Thread) -> Result<DArc<Transaction>> {
-        let transaction = self.current_transaction.take().ok_or(EINVAL)?;
+        let transaction = self.current_transaction.take().ok_or(EPROTO)?;
         if core::ptr::eq(thread, transaction.from.as_ref()) {
             self.current_transaction = Some(transaction);
-            return Err(EINVAL);
+            return Err(EPROTO);
         }
         // Find a new current transaction for this thread.
         self.current_transaction = transaction.find_from(thread).cloned();
@@ -1271,7 +1271,7 @@ fn top_of_transaction_stack(&self) -> Result<Option<DArc<Transaction>>> {
         if let Some(cur) = &inner.current_transaction {
             if core::ptr::eq(self, cur.from.as_ref()) {
                 pr_warn_ratelimited!("got new transaction with bad transaction stack\n");
-                return Err(EINVAL);
+                return Err(EPROTO);
             }
             Ok(Some(cur.clone()))
         } else {
@@ -1405,7 +1405,7 @@ fn transaction_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> BinderResu
             let mut inner = self.inner.lock();
             if !transaction.is_stacked_on(&inner.current_transaction) {
                 binder_debug!(UserError, "got new transaction with bad transaction stack");
-                return Err(EINVAL.into());
+                return Err(EPROTO.into());
             }
             inner.current_transaction = Some(transaction.clone_arc());
             // We push the completion as a deferred work so that we wait for the reply before
@@ -1439,7 +1439,7 @@ fn reply_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> BinderResult {
                 UserError,
                 "got reply transaction with bad transaction stack"
             );
-            return Err(EINVAL.into());
+            return Err(EPROTO.into());
         }
 
         info.to_tid = orig.from.id;

-- 
2.43.0

