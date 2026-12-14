Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259386;
	b=KBhjy2fc2Gt2KdyIUX9Gtmk+cXGY5QRcZdb0V0cH+6HhZhJswVvmVNo//3OYmvWEqpPo
	 unyZGmtc1IHm31OnkElFB0KnUX1I4aE3StXwHcA4O/hGDfW/KUDvGwH9EkHu7uBTp6P/c
	 Ibc/4ryqJMj+vhOc6OUKOYO1NrDIiqwCPF6pODhR/n5b8NT7tlHL0AR+gHmDGlcJyaORE
	 LlU3xGqn+ldwJ1XJsXaknlTbEtKDwVENMX/N5HlzeKXhUanjNYhdxkvHnTPqCXla2CNtL
	 AON3L9uM/SThH1L8Q+K2sS5KEZdeBUhXDWvz/8IO4FrOljXUxpLE4FUewFf7Yze2BLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
	b=HyWEUpsodtXJHKgUnFgR6H1zAB1//N/6ei+4xszRIVml+70u7TiWR12Ye6eH+PNKAwUc
	 QE8BE+wM59mUDrfzDv4lz3HJrZWpFx1qVvxgyznjUVuaARE6nnmzlVN6AX3Mlqzubvg/n
	 KPUWrBQnoiyrEaFq1zpHc9wO9PJ8BgrdUA6mlXSINSe6splHyL/I10gn3NRGapdTY4LUA
	 OZY5D2FNEwaCTH4SiTMbfolb5QO3c8z8ySVwclu7PhJbnh1vmhZvnWfLB7bVU6eWR7DF9
	 AvYypwbAA4cnCyWwUVPQoP+WnbXZTqye6ipk5VZRM/AfHVvUaQLj1nMNPGHV1BJ5pCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwERDuP4;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC432606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC432606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwERDuP4
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b877050391so69118a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259385; x=1797864185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=LwERDuP4NDxF91AjLQj70KCpEPXKIrbgi6XUbG4ghod8IpHZ9y8gPbYfLwhivOnYb+
         Xh5b6FjclYn4JfmlWXnzi0by9WEm1FAhI904EuHqQyuJ4Uga3o+AGayGTpInyR8r3ows
         NKc/LYqwV+i9IZ8WfJMBXoXITV6FzoHSO0C68+osoEpHsJoNSamUjwHQlWzEy1MFyOCt
         hFWInJ1JCtUzxjjfwuy1W6ul2nDBwBuVdKqby3daxafQnmTaFM9ojd/d0tubkc8o+b3x
         Isdy0EF1ouJDF/S4kqZXLfXQ2Nhb5S0HPz8RzDQhm0bqFP8ofleGy3sSBvEZLVh1aV2n
         beoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259385; x=1797864185;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=NBzoE5Z1jbm7ASMicGxFx5dWRyUFG7uMnQSpH6Xbj+LmmUX+a2qtVjtrKqvy2Y46cN
         bcBkQVNdR+Za4RW70jQw6QPHgiA8yduFLSoJVKVLsONUPsHy0IgisPMdjpMYimgWP2bK
         AiYcacfuS3cXegjvamdi1GNi7nmkd0vA893EcgfNE8sTAsTDoJMfCaz6BPrP1AmyE+t5
         PDrgLHhYkCtrYzc59TStp3L0bHC7z6cKC+wqsJqC84sSffXj6kc+KwROHtou/1YeLP53
         uGkrKyNBmBiMICU2iQCJQDn+CJsNlQ8BI255btI2IaP2y5sFFecVwd2Ng9mXRnJjWrXt
         7RbA==
X-Forwarded-Encrypted: i=1; AL+hErH8mJm6VcXxGZIAwjGd+aqsP3J/QYSgC/cbMf8RXDf9U+oCzvKmdlHzQrVxQhDe/asEaYjqT6ifB+nX6CA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH80y3r0tntx/lneuBmjWLiSjZRLn+3d3bk0eW+2l+aavolIEHp
	7IPIW/0UIs6ZG1MZ4Bf182BVKzFKcqotZn9bR9+AEFAt3mWvehyPlnnW
X-Gm-Gg: AZFdTZclcFaMzcCiwSMhNILM411pF+GFzPtHjgjaQCWdQjJg/oJhqzILC+/Ky4av7+F
	3xNDv/WBxaXGbjc4iKlG7WP8UE8jRXYueZ3MnHEn919TDhY80HXRloKnct7J53c90gYDoA5OU75
	sM9fp94SzEwB1fWCEHXIKlWg/KyFiAhS5/Lx6+Ap/jGfu9jr/BBbT5cyWOQf6j1oNTROUgrcez4
	lR3QT3+66cIiK1w8H0ICn/Q4KLw7utXFLftiNcHB17LoexY6GOKmOleaCWerKh+iFuFMZaDfD32
	OAjafNHLQF3RrivWOnxSZ8E76mPJ9n/K7ujL5XGlCjolS5y2KzSLKxkjFgtsIf9cavUvvGbSDmZ
	4Tt+Z4S04ovpVi5H6iZVGmNkcQ5YBe//u4P1k3sallHRhqrzT1nU9dgLOxY6W/mLaZ8xt+Ag0h4
	idDA4YB2HfFHgEhlc3Ka0vo8wg8UwJvkKbnWiFGrs3VT/bYXz3WpZnoLlx2ygAwob0IQLiKZGtN
	gV4i94p19AdOL1dkHmYfS3DUKX/ipGghCt5TnlL4hAv2vznTQ3XoB0rFTmHK4xfttN5I7cQuxe/
	n0A5RtAX8jCq9tam9h1oVjmGODgp1uw7j2aq0W/tlut/X9nVE1YxvSQtrH78inFm/DxACI9jPED
	cgTArxQKuSM371VX9uPZKeHzisQ==
X-Received: by 2002:a17:90b:2d10:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3b92b40e487mr151123a91.31.1797259384978;
        Mon, 14 Dec 2026 06:43:04 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:04 -0800 (PST)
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
Subject: [PATCH 1/4] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Mon, 14 Dec 2026 22:42:28 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-1-e9727a54c222@gmail.com>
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

Rust Binder registers its filesystem as "binder", but sets s_magic to
RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
Consequently, statfs() and fstatfs() return an unexpected f_type for a
Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
recognize it.

Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
The source already includes linux/magic.h.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/rust_binder_internal.h | 2 --
 drivers/android/binder/rust_binderfs.c        | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/android/binder/rust_binder_internal.h b/drivers/android/binder/rust_binder_internal.h
index 50a50df14c77..6128cc61035d 100644
--- a/drivers/android/binder/rust_binder_internal.h
+++ b/drivers/android/binder/rust_binder_internal.h
@@ -14,8 +14,6 @@
 #ifndef _LINUX_RUST_BINDER_INTERNAL_H
 #define _LINUX_RUST_BINDER_INTERNAL_H
 
-#define RUST_BINDERFS_SUPER_MAGIC	0x6c6f6f71
-
 #include <linux/seq_file.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binderfs.h>
diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..0e5db7bb7a28 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -668,7 +668,7 @@ static int binderfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 */
 	sb->s_iflags &= ~SB_I_NODEV;
 	sb->s_iflags |= SB_I_NOEXEC;
-	sb->s_magic = RUST_BINDERFS_SUPER_MAGIC;
+	sb->s_magic = BINDERFS_SUPER_MAGIC;
 	sb->s_op = &binderfs_super_ops;
 	sb->s_time_gran = 1;
 

-- 
2.43.0

