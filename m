Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259428;
	b=PAmmqaT7NawYaU2w/GGDa1YmvQ9NEjOl0cSKoXCY2NAoM8GYFs3xjuuXtMIntOxN8mHh
	 Jaudyef2ARhpG4xNSiMZuuKCnAqQ640LIC6HxACuPAxLyH2KYz7GscnlCbCfOR9/FFZ3Y
	 6jEgWRbfSugUJjmeu5Q2fE30mRPbe3+xGWbX9UDIIXNBTaVqVSph7Y9wgmUYi08U/bKzH
	 f/u7v1pSxt9AlPFT/6aR3vOrDPTd7iRuZ8nN1gWgQRhf4QiK9p8hPnXPBdmp15x+y8aA1
	 GhV2SKaYkh0Hu8h2CiD17Lv65l3LKO10ovIYKWt03tjej7CijIZWyL1PFhtP8ZJC/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=uooghs8jJErgWQINRi84ym5Z/hpSXOaw6C3nJVOfJwk=;
	b=5tw0bBKEbWM3SvXWtern/RqAUydO1iZwoSmx4peYOVlQBzaPAfKaC984UVCdsBduMM/4
	 k4/pV9g91ku9KZN9AqvgeK3fTP/Fy5D/mifUXtyVn1bCFNUDNWFAuzt+u86d+a8mATZk4
	 u28osgzTsJBCP+Lx+n4E7Xg6WfZUKDlemy9T9P6jwAcBxZwKCwGZuQ5SZfrq8fiZugGCV
	 hp+pGnG+5d/eoD0mwyM3KZ67Z5jZpJc068YtB0SRLiQD7ZROXWePgmR9PvY9EScovT5ad
	 NbuYTLxIHqwwmSgac4yovaeJQ+rSFWUhPJQxtyeJehSXIyssurVvFrPhkOk+idtgmiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UDk50i8/";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450EF606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450EF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDk50i8/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso2158179a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259428; x=1797864228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uooghs8jJErgWQINRi84ym5Z/hpSXOaw6C3nJVOfJwk=;
        b=UDk50i8/sIuKEMrBF5l2avZF/RbNLAnJKFIXaZrQ2Uwm07oTJlnXOVsVSaLmU2hGN2
         e43LMxmEwOaQIYSHIMkhKUK7rCvSJNiNmJWTdMjbnk7Ol/E2nDVyb/ww2Qw08MGGJFbS
         kuc/TTQ3osY94odljPcKBs1lusDKVBnt23tkbEViYHyC8OPcBxobv/7N0X8I6YV9s8g4
         SbjNtCLZZa4cYLrICONAjCf5cxK79o7slsGvQ0cRg5CHU7CXzlMEmJpmTE/zXKK+i0zP
         93rMVbQwBSYeuBRQToDvLihzyYHKpPy6HEGGjlDcYbhnL/7I8XFKQYD2/97seMDdRaZV
         rOgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259428; x=1797864228;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uooghs8jJErgWQINRi84ym5Z/hpSXOaw6C3nJVOfJwk=;
        b=Wk5diq+c0ohoSZc8KxSWIzyH+/6bqGQLLGutoarKdk0e+wO3+TulQrQEzqVgC7UA47
         DnswxlHlPobCXnpnhgdsZnziRUUHe9JSKp+nsiWi19ypLkN27qVulfLmONDWnjSQP211
         6E8fsgQ2C5Cc5PhrVzRtj07WEG4TwCuhF4gEBapW7CdtJim4PfMeC/aVbpl/p66sNjE9
         fOjuXjgmV6YLPEB3N84wsYVZByteKqTxgiQXdBLjON45mit0O6YpT+TDXH2sECHXUTlg
         jN5X3IlzQ5RZP/YhaMagfm3CAa0w309cCoxveLJcWsJOvBoXuA99mdKF63vQHorsefxV
         4LLg==
X-Forwarded-Encrypted: i=1; AL+hErGJoA1/fz5gBphIhwffdRFFvrAQq0CApGguwFKNzVCcuj4yJQTmbAnyIvg7w/7X44n+05GX6Z8sSEXxn0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHthwpevQIqIuXKQKamVF1gXyaOCH8ayNLjPkj0rglP2IH46xnY
	bdfu/l9s5Gq7x4tBJMr3Fft/c+vxrD3jisVSaQQ8SNJ5wrEQ7qxk0mWK
X-Gm-Gg: AZFdTZdCxs1sqz/WYEyFi8MhBw4F71oGHcx1xmQ7oPX+VMjt84K8cBbNW2fbdP73IYu
	/OW8xOunqpDQh8SzfYwMG70OfL/6I8k1wmtetaynGF8r9vDZd5nY5pu12T6VimVd9iurcHtIzIw
	iNBrC3g4qy9Fcnwomb5YnDySZCHtOU/3+PNdiXJbrpxCNkKa67wwbJFNTjwGQ1LucJlHYkrdwgy
	MiMpGvZ9cLnQ2TkqJXRBtLv+FKPteCYAHVfjAJBUw8ser0ohpeSFbK4vVfilbK2lqy0IybcIJQk
	K0wnKl172Fptoc7cRO+RHufEq7N5YvSHMvSQd+qMhygUW/aeQfkXpSJrApCybfnvS3tEJcfTwAT
	LubQ1QvdApu5hIBVYiY1io9rHwkzgr0iToVMP7FyfS4SVfXkpV0nWD2QQQFduVejfMRc175MfZ/
	oeRkuzOH/MbiSw7BVEtd6ff98c51KCtTLdftoaVeE9YiFDwVdAGci5kpGxCKVj2mjriKWtfV7i6
	MSteDDPTHIEYg2BnPNyCsgepcObmshqftG3fbD0zutqavIOqfrD3WeG11+lZ/Fz/+euhps8k0uS
	hVZj9on3OODH06K7WVTuoS32ZaxYQBuxvl+rGgBzTKV+Ka8UXrrxzt12a+EGkIDyK4Pzb6eqz7C
	TFrXZHE9CDFNjUC6360/Av/SL0g==
X-Received: by 2002:a17:90a:f945:b0:3ab:be66:ddbe with SMTP id 98e67ed59e1d1-3b8e0628a75mr5478509a91.28.1797259427498;
        Mon, 14 Dec 2026 06:43:47 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:47 -0800 (PST)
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
Subject: [PATCH 4/4] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Mon, 14 Dec 2026 22:42:31 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-4-e9727a54c222@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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

