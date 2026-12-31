Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714690;
	b=BssqPx25fHb13yDXs66/N/o5JZHmdcQeC701CPuG4+DQ++QPTMlgMcGGhXj3nsFCwbI3
	 LAjbQ+xLBZzQvcZlmpAffXHd0y5SC3sNiu4nScbvzlFSyXejLnPig5FZkVj2p59fcrC0K
	 YpC+PzPQhTgUCKpy3odOCsyh4t6F/rM1NFkxeOKYi4rkBIDpYz9IZxPxfiBmLwAX3PxSi
	 c3k5Jfk7DNlViLl4Ywr8RJ+Hry16qLyZz4qg82WdqYt9hKEij+Ty3Yn+SmuJ5iYPKd2dq
	 KdcShZa/ANb6QF5tF/BsrYJlXoivQffgfWT6BLCuEHWGlAnSvwTl/n0+syQ+g7VZDKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3tVUWqQryvlusbJ7Ky3UkiSlHb/BV6A8RjazzIS1vs=;
	b=Nuew7hP601EH+c9fbKAtq7hnf7J3rps6KOohCEXxHQSiBwaxgjYCQKSl+vx8mG6E5RMe
	 QrwDDF1Jpx2zwgqfqKtMBrjEzBcFPTeGAAmxFXKTufILfLepdN8tBaUzaMGtxDX2MXmgc
	 pEArdsB2PQmOPrnGoNWjuCNXyJk7YrRv8PXjXzem3WE7smytRjXSS5F4B08KOtj3gH7wJ
	 y9k5NhFH3ol2BSF3TB0TLaJFdi3TCFfbNjNRmSY+eOjs9iKAHrDJV+O2wKyMl5aOq1EAf
	 gsCg5/sL2zb3Fdm+Ed0vO7Fbt6jyDLf335PUTRajf5hK00zWy/6Itz5ruVV7kLQimMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=BUj9sk06;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9950D60A2604
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9950D60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=BUj9sk06
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr9-00EeKi-CV; Thu, 31 Dec 2026 11:58:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=B3tVUWqQryvlusbJ7Ky3UkiSlHb/BV6A8RjazzIS1vs=; b=BUj9sk06hOTcRoP74z4odKS/DE
	a2RSneJ+tXwzxhWlLbvKTs+0U4TxqGxgVd7WrqvzvtzrFNXDJhDQqAjwjdnIURaGnH8CYpH9JZhkE
	cQXwpABOHdNKY6OLA1MRsYNe18yGa2Tunw5xaejBHcgA/x4zWajD01m+OQ5LZUB4KzbgqKNQ+n/TI
	a4qLEq5ckn9LILMrJ0fxpXVMdIU4ax5fXuiDyseaKppj47zrgVpLGhSEEDWy79/B5gc9IkpllKb4O
	5QIMmSeArQ5SaI8NKSEQLG5P07NQs1/ZY7xJmfRc6QrMQ2GWf669lceqS++CF+IJvrU1shKXZXfoh
	iPw7L90A==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqy-0007Fx-MH; Thu, 31 Dec 2026 11:57:52 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDqo-00AKxS-8B;
	Thu, 31 Dec 2026 11:57:42 +0100
From: David Laight <david.laight.linux@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Chuck Lever <chuck.lever@oracle.com>,
	Daniel Thompson <danielt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jason Wessel <jason.wessel@windriver.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Puranjay Mohan <puranjay@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Yury Norov <ynorov@nvidia.com>
Cc: David Laight <david.laight.linux@gmail.com>
Subject: [PATCH next 05/11] panic: Include trace_printk.k not ftrace.h
Date: Thu, 31 Dec 2026 10:57:19 +0000
Message-Id: <20261231105725.293069-6-david.laight.linux@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261231105725.293069-1-david.laight.linux@gmail.com>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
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

The required definitions were moved a long time ago.

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 kernel/panic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/panic.c b/kernel/panic.c
index 91e48d33b7db..7edb2b8dfe33 100644
--- a/kernel/panic.c
+++ b/kernel/panic.c
@@ -19,7 +19,7 @@
 #include <linux/vt_kern.h>
 #include <linux/module.h>
 #include <linux/random.h>
-#include <linux/ftrace.h>
+#include <linux/trace_printk.h>
 #include <linux/reboot.h>
 #include <linux/delay.h>
 #include <linux/kexec.h>
-- 
2.39.5

