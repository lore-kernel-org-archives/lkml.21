Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486776;
	b=RKda969e2xW48Q+QzMNNcnFjtFq2/fbWq+jMrXfKeaSop4ELpk0B5LoDb1ZvIcfFPA2M
	 QG077yWiIaril/6xAw/tKaGGrfNGB8afpmWYuxgAnslfU1MC0jAHqWVJNSb1pOI4h4ANG
	 2146lfxxbWwOZSJIKzy+scr+Ldb8mM/O86gksk2TljQj5elJAOC1L9VqvTowQsjXeu6Ys
	 SRpyuGdvHdkmW94z/s3cTNwFvz+qcK3Hxe8sUAF1CuKZqSGRFgLwLXHhtBqtBE5v1o1wg
	 mijsUB3qsoMJTVYjusX+dlp23/Pa4SufMnpH6F/wESBkNPtnFDbaAOYj9sQ27VkVjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
	b=EYBLDJxWZgpaKr9yqINSwKJTFlIQDdqFN1UtBp2CMRgsjtLo9uKhWO6KpotTzY3wGkr9
	 grTGhTxtXYG1ujqz+OVQjk8KajbdYpgZyn3RtUQso54Nfyu8BNQjUf+7ugwIo/8hqmpI6
	 uhaq+M+VB0X2cVB+pI7K6lm0ORMG4odiLFIJAw+8612e81UogRBNSVvoEpgaqsVofBIp8
	 IbJaaYe/gtfL6miWWArcyw+aDUgGd4hEA3d4FB+mTj23Hq3Mu7SXd6sslHHuyXwFl3dYy
	 LZrS9Q6MEb2hwZfhJzXpdmW3newzHvdW/98a+M5A7rxb5/R0rjLDXw9BQ3ekvbiE9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNgI6y8r;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30BB606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30BB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNgI6y8r
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5824dae3648so908318b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486775; x=1798091575; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=hNgI6y8risvFQaP8XRC5R4dl3ybtZkU5Nzcd6eekchlWT2XRK6HhoJ8cj3wCd+ObPp
         2ELbBhaDByp0LGqjfHdOoTyBmyckdeqFG2QUYvw11N3g74PyF3jsSC7I8K7z4tVTqEEz
         34/diBQGWvEKESRRSjY8xV5W03k6V1tgugCWiBLyB6mmFL+wt8baz0vLkzWvsbp202pl
         tFto7JIr0PB24yLKrs1L/rO/X1r4Em863ZHBOfUY2YHWtTOQ6mlMlM9WHWQVyh1vvdXl
         Ei4IHZyQqhUQtm++9ixiMZDaby+38wrUfpa4ZrBrIqSN5D0M4FMhG737mfA2kC7xqXKw
         NLlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486775; x=1798091575;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=1iR+JO+Gg3ylI+ffxKb1eVNdzZCunHe7LYXmWG5OolHGv/6gv3TTgX1t+wCTZ0RwYp
         BiHDEFZ4dQj6n8yq5aJqUNSSj4NA2pMrrHsotUY3veFqJW4NXv9CQCXtvmr8Tbky4n7X
         pPQpDkeK+pNakx/ZeUMhcot8TgD46choQAn/UXmwr450fY7iO7Y6Fbz96qJ/8aXiQfXs
         VVzWrPE/m89PkzmyMegKuXcyLBFoKC7T3ONRgh4SvlYVFj0fpAZot0k0DoH4inSaDA2v
         VvjIL71gazBqvT353HVSgBkDSyrCu5Oyw5uWBj/eQpRK0mIPNzkt0p6ziODJZD2h9m08
         5MCQ==
X-Gm-Message-State: AB4q+uEI/z1dDUKc4st7OW0zFqDW3zFwZ6kTvVgAUn9oZT63dzQpXF57
	RNd82OApbUobtB/4P0Y2EsvQ1erawEOhYqjk1qSxylfy8sHlV6ZzmBHKdfUFW2GpL1Sio2SY3bX
	vYm04lNdwZApKfxrRrUm8jxrViPXPkXWtl1ZdoXnDdYskJxtF0FMBBVJkhC1iWXus9eY6YpUHOk
	Zp89wZZjCMojG9t8nS9ay7ZU1jLWfj9wre7npS4erBrnCukckGsQ==
X-Received: from jabf4-n1.prod.google.com ([2002:a05:6638:e104:10b0:624:3efa:b1f9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f07:b0:550:6056:aa66
 with SMTP id 5614622812f47-58253699fa4mr1411497b6e.16.1797486774230; Wed, 16
 Dec 2026 21:52:54 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:19 -0800
In-Reply-To: <20261217055226.1748829-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217055226.1748829-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-5-irogers@google.com>
Subject: [RFC PATCH v3 04/11] tools include: Add linux/uaccess.h stub for
 userspace tools
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

