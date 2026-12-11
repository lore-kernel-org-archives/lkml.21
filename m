Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994464;
	b=Oy29lgtOJJTafHBmlNIccSRANcRvg+EVmtJeO7yKtX8et3o1lTUhxCpANWN9lJEReg1A
	 tHkOiPYsfOead9xZ8zBWP6qGUemUcFiL3yWFnAsZ14VB4THIpN3xUduDNAglB6aNxE4OL
	 9RQy9CM8dAk07tTK0hPIxmKgLCMQpuWTf+lPnNiLGpAJ2mVRGkfsTpVQ+OO3h+PV6ZWpo
	 B4PLAkIK5DgzvwsKPd4ULleSWMLfIp/OWLeTcmNV1tjCIZMqPJBaxRkYb0KY5ueJ1UP2i
	 UX2JCpEDbqT+CeOeD1KlqWXZQ6v35Bw62qd58FcdO6LSHwP6HGUTsVfJHjwQCLZyDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
	b=eLjOWegpaIU4V4vnnnFzsPGPyTsv5rPTdY4WXxuH5q4ehiAW+/AjMqMyDsPCT15CEqEz
	 R+jn14OQHQ3CGqDH0AFNz67LKkNCusXvkjSMy/ACoDk0BIN4B9Nnu2zt18kddjN66ujj0
	 8c6C6i/WaoqCTFhkHehPPXW0gzGWi1U3O74NySsg61Vw4PWqIEKu3amSTdNbv7qBfLEY+
	 GPwP0QtXyroDGBkhYAudLxt133pNFGBiPJ8TbvYZ6qg++CEFx1s9lbyiIBtVJS6P9kjrG
	 oq+wGnlkT2YjS5uP/b9M+f5oS32vVFSRJSb5glzLqzYNP3Yp/zKyuoQlppVTTvIsfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrrmR4o+;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002B7606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrrmR4o+
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f066274caeso5581665ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994462; x=1797599262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
        b=jrrmR4o+VGvSsViEVdUXT7lemlfrsYSwmnNmWo5RL3TSGXmy9WQJy3aUaZNNyCFv82
         vtZdk5HY4fK8+KaoMn5reRptIxgNUfz6AmJKt1rvxHiy62kSnO4OlLlR5U2Vs7LLJlHO
         dkPvzoZ+S47eP+s1c6uhWwuevOhtTuTYmkcD6OWEP7ig0b28JK5r9SkyNo761c+/9fDh
         iCINB3J+tbLlXudpeRj7TdunJhAwCU2vxDjXtxk7pYc1i1f8IMJeUlmsQiMKZAqgsP03
         srIkkUPTacQOCHjvJ/SmlQ2ZlnQuVN3OZWRaHmRzd4a30bVaSA9FSL+NuaDadFcPi0vP
         2rkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994462; x=1797599262;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
        b=TB/V4wrcpfFJWKbS6BZ++E2QItBJsucdhKyiVK2zjr2Wp56yleVJzX3rJrUflVhoLK
         A5lCNCImWt1lEQasaJ3n7AWUOCdFUKydnVQYd8xaeoYnOed42w13etVRGUbERvqRXYlI
         EfAGzjiRXSPwc0F3y9GGY2/YGKXbEitQk719//vU03NkISclyiN64NeHIazcHbSD0OGd
         +15d6jr7QVcGZDlIzWTAD3lT08dlasuk4hJ3mlpiO462Az98kmcYaB51yp1YgDbnkqRJ
         GccOzHfFXNdCf+3KZ6bbswzkHiZnl6egF4G0u8/W8KL8S3M8RZndJoSaMIn3YkQsO9BX
         ulsw==
X-Forwarded-Encrypted: i=1; AL+hErFYYOMHkjDmHz/TV40Ow8OqIgf32VkkVvpYVwKXCy8du3y/d9PmSFoatKiPc2SHMKgERA6lf4oKCYEEJyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxOxcfzK+0/9ann9W4NR2fatQtV3FIv1X+k7LQha3EtNMvajW/
	z/CGj9IofL++XBaOMbxgYWpT/nVJvRyBna0YrtphXbe/KocpXSv5z+/C
X-Gm-Gg: AZFdTZci5wdFLa4X8mjCFtVrngYrpm9vXlXEnz+udwYbRJ10lSxBd1HNtDg4dtvPYxf
	Thwj6pKb9lu/P5IzVi22E7G6lAEUsw4DOJKSzo2e9VvsrbgiIDv0hHUu07w7uefq6gB0D7892Y+
	3kcNqH2hOrHd+JsohITscfiO0Z2ComRrB2wVqllgq7XgwRCdqpP6eTKyRReNoBeSPwGBVRG+A0T
	BVMYUC7BU9v/4UYjyhF4KAsm2Abjc3Sdq4rsJxVUEN8iF9j0lxUPiAbfUkP3MOwv0Uk3AERvOaD
	qoQoQAmazFuUkWgpdsLx5p8KjnkqlcvQfoa2WzbBm7aIROVoJd/weRyEf8QRR6v08phYWPDWs/R
	ieFBVp+tcXsD0HfVMomZFvrEDYdxZ5tPsL5g+T8kTsMdyMvucReLmWDHsHMxklMGocfN+OcuIXK
	k3+ZgnRKCHay3CHpDLGEz7Ylr5dGQNCFTRhlOeKDqh5w1NuJ5+7PTtHHTfBPvaVPytIqZSmVq7g
	9ZcZdcIwoxhTNKThaOFL0hq1dmX6d1YOvm28aJHuXKQQlp6P8U3HyzhIykR0EmeubojQ3ml2GXR
	qhPsBWmPZ7tAthH0MX0BKI7GEGSGnKuce5iVl87lV/GEC5Y9Y7P60MwnQCf6EGc9JFE51A1h7Ac
	sYamSWUDdRdY9uGVJfoNGwuZ9lA==
X-Received: by 2002:a17:902:e843:b0:2ea:8265:7320 with SMTP id d9443c01a7336-2f47bb0a78emr31740855ad.56.1796994462278;
        Fri, 11 Dec 2026 05:07:42 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ad693sm17922815ad.65.2026.12.11.05.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:41 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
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
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	stable@vger.kernel.org,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Fri, 11 Dec 2026 21:07:31 +0800
Message-ID: <20261211-binder-review-23-v1-1-49dbac49cc3c@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261211-binder-review-23-973632c84ea0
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

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0023
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..e8f93022437b 100644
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

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-23-973632c84ea0

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

