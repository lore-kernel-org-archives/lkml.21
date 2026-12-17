Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526838;
	b=bceIJLX6ozb/hHG8svuu1hzYlhZev+7ksWbtAyrQxf1z1WAV0BM+dhr+RJiRSzKwpLj3
	 AJRJhAgkROR8U1un8kCQkGlwmCccTiuzPXyhNzYBfOx3+Ccl71TEpqwFS0wdgFLV6O33Y
	 3jAumFZDvtYpKre827Sd5iJ6iIDlYi7f8e1w13hD0ynp8R9uHf8KYYxkdeH23j2w6lpm4
	 3KC//jN0UipHdUZk58owPNYyfOXBZ/IY35DZEtyn7GJ+7+Sg2Lps52N21aPxmh7Cdspx0
	 f8+sh7A9NzD8Ndw75zyNt7ZfuDehCzRPIYmh9PQMhT1oTIhvOeLaGzxoRljPGvztwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
	b=GMbESBCppy5eh+fC8/XpeliYuheCk5MLarmbLzPip6uz2eXwUiBHY+EETPHjr8Gem4bZ
	 465wOXtXWEhdb87mKCr9UUfaLjkdc5+0CvXRQ+WTJ8kCAMWfx23WuwSwVonRZIuKAG7Yc
	 Z545DY/l2bETCLV2moebDth94T2aDSxK/iis9ABLe4Caytf/WCTFFCyN16MdOZUkGJnw7
	 tGfxx2ofVq7cKWe/iIpmsP4+Tgo1t8JM+EF+zot9ztH56FWDqynRuNAelU5dHLGNPqlvW
	 HiYVeu7vU7VQAWqk9YwmqB15Ec7/GGj+uBbMzzWpa+XC1TLPQqWc92jOoULpONzttiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CJajoLMf;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627EB606A698
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 627EB606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CJajoLMf
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso331306f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526837; x=1798131637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=CJajoLMf0k1NVQFbPMuUt1kl6rE5sX0bNb7jPw57JU1hlxzBSgJLd3WPdVpuggMz1C
         cNLW2YLfwJuaZixyhZqWMXymFEvnZ0yD+F3oL965RpKLMDX/Lq0pLP+C6fM8JlPQ4wZ7
         HRKwbz9J3ELqkuCJBqiBN7N/PMjJBwuqTzrhvLly1twuaIqfZFkku+JwGbGqjyzp8d8L
         fDoUn8yob4y2GlxdNGBKC2CEH2ZRJDbCuCu1osUaAheb4Y7tVU0+8jOWIBZESTvyajZO
         xFM2QmhijhtnmiahPXLagLslki/BoTOTckCZBXNyY+2xc3OWqt2kElrpNO/WOIuLf7fJ
         sWVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526837; x=1798131637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=OQj+F1oUVld+WIb1UNm3h1Qut1WF9d8aIx681q4Uvsk9pYzdqJMmucEt+Wr/BoNykt
         mQiFfI8b64yz3vKXmaNPTHB8zcg5zARkxpqA38fljKsgS6oxq+heYhaqie+0ZhlVSYBA
         53rUP+MlJNyXqtB8+5WJ2NAOaCtUpeicyJhwQ7U5oC91M59GH8ux7vKrXwIS75JCT+jC
         Zp9cGAYZ6a9CAlHhzEpp8zBJ/I/XsglgH/AaeY2I1b4db9DpnhukAJA1Bdx38m1XCJbk
         PqaZKoEam9d7HyJkm01M7MmRNZSv780NTJSEkV+Zk3l2y32Y+qJV80V9C2ZUf8kl/wLi
         TTyg==
X-Forwarded-Encrypted: i=1; AL+hErFVpiI9Q2BSYtpeGyWWr3ZCrf94z/75BdAKEuspdjHVZh5IlDxN+gPffrhjuC3AbPqMfbl97MTKWfNRYIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD4p6MkE/C5d5rQAyl7i5T6rEpiJg4SzEkDW584YTfKqt6vkQS
	+PrAaj5BofhHKN00Fv6PFv1jJO+b9t06vk7KTBZJvkpmjSv6rtt61o20Jp0FicuKTX0=
X-Gm-Gg: AZFdTZe13EH1L5gJ6ERFOi6Y7AYxw4+KpSEEbiZO6///h6NycGVC+PccGsp1ae1w/kB
	HJ+5ctgJSWYDsJjh4iywNwvsRcwM9dtfqQVSBWUqod76ufJk7ogetWmwXXpgs8oVi0e9k7nyuSz
	544/2mleueltdvSsevnekWFFCIHNcUeQpfbpRKDmEeNvIsTSDkeAcMjnjtmS1YOCPvkDcIGBfsi
	+L3WnArQmtygbVNbOjqMHB9Th6aOvtpFDdAdwZ5AiDHjVGVOLpyoEko9BvGQguqWnsE3V554WKI
	ivoF905C6KUMtkEBgBOrp9Lr28+9IKW+t8PcMG1vn8pgCrZfLWTfVWEpL4kp6dxkZCl73Cc8HYq
	1qS0DqI0dEqHZ9S8OrbH/+OPN6JTPc0tAFcLbJF+UoeF6eSHZFQzP74/vm718ZOMj+XrIDRMrB3
	EYzGRqRMvunxydWjjkfFmr96TjqslDpVpmP9K+lSvefkxPrzpdnRYoYFzCTGXsGNs0pLu8KQ1V8
	tCJahxO4tNY5L0N+eaJkrEiIVamU5H0cZZAcFlmsvb7xw0eovf8tgLBPOe5UAfHBkNNP1l1mxsf
	guMGD9ZWgXJne7iShDq/wDch4VefwUIpiqP8IdUoDjvv6jmHLLn5EBJXS/zT6dJ+LRs1eNU92cb
	Z1A6yJT2y9u2o0B6UkpI24P+IXmVEfMEZ7JzB
X-Received: by 2002:a5d:5f92:0:b0:4e1:fecf:e00a with SMTP id ffacd0b85a97d-4ec1e422145mr4710880f8f.39.1797526836862;
        Thu, 17 Dec 2026 09:00:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 42/43] ceph: put the split realm if the snap trace is bad
Date: Thu, 17 Dec 2026 17:59:54 +0100
Message-ID: <20261217165956.2732454-43-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

For a SPLIT, ceph_handle_snap() holds a reference on the new realm
until the snap trace has been applied.  If ceph_update_snap_trace()
fails, it jumps to "bad" and leaks that reference.

Put it on that path, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index ce9e6597a47d..0eb5cfe7f50c 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1181,6 +1181,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (ceph_update_snap_trace(mdsc, p, e,
 				   op == CEPH_SNAP_OP_DESTROY,
 				   NULL)) {
+		if (op == CEPH_SNAP_OP_SPLIT)
+			ceph_put_snap_realm(mdsc, realm);
 		close_sessions = true;
 		goto bad;
 	}
-- 
2.53.0

