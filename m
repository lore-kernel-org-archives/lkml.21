Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375897;
	b=vyZesHYrTTPssCT7ZILtcA+/38dGkjxhpJ/XA0HSi03ENA0tLFAaWb1/7NmU8rPoc7Fj
	 Ek2lnOJvCiYdQmAmI8O2hOMDM1l7yBOYOPJUwCIjXnIgv8KqgsG5k+Q/UXrKd7XZ9IY7v
	 Wb5zvV2ncEOjsFRtFyosvQ+5TfOog2KEpIet5LRngpsjyCa0vo1vJzG0uKquinkSgYXSf
	 OQpDcqrDbWUYg0JOFHolBGJxLwZBHgphPRCkE4EyEE+hExf5waTdFo7mi0aY+/VWK6bXf
	 T97PR9wHJ37BoePjFUfTXSMSQ0W2msdJfR/W7Ou86ny9e5Ep3y3ySv4qiAhWQ5G5uog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	b=ztM+hyJcQEGQ3W3Zf0kV/xj463DByfqGrxOl35lvpUj7kS/gJNGx/0zUKj1Anc/wuGaY
	 woWT4hB7qfv8+rK2tfsL+R1bTx9DBx6A6iaMJr/eQpAz24v6LJpfLcZECNeizvOJr0+op
	 fOEcF5qleX/kcyCr01heYfH9gendjJ6sk9eiCqKUoKJ5axPpBSyYpjHyli4uixyzkcwf7
	 zAug1riVNZEayJ9JJYJzUfV3qRJPCGL+Iio+QPc8I7eZsl2YQEwZ4LgCmasccEDFFe2pg
	 tjLyI3NfFUZHhgdT329GN7yb6xOlOz9MKCFLUkMtmFNyDxrvEKer8NQCyQf5X/HiSkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqRIFTtF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949E8606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqRIFTtF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AEF1F01566;
	Tue, 15 Dec 2026 23:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375897;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TqRIFTtFJJ7MmrcA6HLNhYNtCM6wUIz20oXH7u2FkruScQfyTU5JzIhLzndwG8kqU
	 MjFgDVBCpIZz9T3sjTNL51vIH5PgRWleqJ4qUtC5213RYORHoWgttG0ne0lc3M2iQd
	 2kA9k2tLEMLRB3c/q9x1jP+Xjv2B+6UHiAZvUBnlX0CGJZriJXR8nAjvS0C/U9FXXh
	 RQfkkTN4m2w5h6usoftN0kk0hR6f6Gfe8qBmv7zCuEY7Y5xnG5e9o2cvjN5iv8vq1U
	 U1xvFmzJkJxaFRB0Z3mVRYiLjicA3i/HO1di6SQ8pi1RmUKwsyy4uLqGmJafrItBvJ
	 ErF3O2chXE/QQ==
From: Helge Deller <deller@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: deller@gmx.de,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 5/6] powerpc: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 00:04:45 +0100
Message-ID: <20261215230446.22864-6-deller@kernel.org>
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
Cc: linuxppc-dev@lists.ozlabs.org
---
 arch/powerpc/include/uapi/asm/msgbuf.h | 36 --------------------------
 1 file changed, 36 deletions(-)
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h

diff --git a/arch/powerpc/include/uapi/asm/msgbuf.h b/arch/powerpc/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 7919b2ba41b5..000000000000
--- a/arch/powerpc/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,36 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _ASM_POWERPC_MSGBUF_H
-#define _ASM_POWERPC_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for the PowerPC architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- */
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#ifdef __powerpc64__
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
-#else
-	unsigned long  msg_stime_high;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_ctime;	/* last change time */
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
-#endif	/* _ASM_POWERPC_MSGBUF_H */
-- 
2.54.0

