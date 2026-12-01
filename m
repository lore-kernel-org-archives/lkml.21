Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146652;
	b=0vNsmc7lnWGG4wqs3ARor8PbuRX1zfmTBxlMNXrza0Hp14nVSe9GmVzYcCuLp++5oQ73
	 JsK36Jkbk3Syc9PxTqBpZgitjJk59J7xgCpqFKje+AjlCL0wovuFEyw6wY51iocXQV4iS
	 pnaUNtNaNNpe5G/gxpJANeTHJrFit12YEK6EoxVOYHfJ4XLxRRJM0RtgI2BVeBkI0Q61i
	 eJsbtkj3bhE+pLjRrZx1wF26bDYJtueQgU8Yjvvvwa82RIGpfk34Is2pW5+ay77hFGfJI
	 EUclcob72WfILbvoYzWRbvbPFwgkuICmzyhWxEcKZEg3zJisPWMQKYi2dBColYXQeuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9cpKYaL/d8hYDv+z2MdChICjYj+8hZT0odbDvjmCCV8=;
	b=1HOJ9lQbp+sxmV5K1rpq5mVkUNFL1V+qVzjU/sE+The2IeKIK5D5Awj1pPiD9k1rHILq
	 T8b+efHD2lMQCJ7tITQYUTNFZjkw/HhziL8IJ61YYyVeLAelAK7JLjcz4dqU0CiWBYXDr
	 4rHmPdvmTXT8KmkTMg6rII09Hunfx5xtLsym+DDzAodb0R0tB0a5bb0NRBGk20Z2Omj07
	 I8f/BNnoM9+BUJq478PS+IHAgPaCftJYBc7XDHgSYu+VEKl4tjMGcodTJ9y2zzYHeoVN7
	 ZaEw4uSJinWFl70cX3PFbGQ8O1RQEG/6IZKknfhqNPgrLIPDA0hg0HAcpBPJv5MJ/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAW+AG+f;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B17606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B17606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAW+AG+f
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso7962310a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146650; x=1796751450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9cpKYaL/d8hYDv+z2MdChICjYj+8hZT0odbDvjmCCV8=;
        b=TAW+AG+fPFyfDFhtsMKyNA4zYwu4WaD+v2vyX2htpxrk6nctz2hB4Xy69+hTpOTZh/
         Az8mdLSlOVOXNDHmcuYc08IJPdcCEP0zcc9m81oaBWt+uSbDNXGqyeuqrJLcRe2ymNzb
         SeQuP77H1SDJ5fPWd3VAHbfB6+f9/Y9GGPo/C/0WnTlUaXd0MzxrYuGD9AAXHdMzfYFE
         VnGEFxqmF0gp8koYfh2MstdzlyryiYzfNoUlz4qttXCh4LwoHX7nnzNNmlFbB6rokRs5
         OqpkxQK1De7gJXBMiMFlpUml9jrjg781dm6jc2oM48ba6gWv/Lzuz/J2uowJtkIZtJfX
         bg/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146650; x=1796751450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9cpKYaL/d8hYDv+z2MdChICjYj+8hZT0odbDvjmCCV8=;
        b=r/7PsuDHpapjk0gyLxfdXKCo6csZ/ouMdxuh/IH+xdA5quYdemSkruBZ8A9xk7v6T0
         FGH6vJ5hkPvuUtj785T55cdlMw2zPR8Dtec1ufGGf7PBv/v4XQ316ET5Obc4fchT/v1M
         nazhimUvseqHeM8fHdjz5ovqbkcHUFPnj3UmkBxKMagR1EStmVIuH/UCY/KDFYIpTy1+
         NgdImhQ7KvwHWn2r5PiGZhNVKIBmXOgsLlcKuVQh3sVx0Ki3zQ5NwRdzTC4YkrBeRGrj
         sBHdj7WRvlqnvws1UU7V3nV9CygxPhwIVqSJsY+RHPH+BXRwtlgwC5xi5kJA12fqLjj9
         YZIQ==
X-Forwarded-Encrypted: i=1; AL+hErGNtd9TQ2xukZSry64xMY0zBCuB/Jh15i+NsP6AxPd8l37jFEu6NLS1+O7XnghlDG7bVJZENXyR1uJlJiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QQFGVzKPgUJECl+C7Vy3sVKnc5SnuMSNYM/QPFl4zHlw7uEJP
	kkPb//WnjwL5qGH1bHB02+T4tdCVtuGHk69Kj/uWgN/bAEcMrvcn17f1
X-Gm-Gg: AZFdTZcD0xPqPZP6NgDFriWAzuq3mVQcuEQzlsWBFMe9m+Ip6P7rpiZX8J6XHRMya43
	7yRxBle+0+xCY0QMUIU5dLEtXWR5lL5TRh2OK96c3xpzGCXbxWWjd2Df55xHdbVP6LPO3vJ+9aD
	JbpVJfE0jQI0Qg5K4ESoq20BNQ+aksD3OpfLAkYfhvzG2biZWdS1B5RmbPfu/YE1fhPjO/Ay+PJ
	c+BVHsEdxAPDMrCGjxhSUcaUMyvEDGhoIzftwgIBWyFjScRm0U5fYQBZxpOPRDD6P2Fe0bXLKfd
	I3lRA7DExtUYybmm/MwxWaNfzIaw8F+lVzBlsMIpx8WWCCMbJ2X7+dw1w9uJYv8/M90VS8Jm4nk
	26Rhho82drPToCara3dJX6VzDmI/qrsW7mdatXv9OqxrAexk56BSMR9koHuCl5E8l5toLrAXL/y
	pMK49QJXaNbufD/J9dtmnMoyqUBxlDdYpbNVHPMaGw9uq9shPkDrpWTCz5y2N8rwSh0VSbe4VAe
	d5kATKW6BB4WvCGcA9xsgIk7ox+zX+LjqtUaU/9n6ltnr9GN5p1j8TM68A/ILkgp5rmz99otaUy
	6JZP93D0W6z4yWQI/3B8
X-Received: by 2002:a05:6402:90b:b0:6bb:6a9:b1b7 with SMTP id 4fb4d7f45d1cf-6bb06a9ba28mr17506482a12.6.1796146650412;
        Tue, 01 Dec 2026 09:37:30 -0800 (PST)
Received: from localhost.localdomain ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc252f10f5sm1583734a12.24.2026.12.01.09.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:37:29 -0800 (PST)
From: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
To: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baoquan He <baoquan.he@linux.dev>,
	LKML <linux-kernel@vger.kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Date: Tue,  1 Dec 2026 18:37:27 +0100
Message-ID: <20261201173727.90526-1-urezki@gmail.com>
X-Mailer: git-send-email 2.47.3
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

vmalloc() is not allowed to be invoked from the NMI,
hard-irq and softirq contexts because doing so may
deadlock on internal locks.

Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
on BH disabled context") replaced the deprecated in_interrupt()
macro with explicit in_nmi() and in_hardirq() checks, but
unintentionally dropped the softirq context check.

Example:

<snip>
vzalloc() in a task
 spin_lock(&vn->busy.lock)
  <------ Hard irq
   irq_exit()
    process softirq on the same CPU
     vmalloc()
      spin_lock(&vn->busy.lock)
       spins forever
<snip>

Restore the original context restriction including BH-disabled
task context.

Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
invalid callers are reported without triggering a BUG.

Cc: David Hildenbrand (Arm) <david@kernel.org>
Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
---
 mm/vmalloc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index a4c22c569b1d..fe5bdb4fde52 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	struct vm_struct *area;
 	unsigned long requested_size = size;
 
-	BUG_ON(in_nmi() || in_hardirq());
+	/*
+	 * Reject interrupt contexts, including BH-disabled task context.
+	 */
+	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
+		return NULL;
+
 	size = ALIGN(size, 1ul << shift);
 	if (unlikely(!size))
 		return NULL;
-- 
2.47.3

