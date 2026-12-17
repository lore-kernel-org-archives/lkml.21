Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470603;
	b=hrOoWgLLrrlSUDXGUfrvAfR8YCHFw3fZDZbG40VHBqsGo8jAy6As09hN0CpG80jDubkb
	 bAMX5ONbREUrH+rFyfKoz1oqi5WjHs+KOYhpcChBpg5Q3xY1fdYfjBwG3qQB5wRbQikgJ
	 h/fOm5cn9316pCypFx6jPF510T3q7PvKWR5q22BnE052vYVXCPqjzLLtJaHBWMFItDK4k
	 XQxsQHxvtvVpgLCskqlo6q+DN9x2UisuUStnmWub9xXsd7urxS+iOsXtHBPsboqvIeXzK
	 fZYyriW0jBma5BXf/9HOV9cMUZ/Gd1pj6pzgzijtYqRxp/Xchb6AVDhdzO1nOTugFHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Nw0V2TuC0GMc5hUpidJ/yF0LJ0gfNlhTxYQGtqWQVi8=;
	b=MKlRzYTd5RDduSzzVJvJDulAWCwLo4QD95dCAZWxtU8pDR2gJCWWl9EnCE/dAbATQzSG
	 Fr5OfqZrUvqVnCvYlaMQHrdy8sYPK3U6OCYzpPzKx0yKIYDQquCkoRIUETP4rnjBRC5lZ
	 nC4RxUy1clvjxHPDNQdMNOZgDMPW3FBAEIRdM6Ae6TWB5XpLT+Yov0bK5ZqL3/NfOpUDf
	 PjdpqlrvQzyE1fJOetyAZ/rMHOdY4gjpikPYzMyNcj4vUHXTAi7HolfZpzuGsetQZKffd
	 JY0MruI/P5P/k2MPqqch3ma0HvTyKlU+DpEa6h4viBA/2aYi7mqx/m5gHJaajDGhUug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nUe9F8K4;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B377606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B377606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nUe9F8K4
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4b2d1eb484aso210734b6e.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470601; x=1798075401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nw0V2TuC0GMc5hUpidJ/yF0LJ0gfNlhTxYQGtqWQVi8=;
        b=nUe9F8K4BBlyN0PzjTAKD6pqUrH43xeBXJmVyIDPrkCjruQrKKEznsBv03grx/F5fM
         JOkaay/DQznqk4gcMPDh/mz4aFfJECqFoZyrAcqB+xOLpofyOguxJorRygXzn7O2dkel
         hqLsQxKItz0jnCWs/H6Zz/Ng9HOrkOOuDgCKg8M4D0VMA9BWltxeEiZc5YyzRM18mdcT
         fTfiwz6zeJxf+eCC63jTNXjLHLwDI3mAA5b6lJVY6V76mo/1+5WTKk29UFnNy2tPw4Lf
         Ki6nKqwdu/SQ3KMkVOi+jy9XySWjmiO1NG4ZbY8neJC0nLFbYifQTr2CTUa/97AQK2eM
         hVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470601; x=1798075401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nw0V2TuC0GMc5hUpidJ/yF0LJ0gfNlhTxYQGtqWQVi8=;
        b=H9qEDkdeqRUtfMzy6mcMSCue6aoY6v9YorHmszUrngZeNiKEoh6qtMuCkucwDYeN92
         n4tfZjxruU+Ts5kTTuYEG9+5FFve0FIb96XLTSsdicVYDqVrVKo36BUxpnOWbzoGhR9m
         qHWFFlgKyM0g4hZE3wTBVXQiwlWRkZfRNC7eq/vDc7kWJaMZkFM5ExlLU2QJVG2n3tSG
         oK2EKDuDNjBqjLnKrfkg+aP+YQc5HrdLpNCeq5dGt7wtePHniCG6xx/DK4zgNQthHeLU
         L8s/PHA548Z6pzTDOPn2Ee9dVbdtUq5pdKgcq5N7omOZduyAzhLRfTgpU9a+FrVBt0N+
         EXYA==
X-Gm-Message-State: AB4q+uG9ztoaYAh3hc4JqsMH6y5kCIwCN3T+wr5cIADqghNW/jyAq5Ec
	7vO+C+cmbjbq+POyFTgT+yESvW7MSH9gTJ715/tKIX1Pp8U1XbYBvVsopjiKPTeyebOHr/q57+8
	EGzgG0w==
X-Received: from ioit15-n2.prod.google.com ([2002:a05:6602:89cf:20b0:9eb:369f:34e7])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c12d:b0:580:36ec:ef5b
 with SMTP id 5614622812f47-582732c1b39mr140641b6e.29.1797470601340; Wed, 16
 Dec 2026 17:23:21 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:05 +0000
In-Reply-To: <20261217012307.1618576-1-avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217012307.1618576-1-avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-3-avagin@google.com>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

