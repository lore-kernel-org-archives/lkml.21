Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582660;
	b=iVaWRG1eNb1rZVKy9mU4HCKLwmHcZJnlLQ1flQqikpn2MLHp++ymljZI49roUa6wib6c
	 abt2rq0CWGt3ZLxwKaboNLjwZuFbfF7cSasSieVa6FcO6tZNDp8injRJLB9lncqe8mkD8
	 0fHZsHHRzyuAOt8V+Q7aXfMEu/cjC8xhUKRBvIK6bNd0Z0bt0A8DxrFYD65xO1ZFpJPd9
	 I0s6Om2HQxpcWzlhTetj9VGBU5V0ECwl4E3WcVmNuTH5AVbzA9FXFi6CnT+S6PNmau9RP
	 5QEuJYz4allaRMYambRlPEJlpryluRuSmHHSqCpLtuWBHkOsXlS/sIld3f+m3zrfIjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=CwS11rmU7TKzpGBSjhX027EDD0g/i6Cz4qSAUo1uF08=;
	b=yvcBJ7aX16cbcLxxgvxw/cKwjLoqyU/8PtN+zMyA+GD4aYivAfxazauuOxpVhvyf5P3J
	 c2Fg4/5JzRsfLmi9PT3o3tjz+sPDhN/RhQbYzY+RfnSNnTglBGRd/JZOt8vWvu3fLdKck
	 Vo7EdNP37B5MlvxoWJKLYyhKAQj9xkxCwXravUgppK/RvcsUneZgYleONyC9uabXSnpcU
	 Lbe6pcY9BZqW/8lteQtGiMgV1eRMNOTkBffU3yAf66EPOdX0KJ5ODZ8QJvLUwTcNkjEr0
	 hOm7yodhXq9PALqSwYB2FYvTK6PfC16+oU4RE2c1yjgXch3vSyDDzsB3pCMIrkLxr6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfOQfvwM;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF21606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF21606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfOQfvwM
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so731730b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582659; x=1798187459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CwS11rmU7TKzpGBSjhX027EDD0g/i6Cz4qSAUo1uF08=;
        b=UfOQfvwMKNqBW+ljlhdqISuquA6qoKiO3a1xWx+FywM1uQG/HoeR1SJV5RYinE+ZNy
         zrlgmEcL5/jvsUaustkMcblymHG2O8fX4IV8f10UhYuvXsdrmku/LQePc4JgRpAqQ9va
         Dy3qo026IqUaDxcoyjPjKXzHpwWny1j50hQqMmDJXYd55ra/3R5HU835BYbEsYygbzPz
         LZluWbTrw5HQkYdwZIwJH37soj22Y4uP4RaUhAah4GpqWeZHZvQDM28oFnoZWuGUMakG
         fJ/vhngl9twfoXoP4ID5kTE/DXY1YU9J8JnI1I6/ouRDuU9wnN3diKA0FdaCF0D2oSyP
         YGLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582659; x=1798187459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwS11rmU7TKzpGBSjhX027EDD0g/i6Cz4qSAUo1uF08=;
        b=NillEjm/YGjN+PWbJjANOKDSYBQzOZH00z7ZA4qE+YXf8W15HlQBpIH9woM/2KMWkz
         GSHREdBJnA7LAeftx0gvvzhnCBrVWjOxUC9s9nH2P5atYHVV9CndER3oJg/bL5xGzW25
         aFvMqB5+Dek/2ARyu/Kub9m+wZKsyBc6VRibJpDl5hgENyxH5UtQp30uWd+7bKqHkuX7
         BOg7g7+Pfk1AQJaJWHqp0PIsXPV8KmSmWHRuKeXsjNFdbaWUjKm2WqKz7d7rSyol3ewu
         gk8T7A8h+v6NeHEx7KWdtv5EVhXWaD284Y0KNxjsGCukSq7+8XRGqwkIZeQe0Op/wq2U
         t2BA==
X-Forwarded-Encrypted: i=1; AL+hErFyYGi6EPWbJxOE83Sdyrz1YqvK1NZHJnImj6gHP5JK88Au64Pw1g7t26yr4c8OJFt3w2ufxFvxfCgFETs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/Kej4rXnzOt0T/CWma51eWGJt+I8VFBrrsK2+hPf+VHx6A5Ng
	nIjsAMKHtOjEEdcXHWeQVMguKci/dWi5elRIMCOFG5zSOpqkoYW8g4IG
X-Gm-Gg: AZFdTZf55+avmi6sX/kSg76rsf7F5UBns1dqss4dzVW/qbyWaSqzY5s8xxnMeia10ot
	bj49bR4B82DfmZzXnI3HZCN4KkBesVO0TC6DRrUQqechkCtnvohTyRVP/cKbhFujnaKZGmNKDgo
	04xyrZY6fdD/e6guj+fb7/Aly9KX9V8CYzY3F/lEsUzIS6F5gsRkGOvRMb5icC/Uf0Rve+GDgnT
	sDfYHjtygdwhfV3xnfEy/SFy1KUGqDrACS38Zo01eUXoCwMkc/VHUXyDvywXGv9eZSr3b27KLOf
	XO+OS6GI/aBk/KQoAdljQ+WpGwC0AQoBE5Jget4+gb+J+Q9zWXnrOtY38WlX4RXOomVQmyePbhr
	yDMjKNDfH5m1sIwvBZ0QhcjEiTBH/DBvSZMOp8jrxho3z61nsvF4RkKYiTictGjKmIsp16twCxB
	CwjKCj2A+4TaTKSX/w9FU2/6URTZSCDfNOTqflRk/z/Z7QrVqPpCGWFZ2GEDOvddTq6JxcpWTBH
	rTWgzPIAwxIPIHj2ZhV2o9IRJb5yKqWzTFn5gFu0/lp1Jn/8O9Nfu6vrl3v6tTXZqzFR9Ia9hOI
	R1iBw9qYmOxLLBwhbSXKNDwahF3VJ+7LvHhr4aZx7umDa9H0gigWMZxIrWMIu12q0ygL38aHz2x
	6D8YuphzxpshNK7NO8sAUcwNhjSOC56zl4k+Em76hc6nhc5Y=
X-Received: by 2002:a17:90b:4984:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b98f6f4dabmr1310442a91.64.1797582659319;
        Fri, 18 Dec 2026 00:30:59 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.30.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:58 -0800 (PST)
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
Subject: [PATCH v3 1/3] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Fri, 18 Dec 2026 16:29:34 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-1-512a2b726c6b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
References: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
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
Acked-by: Carlos Llamas <cmllamas@google.com>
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

