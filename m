Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291130;
	b=P5UbcHXakwS1eCHX3X62wq8QTqDu8ya1xO3PMc2h5qRcyTykqs85tA/fDSFlcuFRyNUw
	 qF3ExekHetz3jxnZ3A/MVkw4xiXbtL94/aVLwx10lUdTONL35SIb3jvHm9qd7/VDLGWpb
	 /mzu5bBb8tiqsNQxsATkG+7KzKWQh6EQfliC7ol95Tx9+WBOAiHZWFJOX8mOvng8jJ/6q
	 VEYMuUn2+KNaCEcKHXneYAAqy7XQclNozl7JF1xOAheubblGIYriwPMPpuAKkED+nBRfO
	 JEUrv0PmHtzHAVW22huu8wdC+dTU7rCZ7h474+UV9qsu7MpU2YgHgXFwvafvmXM24OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nLXUNfLJ7NX2qRhK6ymfn6rsb+FSqsRMWKpHPjXf3sU=;
	b=iCSqZzxXOULnr0B3RWwrztrfq/RyneKQa6qaonSu/4LEzWclV4fxVmICudSuIz/Bg3BY
	 rQ5lnfBF8ITUqJzDm+gpj6kP23IY7HJBLJE+1s+v1iOxWQ+NRD5uJl/TpgGcR7Li7QqWV
	 VHTmxEMmxUplb5ktZjJCyfBCxagnwe1PX3d8l6SlmkwWZjRb41HyVcNXHPCnG+nDImiFO
	 JZMGegqGj3zMZC5bw1gZHdVymmf2nL7927vo7MeRAfaOn8/DWgVb4u2qgoct6pW+frNN5
	 yFwTeIatp2jj5hBx5RjYG9AZqPjrr9XSpIIXtb/wewqMiIfrjFEtOTpGsOG16ArBEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nzhvoDq8;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649A0606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649A0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nzhvoDq8
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-7044b48537dso284882eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291129; x=1797895929; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nLXUNfLJ7NX2qRhK6ymfn6rsb+FSqsRMWKpHPjXf3sU=;
        b=nzhvoDq8VGAoZLjNzKhEmz3by4setWC9e7rwe2GZVmKMGkocUZUoXTPIZHb+xtYzd+
         OT88I/Ce3pU3/bf/YmTEokWG8AKXkQJjhRc9e52IQIS06clkvmOYBFRY4sfjBwBOeX97
         ErfmeKatlDEhTVazpfAqCJ5o07Lbqg2pI0bckc+8GPbke3bnA/erzZGx4bKtzGc7eEOk
         yPdY0oIyAbML1PHveWq0kitTMddbpjon40vyPWZewtUXY0cp48CVrac6rbWbXAcJz3CH
         ZGHFws0o78OB2qiO+j4PtTipqa866iUifkfXwuNFghu7L3pMo/jzvLXa1bxzlbI0x3F0
         oOkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291129; x=1797895929;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLXUNfLJ7NX2qRhK6ymfn6rsb+FSqsRMWKpHPjXf3sU=;
        b=YLsaa7piZRRZJzRwDLS+pSlAoGtEQAXYeFPMXoSpm4iDkjOkDivbVze0ARa7hLzia0
         cDMR6O7BmG4NZYMmBqfabRlDvzpZR44Skf+Tm6XGL1Tuek4rFH+Z7RyVq2yrnMveMhRh
         xhgnPFt+tKKyt4VEC2EvXkmp8q7ObFGe8Wk4u8k1ANXnGuc5xaVWQTSDMhUh9qyaE1RK
         dhlygVF1OThHnSbWyfgG9G1COPhUP9JQHwBZQ8xN+qUd6Sjgu9Imb72Yp7jFzxse2SEC
         IfNDHGtErSkmTI6My41RywOyBo4/sdoyVchwG1h/YAHjkX+sqsh9gOz+n6P7HXHcLCE9
         XbKA==
X-Gm-Message-State: APuU4Z/xQgg1XfXKst8RMfddBextwmqzNfc8d91eEFviGK8FTIEtCsJo
	/DeIvpSh+yK8cMsxEffRIaOjbJOxbgjizyTQNbz6BGQqjFBsv/u4PCtETMpaA6Pk4Y+tYcEe8D8
	1Jk6xng==
X-Received: from jajg17.prod.google.com ([2002:a02:c551:0:b0:624:50b2:7d52])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:88cf:20b0:71c:6017:a019
 with SMTP id 006d021491bc7-71dfa21a5e6mr186434eaf.82.1797291129291; Mon, 14
 Dec 2026 15:32:09 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:57 +0000
In-Reply-To: <20261214233158.1683994-1-avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233158.1683994-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-3-avagin@google.com>
Subject: [PATCH 2/3] selftests/mm: include linux/mman.h in map_fixed_noreplace
 and mremap_test
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
versions 2.28 and 2.32, respectively. The tests fail to build with older
glibc.

Include <linux/mman.h>, as other mm selftests already do.

No Fixes: tag is added, because this is a test build issue that has
existed since v5.14 and that only affects builds with old glibc versions
(2.28 was released in 2018 and 2.32 in 2020), so anyone affected has most
likely already worked around it.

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

