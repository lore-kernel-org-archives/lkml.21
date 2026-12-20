Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797739084;
	b=exvKcwau5nke92VMQSutoqmcSO+kr29b8XszAjAMtnvKDDMH75WepIeEXL9Ycm1G3C3M
	 8Xv9GuEZTNH7MYESQ0Vd2fEY/u/+rAD889E5P6/EKfw3kltJmoqh3g1EfPfmzqkktMSj4
	 43PGzodcUEBJXM5LdApL3Wsj86Q6SlYZAC6+iAlxuOJgK4SYwFz6Xqt37f3J7C4l6N0w0
	 E67bu+h05Bq2jpItUktK81/mp3EfrfKVq8dy4Fjr2X9PI5WmH67SsyLW4jAgd0/dSK7Nt
	 TR9K48u1mY3TYsbawevez+/JzJNluKnAHivQcFUSzHfRdnRyAKMYLd7gwLcOG2Bquqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797739084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z8O6VwCAnzVmpBWwQXO3hPd96m0tZU9SRCi1Y4rcnnw=;
	b=DKo+SwBljK4tsFTQfQbdYcmhIiaTxE+a0niBW3hakDa1EDWGN7G98muBsJqPgxzaRy5c
	 q8lrIMCuecMDLIo6+fD0bLcWgd/nUZyGjmI7uTfOxwmgAH7rFOFtJJZ0AFeq/c9HGbreJ
	 ck3/Ronbq6hAVtdYqbs2FhzokFie19RROf/Ho7u1Je6AxLFkAmTQwS3H7D65fOO6BWtUg
	 dZ8i5CHgVo6LbXY6V2Fg9Y3HZpZkl1hTSIcuHZlqprjmdOazKd+RlIv9FFMfFQHP18+NG
	 AxxxSu/XzUbMJrRqRamc5F3k/Mb2WYwow/jgWXEGECqLcjGtE96uzAVuakwgoGGhyLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkAihGOj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56379606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56379606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkAihGOj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab585c86aso55059eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797739083; x=1798343883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z8O6VwCAnzVmpBWwQXO3hPd96m0tZU9SRCi1Y4rcnnw=;
        b=VkAihGOjQBIDb4EJduETiUoQmLd+PA7jgAqWF/W2bi81OhGXhL26BHRzrIgNLsCCft
         jkpnhUrCEVDQGMNSh5Brn1ePDl3FcaXcxCiOf1gBr6yfUj9/x19tUlOysTDlSlQKAyfb
         L92cBaa865wVodwhJSHkvVBnAqAdQuCEPldRhM/yjBS+CCT/3LxG1DpYWtCZQ0cZ3Ior
         n3Xd3oTdEWVU/8Pu3DwdnlaQwjTwbH6u5ZG9AOiyIZ4vrkoknymV9uhhmiI8v07jnBSU
         z+c0ZoiVx6CmwfT0g/BLA43pN4viYnnFx8Ar45mFqoUHiibLDHYKO7OCZdpOWDhtiyt+
         56gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797739083; x=1798343883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z8O6VwCAnzVmpBWwQXO3hPd96m0tZU9SRCi1Y4rcnnw=;
        b=tgJxOA5lML291lH8i972O4NILBFutCmoFRug6Gk8jc4y0ktX+07IqbLHh8f36wc+ai
         GKtk6ou0NOOaacla0T5+zLbyCj22oE42545Ltno86NXZHnh4nW41QAOs+GZUmKVK6mOS
         a1Xj5OkYmsDplnNzzsj5UPolx087OVOrmjbAFXtJhjRUqTdvMtwuAn7OmNCighj9JQG7
         2eDZtVgMhix3WWkJWpQRdvHAA0yLcJ+URxHo8KuYnrZOErKVmOQNuxlwzD6M0xWB5tAz
         yj5kLIDkGws6SIoGDpgcGDq2wdXXgLUBLZTPRDk+hqQd59cJ9sBhiM5L8kghrdJISnDi
         /pFQ==
X-Forwarded-Encrypted: i=1; AL+hErGUYl0GYsxTEgGSIV8NII0WMrt4d3SLvIaVmG3mPW9TC7WHf8PeDhHcoh9hoj5GAuwehm1iN/Kpz8WHjEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMY8Iw9VGSS6RdSjhsmcnRMFtHr4gWWwwcvV9U6jzkHhf4nd3T
	pb3991GWvBsmW+yDTp3v4Nze4/WSQA5NetdBxmDsV2e/MdEh8XqKmuH2ZJ2QhA==
X-Gm-Gg: AZFdTZd/mbHnYGWjh7Wr83zLqUdyrCFBYlyft8Em9lPTQphYs6wSdaWJjdhRwIYIdOc
	4c2/+qgxFO8t4kyJlvo7b+r8xjYF+JbZq6/b7uloefcc4TBtrLjXbstbSk422yrYX33Zy3GFCpE
	//TQh46ndtEp3xaC1PH1JpKsY3ToPjmMepnAU6Ot1mVPk2W3u/UX16LGEUE5Xqxn43tXbS1NTsZ
	olg6RjYeq6pd5aHH3ZmG1NDPledhcpjBt8V29hRRGjKN6kI5N/euv13z/SUQsXwJS9ATKJzfB9V
	KOTYq1XkKOOR08iWfk9/62hBDcIQ9GSKAZPjzrJIBpqOKx6J1oQqQAsD7nXWPBzTqZfVTIaUHPt
	7Dd/mE2MCljewnughIAHovezL97pGKhEM5/zZPto3Qplu0Lx+IikbzZjpjDYmnsoKhgBCAYFDmy
	/3Pl5bO4gSaFmt+kYn6AtJHJU2TKo6v7IbFq2XVdwPKoYr+0orDeaj3cN+wvybgS+GSSog6VkrT
	Q17sY2FgQKzDtRjHlEqSnDsJppTvYHIp/OGG+e3MlTB5k/TLYvGUDcRZqNhMqoCphH0c5TNs+5P
	obNcUCRlOmrgDJKE5JpNBnCK+oxUtQ==
X-Received: by 2002:a05:7300:3241:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a9a3617edmr4628840eec.12.1797739083330;
        Sat, 19 Dec 2026 19:58:03 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm12016062eec.9.2026.12.19.19.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:58:01 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MIPS: Use the generic spinlock types header
Date: Sat, 19 Dec 2026 19:57:51 -0800
Message-ID: <20261220035756.2477788-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The MIPS spinlock_types.h includes the generic queued spinlock and
queued rwlock types in the same order as asm-generic/spinlock_types.h.
Use the Kbuild-generated wrapper and drop the duplicate header.

Keep the MIPS queued_spin_release() implementation in asm/spinlock.h
for its mmiowb() before releasing the lock.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/include/asm/Kbuild           | 1 +
 arch/mips/include/asm/spinlock_types.h | 8 --------
 2 files changed, 1 insertion(+), 8 deletions(-)
 delete mode 100644 arch/mips/include/asm/spinlock_types.h

diff --git a/arch/mips/include/asm/Kbuild b/arch/mips/include/asm/Kbuild
index bf99fa191eec..1d96ce30b498 100644
--- a/arch/mips/include/asm/Kbuild
+++ b/arch/mips/include/asm/Kbuild
@@ -14,5 +14,6 @@ generic-y += parport.h
 generic-y += qrwlock.h
 generic-y += qspinlock.h
 generic-y += ring_buffer.h
+generic-y += spinlock_types.h
 generic-y += user.h
 generic-y += text-patching.h
diff --git a/arch/mips/include/asm/spinlock_types.h b/arch/mips/include/asm/spinlock_types.h
deleted file mode 100644
index 28fd4b140bea..000000000000
--- a/arch/mips/include/asm/spinlock_types.h
+++ /dev/null
@@ -1,8 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_SPINLOCK_TYPES_H
-#define _ASM_SPINLOCK_TYPES_H
-
-#include <asm-generic/qspinlock_types.h>
-#include <asm-generic/qrwlock_types.h>
-
-#endif
-- 
2.53.0

