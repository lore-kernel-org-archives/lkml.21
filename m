Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089977;
	b=PnxRtuE14GA1BdWP/41Lo6hBuhRrm7yqYkT0/xMesAnB4qrFoI6sL4aykj6DGz5L0k+D
	 RwwNcit8t+OC1D8JeLjtHFk7CyVm0i75u32XPjFUmoIqLnPLV6EuHaI/RJoqyL6m4uKI+
	 yuQnuzahbrXy9gCsgGk9pM0TKScVPXqWMnWpseICo9ymuffqgQuRye2nWXjb/eY8iUNHd
	 gPruEOLScep5Wdw0g50VXvdEv5EwzvxMSRdTPkz6pee9Pp4awpR8LtOIDON2YD3WELx3f
	 Tfa2i9mCiamDnPQMtRG8CE9IzBZR3SS+HS4ZWCY4ZpANP+cTBmObhrxrDFWd76qtAZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SMA6Xlbveodyn9bPTTbuu49jg9xCZkI5eW6FA2/lhxI=;
	b=wRoY5tU6Jl16bCrt0qCXxUQyIP8FiKze8ESLfdSfkXkl7IoGjrSIzGxMUVolov9Ag0h9
	 eR6LmCRNxhG6c3gf4swZut9bfWGsafKy1yyLGlSrxBCosGezHup4Qe9G4/gQKMPMs03vv
	 sKdeentMOOw9e45pXotI/XnPhWT1pk1BlBN/4ULHp/JsU65aaESiQPLVPpHs0q35eTMdx
	 84U8DKWtTPGPb0S/jdx2Z/b1tWN2uy/Azb8ZMCzcuWq1SjFTGsR9zUjl1drXjzK+0Q3GP
	 nSPchSVDev08GGMnOxmuRvqL8Ut8AKSTgUreQtGtREUEugTfAVw9P6dLV6Z81zhL1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KRNhUn/f";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7AD606A331
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7AD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRNhUn/f
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso111954675e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089975; x=1796694775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMA6Xlbveodyn9bPTTbuu49jg9xCZkI5eW6FA2/lhxI=;
        b=KRNhUn/f4AAGy9R5FO7bMJ0+swczrQndfqNWSvZanmUPez4JIVSRL683jiT1hQ1Cjx
         omXXisxqbGcUJAUaysAf5vdi7Kir+F/umSfLl4ZXzM2MrCyc0HXLElb3aY2+IvLt1CcB
         Mn8Nx4mohm731MlAliYfXj5E2roDv4YfabIaEr0Cdq0alg4N4B8Rbftas+OlEIJ9nimw
         zUXN6O+u07kBu72Cnq9MYgx3ZyXJGU2AQqUOPIvSLlaLhFbes0y/xkGgaSZnpSPJ73T3
         3/iNhcyAY7ptJqGRKzxroMqWrkhwJn7/K653OzD4YRYWcEieSQlI07RVnt6TOkhQpogN
         Z3ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089975; x=1796694775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMA6Xlbveodyn9bPTTbuu49jg9xCZkI5eW6FA2/lhxI=;
        b=gud3UuGDv6mVpjy1Ee0Bm3ukXB2j4jBBxcJkFnHciXSAkGA4Tu4YzAMSMS+7AZcXtg
         vOjAzx5Z+ik0y0j+JSnEO/N/CVV7rvywYTpUpvpH7+ZuNCzkC/fJgb7qMhVE6flDFR5B
         RSLddCGq0QBlbsTg6cB1eS6VgbGvM/priiXcdcSmudhebXubAvkl8ALrMagkQTZRRcJm
         Itg++18hsndoUcW8gkDT8VYODEanAALl5+CseBumeJ6DtbYmgu5Jqb0Jt1JrDX8d75cL
         pWK1YRayLt6966BSHhV8pz6f6gfDct7n4ejfvmB/hLm1/kg1e0B4GIAJ8TZiLNkgGyJG
         CnOg==
X-Forwarded-Encrypted: i=1; AL+hErFgYJXtQELZpUhZ78YNPzW4cgUqHum95qw08SsCcrpg3FOf0vUt6hvxiKdJq8cBPe514FLODge5wRwQDrY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oCrVo9axfpLkxJhwTQdPFSP0e91Ofw649/PBghjyLVwKxlosP
	1JjiMPLqgMtNeb5stMHouBpgEqcIFmVD/ShNhAbRJAqRS1+03bkxgqZI
X-Gm-Gg: AZFdTZdPfag36VuIJ4QJX+upzrxAa20EnUcDcOvMSTLcMmsAHtvosCTKgDK7eBldyAV
	msi27II4l8vQOz3EI20fG3tUN9H0p/MQcrtTEjZGzZRmvgZmejVBAfHJQ5ZFWzoPLKDXmEl0Ou9
	iyOHRXIO3rsm4aH6WKSQFVBjfQKfSNohM4Yf+F120VhEPd15F7xhPhsbmbLUa792KYsuZcf0tuw
	YYh4RPGpnHrOJ3zGVkZQE45rdrNnMcN3w0/nzbaGf3bfg1XJU5JDjnJ+d1mv6j97K1Ph3xf1Q5b
	Acyy0jQfbUw+zd7LpCvZAHcPADqbwfyS097S9rdSpG7sXkfH6JoIx47ne67WFwIxUKYzkLGS++Y
	B/qE1DVzcIob5hKcO3xBnWnWjDAlGIyZQRZ71N3dwTi3Do8nu0kL/VwpeUDX+mAh9Pd3KXWlzZw
	8eWFIe6cMShjvqAsAzp/tVUbb7HhZ4pKWwP8LrlxVh/FJEwil7g1AWE/sH3BgBZxE4CFGWqWkUe
	Ck2Bw5iVSlF8t+4Cf9dl36KKUCk3/PXGC7tChAGUqXmpQ8mrdrT7RxQENT1ndtQFTuK0zhGsZ0S
	wjC+G812O++iSXR/JzSWh3jJVgd3b8FnICthIg==
X-Received: by 2002:a05:600c:1d86:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bb88922972mr738326415e9.34.1796089975558;
        Mon, 30 Nov 2026 17:52:55 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:54 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 06/43] mm/vmstat: Use THREAD_SIZE_MAX for the KSTACK_* counters
Date: Tue,  1 Dec 2026 01:51:38 +0000
Message-ID: <20261201015240.1017259-7-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

THREAD_SIZE depends on PAGE_SIZE when boot-time page size selection is
used, so it is not a compile-time constant and cannot be used in C
preprocessor conditionals.

Test THREAD_SIZE_MAX instead in the #if directives that decide which
KSTACK_nK vm event items exist, in vm_event_item.h, vmstat_text[] in
mm/vmstat.c, and kstack_histogram() in kernel/exit.c. With a smaller
runtime THREAD_SIZE, the counters for sizes above it are still defined
but simply never incremented.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit bf0856284bb664002b756e3785d35aa050d766c9)
---
 include/linux/vm_event_item.h | 14 +++++++-------
 kernel/exit.c                 | 14 +++++++-------
 mm/vmstat.c                   | 14 +++++++-------
 3 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/include/linux/vm_event_item.h b/include/linux/vm_event_item.h
index 2628ccda076a..d1bca28052ef 100644
--- a/include/linux/vm_event_item.h
+++ b/include/linux/vm_event_item.h
@@ -153,25 +153,25 @@ enum vm_event_item { PGPGIN, PGPGOUT, PSWPIN, PSWPOUT,
 #endif
 #ifdef CONFIG_DEBUG_STACK_USAGE
 		KSTACK_1K,
-#if THREAD_SIZE > 1024
+#if THREAD_SIZE_MAX > 1024
 		KSTACK_2K,
 #endif
-#if THREAD_SIZE > 2048
+#if THREAD_SIZE_MAX > 2048
 		KSTACK_4K,
 #endif
-#if THREAD_SIZE > 4096
+#if THREAD_SIZE_MAX > 4096
 		KSTACK_8K,
 #endif
-#if THREAD_SIZE > 8192
+#if THREAD_SIZE_MAX > 8192
 		KSTACK_16K,
 #endif
-#if THREAD_SIZE > 16384
+#if THREAD_SIZE_MAX > 16384
 		KSTACK_32K,
 #endif
-#if THREAD_SIZE > 32768
+#if THREAD_SIZE_MAX > 32768
 		KSTACK_64K,
 #endif
-#if THREAD_SIZE > 65536
+#if THREAD_SIZE_MAX > 65536
 		KSTACK_REST,
 #endif
 #endif /* CONFIG_DEBUG_STACK_USAGE */
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..a8453363d1fd 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -813,31 +813,31 @@ static inline void kstack_histogram(unsigned long used_stack)
 #ifdef CONFIG_VM_EVENT_COUNTERS
 	if (used_stack <= 1024)
 		count_vm_event(KSTACK_1K);
-#if THREAD_SIZE > 1024
+#if THREAD_SIZE_MAX > 1024
 	else if (used_stack <= 2048)
 		count_vm_event(KSTACK_2K);
 #endif
-#if THREAD_SIZE > 2048
+#if THREAD_SIZE_MAX > 2048
 	else if (used_stack <= 4096)
 		count_vm_event(KSTACK_4K);
 #endif
-#if THREAD_SIZE > 4096
+#if THREAD_SIZE_MAX > 4096
 	else if (used_stack <= 8192)
 		count_vm_event(KSTACK_8K);
 #endif
-#if THREAD_SIZE > 8192
+#if THREAD_SIZE_MAX > 8192
 	else if (used_stack <= 16384)
 		count_vm_event(KSTACK_16K);
 #endif
-#if THREAD_SIZE > 16384
+#if THREAD_SIZE_MAX > 16384
 	else if (used_stack <= 32768)
 		count_vm_event(KSTACK_32K);
 #endif
-#if THREAD_SIZE > 32768
+#if THREAD_SIZE_MAX > 32768
 	else if (used_stack <= 65536)
 		count_vm_event(KSTACK_64K);
 #endif
-#if THREAD_SIZE > 65536
+#if THREAD_SIZE_MAX > 65536
 	else
 		count_vm_event(KSTACK_REST);
 #endif
diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6be2bc..248ab936410c 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -1481,25 +1481,25 @@ const char * const vmstat_text[] = {
 #endif
 #ifdef CONFIG_DEBUG_STACK_USAGE
 	[I(KSTACK_1K)]				= "kstack_1k",
-#if THREAD_SIZE > 1024
+#if THREAD_SIZE_MAX > 1024
 	[I(KSTACK_2K)]				= "kstack_2k",
 #endif
-#if THREAD_SIZE > 2048
+#if THREAD_SIZE_MAX > 2048
 	[I(KSTACK_4K)]				= "kstack_4k",
 #endif
-#if THREAD_SIZE > 4096
+#if THREAD_SIZE_MAX > 4096
 	[I(KSTACK_8K)]				= "kstack_8k",
 #endif
-#if THREAD_SIZE > 8192
+#if THREAD_SIZE_MAX > 8192
 	[I(KSTACK_16K)]				= "kstack_16k",
 #endif
-#if THREAD_SIZE > 16384
+#if THREAD_SIZE_MAX > 16384
 	[I(KSTACK_32K)]				= "kstack_32k",
 #endif
-#if THREAD_SIZE > 32768
+#if THREAD_SIZE_MAX > 32768
 	[I(KSTACK_64K)]				= "kstack_64k",
 #endif
-#if THREAD_SIZE > 65536
+#if THREAD_SIZE_MAX > 65536
 	[I(KSTACK_REST)]			= "kstack_rest",
 #endif
 #endif /* CONFIG_DEBUG_STACK_USAGE */
