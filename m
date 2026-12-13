Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132857;
	b=1DHunxdO/AyZSgiCFLEUBAdmzjlUjc5BO2SLN7+NP8KacHhpO8UYTzOHUToDLV3KW5OA
	 I7or3isqlItzr1a7eUAHTtM2EF70wl1ypf0pakK6tONkDz7L16js7LWyxR9trpUFddhK0
	 sNn3iZD9sG6L3tB6Ja8lPVXFBjWyOKSKSXqk2u9PTsJZZc/I8/4f0r3Zms3n0h8UQ9pMu
	 fMWfRO385a0MbNdDdQCkqO9i//7oX5N4YQ3qnjQb8X9pwNlxFU0ChXuAEeDo7l5Hb/4/s
	 nTZwJDAibkHrqSfVdT8APV32s6qQMCB80UKvRl1wq/FnuY3tiVrhQN1V3mI0QpTRdaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
	b=i5aR4yUO2O4O1wBOZaBinUTh2/DJFGxAs706dPfB4yXjbKHWwKN7xZk9N6pfRSRsjKZF
	 xjUve8n1LbaJYsPfEFguiQoboBz72rt8q9JO8LaySRPQ9o/5FTkIm2ZxkTzBc03x8aN1g
	 NMYukbkRvoYJ75FEUlhCWF3rfDxXtxJYXsVczdf4xYjSpEDrR+mG9UHRfc1Kn8kdRRsJk
	 XsqpUjrjXTnUkjfjdrZWA45gmQNR0ZQDBujDCthykRPbF3jIoS2FhBlNurlrQv86T0uid
	 a0uLesh7icEZJg8fiHLPs9SLasY1bUP1AX+2tdZsY3Wpg4dGExadhXUcatOiYrpJlEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HdJb0+qi;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49ECA606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49ECA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HdJb0+qi
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso274268a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797132855; x=1797737655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
        b=HdJb0+qiCtDC2A6bfQ8kXijopVfrneYoz0a3ouq5ZYDy7+itrNYrBSgGlziuQcPzNO
         5jQovqfrli6BMSZSqJvK3FCmWtrF9a3UnfZ6qu54sUd4Noc9Gk3LbZtpRerriDf1qiz7
         heUg0R0jOKS5cy2/oO3zohXNBUm5io1zWvuEmfo9LMhnqg1VzH6Tz4kW8fvA8z4F+WWG
         7WvZMouNwWmAsEGIr9bkfliKxyYcXQCzCDZfZeh5q8YyRzE381wmA+7zE1dIDPYFMFbc
         nZ5OBb7nYy72NTeYvjfz3fNNxXes4rWKy5QUYaYhLvo7/CgNgGdBD+drTCPJjpdjezTX
         UOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797132855; x=1797737655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
        b=cyPjsx0dpXdK2KpE6d8u+bvg6LMnR/ebLcJEUboaqARQozqbeX8GSogYptYBDvRckN
         lgt9npn3wnHu8PZxL2vozzpfK+G9pwu95Z498KrKl6UUJ29L6WJZVxGuj2Vd7L9m52MB
         KZayMJ/BmtLM5+q6LD6UnYbRSPY6r7hpzz6M3V29Vn8FqGRMxSzf6u5/tQ1eR6oRgW41
         ykFdJoln8nWDX/7rhq++DF0Z3Hh771hzwilyTkTX5+E/wev+sikrb4kjGPoLmT/iQ7no
         onwXEZLJal49DVsbTR9CnzScqMODeFM7Chrf3DIyCDYQ7K1C9t1h5Sjv1/41vobw3FPo
         +SrA==
X-Forwarded-Encrypted: i=1; AL+hErGnoUyKcoUvzWuxNJR0lFmh4pAC4Ux0j5hdRRaa8HEu69nt1TGF83TPCR2IpAT6azdqCIyo9KmI3lG3unE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ouET1T7m9k+P6ZuOR0A5PIePFxtaQvY15FgTnVW5iHUtn5zX5
	yrEDKM/LjhOK68CSaNn+CC/kCZuS1hVpvUwABU5iNXM5IHsWDFwc5NhWXbXfosu5wpPDyS5vb8d
	Br1h5
X-Gm-Gg: AZFdTZfd8SJEQcaYe3yHaJ/iSGMUijUVor9fiDYUXfxnW9hv/jgAKzlW/XzWSxUU4Qv
	6aMY39Hge2mlL5jJRJgUXgnRAXVVM0L1Vg4oXvtUSeiJ2ejZ8kEMBj9StnPGbGizAryD4BfWWY8
	9MfoZyEvbDqjJQnByfVe7/bmqKb3opuFyPK/IHko8PSQ6DOzeE7aTva/3Ty8gJgMIwKtxtbeTCE
	tlrQ5iK1pRdFgwe3AC/Yq5+G3X8DcDmb5MQcT84CsL3HA3mFJ6BHQNhtIwMYjZr93cbVnfBW83Z
	XeljESHAYqZJ6GtGPxWH8KRm92rTRnVM6JVOWYHpbTIQRznxbDvWQ5T8JS4dM73UI4VQV4oqox/
	nvF3lLhOu6/5QO7s7O1dKEs6bhWneI22I8/bkZqNsnyIhbzzG0T0mEBP44VEelH37xlqO+GnSZ3
	it4zZ7heFp1VqgDJhMm8DbsVbkotFFvm09uZcgyc4mlshhuaKdQccupze9aCTSpcPm04xJ0vgwl
	rN6dlRjtLTGZVroeMUjJ79fmowgX/Ox89dl8fhTWKwI1s1oLrPLyvbDbIZ/AdGCpZbzvcmLndOD
	C4wdGbRyndD3MK8WyrVI268qXA4qXZmhkb4iZn6AJOJpao9P1A==
X-Received: by 2002:a05:6300:218f:b0:41c:d3a2:4d9f with SMTP id adf61e73a8af0-4234131c020mr2286578637.32.1797132855327;
        Sat, 12 Dec 2026 19:34:15 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd9dasm311370a12.5.2026.12.12.19.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:34:14 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Cc: linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Luiz Capitulino <luiz.capitulino@linux.dev>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>,
	stable@vger.kernel.org,
	muchun.song@linux.dev
Subject: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Date: Sun, 13 Dec 2026 11:34:05 +0800
Message-ID: <20261213033405.3936029-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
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

The identity mapping and the vmemmap only cover ident_map_size.  Since
s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
(1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can exceed
ident_map_size, so mhp_range_allowed() may accept and
request_free_mem_region() may allocate physical ranges above it.
vmemmap_populate() and vmemmap_free() then operate on vmemmap addresses
outside the vmemmap area.

Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
physical address for which the kernel can create struct pages, so that
the pluggable range stays within the area covered by the vmemmap.

Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using ZONE_DEVICE")
Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename physmem_end and PHYSMEM_END to direct_map_physmem_end
Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 arch/s390/include/asm/page.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
index 56da819a79e6..32a13d6d4358 100644
--- a/arch/s390/include/asm/page.h
+++ b/arch/s390/include/asm/page.h
@@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
 #endif
 #define ident_map_size		vm_layout.identity_size
 
+/*
+ * The identity mapping and the vmemmap only cover ident_map_size.  This is
+ * the maximum physical address for which the kernel can create struct pages.
+ */
+#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
+
 static inline unsigned long kaslr_offset(void)
 {
 	return __kaslr_offset;
-- 
2.54.0

