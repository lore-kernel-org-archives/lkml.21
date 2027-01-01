Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825745;
	b=FwGs337Hh2MVdgIFo4hYY93aSryvX9e9SHdXIThordPrI5evBkN9h64VNN70k98cRo69
	 y8GsrmAj+Ohw52YUfJxROZH7PlPrRsRHYq3VexY4j5Dar9KhzULpsjeUFId6i76TsmVPn
	 lclY4pGez8fBsY+9dyDi/eeQR/PPPzFzK242KdOZS6Gd10xemx0G2am5/XxfLqFgyQQc+
	 LyAZLuv6l1dspMCjrsS4Tsx/IBk1dgxrBkijwgH4XlIe1S3xTxnevbXCR6MsjwjowIVFg
	 01kgV2Q8jeNWMku+8hxWNhVysSfeOLrG/x3R3OGq1qnzgquDDQ4aZ0Mp4UAALfOkkrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zy0JNI24IwEQAvjFglAg2yDi/NTIYzwTtchgV6QEFMk=;
	b=FFKArGF35SX2UGV+Vd19GX+GlHrwPxQy8ZkQzSZzutE8s/A7/wKCPKql47cqV6agQk2U
	 gbCXdpcM4b65+sNcw8zkBU3JBpLQSiMYqfixrk2TxFd1i6J149pEVN6i+JmgxaSBGC9wX
	 ZuvnBWgVdPomJIPmad8rxZPkbxwqMkGjLX0nlLH0Xk26AhJlMnK/H8EBKA9jElwkubOch
	 E4eHdJdBxhOzB1BV6zWyDmMSrGzZ2pnuxnTqR/H8O5+Z4mikXDBGOEnLL+BG8V4DfUsBP
	 //cdTsiiX9koICYaVbhmjXYLhP7dft9/aKhG5uWf8AxsOLpFn2l1sOooZsFoXyp7M0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNTyYNof;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4649606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4649606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNTyYNof
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce4b5e2cc88so1012128a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825744; x=1799430544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zy0JNI24IwEQAvjFglAg2yDi/NTIYzwTtchgV6QEFMk=;
        b=tNTyYNofKWGoT45LbSpUz77ZtbdCandAjAFKe3fJhsweYKwZsBNuCjeYGImfUxi/g8
         42EuA0fKYuUXI/Pdd+JKMNh4oIO+7dbF8iEohvBSEltaBid/UqDVZSO+kMuaeAF+Vb25
         COt8eFSH3ZWcXyEeGCqob8E8RTJ1sOBFuwrSqWteuMABo4PlJ1Q0KH8gENZPSTyPVqMm
         csbmJQqQ6WYQEafUFvypkqsgBihhAjbkGkj2aiohMXTEPAFCaIet5o4v1vKHSu9Ls+6F
         /Gt+DVJcD23IhBdFm2ecxYfl0A3CLLdUbVUrZN2emHrpzthK911JOr9UH62Fbt1q6lH9
         /7QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825744; x=1799430544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zy0JNI24IwEQAvjFglAg2yDi/NTIYzwTtchgV6QEFMk=;
        b=g4wpxa2vzP4Kjz/WqWXAeWMC8bq3stPKZ95YS5bd/8QXWVQCrfQBb77kCIGdyUrkGY
         z/vGx6b0wLNCUxbFTlplvJ94gk4eJ23FsRfjGcrrjWyj/XMocNb+AVzxLsj87ZRksDVp
         +4MB6EAn2lQ2dfFLZXbIn7u/OqvPBIBRH7v55R5DO45ko7JPGbkfvTdMDe3ZR2oxtlrH
         P3t0wlJwry9Iqhwv+IhUJEH6NYUBXE5f58nhEy/V1cUCPK9kgo8Md8WvnsbDc/qOiQVP
         gCDpV+ryBjQsq1uhQUCmih4IKzlUz8E/izfrpvhEy7fGWuxtUMxdtx7nNZkjMBbtDOfq
         yjRg==
X-Forwarded-Encrypted: i=1; AL+hErGVXyVklcoOBHfVzfWb2KvC9tE0yc+JXx0rHnDmgkJf7bkPkO1GTYiaO+saSsVzaylTRKbwhmXWt4Mg4RA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBcue16VLiBVMJA1fuJrgLfnsgNUWHLFVba4dBVrFeaCcrCoGi
	+jlNJjF6W7gegTPESRdKHy1eGyGAIlA3W59pwsOckqRjtAf5mLHhVtHD
X-Gm-Gg: AZFdTZceVBKn2KhOBO0jDzi5Ww+kr5y6v8PRVPFgCVNigOru++RdvRHT7IvY0d7Kaew
	7rG3tW6VxPrrHVCWsvg3BVHC6hRPHcjzoyweLaKqIXBhIEuS9oPQ/SB+KTVPZPjzZeyzh+N6xzL
	lvl9NDm5b5sVorqYgX7PbxRubV6jA7UFn0/7w4aeAxncvgQSqRmeJd8nNZXxleZf4BOZRortH1+
	Bnv0WNA79yYKYnhmLqAyitaQ2HfjWjN5BsKGE2BbX1bA48bJ6AEmKwH38vbyq1EXL4vwG74Z55g
	BL1UMnAx81epn5ROkiWyJ/2gUOrGPBqm5vIyc8sMuwfMZhoMITZ6aBjOs9/3/Uo3aTT2VsfxV2k
	dJJvc7rN6U7Xn/0vyfgAgOtPc3Dwu+FssiNx3uUpXPJrqt/qXHl7W4GJ6OnhGZEZgYYbBx9i0Dx
	shNlwuJMOCTALzVs+UzBCWkQXgnOqiBL8Bzg9e/+r0OGSdFSHi/S3635Y2k+SGahxvqCqY9egBw
	IW2gp6WVSar/Lub7JJ0S+PVbbQi78oV6g6caL0IKYl2RaINApjakBND4fvwj7TIN1fdwETfGwbz
	8vwPfSodspHSbMwpusLrEJk1UZlMj+8/aOOFFCoRzaNnDbie2EoAP38pnD+TVsz9emaS50U3C98
	cfZVnjyh8mfNOY7vfHtyCQA2Dp7yg4cSY1OFVKVinjNlCd8wzMTEXP4cah03e2uSeRAqKih4cUW
	OBXhrbUbj3
X-Received: by 2002:a17:90b:314d:b0:3b8:84a7:d71a with SMTP id 98e67ed59e1d1-3bbbb4424d6mr16139206a91.15.1798825743993;
        Fri, 01 Jan 2027 09:49:03 -0800 (PST)
Received: from localhost.localdomain ([104.28.215.116])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm32827811a91.4.2027.01.01.09.48.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 09:49:03 -0800 (PST)
From: Kunal Chandoa <kunalchandoa925@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rust: task: mark Task::pid and Task::tgid as inline
Date: Fri,  1 Jan 2027 23:18:54 +0530
Message-ID: <20270101174854.25593-1-kunalchandoa925@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101172920.24617-1-kunalchandoa925@gmail.com>
References: <20270101172920.24617-1-kunalchandoa925@gmail.com>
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

These methods are trivial accessors that read a field of the C
`task_struct` directly in Rust. Without `#[inline]`, such a non-generic
function in the `kernel` crate is emitted out-of-line and called across
the Rust crate boundary from other crates (e.g. driver crates). Mark
them `#[inline]` so the compiler can inline these trivial reads into
their callers.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kunal Chandoa <kunalchandoa925@gmail.com>
---
v2: Correct the commit message only (no code change). v1 said the
    call was across the Rust/C boundary, but these accessors read the
    field directly in Rust; #[inline] avoids an out-of-line call across
    the Rust *crate* boundary. Reported in review.
v1: https://lore.kernel.org/rust-for-linux/20270101172920.24617-1-kunalchandoa925@gmail.com/
 rust/kernel/task.rs | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/rust/kernel/task.rs b/rust/kernel/task.rs
index a989c3f67..ac42b9bfc 100644
--- a/rust/kernel/task.rs
+++ b/rust/kernel/task.rs
@@ -228,6 +228,7 @@ pub fn as_ptr(&self) -> *mut bindings::task_struct {
     }
 
     /// Returns the PID of the given task.
+    #[inline]
     pub fn pid(&self) -> Pid {
         // SAFETY: The pid of a task never changes after initialization, so reading this field is
         // not a data race.
@@ -235,6 +236,7 @@ pub fn pid(&self) -> Pid {
     }
 
     /// Returns the TGID (Thread Group ID / Process ID) of the given task.
+    #[inline]
     pub fn tgid(&self) -> Pid {
         // SAFETY: The tgid of a task never changes after initialization, so reading this field is
         // not a data race.
-- 
2.47.3

