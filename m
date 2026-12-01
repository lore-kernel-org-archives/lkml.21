Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143998;
	b=Lw4cXyRJfiK2/o3t9/pKZRTpM8Vi6G62c7PyDJO5qEsWe3H2ywwv7uY3MQZpAD4ZrgWM
	 kS6+pJtPzylGI7q4n2UAPJlyEiBktmIiSj9i0QfeU6UxwINm3U0v1XljzabPTPg6ogNVa
	 La27HwJDZ0gG7yXqTJLb2r3GE+b9aW+1ludJd22xyxUYcF6gxeIt40x+eE99UTlXcLlvj
	 vCs5FuL6QohcNRDhNJPq/GRLKIGhzswm3ew5M9arw552bbKU+H+JPjJ1Kbd0rch9AQ71N
	 8+6GTqtiXu8Q07tqMA5ecCYnv6UWGk4aoaxpbA32EiDPLX2Lu/l8DaFhoAtfGb11YBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j7Itkwaw89DZlXoeHKs4M+vmJLDO805tINgA3J5/7ME=;
	b=PUFhyEnJR73IAPA6zlLaTRSSrO2cC3sJlEEuWMTax4YZqPePt2JzbqaS3w48tTEWPlIv
	 10XeCHMv8fDpPQHJtd8JsEzSIxZ6q4iJVIgcZsUPkLhBBImDcsWFTphglz/kL+tVIEtml
	 Or8saWEHCY8SRinXM+zXHlvb6cdaQrdKGgGQKgyQqrjq5DDQkcxwE7XmVskJFzDWl+/yS
	 xEpEqc/Dn1nsA1vBzvu0Cjie64i6h6ZUwxv5JOhC49ALdXx4j1P/U9gwd9yCneLV7UsYt
	 iBMhY5xhec7qr0IqYpmv5W+2C4yarQxPCI5sryypGnKw+RbMTN+ujnRx9cMjs6sbNfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkKyjrZZ;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C12606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C12606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkKyjrZZ
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso5911798a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143998; x=1796748798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7Itkwaw89DZlXoeHKs4M+vmJLDO805tINgA3J5/7ME=;
        b=gkKyjrZZalgEa3D/a4Ju8hUzwoZT/CcKsvE37XTGMHtvup9B/qaMBT+d2NkmgTmgBv
         rtnQRKKK6z0MDs6GpEffHFSx41ETzz5mYTJZXDEubsXAn1iZgCD9WuuSXJTpT6njc5cw
         gGsGEj0F62Pbs8kc6Egktk7Bok/07YQHC+cv+/U2mzPVYU/Ue2F9EdXRJ1RCRbPEk6PX
         53C3pzvP1/kXSTQ75HyqhOFhOIIvMG7u4PkQHU19KJaHcEwCHMdTv+/geVyc4rNqDA5c
         zRqkc80/fhQd17w+B/WCdUVrva7J7CeBYCN+DbJkgCFzm94ux6GG/fBQ8+bOzxRt6Y7Z
         9sHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143998; x=1796748798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7Itkwaw89DZlXoeHKs4M+vmJLDO805tINgA3J5/7ME=;
        b=KDDSExvRr4z17IJcM8ptA9706ydef3N8ZfA0DF+YVhDEryurdw9+cjqiknqQBfpxfp
         ibJwQfhQhiQb1TFko7+G2Job0ZIR16Nqgj9tPVLu5+U4n7p5iSygQE+W91F8tey+p+TD
         1HNA8CVu80J/zIejxSXtWIjRUvZIC+zlsiVDIjHzFDF/ZexK168M555MAr+CB+boHDcC
         lZjhDtDkx28ziAQXS5dQrfA5jke7i168G0hhibcPrvGsLuTlsUF0qH1drWO/wEJB8WVN
         IEfWtyIYaLq5FsB5hsfADUDymEGIDiPQFqGzqbXNwSWpumxJntpd9w2ZF/IefURQ8D6T
         UeZQ==
X-Forwarded-Encrypted: i=1; AL+hErFMNJwglYmVTwDMZvu8deZk6kHv5jM443UcO9xaBwnINWHV6K2TiNFJu39O/laadngVGAi5lgh7luQNlXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z96OsfsqBWj+LNd8nndPZ1oF/BgcoXdazCwHXqIBJkk2tw8Ci1S
	Irp2wVX2DhcvnCPX3ybok3Lyp42H8wdgFej24ae326nvGVNSidLp2N9L
X-Gm-Gg: AZFdTZccwR2etEkJpl9dr0ZlGSIquzXJJWD2cnJZlS2ww9Suan4hyxbc2/jVoC0qCmJ
	sDp9qP6hv8PEVvSMeiYsk3VBmdgGXIMoGXvlsk5KpvIYnFDQDL9wNu7yE86CPDvgpLb/Gf37FBe
	5Pl5DS6zAV+dOuYJIvUuzi8uwQrrK66KVFPfS6dxoR3WqyC8g18vQ1O73lCYOhs34htjE5OHLOs
	mJYY2ueIsLll1GcWwU2kANZP5lHkdhAwdjfKCqE4LdvgQmf91Fy+XWjKuOzdLKIAeKHkO7rGWRA
	ADKQ8w41wYPI/YpDio7yzq4mq4b/n/zk1nTgVeYPmrActhY7bJ2wwFpXSrdvMHN1jbxwPFDx+5N
	o1+mzyecP9lGw3m00/wrjbl6YZ9tr8D8K6ROMKwIRbqLniDSfieihAFrnYiHtTxi1VLgkG52yDh
	TtUgcLudOGqmZOvo44vZykM7shJgRcBHLvBzAmNKw4F8UdvgBuT5uImOXw8CEUxYFo3Qpo2uF6z
	rZvCMNp7SgW/Hf6qwqXXiTj9+GVMT946qznAyPOrRUxMdUuVBVY3sJQThR2TZFfyVARUYe6l4ko
	XNCC6h3FBAPiupmMLXafGN9dSCQQYob1bp9ck0Hn+2ZuN97mReRS
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr37243110a91.2.1796143997429;
        Tue, 01 Dec 2026 08:53:17 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm59558436a91.13.2026.12.01.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:17 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 2/3] mm/slub: use kmem_cache_alloc() in bootstrap()
Date: Wed,  2 Dec 2026 01:52:50 +0900
Message-ID: <20261201165256.1286791-3-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201165256.1286791-1-ekffu200098@gmail.com>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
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

