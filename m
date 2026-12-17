Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.92.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505555;
	b=f7XlN3IB+tbOXWnJZz9ZcLo001NQ/ZYU6ih445HQv5ssRhoEyoyeH23f9sTk3hMNzfzS
	 gCJGQ6LBjDaSHuA+tL4i0AxVoFSXZw2O1dJZWA4iemuYZBD7MihOr3eoHGIpP5E+8gbyS
	 O4L1K2W4zlTr7SSVgxh2fSWcXAZ4ZUrMv+KDafXjnH23imee4geHE4DulVyI/hgzEjmef
	 HmfmdStnNz3FzZ2sTIqaAwDG0qhV32e8FYDiIfx0Jhp9qxi6LhLCjnwQkUM8yN15u2E9S
	 2tljpXw0ER58sxhBVGAy9lpNPShfFnBRhcGrd9KoObV3ceZEE4oBPgaBII1jGA2oSdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505555;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=3UWgMcPJFpYD0gg8ZZoHtXUxvjZsISg/FV+jMEXVRMI=;
	b=5hzUWZMJbZEMt+rbZ7yYMM4b89o1PTExTknKZ0tKVUAclKjtJ43qG4CgevPbKf6wqQrC
	 4BrcpVrx0C84WHEhO9ubJa/UaCV+Y0/A3Sn5mKyWpgDJvEfHIMIhpHkRyhg8LeA0P/ABg
	 79WGXlJfKRJzdkWx7sbrvYTv10DSQMcm4sK90Xw/V3L17J4/E72k4QWCYF4L7AER01fzD
	 of0RfMd2DDeu8G9MFgoNqw2k3iNl/PJUH4pGqe0LvWvBjkpwPsl25EqBAfgnGNLCVms3T
	 aAZTH5uu1JxYS5jQ+qbWqKIG7bdvMvw/x8e/bGI6fIFPjrsKxq80T5RTfIPYnJk+9RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=distanz.ch;
	spf=pass smtp.mailfrom=distanz.ch;
	arc=none smtp.remote-ip=178.63.92.236
Received: from sym2.noone.org (sym.noone.org [178.63.92.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB54606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=distanz.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=distanz.ch
Received: by sym2.noone.org (Postfix, from userid 1002)
	id 4jqnyN1kY3z2Ftjw; Thu, 17 Dec 2026 12:05:44 +0100 (CET)
From: Tobias Klauser <tklauser@distanz.ch>
To: Dinh Nguyen <dinguyen@kernel.org>,
	Simon Schuster <schuster.simon@siemens-energy.com>,
	Ley Foon Tan <lftan@altera.com>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH net-next] nios2: fix stack bounds check in __get_wchan()
Date: Thu, 17 Dec 2026 12:05:42 +0100
Message-Id: <20261217110542.17406-1-tklauser@distanz.ch>
X-Mailer: git-send-email 2.11.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

__get_wchan() walks frame pointers on the task's kernel stack, but derives
the bounds from p. Since task_struct and the kernel stack are separately
allocated on nios2, the check typically rejects valid frame pointers and
/proc/<pid>/wchan reports no wait channel.

Use task_stack_page(p) as the stack base and thread_info size as the
lower bound.

Fixes: 71995e4d004f ("nios2: Process management")
Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
---
 arch/nios2/kernel/process.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/nios2/kernel/process.c b/arch/nios2/kernel/process.c
index 151404139085..c2a48a7f8d4f 100644
--- a/arch/nios2/kernel/process.c
+++ b/arch/nios2/kernel/process.c
@@ -224,10 +224,10 @@ unsigned long __get_wchan(struct task_struct *p)
 	unsigned long stack_page;
 	int count = 0;
 
-	stack_page = (unsigned long)p;
+	stack_page = (unsigned long)task_stack_page(p);
 	fp = ((struct switch_stack *)p->thread.ksp)->fp;	/* ;dgt2 */
 	do {
-		if (fp < stack_page+sizeof(struct task_struct) ||
+		if (fp < stack_page+sizeof(struct thread_info) ||
 			fp >= 8184+stack_page)	/* ;dgt2;tmp */
 			return 0;
 		pc = ((unsigned long *)fp)[1];
-- 
2.56.1

