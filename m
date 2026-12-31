Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742781;
	b=hmW8z6NKfR4DlEf79/SLJSJZAUutxhtfslaKurzeCqiPTgnFXA0TPsZscjFY05z84ZV8
	 xtsWKxZSu6UvB5yRtzQDQsmsTY/cs/g+mMMMjkNorNcW+SZS9t2mVu/+XSAqsNGMb7kKk
	 s9j39WfLCQTZ9YmWQ/d3iXT/fCB4NijjuPohbGN/auHQCAwgmeqIb0M8vg0ENkaljdBp5
	 xnkAjPZR61XfdargrqeNFpmfRWBYcXnessSUGq/8LtFbEYjjUbm1EB/ccfLIuFk/p7Nif
	 jrYajYMlg9smOudDHQZP0eJT46osTVlMPr052Ol4p6JvDrfjT7XRmt20QSYMvABvJ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YSNGv6ryL8llJtIC8D3mwDwjASYmVDJlgZyo4ielI3w=;
	b=QBKAsv3cdcrb7OVZ+DT5g/j0xdEPDr6a65PyIuXjxBKQCEnGHOHAEykUbkwSy7SRjeLG
	 KAzt5L7ofXISfH1dhvqqL9Reu/nf45j94ihrFOumRhbpshUdcs6vE71IyTnj666GwFO6u
	 UJbAjIaKTu4UzZz5vIeupX/wtjRPlM1E8KH3IqArMzt078K/VPRnitAPEseFnCj4O9c+X
	 r7CUpCw5yEHs8MXQlLN5DNsFi+yrKh+UfFn872ptKoovXC5N/9sYCnJYfXrU+ntno+yfF
	 gl49hNXKKZvaUYNs4RCNtgA1cM5CSWsNqJsPMiiaOKG7zEv00jj3pVfhIuiI/AacKvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPfWIzjT;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E46A606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E46A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPfWIzjT
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16f23042fso2147708f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742780; x=1799347580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YSNGv6ryL8llJtIC8D3mwDwjASYmVDJlgZyo4ielI3w=;
        b=vPfWIzjTtmc1RRC4NTvldssnT7Lut2A9nRfjoLZqWnZjVL1CuGPQEDU3MR8zdO2EFL
         sQOQzdfQXBs2ypXtx0HA0eQlJYIyQ0sWx8Zoew3BJ/gWUyQ0sryf/Q3iXi2rlMlRVpEE
         4U/yQrlOyOipkIMiE4jtAXrI31DWKOqgbPi+9GPJL5yV6iFy199699d+tZAb1Hl967CJ
         sL9quJ2rGW/IR69FbkntufYvCyysuzC0txLV/Hkh90DfEWaFxZzttG/84/A5uWcJYjre
         Z0zFlM2XufuBqZesbgLd4AabEJ82eg8EzE2yjEyXPqVl90EmNakca8IoJL+5vH4/0zGP
         9XiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742780; x=1799347580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YSNGv6ryL8llJtIC8D3mwDwjASYmVDJlgZyo4ielI3w=;
        b=D8CSB3WgxYUWD09iS4WhC1vFcwYFgDJbLZJ98kUAUN/GoMR5fMDzHaO+WNQD0O1A+t
         T4KLenorBC7GxPrKovLFF6BDDqK50lGmQZ6cMvBz0gQfnr6S583YOBeGO3W7KOTzRyc/
         ysrqjMI/jq7pBUgkPLI/TgtJPftACvmCLuFmECaUjzCe7P7lUdnVIuMNPVQCsXZ/RT+h
         rKo1ckYb9MefTcIJZzRxOz3qWa/DdDf+lckugbPQP8sCWWN+9up/k8Z0BT0t/tyU/J+m
         F2dN8HRJdzXP9TUsVoCiS6tOeLS2mDrkqpNXnWHG3vuQnDVRpK+15HnsZcitsHO5ukpm
         Zv2w==
X-Forwarded-Encrypted: i=1; AL+hErFEWUslZwNAZYV+I9DR0hnoIU4a8x6UCwMbBTGfLZhOrsBfP1SXbeZ+bXYRSYZy5nPeNeeFm3xjPleJSAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBfh9ajImUIg30xWBZBxRhOF4IRcEeX/YwOZ7uVeS5SR+QQH+P
	I5giHGZWD2AXzhfZfVyZRV2Bf1zKuNSy2Kcc2UK4E24oKWKlpgIZpart
X-Gm-Gg: AZFdTZe73WZQpIhEg8fg4P+ezJoN7xWXv2L15BNl5EpcU+m21FNOm70r0m+QiPnn1PM
	O5tCuyXV/KAxU3PMuQNYcSverH6DbUeqh81H0k4ogARYS3tP1VHaKCVyqKCvUs7XSrlFbILYzwp
	1bQw4MeWYn6wI+TJsnQjHCa9ZUwxB2fgOq8CdBXtfI3HTQB6fUDm9GZrNwCNCEJzhlEbXqXvHIf
	h+4bzEFoJpTVCzCBEj+tKJk56ghnhEsPgXH3u96vrdNQjz8Ay3jZoHhcE8J+B3juSVxQY12qaYP
	AsBAW+bzmNp/e6v4pv1/QhUFvl7wTrSRsZPclVtOTVj2AMv1/wIAqq24qN/Ek086ZwrpDRyeKAN
	1j5sTQ/0RFZl67lrCOLcEQrPJ9dWJ2DLqF9u64wSrecU2okl8gsnS2QnsaYU1cz2F8K+PFH40MZ
	YIq9Zsuudw3pKUCo6MBqJCncoqzfl3AXnAHUWT5xZuUmnjuOJ09649UftHhcH41YDd25tyAaGvs
	yn0zSj8JQEaH/PU/LFHJvlQiqBky9w44NcwJMEki5WyxDlZiC+NW29u0vaVANYqoJKoamt/a4nO
	wjPUEA99JbO/sIu1OeORLModPhtzQIttLgVE/TtlfMjCqqlDdQQamxFs+RR/V9NxPrd9qTB4imC
	wdliiRpC/0FgrBCy5w4kNWJswquMCLC5ZyaFAm93S33RgSj2RLmBCpRNQmvpu
X-Received: by 2002:a05:6000:4283:b0:4f1:384a:aea5 with SMTP id ffacd0b85a97d-4f1384ab018mr42793164f8f.31.1798742779463;
        Thu, 31 Dec 2026 10:46:19 -0800 (PST)
Received: from piko ([156.203.155.175])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm67922285f8f.54.2026.12.31.10.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:46:17 -0800 (PST)
From: Mostafa Mahmoud <mostafasensei106@gmail.com>
To: Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mostafa Mahmoud <mostafasensei106@gmail.com>
Subject: [PATCH] rust: sync: atomic: define wrapping addition in AtomicAdd safety doc
Date: Thu, 31 Dec 2026 20:46:11 +0200
Message-ID: <20261231184611.45029-1-mostafasensei106@gmail.com>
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

Replace the TODO comment on AtomicAdd by explicitly defining wrapping
addition as wrapping two's-complement arithmetic within the bit width of
Self::Repr (matching wrapping_add on primitive integer types), while
preserving the requirement that the resulting bit pattern remains valid
for Self.

Signed-off-by: Mostafa Mahmoud <mostafasensei106@gmail.com>
---
 rust/kernel/sync/atomic.rs | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
index 17e60e171..1541fc561 100644
--- a/rust/kernel/sync/atomic.rs
+++ b/rust/kernel/sync/atomic.rs
@@ -127,10 +127,11 @@ pub unsafe trait AtomicType: Sized + Copy {
 ///
 /// # Safety
 ///
-// TODO: Properly defines `wrapping_add` in the following comment.
-/// `wrapping_add` any value of type `Self::Repr::Delta` obtained by [`Self::rhs_into_delta()`] to
-/// any value of type `Self::Repr` obtained through transmuting a value of type `Self` to must
-/// yield a value with a bit pattern also valid for `Self`.
+/// Given a value `v` of type `Self::Repr` obtained by transmuting a valid
+/// value of `Self`, and a value `delta` of type `<Self::Repr as AtomicImpl>::Delta`
+/// obtained by [`Self::rhs_into_delta()`], the wrapping two's-complement
+/// addition of `delta` to `v` (i.e. `v.wrapping_add(delta)` on primitive
+/// integer types) must produce a bit pattern that is also valid for `Self`.
 pub unsafe trait AtomicAdd<Rhs = Self>: AtomicType {
     /// Converts `Rhs` into the `Delta` type of the atomic implementation.
     fn rhs_into_delta(rhs: Rhs) -> <Self::Repr as AtomicImpl>::Delta;
-- 
2.98.0

