Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218266;
	b=baula8YolDz2d6anoqQCGuF6rrCF2X14SnLdNn7N0Ke9S97zmuQjfkDLfvjU91UREU/+
	 voE9vWIOiL+etFXVt3611KGUXXDqSmLeSN5okDg0bzCBtP8/B96jYGkOa9SJrD8c/LH2z
	 1XLXfYr3lSknzMztlO0yMvMAdp8V/1tKGzlDqx+h8/lMYk/sYxdzIJxJj3EN3YJcmXjpW
	 ri2WxSShbu+RHiNsTF1vvJbYmwfp7MbwGQ58Cw6Pm30t1c0HwTGVTUNO1yc3hqHC00jcq
	 zxs0ypLRdynY4fwhldpHyUXsu1J514d3uxO5jH/ANP3QRN8CsChUSg57MlgwwWC/rRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EsEcX6MhkQpEZ5lOb8O+RWpLTO46kGJNv2cyG/LZC2E=;
	b=KJNiwD9jUFz0V6CxGGMKr8fefzD+Svdw7kh6iFasiuMHJh/gIhCspSY5wut1gJJnOSJY
	 la5dFZr/P6G5baXVDVNomY2WJ4Wnth1yqQm0T5pyQm6KTe7SOARD3hh2skFotqj7ZmMLD
	 uDkrCdbVelD1W8tW/5GGwtq8Bdyiqs9bVhcyxOxFZY+XFmdkb90nLVTzT3JhStBpvW0CY
	 P+bKjObjb/kOK61Q+gQuDoAyNiAYIoRFFDynd0uwQuwuzp6COIpVD1HTc7yJvNUIV7ulB
	 QEtUne40opwtx6FcTN0CoSRapcAKam7FH0vDK0iRqWECSUNu16PmtUg0bosaz3sJ7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebHgvAej;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA7A606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebHgvAej
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso2495755a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218264; x=1798823064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EsEcX6MhkQpEZ5lOb8O+RWpLTO46kGJNv2cyG/LZC2E=;
        b=ebHgvAejpPi36WdmbV7DCq7t9NtIRfVxMrsGaKHsqeNpnEgpXjmny4YjQeu6RdO90W
         +84YiSVBX+DBPPd7N6xlVQD0q9SDqEpYy2OxGPZ6+uVW0JwrNMySAx5ra5RKSAUP0ccL
         Of+noa+oTepSwUE47K8J9rzM4H74zacq93hJTLRgBb4r2FQvf6PsDwAUev/TUl95xpvO
         EAouSOGG1eK3RhyJLBz2eS97nZt3Qb0vqKi6PxhePYdE+mpT4SmVWE5anuzTXH9Wuq16
         a7aS+vp3lxvNfH3h3eScYXTEUcdUgaehsayc9S4kfS75WXkJV5fvds4Rm1JSbn3Cq/Kr
         a/kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218264; x=1798823064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EsEcX6MhkQpEZ5lOb8O+RWpLTO46kGJNv2cyG/LZC2E=;
        b=hiJ1gsP/yOZbtn76TNdeJ1R+LUePbDXfxnHV0xgseTjVDGgLFd2dAnGaUU69uOvA16
         xShWAIKfJCyt/DAeAk4mIDJ/YUly3JSPT1n8kLC2UFMyh80QomT8lzYZ32nl8iUhviRD
         Mp9kZ0icj0jrdTXxhD9jqLme1DH8mgULQg7cC5cwUakdpfJqjhnQgP7AvpmZ9Dvbc1pP
         2k98/1uXd8GLbbYGylCtlDDjrbekIMrY82i5SzoGhzlHE0WTpR3zN2q7LDj+A+NNP6CD
         ZubKcZFMusLmv0lEmmfEAMIBU5auDTEHmvGQOoIjHVOKgHBliQxo7Dyb0Odm3jc7D9l3
         aF/g==
X-Forwarded-Encrypted: i=1; AL+hErE+O2h6oFlqtKUfR/qE6iq458Z6bKEZZKTc3YKz2WQ7dcDeXjyQMXXwvns0BJGiuM3BJg2zDm7TAduvZ+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoP6J1LkB6KlxWY/8uUyEc2YWF3uZCJyDEdQhbQuvLGUwZGsW2
	W3jF18ymUxjbqPfBPTnd1850U/yg0w75OTAWwcLqpd7pIuhByiKhLh0D
X-Gm-Gg: AZFdTZctGN2f3ATYH2xLoiAf9CXReP1Z4zdmwi5IHI3OrM4zfRTM1HMnVGWrVy2CxYV
	pJ4Jd1tzLu8HHS+6YAKIfz5VS2fQf9WDPST6DVnK6d5UP+rah/mnXRoo/nK0rHpvp5uyqH0T5HR
	LRKm5HN8m5R0xixeAvQrsO9VUewz5lE2ck2ntnBOFeZK5MiKZx5P8j4ignDF1mSdesJMmc9Ikw0
	PUF2Y9lE6U/lA2gwRAnFTgw74l+sfm7+QbkaQJeDqiXoeJaDn5qhWd5tkmV6jGcRJAvsZRI/GQk
	jnYxAj95vRd+NP8Klyq9XG5fLAgjhsADUlt9vWM20Z8t45vnoTEVZc67sgp1t5p8n3fC62/NFoO
	ZWNLqxn43O/br5UAZ2QBghLfZrFur9d37//tvhXlnuuMaH5HaBG7QBgyU0P+8wxi7BfObau4cKe
	NWeiCdXnHhDFoqcHZVa3A4JVGAdWUcrCsmNA7MpQxEDT+7/NKXFi5DOQVptbOhR2o0skTwIcwMy
	q1I29KUTBGdVbQN8IrxgwwbDGHpeyosxbO2Hskk2q5pDfgS1EB75HSUYW/zhp0EYfUyOK71s0Vl
	0G/qeulk/tgZcaRkflogGioZaaG5irKZNq5NJF1Os+VaqNYEfMwUJkTwx8k=
X-Received: by 2002:a17:90b:4d81:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3bbbb450b09mr11274761a91.14.1798218264196;
        Fri, 25 Dec 2026 09:04:24 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm9639606a91.1.2026.12.25.09.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:04:23 -0800 (PST)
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
Subject: [PATCH 2/2] rust: aref: document SAFETY comments in doctest
Date: Fri, 25 Dec 2026 22:03:49 +0500
Message-ID: <20261225170349.89285-2-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170349.89285-1-mubashirrindbaloch@gmail.com>
References: <20261225170349.89285-1-mubashirrindbaloch@gmail.com>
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

Replace the two hidden `// SAFETY: TODO.` markers in the
`ARef::into_raw` doctest with the reasons `Empty` satisfies the
`AlwaysRefCounted` contract and `ARef::from_raw`.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/351
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/sync/aref.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/sync/aref.rs b/rust/kernel/sync/aref.rs
index 9983ee0..d60aa33 100644
--- a/rust/kernel/sync/aref.rs
+++ b/rust/kernel/sync/aref.rs
@@ -129,7 +129,7 @@ impl<T: AlwaysRefCounted> ARef<T> {
     ///
     /// struct Empty {}
     ///
-    /// # // SAFETY: TODO.
+    /// # // SAFETY: `Empty` has no state, so no-op refcounting is trivially sound.
     /// unsafe impl AlwaysRefCounted for Empty {
     ///     fn inc_ref(&self) {}
     ///     unsafe fn dec_ref(_obj: NonNull<Self>) {}
@@ -137,7 +137,7 @@ impl<T: AlwaysRefCounted> ARef<T> {
     ///
     /// let mut data = Empty {};
     /// let ptr = NonNull::<Empty>::new(&mut data).unwrap();
-    /// # // SAFETY: TODO.
+    /// # // SAFETY: `Empty` uses no-op refcounting; `data` outlives `data_ref`.
     /// let data_ref: ARef<Empty> = unsafe { ARef::from_raw(ptr) };
     /// let raw_ptr: NonNull<Empty> = ARef::into_raw(data_ref);
     ///
-- 
2.98.0

