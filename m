Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773412;
	b=Gr+YAqyUv1bDWxA49EMTgFc0DRuSQaF0q7HCu226evEAaQIy6RkxdwIol1JC0icjid92
	 wnsOe0l577/XDXTHHDBmeOdypSVIGEGMAHsp8vFf2ILFDU8o0p1XLrm/3IbWdB+idxzD7
	 fYRMc5nsWwqMERTBNijI3TrzmAYOlGQPkXpjdCupynZA8CRlRXlT0vuH2KC8VkAMDQAoF
	 UgFVBm+z344bbWztwrp8R3nsAZMjpT9/JKHEiqVcWQp+63SeeeFHewcyi3cb3ZptkN6Oe
	 vQP9RJ1z9YwWFcRG+YrZrOU9aKs/NrIOtsJje4HYyouI6VH3hEtZ2GrsDVu6TyVmRKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MKbK/NvD9RhoOlsml+yg03asG9OjZtaomjeQHdtgjtA=;
	b=XhLyMbYw6wLGPAwUAMEv64cQHhyHIFXfYOx7cuGNSMmY/POTLzabm9z5sZgvy8TnOAZh
	 FeubjKDpYgCTs7rGvAcLCwidItfWGuNFAmK2rJXVIIrmWSYuhVoGXVOYC/VGbo2DAXq86
	 /iBA/BSjHrRjmedwxML75LjantP2eGSSh3k5AGepQzE2/Kci+iQuHB59bQoJFayvS/MJM
	 djrlkyIqlf3snyIxnCNkQjqZ9qMgpkdZXkwqIClRXJgtvFCR1gnStWEOcmT7kEB0VvJgT
	 NdKj07PBotRMoNCixNHS485xowDeQDvKhL7gg+MwT69YUFBRiKpDC7pFYqHHONdTQ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmw60tTz;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD0F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmw60tTz
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643c9b5b74so209842a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773411; x=1797378211; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKbK/NvD9RhoOlsml+yg03asG9OjZtaomjeQHdtgjtA=;
        b=jmw60tTzPXHBJepFGg92aUv01qwNvhEXw+4l6fVqaNluSxf8JwGEQSkkPD9dcAKE91
         Mggf6grvuZVrkPVG7MhjZztzzTfVnA7y30E/WE6/ZuSnnUkhlzuUaeOQwF9wDFNKV61Q
         Hpy9c1OzUbXiiibLS8+Su9YurzjMeiyhDmnDi1n8CrfGw+jXyCxK5s5elutG0fqPF4AI
         +KsJn+iqKrozjDmhhHmjV/Ujb1BN1DvRQjOrOTbEEoAQrFce6++7L4ro9aseFaABab//
         yCd/+jggWtRDK8adnSP9tjlAhv7H7T1Zct3g4qumcekzz+NHhgLCJlud5NtukNVC19Dk
         h3fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773411; x=1797378211;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKbK/NvD9RhoOlsml+yg03asG9OjZtaomjeQHdtgjtA=;
        b=YrBWWElfSc5tFw850D1SXE+rNuuNmA8qTGcCVEJEeiUZqH6QGC4Ved6gzwdU47Gv9W
         XQWPYJXnxkOwtJAnpplwUujtLGLlk729VV+NYoV52t1VjUxx1/htJCNOv/e2IxB4Q48d
         ANi03oxB/ldJywhsUcIFyjkWhEWTCCDu2x8uS/jgfLoNkKh4LDeHFHdCdkzGQfp4WWRz
         Nq/3nCeX+QBgSmhwvlVlYioi5srnXX67CDzpUYbadmfHh6E0G8pXdhBiVAqPkc3OdyCS
         Slx26H8RQM06ToIdcmpb8qKHv7w0APf+/zt5RZ6moemFBBZzxeh2efLvmGWxTijYkrZQ
         9aRQ==
X-Gm-Message-State: APuU4Z85RatoJ3IFv3I5QCnKCYBrKua1UZNDC/4ZF7ek3tx32gKtULUb
	P1nXtO+kVISOaqRZb1pfNP0KjNAlzKwj+E+S0n7lOp2MZuLWjTT4cfa/Fw7MUYz8VvdofubRtrl
	gikRg/w==
X-Received: from japr1.prod.google.com ([2002:a05:6638:441:b0:622:be23:dbe4])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1388:b0:4f9:6348:cd3b
 with SMTP id 5614622812f47-57f93dcd8afmr893149b6e.41.1796773411223; Tue, 08
 Dec 2026 15:43:31 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:21 +0000
In-Reply-To: <20261208234322.886919-1-avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208234322.886919-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-3-avagin@google.com>
Subject: [PATCH 2/3] selftests/mm: include linux/mman.h in map_fixed_noreplace
 and mremap_test
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
versions 2.28 and 2.32, respectively. The tests fail to build with older
glibc.

Include <linux/mman.h>, as other mm selftests already do.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/map_fixed_noreplace.c | 1 +
 tools/testing/selftests/mm/mremap_test.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/testing/selftests/mm/map_fixed_noreplace.c b/tools/testing/selftests/mm/map_fixed_noreplace.c
index 11241edde7fe..899ae8202e26 100644
--- a/tools/testing/selftests/mm/map_fixed_noreplace.c
+++ b/tools/testing/selftests/mm/map_fixed_noreplace.c
@@ -8,6 +8,7 @@
  */
 
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <errno.h>
 #include <stdio.h>
 #include <stdlib.h>
diff --git a/tools/testing/selftests/mm/mremap_test.c b/tools/testing/selftests/mm/mremap_test.c
index 31b484517bda..aeb6170d8e36 100644
--- a/tools/testing/selftests/mm/mremap_test.c
+++ b/tools/testing/selftests/mm/mremap_test.c
@@ -12,6 +12,7 @@
 #include <string.h>
 #include <sys/ioctl.h>
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <syscall.h>
 #include <time.h>
 #include <stdbool.h>
-- 
2.56.1.987.g2ec0ab4260-goog

