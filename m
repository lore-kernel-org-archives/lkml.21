Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295994;
	b=qkKswZZrFrCQG2YCwItmb2NbspahpKiKcoz2ffGUDTOYaYIzmL6U7jsGklr7L2qbYRnc
	 2hkThJUQQs/gKsvbNUN1XNfE7KJZYEIGjRFLuOmlWqGXdROlmlG8tHMmsMKh3CguBM3re
	 BRZrqxx62wOm6PimifPoKcqeooQbAbMRnnr1Di1PPaF1TJyT6TA5gkDUZx3qqjYB27Jbo
	 a9x7DoJEJFgZzmT8SBJYgGtHIAk7gzFRXMA4oY/aSYbRj9eXc0cyVLj+IVzox+okinj2p
	 9R6vnSGXhSIBklcZc8PxI+pVSqNoZREpKvqu+BRXVK2ec39Y5zyuspBuy751E8IuyYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dMCxl3dZt9+YVZdb8/4k1GvGsMoxlJFDq6oPCmWqbT0=;
	b=JDljOYGgYlFqNd0zbhle4UI07jQ7Z7sMv7wrrEy1ofDBpXTZCczAtPmGDeUEXJxuzX/x
	 uZTt7MWrx3X652Hnw0R8V5F0mCoaxBuwfxzM8JqGBPSm+x1fVKoeK2fBmkc9zcvHdX3FE
	 cPeQPAA/dUtCFh9qtP32TUcIeRNPfBkiztxUXR72wPMw6FpTct9/6nFtbzAHpIEmZJehM
	 iGcoi8MfNDuTknWJhjRi/tYgvbJ+/obfFelpejx7iMyxqiXiAEY0GtGC983J5lEIPQMF0
	 mL+hl59j+VFSLz0PopYhnuqtKWpRhqt2hAhXmsR5hW5s2+OhAEc66/SvEDLag/iWL7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVNYvb+E;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371F6606A322
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVNYvb+E
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f14c448f17so1030823f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295993; x=1798900793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dMCxl3dZt9+YVZdb8/4k1GvGsMoxlJFDq6oPCmWqbT0=;
        b=wVNYvb+EzJ5EXX2FXcyc8/au4nAiIBZ0As4Xguu9gD/e7NaJ0kQhhdHIA8+lkB3goc
         qkcvfTbCofNwiE3FVT8GbQnyl8F9pgVqIpi8J+1P9hWPZw20CGOrbxl5txmuYCORpXlp
         CF4uzPNmmtrFn0MP0PpqAY2+ok4uG7XEnqWE/COrbeDyVU3KlphvYmhjg/SOJcOD0i6Z
         CKtvXDU6DuoIF2t4oBeRm+MAUWrNt/2mlYe063gCnNowkl27XLCl+gJdm/f8c2uad/c0
         6THFYtmPZJ1x7l876UnBKzGWC1+33SsnwZvavHSV21sNbrRstnlHU6cUAx5wKJ1el/Gs
         N6rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295993; x=1798900793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dMCxl3dZt9+YVZdb8/4k1GvGsMoxlJFDq6oPCmWqbT0=;
        b=svVPMnIlNlF8PdHNSnAcvaG09zc6Nz24vDfIxZs1MDjkYW6Zzqc2n4UxT5rleHgXLH
         Vck2/MyaImKwwF30q+PTru63cHsIlSPkx7Jkhv8Mbco10Cn2QMcXSRTwrTdmnZVNXU6W
         aSvlYJbF9lcQLbTyqLIZM6kvG9tnsrZh2D+L+bOQPKj7U6n5Epf0OzXskkdHECtZrTQw
         hz1dqZIv/b9TDk0c1edHcOPWTWggsqJ2FO2hnjhrj0pPgqdJEpXD3CrN9o/RLD6DNiei
         EATdwy6zx+RxLul5O3e4sf/7G1bLXeFcb3J5RHRkxQbrHpC+aUthwugShB33DtHLID3q
         FdYw==
X-Forwarded-Encrypted: i=1; AL+hErGU1EHAVjPvqydDBl/3KTpxZrUls1NVqZuZnBQUCe1SM0i8NikhbOwEEI+eLJndmfBwnLhNFfk8Ec4Pm4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uExYzJHbrVfoHUb9DEl1wWVfwA8FR2Vx0aCQifJxbivXZKhUEIT
	HEF7MAc1mAlOdXvXh4LqghGRxIBIxvy4tgIDmRpQ3UvSnr7cEcPaXBSD
X-Gm-Gg: AZFdTZeqhRxjVlaAC9duKoUh0K8c9pP4SyvuGwg4iUTrJFfx9NUFBF9VFsP7H1MMZbf
	3Z4Bz5lRJ2U+KyW+PsaY1EdCMZaBhTzGwJodfT9PMH/JjirklJBzeU+UA3oblC4pwA9q+VyTRLY
	ZkvyZQlMxXGtwaCuy3IHAbahcwRbdGdQc4Mo0emHwNS4wJU0QGmrbZJ0bBzuXYgd7C1qGSl+O7f
	yAF4Q6nQgYHiB1RzXPrCALao2lrRB8zyKGmcfg9VC51zmmBvEOEfm74vWUy7odSRCn6VENfnIqn
	ssplo13zP/k2P2rXS+LoywLiXEn05n+wZgNCtsbZEeZYQprTc6zjGy6khERfAQzxrH+M59JcxkS
	3LS3MKf+EbC8BQ6PCyYKvOQ1jLTRHv2YT0I4GCEWTnwvBoWfQTDexXWrZmoOCmpg+nH/iacFpLy
	D9kvA27+B8ArVH220U87Z3skbA0UTrTKYAPFHtQUQNHdDtv1l1dg6LAa6caphqCwIvKi7WLemZH
	BqBw1KsljT/N6LJ0CLk/bZ+NalRvWMd91zRD8PFLWOkgYIUX+Jn3jV0HjeQEm/sT6G/szIme1Aq
	LTxwOaDejLGMKhl/DMh1gpFWNpusj91MMSaw4DxtuSBwKkB8Fu3qAHCdadc23Kvx8A==
X-Received: by 2002:a05:6000:2382:b0:4f1:5c65:3442 with SMTP id ffacd0b85a97d-4f15c653855mr6624255f8f.15.1798295992654;
        Sat, 26 Dec 2026 06:39:52 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm41545613f8f.25.2026.12.26.06.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:39:51 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Daniel Gomez <da.gomez@kernel.org>,
	Matthew Wilcox <willy@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur Ozkan <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] rust: rxarray: add KUnit test for boxed ZST pointer entries
Date: Sat, 26 Dec 2026 17:39:43 +0300
Message-ID: <20261226143943.1806-2-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20261226143943.1806-1-kerem300yt@gmail.com>
References: <20261226143943.1806-1-kerem300yt@gmail.com>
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

Add a KUnit test across XArray4 and XArray6 storing, borrowing, and
erasing a boxed zero-sized type (KBox<()>) as an Entry::Pointer to guard
against ForeignOwnable alignment regressions.

Closes: https://github.com/Rust-for-Linux/linux/issues/1277
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
 rust/kernel/rxarray.rs | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/rust/kernel/rxarray.rs b/rust/kernel/rxarray.rs
index 9b939b014..8b59f87f7 100644
--- a/rust/kernel/rxarray.rs
+++ b/rust/kernel/rxarray.rs
@@ -1404,4 +1404,25 @@ fn store_error_impl<const SHIFT: usize, const SIZE: usize>() {
     fn store_error() {
         for_each_xarray!(ptr, store_error_impl);
     }
+
+    fn store_load_zst_pointer_impl<const SHIFT: usize, const SIZE: usize>() {
+        let mut xa = XArray::<KBox<()>, SHIFT, SIZE>::new();
+        let boxed = KBox::new((), flags::GFP_KERNEL).unwrap();
+        let old = xa
+            .store(0, Entry::Pointer(boxed), flags::GFP_KERNEL)
+            .unwrap();
+        assert!(old.is_none());
+
+        match xa.load(0) {
+            Some(BorrowedEntry::Pointer(&())) => {}
+            _ => panic!("expected Pointer"),
+        }
+        assert!(matches!(xa.erase(0), Some(Entry::Pointer(_))));
+        assert!(xa.is_empty());
+    }
+
+    #[test]
+    fn store_load_zst_pointer() {
+        for_each_xarray!(ptr, store_load_zst_pointer_impl);
+    }
 }
-- 
2.53.0.windows.1

