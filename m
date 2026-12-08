Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749333;
	b=z9F3c5li3w/eL1KSG4YL4C5izmTKuRG1LNpXWMYqHkzMGXf5daJC6q4gg+hRTYrvJsPr
	 G4kREfziwcfWp8xR6pXHNlDinGdAfONbnQgtahjUaYZ/zIhlO50IHdEiO9zqt1x7bW2IF
	 ryyMY+uXk6RASbvFAfkmcEcWEwnJVT4ousUaZ1dOLdAZL8LkHulDcDX7dKPpDOS4hKUgB
	 /Uf85aMJSPPg+lQaIxs4pUV0XcDItEKRGtwz5oQMXVH90PvX6eybi4qQFFsYCVQ6T+/El
	 +hUhMzbqqiAuolhxkr93vfN7SN7UAR4vS9UG+7J2B3kPkUGWPa0LiuNWz37zCT/vabQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4aNCuTQiXCRJZvGQfsEOtiextbS4XYNRGglr3Hc35Lc=;
	b=DbptE6orAgxquy9wRetdKdVpAw298W3qEO+j2B40SXDusDybyyRJwqeBaKbKmgQRuDdd
	 HpkEdOI+SfBzFhLXAps0oa9C/Vy6xt1tRlWTVyhgOZ0Ja2d1eGy3YDd0nS7EDE/GZ/gDe
	 lAWcuKtHZrFTpx+QBdA8GhAoAKP1svKhop6cM7CUekrlscm62k06itqZtbm0bcEC+Z9kR
	 l/ED1yGmfbdcjWdGGiQKvQhkJqJXTBQN0e92ONHdCwodP+0/s036a21sWSu/D4MUYjcOf
	 rz81wkovKrJ4dxphVGVhTbJ0gu3FZjc9OKzSHoM/uW7DT70Xiy+u2ZQ3U3yoaTLrtiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2XTy8jf;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B0F606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B0F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2XTy8jf
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so5480505c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749332; x=1797354132; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4aNCuTQiXCRJZvGQfsEOtiextbS4XYNRGglr3Hc35Lc=;
        b=A2XTy8jf5d7AkeN4HzCQkD1eL9gAmg8Wt3/yggMDHobu6+ysgM/nLTeOGL4/pZBL+h
         pYPfT8Qvq3CHmVp3VjUhkZOjJ5VG15Zeofj5tK6tHFtZ7z2Po3o9VugF2vrkj44rbFb+
         r1fL2lqI1Fsc/8xalNZPMNxfu2oNe4S9JE5jguW68IjgWXb83nt2V0SSyaKpdJc3JEIR
         XrSjFocoWQ/9Wq6BrhVrStfl1Ss5RGp0mXb/2tHczGxA0rokwJetW4tZqT+BcFIZWziY
         QBNHn7OBebIOBfavS60zpCbWlj9MFTH9L4BAIcbU0cHvzkhFDaGQ45HMc+zlMk998qy9
         QiIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749332; x=1797354132;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4aNCuTQiXCRJZvGQfsEOtiextbS4XYNRGglr3Hc35Lc=;
        b=T2pjf44/FV5shAOPcrx1OSk5LLtTngM3fDKVuxKT+XPhF+fsugpvtx6Uzz0cBeC0Z5
         sRoNNGUjyokwwUjVkUUaEs5NfX7DcpY8WkXPulvMPmhW6G+YthH0SGjPdigj6a06/T17
         N8mh3ieeTZIKw5W1MBQ5fn8KLPdEPr5LyVqE6H5QdNiCdfLvM6Z4Dohpt6TGet+m6Uez
         WmL+wJOJ3uVk4IaUEI/ENwv9Ch1rxSsepmfxeF0e6bjF0mPE8bCCgwUxEsvnG1YsQDH3
         PvTqE3hbV23H6A4Ux1LIN0mSy2sYwG5jC28EWZTU6BR2qqIZUZYr42L7TZTkWkaOFPQI
         FNbQ==
X-Forwarded-Encrypted: i=1; AL+hErFWKBsbMK98SNdNurAViuoAvgFWCZK+sRvuXHAqBBRsJmUm1sCN315gfWdNLTTzfoKIqrtWYTmbXCHloWo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8G70RKj1RHzG3xQHIXYpXo00H/KYGA7G3RxFkjnF4O9Gyd7vwZ
	zTDQYunjX7i5S58zD5l+Bwpk8ihG6H2LwNa82UC6jTNjybFLY/zprTAp
X-Gm-Gg: AZFdTZc7kg9YB3SYt6Dc7JswgtaAxuo0/mLbQxKDenYvYY6E+DUH3aow+4TyAt1LLPg
	91FBge40huBv6PQz8gIPHyZrfy2tVL5oO2nGTUPXxqZL512EwEawc1xjFgjBJXuif75xutkaOIQ
	+Q8Vyxze2w5sJ5Mb4Oc7DRPpP2w5gKVHPTkyuDm4NYbPs6rF5CH4Hm/57UPNlxJgAdOUwFJlZuT
	eKkTcZQLvRG2djVsM1QMCrlVMlvA02mUU3B+194BpPYD29EXTP5YsikueqZqibyojT8gYagwWdo
	aBofkBl0vfQgqA4M02hvngM2WqIBq1Tw2WpLN0MscgjWGmHqBh6l6y+oLAxwUcumyHUoFlWnwuc
	s11r3R9sqTA8XEzq+m55DxzbthRtXtgqivunwlP5ZrD5Z3Ht40hluuy/7m438/x145Nto9Bjtdf
	dLONJCDu7clK9lx+iSnCi7LvgscAUecl+9LA7oTns2JZmsqIOyxw1cHjajSDD1CRh0TbNZkJGJo
	I2YerJQvcBqhpWYbFiKhxxnQh2Mzu4snVBEyb8baLw5AxP9pXMUkrpxhK7XLNKREGKGFFifmdj3
	tVSbLKCnOtX7xMz1j/dfnNlgYCTKAEt9akqtBXGScjoui40oKCyI3gNd0iQ=
X-Received: by 2002:a05:7022:281:20b0:1b0:c224:5bdc with SMTP id a92af1059eb24-1b5d70def4amr13495924c88.14.1796749331601;
        Tue, 08 Dec 2026 09:02:11 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:11 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Wed, 09 Dec 2026 01:58:09 +0900
Subject: [PATCH RESEND v2 2/4] mm/slub: use kmem_cache_alloc() in
 bootstrap()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-2-cb6b2be5e5db@gmail.com>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Sang-Heon Jeon <ekffu200098@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=974;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=ZP295gr2HyykWpK8dnsj9u8vIKo3S2IA69REuCl/Zk4=;
 b=KNE3nSbwc+SRhQ+hMwQsk1X4yjr5ZHcAvE/6L0fKRXMEtzl0m+TLsPdop6omPQLVwMgcmV2dT
 wXyiaoZwqrYBJYTrNhFlcEXPVpVPd0yrtSPWutaymXhuzu5eyyW4Z8U
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=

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

