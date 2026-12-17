Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479298;
	b=tAs9Wa+9t1uXdjPvSXioPU6m+tN3h5mRKXjuMX+12eMkh54rD9Oxlm/b2WMQP2KGyP2H
	 BSx1jz/O6UB3wuK5CQSgzKxC3WHtAfPPpQx/iW9cHOnbrnvOIQ/3yI6G6Mp7iNqKl4TD+
	 bogmjgui1h4aAfc7p54Q8EIuyOy1thzomBRLQHKSmJMOqHAubmJvHwXFZjzkiejHO0wtH
	 xL+v5okhK71riyU832gicJn4MjKTeYHLzZLS/20mOZcro9d+dxCJ5Cym7QV7gz/X49XW4
	 78gV8ncmjwUxXgJuL9x2PQEE/FGFmf41IVJzXKE7xqan4A/QfLNjrzY0zyRIU32+GxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2zQi0AgttpEJp90gGdlKlUsyOSZiSi5BtTpU9+kT1rQ=;
	b=YKi84DC745tbn+6SxLfBFYgzMq8HkhnRwCbIl66dTmgobsUrJ7EQGjFG44Ui01cWVUeX
	 c+Tw1xJihBO2O2IOS7iQhcjI144B4rESU7pV1w1cFNyx+2zGj1DVOxMAQtB5qszYFFVL9
	 m22pNVA8YChgg176tRR0B377E9/ICKCvw8FKePuO5eBnPmiyu3rWY5TElyuObdygLEdWl
	 ukQAj3h3C32ducqWfaI7h2XORIo8Tl7awm78lwAp9+PuhYyDwqr8zZV7wC+Jo03vEPnXy
	 f+dfRgslBWHnErLLnTnodD2FVT396GCCFMTp5lsHNqEEwM9e149N0XRVDt1T2X33Vfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DnX4/XJz";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE581606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE581606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnX4/XJz
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so138993b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479297; x=1798084097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zQi0AgttpEJp90gGdlKlUsyOSZiSi5BtTpU9+kT1rQ=;
        b=DnX4/XJzIRiJg2i0e+49SwUBMPLBG9AZ9ibD4pGyvP0N0K/7ZndKo22B0b51id3D7a
         3TGyKeAdOAxAQFRvCyZbOKXgoIq62P9L5tB7RRwnQhue+4jTbw4vHOaVzuUYFuX45BDe
         M/U7GtNttHQJvCH8PiXuhINIyhRaD4nYliV81VXM0acnqC2r6wDfu1h8sv7ooPENNkZR
         Uo1IT1cWG1oCare7dZ6rFk84bpzNQFREs//hOAUYww4a/AYer5ZQoY2sdCTmT9DnxoVr
         PIQLGfzDyJqENGHX6gBTyv59HUtpoH+ufTHEzaRMWp5JFXLAKdrmNy20+mfuUhD5zww+
         e9iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479297; x=1798084097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zQi0AgttpEJp90gGdlKlUsyOSZiSi5BtTpU9+kT1rQ=;
        b=yAyA8+SEM56CC7JF6ZEy0O0FzA41MpL0lqiHUf6cPQHAFernAnq5vFjzVjZQh79bMd
         Cw3RjlH9cv2kC1rGb4ZqOJtLtZ5cyn0KwY41ySpYjPQNO2U4hViEFV3Ryv2iXynbMqHl
         ik2FrS2vnTIjGchbH31MjMGuuB93tOd/CJjIEOkAFO+yDpErUHgdwtQ0+izLLEw9y47y
         v/xD5APGEVBMkYEq5ob+KB5JM951W7/n087Z2DhRDpaezw7E9dvP1H+07tAn5cCC+qrQ
         GNRtupA3IkQbpCeIpoEBLu9XA1eOsbKL1U7wrMb5F79dz7CuaqzB45yvVnYXd+C2OMRx
         V5XA==
X-Forwarded-Encrypted: i=1; AL+hErGcacGpPmcUgy4htMhNnfbGfTj9T4PlXdFVBHX8+YSjRN7fg8RC64tuHh83xtIJkQaIW9bdN5rDcVP6Mco=@vger.kernel.org
X-Gm-Message-State: AB4q+uHti1avKx/pJ2jA84ptkrZnbQuyxjDKA7J0+2qSKUVRnDTMPtYD
	itjPUR/lXYEjB2q08AU2Q7fcxOisjZuTrKrwSpPFoeis6iKxeWc9VkPp
X-Gm-Gg: AZFdTZcAPQNh7dKIFYtgxMaFIXnSlRp8gPnbqnK8xyXRsdkROJgaNurALTLoEQPaYCI
	FdNV+LwTs772oCqQeJqxkgCcn/BSMpsOvgYtr/PGMQi6UwEHA+ZdL2O00cGz0slCoCknpUoORcf
	efjIlYk9Po3NaDOwzwcVrDiOu+64iTUhzuG7qIGrFqO1yjLwxqwos0qQVdkC4CgFf291hmWyBN5
	w9kLh7RYkzLhunE60i0A+lb9BUbspzdMP14ludE7DOA/e0OUqWGcxrsyDDmpGqhG6ibMmad3VSM
	iPSWMVCxWgm8yowXfVDfyBAaqKKCwMrOKxpYKWX7ml7Sk6QgzDJPuAAIpCJOny7U60HxNIXwYGo
	I/3NFr2Ov7DjieQAwzBRknJjKtNKO6C6w1fi8JsvPj91SV6uH65fExAy7ge6BAEGZv1UO9zbTrP
	uT/Pr5j/Q3mLt4r1lMeDTD84ClcTxXHKZkk6ONxSB1li6z0ThaJuuH5WW2Wtw2AuddqpmHPPdcI
	y8NR0RyYKGz4qha9l1MDPzaNyWp5va7wASWaim7cUk2kOby+a0IsNUBceEiqYTFV1M4ui03WV18
	KrJa2FFHUQKWs1ubtpxvMw7eHD7IT4Gs5dVdQbjtBCfikCKPNV2YZlUv06WWZPd41rhnZZ44
X-Received: by 2002:a17:90b:2fd0:b0:3b3:b417:607e with SMTP id 98e67ed59e1d1-3b96ffd7091mr400326a91.44.1797479297050;
        Wed, 16 Dec 2026 19:48:17 -0800 (PST)
Received: from aayush-windows.localdomain ([182.77.78.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm4813409a91.12.2026.12.16.19.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:48:16 -0800 (PST)
From: Aayush Khanna <ayush25khanna@gmail.com>
To: Alexandre Courbot <acourbot@nvidia.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	rust-for-linux@vger.kernel.org
Cc: Aayush Khanna <ayush25khanna@gmail.com>,
	Yury Norov <yury.norov@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rust: num: Enforce bit-width invariants in Bounded::default
Date: Thu, 17 Dec 2026 03:48:09 +0000
Message-ID: <20261217034809.97544-1-ayush25khanna@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Bounded<T, N> requires N > 0 and N <= T::BITS. __new() enforces both,
but the derived Default implementation sets the inner value directly
and skips them. Safe code can therefore build invalid values like
Bounded::<u8, 0>::default(), and dereferencing one can trigger an
arithmetic overflow panic or break the type invariants.

Implement Default by calling __new() instead. Invalid bit widths are
then rejected at build time. The default value of the backing integer
is zero, which fits in any nonzero number of bits.

Fixes: 01e345e82ec3 ("rust: num: add Bounded integer wrapping type")
Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1280
Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>
---
Thanks for the feedback. I addressed the comments by adding #[inline] to
Default::default() and a Fixes tag, then reran checkpatch.pl --strict,
rustfmt, the full x86_64 kernel build with the same Rust config, and the
compile-time checks. All passed.

Changes in v2:
- Add #[inline] to Default::default().
- Add Fixes tag.

v1: https://lore.kernel.org/rust-for-linux/20261217031838.48743-1-ayush25khanna@gmail.com/

 rust/kernel/num/bounded.rs | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/num/bounded.rs b/rust/kernel/num/bounded.rs
index eed1544c6..e175ffb26 100644
--- a/rust/kernel/num/bounded.rs
+++ b/rust/kernel/num/bounded.rs
@@ -239,9 +239,19 @@ fn fits_within<T: Integer>(value: T, num_bits: u32) -> bool {
 /// assert_eq!(v, None);
 /// ```
 #[repr(transparent)]
-#[derive(Clone, Copy, Debug, Default, Hash)]
+#[derive(Clone, Copy, Debug, Hash)]
 pub struct Bounded<T: Integer, const N: u32>(T);
 
+impl<T: Integer + Default, const N: u32> Default for Bounded<T, N> {
+    #[inline]
+    fn default() -> Self {
+        // SAFETY: `Integer` is sealed and only implemented for primitive integers,
+        // whose default value is zero, which fits in any nonzero number of bits.
+        // `__new` checks the bit width at build time.
+        unsafe { Self::__new(T::default()) }
+    }
+}
+
 /// Validating the value as a const expression cannot be done as a regular method, as the
 /// arithmetic operations we rely on to check the bounds are not const. Thus, implement
 /// [`Bounded::new`] using a macro.
-- 
2.53.0

