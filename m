Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221982;
	b=mgishZSo6m/fZk7xZHgVU7PhwhG6StNEG/3m+wJfIzIL7a8RnMe4cMySgefW+ZE0BwtR
	 xL0V0hjxUEzbWmw14kTJKjcMNRAkLCLDE7EIC0icQvEWa0nz8qzjun48Y+Ps3C9eaCtlR
	 8mmwH/+j9T5vXhDcysfVt5YeJYhNtYJTYJuE46gvgngbS/CophdRCUxdYhN0nqIfzfOlp
	 9H2xyPfmAz7L2ZDEjcrzizpdwKHuBmAdFyJRJIOYEDGWZVKqy/ZySVlj+f9gt8UQPfT7i
	 ksE5nEApo+l4NFf+tO01PaVRiJxMiXlwoGY6640/VHb1u8wEfKhn7azv3See4/T0DJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
	b=H+BsZMt/coyxkJS2cTxwMTlKvKKloAyEhf9MEe3ajRbv0CH1qWUsbi95xrE1t62VPfhJ
	 zwYqn4H4B/+LX4tib3Mok0WuGTwDinIJV6OV6m+9lGQiILCTKD6hulz0Pa4yu70Dtxn+R
	 dDNTOVrzimOGLxtV+xiD2+Kj5Ayo3UxSUvFQbml9yHF4KA2zTU+eQNRfwjaP+eBqyXV7Y
	 RfehRwt20au6glarf1MKfajlb7wmWdpmJrQtclUYB7CMIDrTltkjr41tLQeIo9HK9ZSRG
	 OzOTxT4WFvUB3MRJCtvZzoT2kBFz1Ah8JNO3Rg/Wkezw8fPNr6peErpgITfXnwFkr3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMTbTWnE;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2409606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2409606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMTbTWnE
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f49818eabfso18765085ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221981; x=1797826781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
        b=XMTbTWnELY4gtiJ0AmC7XSEyo/SgBZjM/XTb1EMbx3h0POvZ9jBWJRV5C0wm4yLnPc
         pK9P8jfF82HJtqppUW+uP7hd6zgKSpmuT9Im8L8LFfpddYe8klT9wd0XRPjPiTX4mDFK
         hJTKUySMDNUlplcGTM2nfp6Epw1/yY2HZRWO0JJWgvjvtxr9TzbFV7RRrnokSzZBLzXJ
         XdtJp5Rexd1V+UxxApOPCWC5/L6Gp7vZEjXvjqPRdL8oBGozzrfZ5Asp174lvTtxI9E2
         9bipV5fc2MPxdXLAeKOLLntTPZ4jwripusCLXNTqA+69hSq/iX+ZcvY/u5VcgGKXmlae
         JU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221981; x=1797826781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
        b=sFr+Oedw0bMeSXA/fV5PGCdv9sZ2BYAsdauxyD3xEuTcd8RdBFG3qhbM5buW1u4icf
         6DN2sJcoq4cGb7CYwFqHa/eaaKMMTVdkv3FBZaKk8GLy2pJXI1Wppo2LEz0HY77oNgvh
         c3yc7w2Q+Ujzg9myaIN/1c5G55JxOg36u89umTYn64WuwssYwbhFUeYnf5rPlWus62s1
         rAnI16/hC5DJQXRD+tP+vV40LLxP5k23BnIplWFFRPNiUtBeRZqNAsIq2Z46+vyo6yrB
         Qc44mtB72cp1ghR5WM9cnK8ECkETgrB6+XQoIM5nf087cACSTYfSxT7+S5zsYpzMEDX4
         HqPA==
X-Forwarded-Encrypted: i=1; AL+hErGDp11iKUSvdedhOQtcIJ9V+Qi3qgAIJs80p+s+sAN9OZgmeunqB7/8Wty9Tw0uSiEgUVdzjAsh8HN5Y/w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/diotEYVXmV+GmH4hXjWHy3NR31uMMwx6DdCELiL8SKt1PajLf
	qrcdry1ryLb3ZYHn0WCuuXeWeKKhV18xUVFPoOzVCNLH7HkO1Ly5LjEh
X-Gm-Gg: AZFdTZe6EZE2x0c9xObQn9HZb8BGfdM9GG8/x6sjRoQsk4YYWfHyrVc1sWtDSLSlw58
	R8LXrFhNcTqRY9H8FOB6U0GP49gBm9UX95fnEj4O8QHmeKywH/nnftdniT0fppEHk6VhW88lpyR
	0q3qLhDIdqhwxcIJyBHOI+5TTujncW4IUsOW30aYDv8sVhHBJhEKU2oRboSVuW6WTWiek6H3B0m
	URBAWwxSP5/OBxES3r/ULHKqL983UWkOc1TWh/KCbrscXrgL1fRvCPXqSN4ptK1jLQB7c8z5YhI
	Dx6jAQVg2C5OxSAc96LbEwQil8b+YkWWH8m7sPSA4u/NRwylIVpVebeyn65NNMt+ygVZxO6IFcA
	gqDTFar8prC4o6mD4jSAaFeiPTpGb8A5OXRUpfMAU9xDrdAl90DwBeQJ10Gbs7FKBtBbPXq09pP
	scFWV36LuZrwsTgIvtGL/u408U2TWxcfu4fJ/qbZUiftDGrwccOi8c5DoxcPWjKBhc7MASPXZqk
	ojHfSQ5LUrMEdEeokJRnxSyuJhDaryOhy5BV2EA0dcTDQqGNn29eTIAiCgKWI0p/12dpIyynduU
	ySeFSNzKMJSSKDd8CpdzFI4fHRX43lSGqByrLpVH+eTSsVF3KkawNy+6fifam3goVRWLemWXZ/4
	Fwfwag7lFL47P7z7oZBg36LqeL2ucmJvxhBk+8SIjPYiAHgGl4Klo808BUMJFnF11Rw==
X-Received: by 2002:a17:902:c40f:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f4a93e8739mr40492985ad.20.1797221980929;
        Sun, 13 Dec 2026 20:19:40 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:40 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] mm: remove __page_cache_alloc()
Date: Mon, 14 Dec 2026 09:49:17 +0530
Message-ID: <20261214041917.2370-3-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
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

The last two callers of __page_cache_alloc(), in net/ceph/pagelist.c,
now use alloc_page(). Remove the function.

page_cache_alloc() went the same way in commit 3f2ae4ebd53b ("mm:
remove page_cache_alloc()").

Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
 include/linux/pagemap.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76c14ac9ae44 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -659,11 +659,6 @@ static inline struct folio *filemap_alloc_folio_noprof(gfp_t gfp, unsigned int o
 #define filemap_alloc_folio(...)				\
 	alloc_hooks(filemap_alloc_folio_noprof(__VA_ARGS__))
 
-static inline struct page *__page_cache_alloc(gfp_t gfp)
-{
-	return &filemap_alloc_folio(gfp, 0, NULL)->page;
-}
-
 static inline gfp_t readahead_gfp_mask(struct address_space *x)
 {
 	return mapping_gfp_mask(x) | __GFP_NORETRY | __GFP_NOWARN;
-- 
2.53.0

