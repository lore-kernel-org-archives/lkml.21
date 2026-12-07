Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678934;
	b=3CcQoDqxa411BeAHV37BfFG/PsMAUqTLqAEbqm0mLCBfRFQQqo2F+UdGZRbgTHyXWAmF
	 NMSHHucG8cE0miWEjw65xFsv+4ON6YuTg9EUv0GydmGcflWfCbuH4k+xWMTCRbBW4zWNj
	 ijnXau+d2mJCteapi0tw25s5dZsrFHw8SHYuAQghTnIhomnnZ6B2MPJ91Isa2DgSyPx/0
	 mQ28p7LA/xJwpGK5tGbTYN52PKPU5Hqa+gW5Z1xlLHVIU6nduflZgHejAYbsiUtoNu1Fk
	 VK5LJFvcNEh35fzgViZT6pkXjf3ZBfXjjxfxbCv3eLv4k784nlgxddqLfb5B63Tk87Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
	b=ugOijY2RCxzJnsWeLgCCakhMt96YeTqvEne1n4aO//LfGx8GIIYYST2P2c/npVbZmaBv
	 bGh77Jf/QVowjI6PKQZwx8cPL58brH64q20BkhrLMz5Hk393yaog4IeiSYfdgCV31aFnF
	 3GBZvKrxGicWB1iEmEOj8PkAGHhOqKHjl6lMp0Ryp9ywZsFhVLg2ZPjgAdEOzOCnL0DGN
	 /wH3iJdfumyicGn1RIWO2aw/WvZB+jyepwCBdBI3pUqvk0UDUNeFmUUpOCXViNcpQNIIh
	 7ZQrQGK4Ft0/7Xm/rQi7xAqJt/EFH+uhmE07q4EHtOhogpXnt4f3fyFjb9FxKokFawA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H+pdctpa;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1850606A6AD
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1850606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H+pdctpa
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71ae9b6983eso4512289eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678933; x=1797283733; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=H+pdctpaZjftPpoYQdVdfErm1m7k/7TzIiaylb7Ey3SQ1fgnjepZM3JKVM/VeaF0gF
         OXGp0zaYIbCOJQx6KSpw8NhhLPUGBjnmJxxsbSjFjQ99RPVWnm/xAl55G7kAqGTsKkB/
         DqSH1E3ZQ09KIscxNAuQ7mKJXLniky1441AvJJq0Ux0BxV+5JIzkagHyxBMNKVj7Atiu
         7JiIUba62lxas46FYLcK20dgBT6PFS7uXFtmsxJAnzk3IX3IWCK+7dUjNneBAs1hmHAV
         iHAbKp/zHOubHuQ4Whp+6KBSDwGE9Gd+G3V9xQii/2/0vBo3UPoH9bPkv0NiE7hzX8EQ
         zbpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678933; x=1797283733;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=QtXt+i11s0GqAcr36VlB9x0QUEaK3ritSnVlNPKiKNEz/UCNsPb78RHZ4ugLreQW+h
         d21m52r72NdO0Jf43iDnrmSRRb+vSB1SHecWEJO0hWX3K/knm0lQbfM1DhcurruegrbX
         qFOi3EmdMJZ62DF7F84PFcra9gJrRYCYzLWnglv/yDjSjV8+BBW8wKxBRMsV4fQJS29J
         UkSGR77EbwpiRVcWjOrGue11jzER6ewbZp3/p3TeZF6iVSZs4+iDi6iK6iUEn6INsPl8
         b4OmYcsMf3vuJVPcD1iqc/xNKphfcK3NX+iCc0bP4frsrp8ZjiV6xTm7kBX0NXVfLGgX
         pzFQ==
X-Gm-Message-State: APuU4Z9sZfabapwcK1LYcoH0Jn+Kt18Gsi4luGb9v+MZEmbFdJCZS2YO
	piWzjFyr2bzAolvVDUPITrLphdr2J2lqzBCVTmNdQ3iyBopV/7oYDICwUGWuUTnr7nAJFkly4Ky
	D6UNQkx6uR2jHjQENXltJ400lucsmPpRwMLJf9AldIR6ZLvE7cUlJJFRGbnanbSDPIvgul+YiFY
	EKBtDsLnI+1P+WjXfSHAcl03gf780+62LpuVOTlu1gv8LtwQZrFQ==
X-Received: from oatm18-n2.prod.google.com ([2002:a05:687c:4492:20b0:4ad:867b:6ccf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c745:b0:71b:d05d:6a43
 with SMTP id 006d021491bc7-71bf1ad7142mr6570342eaf.7.1796678932470; Mon, 07
 Dec 2026 13:28:52 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:16 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-10-irogers@google.com>
Subject: [RFC PATCH 9/9] MAINTAINERS: Add tools/unwind/verify_unwind entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index d127c53343fc..dac13a324543 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9505,7 +9505,9 @@ S:	Maintained
 F:	include/linux/unwind_dwarf_cfi.h
 F:	kernel/unwind/dwarf_cfi*.c
 F:	kernel/unwind/user_cfi.c
+F:	tools/include/linux/unwind_dwarf_cfi.h
 F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+F:	tools/unwind/
 
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
-- 
2.56.1.987.g2ec0ab4260-goog

