Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474141;
	b=XzUlMH5fCqi+PuZWdIBQlJw78HeF9dwV28BwJQ8B+7GhciiC7YpUZQ/+bJyltkrjqAhK
	 a2+loP2QxjM3RarBNLctkAJrf2qOuubdMm7YiEYKk7OZjgQj5tjzUKq2uny0DlcyoETIN
	 sw2SKoIf28sH0EN9HCGai/aPcHkei4t4hxDnruNCfkOD0GoVvkl1D3yPoE8ztO0rPzio9
	 gsCqrbjlAaU93oOvk5Ya5AvK2GKgsyymjb887ZOEtq23wq+naeEtc5igtm1oCN+75NW3r
	 6uMziy6TG3V+02xUffSY9TZjp7gvUg/9uXjiYR1gtFfeI4jInnfZKpuKwJD5Ssnc3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=w7d2b/Wsw4K3uX7S5E1M+ywLkLw+sS4jEQiittJn+eA=;
	b=e9FUC3YjwM7J3vdwN0tjTo2Dq9V05SrGtxdrL855QUTZY42wEx9epe1bIjRW2sxZdQo5
	 y/XCeW2Dwre29v64sdVt3W74tUw7Ok3dGVNAe/8FseMXf4L109wwbYrz9qP7p+LpQg1PV
	 eM6bJNoEO0i8n1zVBKEQftl64LeIxPm+jVyF1+X0mvOTnhOWdd+MJ9Op/jBOqiH9ky9de
	 myBC7MN8QkvkLfBvgDJbl9vXu0/5VMgELEyn5vXYTVijGGi6crNCAA1DXvVEBvlz4rIIG
	 4C77QG7gKwV/6AyLxB8+I2sa0kYOHIXNaLzlMa/jQVqULsgihE2rMVcXHVRoiM7a+qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h63rolaS;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73EE606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73EE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h63rolaS
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so131584a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474140; x=1798078940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w7d2b/Wsw4K3uX7S5E1M+ywLkLw+sS4jEQiittJn+eA=;
        b=h63rolaSijLaLFR4kvPzlMFbqBk3RVX5qbgRRO04xbOddNJpejwbIW9WrFn7hcWFpW
         uv8eOcy3GEOubnhx9Z46nfdWrAl86dS+FUHEgvVx46A2E2spdJ1Nk7gFDE+Yd7eGVkBR
         RubuSrvvSiFe1cU+YzBGxNJo4rSfUmKSZ9/pYi0uKo824HAJCROrNECtCBbtJ1WJDtO0
         FM5yi59XV08AdywZi4ADYPIokX40hojLqqrl1qp2/c3pEYF+H+SdyUlLCkBdLx9e0RWZ
         lejMGprJ7Z/GbJFitQBGNZ51Y9fa5gLCG/tbM2339HCLR9eDFKsdqOmcuBKLD0YzK2fc
         QHbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474140; x=1798078940;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7d2b/Wsw4K3uX7S5E1M+ywLkLw+sS4jEQiittJn+eA=;
        b=IrsL3s3rq8TL/qjx0ZUJC0lGX8faXBK9qNDvOOxn+nuO4nrIFbT55ui4QYzgx0gcDj
         nqzrGREscAyEh/YdvF9GN1h6BzCTpAzu0lkW4IZTQmAAfeMDCBPNg6u9muR89ykKQ+kb
         tD3F24hr4wjHfMiOncXZWp48TukZwBy61WeKe37xAFPsjd8wV7XIsXcte/F55xcE3wnx
         4vLO+VVkyQil5kanw2Mqxh/boAst52icY6pEPXTENh80v+WM3ZSDRxVLyMi+rWiw9W+Q
         fOR2ZyjG9Gu6GCsUTvW+IR/plqxE6IxmCL8VL5S9EWt25LRsTMhhTGyABmCh6EOPJvMX
         bXYg==
X-Forwarded-Encrypted: i=1; AL+hErE2f7zc1Jdjch6r/KcnX50OOsAbtSYOikOHBaXNp+hfV4yKyHyY2karf85lh7qegAmyI8iblzUmvHx4YP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSzILqBEiwXvD3pwYYUHYyHCdettGf3Iuums2G0ZgChF4gRgX5
	bdDvIaZohjIcMn+5Yrre++ghUwn6NufUNvqfaHK+qRaoWs3hjqoqajYh
X-Gm-Gg: AZFdTZe8CwE5zQCHI4alpd+htxA97HDJTwlBZaq2H1mRmhdJce6p0H5VAdvrhCh3I1f
	O7KrGhKSVMJLlsiJQ+cGK/bg2bhM52GTZGeMaY5PpwzpoI4J5BTHRK/1TdiSdVjpmq1QKlj7es4
	A57mFzrHprKWK+DBPeUn3Imyfucnjp0pl5COsmvKgp28lHKX6f0yY0yyol6xdmWf9XD8v7oj4+B
	zfSSvnnVD3oXPMTFw8OZOIXf5kUbwXpwQhuzwCvQQ2zPfKed6z8LIsi5DRMXtZxzrLFl7YhfgDN
	mOKNZW6eEu4qSjz2gh1nF2iK7z8HQL8+XdjUH+hGxn/3fZa4ZP6ddrMBWIwmBKzWGmvOSnofJYo
	HPXv7qvYikVrw/NvdoG78ixhuNQD6Dxa+ypmK8WnsdRrqkQhYILp12yT3Yidg766ODJMLBO/8bD
	qgfE/GZZrfeKxaX4lV75A1nOSqVC2OBvqze/8aGftduPXQUK/Gcj81OYZOTlpMC5eilo/B6fFkx
	WYjciw6tDBbmCzlALy7lk/Tuph+7XyuBxWFE9ASB1Ne7xY/TUfwVkA8IW3Z4LY+W4dm2ocojJAU
	Ro3Bi0J0BXAHFSfzDf5cNBdqeUsOmGGj5WpHuwHH3iPQBnSKFZBDDZaFYrcPndjX3qOunKCWfzc
	ksGaBN849C2TCHGHvY4U10vflh6ot1GI8zU7Z+Vt3XhBQZfw=
X-Received: by 2002:a05:6a21:ed0d:b0:3f9:b55e:10bb with SMTP id adf61e73a8af0-429eb5984ecmr452354637.87.1797474139725;
        Wed, 16 Dec 2026 18:22:19 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:22:19 -0800 (PST)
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
Subject: [PATCH v2 4/4] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Thu, 17 Dec 2026 10:20:16 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-4-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

