Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714687;
	b=d1wYzhNTCoJ2Tw9QepCYcTMo2c5QaWFoEoKxpXm5JQJxwpyBlk0sWuorY1FYfE/nMteu
	 ns9fRxMyukP8rtZVLPAnPEdxQ6ywT+vnwNvjCBk0V1J4O1V0BWG2NjpHZbFXS0vqj6PaZ
	 9essV6Kr/WKq0ImO1+caHUJLrd3m8UyaNecBS0nGonE3vUVhuOoU/IaSoU9MEDg/VnbTf
	 0m9BtouUu3hbV/b7CkH2reMYknnR9Lh+WqLlHc7IvB7XHjycx9E/EIcPLOQLh03kjL9gU
	 wRpq9W3s1rnWlJfF6C5DuzNMYHRLvpTOnhPfm4NEZeHLS43Wr5FMdft0av7Fpe7uqAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2xK22sXtqEE3uIDUZ0/+EHNUdyacRxvusQqCHNmoLH8=;
	b=ij15gr/+31ZyLohD1NMkaZplELurxZ/+2A6YPkTcBDXa0EhadT6/lKDMMA3ZrR1sKYcT
	 uVDuFkaL8R8Sb2Oz2M7yH74XLiHsRw5RUqUwL29kGtz7VDjTCJBaO378RaWZbi4gkqW4G
	 GYNJ3qIKWu+ucbYFjmPNS6hi72zY72jYQrqYL4o5d2Kq8xM+ZR36ReuifM7v9HucYvBsC
	 eLX1+sajWXSN0QtooOna7Msp4Y7BMaSt02WEWBZVrmr3oN4+tO6KyoMorgYUgEOa8KgWB
	 LNBODD9PR2pbbeS0cs4gSeDcncj5YYChVEE4RmDQlDDdlcAQeN3u2VGKGSawAs1iy3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b="M0o//Cxg";
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB18606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB18606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=M0o//Cxg
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr8-00FZ7p-B8; Thu, 31 Dec 2026 11:58:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=2xK22sXtqEE3uIDUZ0/+EHNUdyacRxvusQqCHNmoLH8=; b=M0o//Cxgh1WEMJw5isxKCCd6AT
	7BsB8qsGtimPMu29snPd6ID2XvrzFL0/aInN9xHHlhobtdBoZRNmEvPIpwlUefIJV3vLVL/kQkpiD
	2k4zJfuoXSZwd+nERRVpIeQxpGtq1NomJ3plVkoHNsHFzCHlwm2vIcs8EAO5XedM5A1qu7ZWTgFyR
	BR7xQ5oLz8TzjrVAt7zuHJeY1Sq8VWGlvdAolgbMkFV9KLbuDKn7Ae/wKAA3MqQI6/+VhZUOZpP22
	t4FHrv9pJ28Yo5QmvAxeEY9Yzt3ox7hAcbokzaiPpPYcdrRGmFbnf0lzFGXhOAYYlHfmeNVvEVsqm
	TC7kgxgA==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqx-0007Fp-Fa; Thu, 31 Dec 2026 11:57:51 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDqp-00AKxS-Jz;
	Thu, 31 Dec 2026 11:57:43 +0100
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
Subject: [PATCH next 07/11] sys_info: Include trace_printk.h instead of ftrace.h
Date: Thu, 31 Dec 2026 10:57:21 +0000
Message-Id: <20261231105725.293069-8-david.laight.linux@gmail.com>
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

The definitions were moved from ftrace.h a long time ago.
Include slab.h and mm.h that were included indirectly from ftrace.h

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 lib/sys_info.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/sys_info.c b/lib/sys_info.c
index f32a06ec9ed4..57ad68bfe86e 100644
--- a/lib/sys_info.c
+++ b/lib/sys_info.c
@@ -5,7 +5,9 @@
 #include <linux/console.h>
 #include <linux/log2.h>
 #include <linux/kernel.h>
-#include <linux/ftrace.h>
+#include <linux/slab.h>
+#include <linux/mm.h>
+#include <linux/trace_printk.h>
 #include <linux/nmi.h>
 #include <linux/sched/debug.h>
 #include <linux/string.h>
-- 
2.39.5

