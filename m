Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181373;
	b=WpVC46r/cHF1Oy09ddZQostcwuKncKOnTe2zS27RnzuGbOloVa+L9bUCdv3px9789TYl
	 TewKfz7C2DAVWlPabAdcaOAfYNuqH1X+/ecW489fIJBApw0qs15kbQJrky0/MPXpmN8o/
	 F0ki/WDBWhmMtOatjwQe6UQFxzpmrfXHUFQ+CVdWb4bsbOjy0UDrlpwGzEB8SyK90Q/n9
	 /U4cRrj9Izc/0cmJSjGXIsAAu5Tw7fKxzxTV2RdqUPop3p/NDjloCPhvNYCls0NPVQw7R
	 31B3wvHx2LKybyPTtg0TfpIGbpYYPnPLTGqahZM4oMWnErCq/JwpH/4KmtJZk0ceCpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RKp72JYP/KGhP4r+TY/cIuke+H+utMx3MTySclo06NU=;
	b=zeUAo3chkXxcYk7BIfdnbJJJtWY3+u1Qh0YfAgvPsWHpRfsNdUPCxjSATpdV4NItJKQj
	 39jFcEfwNC2Tp+IYMNAiAG29MR2jZJuH8pPRsgrdfRepClQHFwWyjB8AqJ+f2Y/3vUcco
	 BYw8uoEUpRBWynLDJtBnlGFvFKEVNyKc3hofZm2wcVtJFFNo+281GKfXZUFb58J9WW1c0
	 DglC5kwB9pR8BnrqpCfdbgfyGOjv75U187/hA+8XXwRlRXzzZEMEVV1f/jItVjJ4MmEqp
	 y7U/z4M+QixTZ4f7AF/96HVjfG01kmnUsD7urkxa4rKnvm7o7oqSt8jppZh/gEbmaiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSpKZgJ5;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B128606A697
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B128606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSpKZgJ5
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492f0a1b685so9012439f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181371; x=1796786171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKp72JYP/KGhP4r+TY/cIuke+H+utMx3MTySclo06NU=;
        b=RSpKZgJ5uWRQsWVBgJG4IblPHgeJQhsdL9TQCAuksa1QtcnMa2O4be7MKCcTVzCRvk
         njWE/u111O7Rm3xdQrsB+4ozIWakoaoVTm/58yTvVRINZPi8ELpWwiKorGrWFzAieR/V
         wTX20kMDd+HB2n6BGuBYrNC/dp4Hd+6Ry5mmUn5yLu7xFYGT4XdY6a68B+v7yqN1KZFV
         06ePIyDM3CO+X5FISZEiu2bg5h1tuRbF0V8HWOyexyjhyUhhik+H5XShtvfGtBt7H2T7
         5dI6M2NW+8dCBAf0lZQayayG9rTZZD2B3igQdN4Kh5IsSOPnqsA7CV+TFdWGP0Q26mmY
         vbjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181371; x=1796786171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKp72JYP/KGhP4r+TY/cIuke+H+utMx3MTySclo06NU=;
        b=AEHZhkleX2kyuX/mt8RYXf9RUTJ7kPE9s2Xnz8gnfLODmZ2qGWqhK1SDoj7Lhj/YuP
         M/SDGrc/p9o6JWFRaSf/YSmPL4n9MKk0ekxQYdM0gNsvTVVY10I9HxUgaTO/LIdBZucj
         WWFL7PArA33DXzRgI5h/hBDgWICoWk62Z7u2+4r0k/o4RleAmfkKVzl8g8dZhddt5iNd
         7Y7z0GQ0RoI/+4AiTB2pGAvhBrgJfsnQ5iloPDXSzHaQrPH75SSUxmEpXDcp10cJGR1J
         GPDuZRdnjDVt74filJfwYvUGrm4s/30GUpzrmMeXeFOZjnhdS82b/Zh770vN+qYTfXS9
         npIg==
X-Gm-Message-State: APuU4Z+DpPCBzZ2i4759dang2gy0wDFOn1UZXM3s6EKXZ42pEjyQziBk
	H/X0Sdq7xtG9QlBc5ifzhlW7zdRK40Wi5A9KG/+Pa+IsS9PIckUBjTp7WYhFnrC5QOackqtt
X-Gm-Gg: AZFdTZfBlPdZ81otSvvNW7G5+hb287kvfocObP00WzHToBvhJ0MGb21Ax5NESUCO7CY
	RGUSMJCLXZos6tVGtMHce/4BHkdx59CND/RRhFCAszem4+mpJYH+5lB4G5ALdTzppTtN635HG6U
	TcbYQXmbNTildf1UvP6NKoOEOe8khFFiGySGCZQelA5s1QPnPShm/pyIs6dyCkdxogKl161Xuds
	DxxjTUTni1F6jn3lfLaeZGqT3k7h/KdbchxBhVrrCadymRENZl+2cyK0XDaUPoa6DDYZDM7CA+f
	gqzJ9LFdgVXfK7ZqAgKI+PyygmzrZMftwAvVafPRAW4HlhZZHpr+gSkU7ZsBugGMlalFF20O1jy
	bYm1d+xBBDTY+d/tlDZOLJZu4K3Z4o4kjMb0lgRwwrTaBVL1CfaA0sJ6T2HUmYRvA9IYK06xIK0
	EbHgNjh4pO8DuKd00CwmwIxC1EI9IYnfT8S5HpPwWu+pzwSHuUVLr8fL9IzafAhTconjKKiC8e0
	5PP+FwThP8Qe/M3o5tb1BQm3qMrxxQN7U9nphYnAlDt1H6Xs1ScdOeJ9KgkilgQhaae0rMpQM5T
	X+w5pVZR6qXyx+57Ea9Z7PPTlNie1ruXB6h5XA==
X-Received: by 2002:a05:6000:4812:b0:4a7:9630:7b32 with SMTP id ffacd0b85a97d-4abb5518569mr71762711f8f.46.1796181371461;
        Tue, 01 Dec 2026 19:16:11 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:11 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Tyler Hicks <code@tyhicks.com>,
	ecryptfs@vger.kernel.org
Subject: [RFC PATCH v2 12/22] ecryptfs: Resolve the PAGE_SIZE cache sizes at cache creation time
Date: Wed,  2 Dec 2026 03:15:15 +0000
Message-ID: <20261202031533.1665444-13-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot initialise the static ecryptfs_cache_infos[]
table.

Drop the PAGE_SIZE sizes of the ecryptfs_headers and
ecryptfs_xattr_cache entries, and treat a size of 0 as PAGE_SIZE in
ecryptfs_init_kmem_caches(), where the value is known at run time.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ecryptfs/main.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/fs/ecryptfs/main.c b/fs/ecryptfs/main.c
index 5f37cddb956f..bce3250047e3 100644
--- a/fs/ecryptfs/main.c
+++ b/fs/ecryptfs/main.c
@@ -655,7 +655,7 @@ inode_info_init_once(void *vptr)
 static struct ecryptfs_cache_info {
 	struct kmem_cache **cache;
 	const char *name;
-	size_t size;
+	size_t size;	/* 0 means PAGE_SIZE */
 	slab_flags_t flags;
 	void (*ctor)(void *obj);
 } ecryptfs_cache_infos[] = {
@@ -684,12 +684,10 @@ static struct ecryptfs_cache_info {
 	{
 		.cache = &ecryptfs_header_cache,
 		.name = "ecryptfs_headers",
-		.size = PAGE_SIZE,
 	},
 	{
 		.cache = &ecryptfs_xattr_cache,
 		.name = "ecryptfs_xattr_cache",
-		.size = PAGE_SIZE,
 	},
 	{
 		.cache = &ecryptfs_key_record_cache,
@@ -744,7 +742,7 @@ static int ecryptfs_init_kmem_caches(void)
 		struct ecryptfs_cache_info *info;
 
 		info = &ecryptfs_cache_infos[i];
-		*(info->cache) = kmem_cache_create(info->name, info->size, 0,
+		*(info->cache) = kmem_cache_create(info->name, info->size ?: PAGE_SIZE, 0,
 				SLAB_HWCACHE_ALIGN | info->flags, info->ctor);
 		if (!*(info->cache)) {
 			ecryptfs_free_kmem_caches();
