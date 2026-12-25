Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218247;
	b=KkUjV2UNHwLH7AZXr0OoOfsE6aMcqvbANpWOwMbK7KH/Tmx9s4IWFuoLpFaqqbYhmyZK
	 y9LGPGTSQXUD6aTlequ50eaUX62/X/iw8iZB76rCCO3zvdw/yJOyk0BT7gFEJTBQK23i6
	 PKK3nUWoWGadAthkqhXFnFwwPazd1XFZYKj3kPudgqLBw8jfvpehAORvywJRR0Neg1wYy
	 RXN9RmBTzqTVyBzaaSHDXWlDIow5kX4I+tK3a5OshxvpIJQjWHkDusLwrc/IvG+IZ4eL2
	 cenNViqq++fPu9a2r+F/HoO+bTx2pe9Sh9lr2zHKULUHR8eUw2zZHe5RXxGjwRBexzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uRTOPDgRxVD8/I/5UnLSN/sXqGazGw+UZsxaXGFH0kc=;
	b=oKPFMWc4r3iUNgRP1xpSr97i0CQKv4Cz9o4TsgGPkpbga3+UpzUS6FkhtT89cTpecXwY
	 z/X9MbG2lGTsy8hYcEIJiOXeQmKB0zUb9LyusJmxeX12TJIxgs574eXah2Hv43fbUpkMD
	 aQvQFxQ17tKVj/0HZwIbHO0LO0hghDcJx1R2n37r8ayrQftYXpwTXr/XGJydy582XZiOh
	 n471TkStaZNbVpEsJ3mnI8mi5/g0qvO/VfVljHcE4Er1iQ1RhMJ3LtCx+QtWJ88HcUTpP
	 zqFbNgj1b8JrGpBLyHcEJPTJOh9KyHFAgsuFBpSBvBdH3b84oAV5Pkj3hg2PGE4S4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKfpQg8i;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4470B606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4470B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKfpQg8i
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7607efdb3so32407135ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218247; x=1798823047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uRTOPDgRxVD8/I/5UnLSN/sXqGazGw+UZsxaXGFH0kc=;
        b=sKfpQg8iabYABppxQfLLz0WxJmIqjFgwx6H27sMXWPzhs6p7O4HyWT+rimD49mV3zx
         qU9DLWDyqRGUEVUOvSmHf8DU1YNQucFPnsAuhTxlnxngq+Pl1rNuNWHZnG80khw/inzo
         NtRfWHWs/Q/9vIByDadYbMq7qfGfrIEqsXnMIOcPcRfFBSJsdLfh+Z7P4MWo+HGNJalk
         TvqSKpU1axbL3gtkjdoRs3rbyECJT2mnPRRomySMgCwsyDRjS9r7Hhyfd6DljHh0QyFB
         k4Dbi82ONmAOzNc5TTsxly+SU9gjRcsLyRnTrt8f8O9rGPzt8/3ilHCNN3HOyPhBLfqA
         TyUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218247; x=1798823047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uRTOPDgRxVD8/I/5UnLSN/sXqGazGw+UZsxaXGFH0kc=;
        b=R6SJcDA4jHo9BRp+9p0wKbpFpHxPVNus92/4UuiDj5qs4lgyKRmdI0QJn9h3VmUpZZ
         pjiuSFL/dMIW967TPnE9B9YqW8a5JCW9yih/Pwj0limFSC6GYflj4zNFLQnTc3m3tnH/
         PQZaX2Nhz1pqa+JWaKnenkxkXJ/nEgWCJ2pG+dbFUkp4oBBuKKhvvFpBQQxJNiOmOOI+
         v8Zp2Itd5FzuSk2hUgpDJa2yMB9G3TJ25qs+9m9oTT5gUQFY/B3g6OItvjEVS19CsDWK
         HvTVk4ur5Sk2YL4J+nDkF/hopqa/T3GPhRGj2z6VKE4Y3iLcLpZ5oS6cESiKtwcdApaL
         mArQ==
X-Forwarded-Encrypted: i=1; AL+hErGN00sNXsAWuuUeZID9IWo496DJhZH5FEQrwUtfVa00MtkThmZ6q+AqVV+0BYvKdPS4tkoX7EkWpQXgGYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4R/w5ppchV3MkBss0JzG7qVxEs22+EZJRPWTw/F8l3JtLCfOO
	8AGel56S+M79ZZMxo958B6THIiOytYHSfv+Q0iaWO/iv2m5x/gaNLiLi
X-Gm-Gg: AZFdTZfRGqF+FzLnrxUO+ppOiheQbeD7JF1A1oGC40fWSaHWNhzlWwzXaZVzdOLzSLM
	DhJqo4iciF/U/UzfEQ3DJZN3HpbZSYYgzZSZJVCzCz/JEYq/F0dluXYpnVnTAHej8GAAKEgIbyn
	Q3ZL52kSWPEy8Nue+f74EIzcRCHfRysI0hsEyUkAb8rLrWmqOQG1MLlIxp08UtN+qJJX3SFumRB
	0PfGmYqWPxJgjXT2by8mAqarAAbanB2EpNui6wcOZANo4KBHKdA+iVoO9Hrfm3Em1awGGVJCXgS
	l8HdW1an72FxM95mVAf9jTEx80C44R0D3sbwqpguYNchH+DuTvW1qqfqH8XiTjDFtfs0mpcau6C
	Uh/KquM4sJVFktevzM+zzPBrjJgz2zGeyQFU/djO5Sa8irRATsAw5eYLvnwx49aj4UIdJPXzEng
	v2yzY4axyt2WNcFt/vTUyNXuVkyOLlymOMjDbpUXt60icleWD9BNjX5J0HjbdiZ+CVuhbLjSGCY
	5VqwN2E9dagQhFCKV9te2stsIFPSmyB7lDco4o2gS4MTT7Le5zJHLbzT8NfBko3ykZE+KT8txMK
	47KqNRRSkfeH6XEO2iUC0OVodxM3c6wOYpo9p6/NfPzrAGGzrVkI9PmbwMzpzXnXgmVHV2D0MpX
	yQ7JO
X-Received: by 2002:a17:903:189:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f772387321mr106804065ad.53.1798218246421;
        Fri, 25 Dec 2026 09:04:06 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm128556565ad.49.2026.12.25.09.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:04:06 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH 1/2] rust: print: document remaining SAFETY comments
Date: Fri, 25 Dec 2026 22:03:48 +0500
Message-ID: <20261225170349.89285-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Replace the two `// SAFETY: TODO.` markers in the printing
abstractions with the contracts they rely on: `ptr` points to a live
`fmt::Arguments<'_>` passed via `%pA`; `call_printk` relies on its
documented format-string and NUL-termination requirements, and `args`
outlives the synchronous `_printk` call.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/351
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/print.rs | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/print.rs b/rust/kernel/print.rs
index 0d62bee..21485d7 100644
--- a/rust/kernel/print.rs
+++ b/rust/kernel/print.rs
@@ -29,7 +29,7 @@ unsafe extern "C" fn rust_fmt_argument(
     use fmt::Write;
     // SAFETY: The C contract guarantees that `buf` is valid if it's less than `end`.
     let mut w = unsafe { RawFormatter::from_ptrs(buf.cast(), end.cast()) };
-    // SAFETY: TODO.
+    // SAFETY: `ptr` points to a live `fmt::Arguments<'_>` passed via `%pA`.
     let _ = w.write_fmt(unsafe { *ptr.cast::<fmt::Arguments<'_>>() });
     w.pos().cast()
 }
@@ -109,7 +109,8 @@ pub unsafe fn call_printk(
 ) {
     // `_printk` does not seem to fail in any path.
     #[cfg(CONFIG_PRINTK)]
-    // SAFETY: TODO.
+    // SAFETY: Caller upholds the format-string and NUL-termination requirements;
+    // `args` outlives the synchronous `_printk` call.
     unsafe {
         bindings::_printk(
             format_string.as_ptr(),
-- 
2.98.0

