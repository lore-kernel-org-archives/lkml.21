Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375895;
	b=yLfM4IfI1zLpzrTBeFeOqDRfSGERELr4KyqrcqdX9gvApTUScP++q0xYBW9dcofxB+Q8
	 GlX+bfYre938nsOxdhtlU4S1G4Kvz+1OVuOyQUt7CVy2gQkY+ubWdJQNQp6UhDr9FoTnf
	 i0TrlMsK2fLMWU8h27qMzX08rBt8e4jJOV6RrArtt7wBtcVXMxElL6QDuWfBpCAm8JBgZ
	 wSt61XA8+sriF3EWLjBhLCv/9hDfN8CVJpVSKFJTO3hRHYcEsRg6gHXL65QGfsEiljy4b
	 PA1uxrY5Dtyp7t4GuHge8JQou5XFZmNEm6MF0aus9pi+beRHmvptvNsFrCWUhPDjbiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	b=ifz7UtIEJIaGpX8/QQUVr/QPooVauvgI6yb9+qWOGigfPsUWgJXmB+fRCAwruCd5+DQy
	 9rRLi4GyOi+ZnWIpyEaJtyfnSh2d/Mgu/SBkLQdQB6JesiC1SyWmuwPlSvNC0fuO5WGO5
	 jbStzQMtQcyzeCKHPv2Q8DaUTcyWUtvLnk24aZq77DX2lv9xnwyJva17acHeRYT1ed1K/
	 iddr19i//vVFd6V1+4NCzdjFWJgt3SHr20mcnN7zDcp6hucNBzeePIh+znVzoQrhtHmAi
	 qbAP2pbZAlF24/43s2Z0w1jEcp30kaWEskkjFDFD60PWAwK9zqV83ZfUB6RsNzUX8Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olnhfFHy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27267606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olnhfFHy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3151F01564;
	Tue, 15 Dec 2026 23:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375895;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=olnhfFHyXRNrt4RUydXHj/LcunrBpu/qJ6V8RyDjGlSFlhRdGjY2k2HkW/3UXkT/H
	 cThp1fneoR7RsXqTPJIyYZDDP5KBxHvIa+ZCzNrXKuUJn2OPxNAP8hFanP2t0SJC9H
	 aHuoqG2MG1rj73tLuqe0UaeMm1X1WIGTseT64XMfLQLFD11udiKqWMUWzGGWsWYMsh
	 rChv8/wHIXVHR0CDTVEUAnuW8XdIrCjSoeQWCmU+R8UUVa3lnTmi0G1PtLBGTQ48Rj
	 aoG0oQ/0vb1m1ntXUmc1tyNBvhSzbLh/4QanUUyAUtNsDy6NQNoVC7aIWO24otFLt3
	 kKj1FgH5fnENQ==
From: Helge Deller <deller@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: deller@gmx.de,
	Chris Zankel <chris@zankel.net>,
	Max Filippov <jcmvbkbc@gmail.com>
Subject: [PATCH 3/6] xtensa: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 00:04:43 +0100
Message-ID: <20261215230446.22864-4-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215230446.22864-1-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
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

From: Helge Deller <deller@gmx.de>

Switch to the generic header which now supports big-endian targets too.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: Chris Zankel <chris@zankel.net>
Cc: Max Filippov <jcmvbkbc@gmail.com>
---
 arch/xtensa/include/uapi/asm/msgbuf.h | 50 ---------------------------
 1 file changed, 50 deletions(-)
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

diff --git a/arch/xtensa/include/uapi/asm/msgbuf.h b/arch/xtensa/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 1ed2c85b693a..000000000000
--- a/arch/xtensa/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,50 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-/*
- * include/asm-xtensa/msgbuf.h
- *
- * The msqid64_ds structure for the Xtensa architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous 32-bit values
- *
- * This file is subject to the terms and conditions of the GNU General
- * Public License.  See the file "COPYING" in the main directory of
- * this archive for more details.
- */
-
-#ifndef _XTENSA_MSGBUF_H
-#define _XTENSA_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#ifdef __XTENSA_EB__
-	unsigned long  msg_stime_high;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_ctime;	/* last change time */
-#elif defined(__XTENSA_EL__)
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_stime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_ctime;	/* last change time */
-	unsigned long  msg_ctime_high;
-#else
-# error processor byte order undefined!
-#endif
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-
-#endif	/* _XTENSA_MSGBUF_H */
-- 
2.54.0

