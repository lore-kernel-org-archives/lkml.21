Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181392;
	b=y+AVwBQ4Xzb1aiF7veg/LOp4z2ZT6Qhyx94nnXajQJeN64Q3nO/HKlgOED9pht7xYZ/5
	 eOJ2orZTfkrz9s/nO26QWBZrmdjy9Geep6uTF8ZlDl6BNw+xum/WHP4cfD+/CmXotpqCN
	 6nWRmkLNIjzXJeDuh/9DrVUf36Lwk1OPDc9Q5XMzKB78TGbxlGs7V1dtmGvfV11c0o8lJ
	 2aiViATB3iT/j8Bl5Iurl9EWDEmh9+C30fa7hF7BGhza4pNEFwPfkszo64FqtWoIq3n76
	 qoFRg97oCYusLBYGFnQXToOpE/Xdxl5Z5VveOpkD6Y99+xQooLO0Y3+CSwN5ofZBSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A3izni1wwmUKlTd5Ugbvucc6aYsU/9ooLt53ggqhARw=;
	b=dCjYIYzw4OyghuRhRH7QFJygnUIy+c3SJGaCcWWxi+4pbjfFGIA54o7vvRfIqznvSe6U
	 b5bgBQ/YPhZIoyDzutFMGFmQnhGTba56vSG1IefnAPVk+Z/Rbz7NpcbqwG9sXC3EmgME6
	 vl7wSuzNpQ2sCgP4+GvoyGEDHbPSuKNkEmFHE/krQnUSegUxjT6mYMn2MKVdcMkIor6GM
	 NLgrybGak5shtscHS+HFEf8k4nD7Ye+RS8JuOL8uSSV0rVy4zMN5PC44PYIq6yuSg2P4M
	 T7jZA0ZzpLklZxJjjgxvaMfb5eo+m69cTdK4NgvQMnaorYw/pVPZSb2e4HI2nxOWlhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9pwAf1h;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6DC606A68E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6DC606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9pwAf1h
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10572320f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181390; x=1796786190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3izni1wwmUKlTd5Ugbvucc6aYsU/9ooLt53ggqhARw=;
        b=f9pwAf1hqiXJIx2lyZnH76YVrtPkZjHo06nDfrZE3eqK/iBbHYCRbl6gw1HD0MZES6
         oakTdnK5YpwK6oOZTdeWvKjJaGR8XYfjAMD4I0AuE8bzEYHIy3Fk2zDopPWr1qazbeG/
         cDa3y2QwET7vJMRrYnppsi3z4zfVt2WJJQ9q4rrK/k7XRNjOAf/qjvULSAgXHccxv3Bb
         PcqVuYtDbvhm+ugGmjvBNHNk0vrDI0JfdL/hQVS4jHy5vVRtcSs4lxWw0rZoq67Svzry
         WwxhkCLTo4hX+8zdLgxs2+/0tB7j0xqo2Eiq19dr7xmY6afaqS6tzKlWJY2Mj5SwF2ie
         4KHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181390; x=1796786190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3izni1wwmUKlTd5Ugbvucc6aYsU/9ooLt53ggqhARw=;
        b=1E+hnqOHGmqj5+DbrLdwqU8oCCzXQqa/IqwmMLEe6vfpW9mJ784y7AHsxE/2FcUuAS
         eWSW26Bbv1Os9bFicMCvqOl1RzuY0R5vQ3B0J1Qej1KzcFh2/k6QDZKfpCvVAbjD9v4L
         PGcSMzb6BCg0HorpZ8dd/QOcEx8oV4McLKowmv8dx/Jc8m7i5MVoCPH9eMK/BkKwAZ+l
         j8s8BKISHmRW5G3OuyoBnztb8cXpsP6Ls2dOqtayMLeZTztiA2HBMauEx6WXalAyrUz7
         mERjEfzPWzp+H/w0q3xpWtVfdocsFOURilIT+PUZjW8DiGKTIBzwgErF7O0AkkTE8oxJ
         1JXg==
X-Gm-Message-State: APuU4Z+U7MFDUdtba7wH0S8f/o7nha4axtUHcHQewEdVijMM0m4tDXkK
	RYLeSDHmLPE5ZetHHO9l1dY7ou/D2L5kvMTKu0V7J/an1Q4+4NBECF/Cz9T0MLH8FggK9yDn
X-Gm-Gg: AZFdTZcMEjGLLDqTXkRBfKkMftXijxZkEQTmC2EhGQq1OjEDGbvG0ZhCQ1sXv82vvHl
	ioO9I9+qj5FEkaiP9KG+eKHFB+GIi19do1mYLhtUfCrIgty00xFrYcAB4XrxAHyz2Qeh9JkUmpb
	CpGIlAbM1D7/vB9VdMFmWTXMf7G7SK1Jz1Mn3H/Ao84+mu7RbAxb2awRjX98sySS51WITEjSGjI
	ubixSVgG64NeOw1Gu7AynxGcAPj6nEV63kVREw9rCOTcqYbPds10GdO8eIbKHyhDFB2nPK0SqYo
	5OSXXtk7Kbm2Wry+IaUbm/X3a38L7Itn4ubjyXxhcwIHeC4BvV/b+/SwFqrpXrIa1TbLnCnc0Fd
	PlQWJqde+08b1rSiLH0NJjZKwhbiiO1BtkoYkgfUSi4JtDgUjMW6GVhY60jLE4eQlzCP70keEg7
	Ahp77TirsCyEp6VwLfeE4k1/d3Jy4BBm3T8Mxn60RNLle+9JqoYf75hTHXgE5Z1SCDzwpGDG1JW
	ZVtDQDoK8P3g1ch8NRA3+fLJqKmRJYUEN2n4uYK8bNHk2bIWP735Eby9kHc2UmKUW+z7cGyUWwx
	54FEvpCzyntzGOSF2L4zVLsIXKYR5lsC5G6ClICpAhw3OPIZ7XCbDV5y8xY=
X-Received: by 2002:a5d:6f0d:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4afcd40712emr62033329f8f.57.1796181390019;
        Tue, 01 Dec 2026 19:16:30 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:29 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Petr Tesarik <ptesarik@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: [RFC PATCH v2 19/22] btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compile-time checks
Date: Wed,  2 Dec 2026 03:15:22 +0000
Message-ID: <20261202031533.1665444-20-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in static assertions or to size arrays.

Check alignment against PAGE_SIZE_MAX in the static_assert()s for
BTRFS_MAX_COMPRESSED, the defrag CLUSTER_SIZE, and BTRFS_STRIPE_LEN in
scrub. A size aligned to PAGE_SIZE_MAX is also aligned to any smaller
page size.

Compute INLINE_EXTENT_BUFFER_PAGES with PAGE_SIZE_MIN, which gives the
largest number of pages per extent buffer and so is the worst case for
the inline pages[] array.

No functional change for compile-time page sizes.

Co-developed-by: Petr Tesarik <ptesarik@suse.com>
Signed-off-by: Petr Tesarik <ptesarik@suse.com>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/btrfs/compression.h | 2 +-
 fs/btrfs/defrag.c      | 2 +-
 fs/btrfs/extent_io.h   | 2 +-
 fs/btrfs/scrub.c       | 4 ++--
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/compression.h b/fs/btrfs/compression.h
index 1022dc53ec51..7b3506d4202f 100644
--- a/fs/btrfs/compression.h
+++ b/fs/btrfs/compression.h
@@ -34,7 +34,7 @@ struct btrfs_ordered_extent;
 /* Maximum length of compressed data stored on disk */
 #define BTRFS_MAX_COMPRESSED		(SZ_128K)
 #define BTRFS_MAX_COMPRESSED_PAGES	(BTRFS_MAX_COMPRESSED / PAGE_SIZE)
-static_assert((BTRFS_MAX_COMPRESSED % PAGE_SIZE) == 0);
+static_assert((BTRFS_MAX_COMPRESSED % PAGE_SIZE_MAX) == 0);
 
 /* The max size for a single worker to compress. */
 #define BTRFS_COMPRESSION_CHUNK_SIZE	(SZ_512K)
diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index cbc532b49c67..9795a612e3c9 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -1117,7 +1117,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 }
 
 #define CLUSTER_SIZE	(SZ_256K)
-static_assert(PAGE_ALIGNED(CLUSTER_SIZE));
+static_assert(IS_ALIGNED(CLUSTER_SIZE, PAGE_SIZE_MAX));
 
 /*
  * Defrag one contiguous target range.
diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
index c55b37cb24b7..ca86d619dfaa 100644
--- a/fs/btrfs/extent_io.h
+++ b/fs/btrfs/extent_io.h
@@ -81,7 +81,7 @@ enum {
 int __init extent_buffer_init_cachep(void);
 void __cold extent_buffer_free_cachep(void);
 
-#define INLINE_EXTENT_BUFFER_PAGES     (BTRFS_MAX_METADATA_BLOCKSIZE / PAGE_SIZE)
+#define INLINE_EXTENT_BUFFER_PAGES     (BTRFS_MAX_METADATA_BLOCKSIZE / PAGE_SIZE_MIN)
 struct extent_buffer {
 	u64 start;
 	u32 len;
diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index bbe74af3506c..426e00c1d59e 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -219,8 +219,8 @@ struct scrub_ctx {
 	refcount_t              refs;
 };
 
-static_assert(BTRFS_STRIPE_LEN >= PAGE_SIZE);
-static_assert(IS_ALIGNED(BTRFS_STRIPE_LEN, PAGE_SIZE));
+static_assert(BTRFS_STRIPE_LEN >= PAGE_SIZE_MAX);
+static_assert(IS_ALIGNED(BTRFS_STRIPE_LEN, PAGE_SIZE_MAX));
 
 #define scrub_calc_start_bit(stripe, name, block_nr)			\
 ({									\
