Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259414;
	b=bNJETNIGX/T1PdT0mLEHt1P9JYvexuP5kR1LCCYIbqJSP1vxBNw7V57AykDkrPTVywo2
	 Zm6UgpJdxArih1ZVemNmqemzGM0rjtaFT7jEz4eeYck6W5VIX8uUtkB04z5WZZrj6cK/C
	 XaZv1GBNj4mawWSnee0iUlIKPe7h3x7tRg3L/usvDyn3vJGaKBoNhn4Urj897o/v4bRjU
	 X3+flXgyKVv73lN8ajPVVUMhX5JlVtCOW/SQwWVYOmKwDPLOgrTNFlmmInDrIqpWXIPu5
	 cWJOXZrYCxu4IPYEuCxs0z7VM6bbBsjMaRFvqlc0BYebO6qId+KvivqezqKxSXNy6gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=bA/BKsYLn7ctyIJtqgrpGHCbsdOwvJhStir0/wyj0G4=;
	b=mZOp0eGyfTIKEMG0KLYN/gUKg9Vr/pa6nn+3KKP6y+8qBeCzp6M+K8mRYWZAUdLBXTfP
	 k8aPDBSQKtmw/lCOG3g9OrUtXG/8YpS+tMPI5Vpp/qhRRKmbVTqFrZgRuqxkeGEbflPnJ
	 5ngO22ggp41kua+uH86aF9sxf7BAA4N1k7g+DoU4+BAzmQOW/sY3L/fphOT7S0DaZjQg0
	 UHWaPQCkHkmjkjNXikMg1MxMloeLSIyOOvuqxrKNatVqCmfyFpcKZKZdG1bI9kh8OqP7T
	 V7egTSPreDXU5FCpoU5qtJQl9Q8HVkeXvIz76XaT9EUiAYI9myCMjneGd0VDjM2tZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS3Uxo0f;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23601606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23601606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS3Uxo0f
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso1281945a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259413; x=1797864213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bA/BKsYLn7ctyIJtqgrpGHCbsdOwvJhStir0/wyj0G4=;
        b=JS3Uxo0fdVudVXAkfLHih6xqrmycWZI+yJcHkQPNdMrf1QXZLDzNYmttZbuQW2+N3p
         ai0FlWuWatb/8QdZNq0XpOjPIawB8C728yeX9124thiRnC2HL5Uhihwk73OQsCxylIsk
         0LRzJclF3JF6SXlKojR1tLnO8JrXMgI1X2NUBWrdBAEaGlDKNKZzuzQ673FYITuKiCz2
         9FoOPff8crUoIs1DLZiDsr6L/2RYgqH67MDINMcGi23FJvXLv2F0uWFtEpZoOQES33su
         AR0xnllFcY62OXSjOxWPx7Hv4pJ7bI2247B8I6ikPEj+r7wBcWVs9lTWs7EhgYj6a3wZ
         r4yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259413; x=1797864213;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bA/BKsYLn7ctyIJtqgrpGHCbsdOwvJhStir0/wyj0G4=;
        b=eOufRVD4CBOuec1RXUgA4dBXf7piJkP0hEeFiZYkyWtfYWahFqobxRTHC2sp5TkVIn
         b+9lpkUkFTWKoqDJYLJHuCbuO05ADMrQEfKvtt6GBJrIbj10ZPBmSNCexTczTFDXYzRS
         EZOCj2dZhbr3/JYwhGX22svQCqfFUN5wePabRxCvviogc3Og6q+PEG3ioWMIAwOW2c2G
         5LP0WaTUIgP6L/bWNfWVOohpQxCzk2YHetI15EhCFQcqDRcB8LgF4e98CjNKGYYZZ30v
         z+qRF9Af0eCsOGWWMCSD7aq9xrzNWOHB+TzumNC+D6+vhbAQBW+LpMoKYfzjb+IllHyc
         OhYg==
X-Forwarded-Encrypted: i=1; AL+hErGB47+QXj/w0g+spE1kvnhqlb7+GbgE5AX8D+jRW/YiQ+p5uWetxb1BJcu3sxPt36CjUebgikqYlu+eus0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwSYTYEONL8RTuEd5kYu3xmOiS3fbnl+IFqp+syvYiZ/6Isf6W
	HfmA+OUIRuyr2f33aFi5yx6hqzZIbKB3ZVijFFSNurz5fY1xdRHGbxb5
X-Gm-Gg: AZFdTZeTvKqGoc/tflv+zOtPugWgP+V3mSm5jZRLR7iojnu+jy4dWOR4pZc8myhM5XM
	wq8FS8eiZ8Tg1jWjDHCmqcnmrzNSNCc2XHcUa55ZPeeAElINZg8+fbquWIhA4aYXWOyhJfa2V9I
	H/UZ5fsLmuNAhHLy4EpGyhWY0XXjYIzYrM7M4yDGtdBJ210bP2sUcssZVhP1QAnH+dkHnAT3V/A
	rdbOoIuR6iDCHHI7DNDzlVAuJLJrwTRHLCABwVg9rd1R3hlqQaORVIkkm7zOa2WiN2lIZfp+XR5
	OMWlb2NRmIxImyx98vVJ+douA6EswVQdzNqq3T7N2sWHcV1aKTlPCB+Uu01IpOSkUZSTVgQQFjl
	YeJ1z3beGWMC5RJkWP5NGZ7Y8OE8kcC9XX9c7EBjzwt0YhOyYQu1fTuCb7sJz3ncSJ93G3SApGM
	V8yiRMhGFZkes56u4fclbRUEd9cG058ahyMPZJmEL3YQSyElVg0UCGfch+qXjLHLN1z/H2bsO9I
	V/7UwNzUlHXj95hRVn02Hhm2v+60xRDiJj90isFHCW1QIXo/twnQBzfALpZymmpdiQ+DPRnyFhL
	uCTivM0d/2aLn4jXEyuuGz5FbrJFRjP6627lhGYKEKobq7jXMDj+advd/oHD1Ch/9PLGdUaNJ1D
	McKitwQqTAhk64rhEMg7aJK5Nlw==
X-Received: by 2002:a17:90b:254b:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b8e06be074mr5258671a91.35.1797259413281;
        Mon, 14 Dec 2026 06:43:33 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:32 -0800 (PST)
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
Subject: [PATCH 3/4] rust_binder: return EINVAL for overflowing transaction sizes
Date: Mon, 14 Dec 2026 22:42:30 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-3-e9727a54c222@gmail.com>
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

copy_transaction_data() checks the sum of the aligned payload, offsets,
scatter-gather buffers and security context before allocating a target
buffer. An overflow currently produces ENOMEM, even though no allocation
was attempted.

Return EINVAL for an invalid size sum, as the C Binder allocator does.
This also matches the alignment checks in copy_transaction_data().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/thread.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..71cad241acb4 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1075,7 +1075,7 @@ pub(crate) fn copy_transaction_data(
                 .checked_add(offsets_size)
                 .and_then(|sum| sum.checked_add(buffers_size))
                 .and_then(|sum| sum.checked_add(aligned_secctx_size))
-                .ok_or(ENOMEM)?,
+                .ok_or(EINVAL)?,
             size_of::<u64>(),
         );
         let secctx_off = aligned_data_size + offsets_size + buffers_size;

-- 
2.43.0

