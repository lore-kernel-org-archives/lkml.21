Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663042;
	b=RFhZzc6Jts3VjQ6hC7vBdPKRvSVzYQJy5yh5jv9vWvSxFLxDKtT0mLsbnhmcjqWyQIVb
	 yQnLG4OMFX62C0BxWCln7fgdusoR31f6EaPowAc8cQ7tQNDC2jO+utRnlNumyHHO4BDTj
	 0ojPkP+1coICk5N43USrWT2k+wQPuDG1HJtHhjXnbfITc0q7Xvfh93BKvJEFduJHlqEpD
	 bErGMmfvTxdBxsoXAFHu+uYRYaJTFB/nT0m4wYAGF8cPcnc5huwfd+EkfOgbJaFClyRLo
	 9W5j8ud0Je+ItyLcz9WXdP6h0675cVGOCTR0Vbfn0gOUIbEr59O3ZDpWB2Y13r5qkdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q1smY+ueGtAXTdDOLzuZos0cWYPa4tlGeBiWeqxs4uE=;
	b=CRzwagG90F60mey2n4D3nJqq/yfCyA7MpbgJg0sc1c7Kfrx1cvcI7x3UleWHsDasS05a
	 5mfXCOOqAozmbVxbk0NwAKgXRj1uN4dItdqBcE/UOtsxRcte1r3RioWJq3Pmak9zq/j4g
	 iHvf1qbDaaNURYYFZx8iNbyIoxyPEvIvjyzZkon8YNiU9nIPZtuMUK2qBbN/kJtLsnFTs
	 FmKt4jO4HTI0JXQzsKA0TOr+jD/Z8521j0fIJkbLZIxrnJukQ+/PfXwa+pAG+8yi9vlWb
	 FbUAcwg8RhSE79tYL2VuyOFYmOoALdpbRsWziAl39rwPn35ogU8+w+KJIxwK2IAjXrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIOCq4gQ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306F5606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIOCq4gQ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so5434638eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663041; x=1797267841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1smY+ueGtAXTdDOLzuZos0cWYPa4tlGeBiWeqxs4uE=;
        b=SIOCq4gQ1cidN1euvpEhHq4xmXuP+UKi7lB44VDWACJULRMupaAUJg4+w9r3u4Thrm
         i5HttxDpUaCsdU9mNNUmv9HWZKzaT2LY70Jjflki7lkvPg218ygwxno9kHRHR/Nd3yLe
         fLPPHMMupNp6e+Twlrd8gvgM+VCDBEvlwPqGWyn7Q2DcONeuTQdZGF7E7RRrjepXB+Ve
         liYOqMAd9qPxfwOuTWWTktC3I+lRPw1CSCikaBRbOievLEo5dv8oYWvXhKH4S0zW3Sws
         lojxlmp8YRpNcEjDqM1mwHSuM/6+NG7jyNy9aHQaBTKpg8cHFXu2KxkPGcrKgJ2NUUUg
         XfDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663041; x=1797267841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1smY+ueGtAXTdDOLzuZos0cWYPa4tlGeBiWeqxs4uE=;
        b=ASr6uDg24Q8ZDxnlLXDl/bAPPS6Ym3yE5F6rF9pnRT16U+x5JSHE5aJlW+Kji7YVBj
         t2zVksXTOPxZKC0qvnDQ4OD1lodQ1mu3itexCOpDFfJOE4cvb4HVJ6raPeNPbeEaJ3L7
         vfxX0/D4vVG/BnxDNdeAdI7ebMaRNb3/LYc4Fjfvcsu9eivDm8evJHTmM7ewt0lLy53p
         HCtRXzgzfOHd2LrjNfsbkP8XSOgcmC65Fq2agvmYA6V9JWjXvwW5YrF7QQZiOAWCMqFZ
         3VeDMKz5x+zKk9TzGNA2K6P5CVZPzuFD+rg1i4SRCiXTV6/23QTnzS6ymtXarZGFGGv6
         WK7g==
X-Forwarded-Encrypted: i=1; AL+hErFCFtKWjz3jsTRY9CtV8rWdweJfjJzggK1w2yp+CretdXOexP0c3mHAhkKmN7AgGX/3EkXJpf1xBBAXxsg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0pJ5C5hPNAyFtKBTjGiJeL9nvmstCkfPnx9w23lHIbeoBFVy9
	ffAaR53CEYQJYpeacsjUj3mkRPMD15KBuqK+IXduVo4UqUB7fCzQRQc0
X-Gm-Gg: AZFdTZch28rQWRuTgkILRoD/mCRkef0JC05w1P6Kflp0ykh9SamJATNzNfKOjWE7Pb+
	3Zt84fMi4HJN7B8NWC83xDJlS4GQ5b1PvDy+V5F+XXDGLipiZY/QiIOA9TkohyFCIny7n/gjLqy
	NsAD/M/ztF+UZl2uJjiVWNhcoGk+IEHe2sXqEZm95AW1JxyXaMB/g0rMHRC0wl0uh+ityDeUWyp
	VlZiQYTISAOatUfphkGy1vjuZZQ5hFVTtP82Q7B5375akR9C4Onb09omKJN8m+GjSjsgj7Tzawa
	AONrR/bQsO8bF3/ojVF44Rt5tVML8cNLKJrzGIfMkrRw3q717M5Q199bYE1NBVeB9GzF9zMqU2h
	4ECAsjLNRjAhcyiygT6WRDC6m4+6M1t+WV92MYOAvvc0W8jIxm1+TGGZsh4Fwf78ZHd6fDWi6F2
	XrX5AcgvJMMW5LqC2lfUr7uhLjJA6ChM5R2niLNLacJUeSJHo7Ea4uNUFZ9Zd6XukUdPQvwyna0
	vFX8iQX/9lwr45gcdh2rnZWV26acyrzaAYelW6CViIXz4hFLUsuLJm/XOkWS22PU6Q4g/7q5Bze
	VVIh9pHn9kNTYV6kelYPP+uMuRQAsi7sSUUUW2yui6i6MDkyeXu3
X-Received: by 2002:a05:7300:3aa5:b0:386:a728:6c11 with SMTP id 5a478bee46e88-3875211c357mr12283780eec.17.1796663041153;
        Mon, 07 Dec 2026 09:04:01 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm66347611eec.7.2026.12.07.09.03.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:04:00 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	"Jose A . Perez de Azpillaga" <azpijr@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v2 2/4] mm/slub: use kmem_cache_alloc() in bootstrap()
Date: Tue,  8 Dec 2026 02:03:03 +0900
Message-ID: <20261207170310.2766044-3-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207170310.2766044-1-ekffu200098@gmail.com>
References: <20261207170310.2766044-1-ekffu200098@gmail.com>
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

bootstrap() allocates a kmem_cache with kmem_cache_zalloc(), which
returns zero-initialized memory. memcpy() then overwrites the whole
object, and nothing uses it in between.

So allocate it with kmem_cache_alloc() instead.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index e966a0de1515..8e6e900fc39b 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8671,7 +8671,7 @@ static int slab_memory_callback(struct notifier_block *self,
 static struct kmem_cache * __init bootstrap(struct kmem_cache *static_cache)
 {
 	int node;
-	struct kmem_cache *s = kmem_cache_zalloc(kmem_cache, GFP_NOWAIT);
+	struct kmem_cache *s = kmem_cache_alloc(kmem_cache, GFP_NOWAIT);
 	struct kmem_cache_node *n;
 
 	memcpy(s, static_cache, kmem_cache->object_size);
-- 
2.53.0

