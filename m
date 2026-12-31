Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714690;
	b=ab4ap9/9rlM/h4lbFGIaOBF8IxOaLiF4GO9YGOHAgvP5jJJ7RFeJeqQM+AZmSjj4wXk4
	 9+KoU9SchPJ305dxQmcouwhkxmFPixFhnne8IuzirPHgOv/sJDu0DKFW+Lc3TbkjD0tiA
	 9eyKIQRtD9z2ypb8yx/10YnARdsKtIG2b3y1xRsmSIE2My8QL5X41C0/4+9vtwq9Nb3s/
	 Ltfaf1tPPH+RIDIlZC2pVjVLJOQhCMFjVgz+LNMBr1ONRGBd/iDLem0gQS9AOdldqw6P7
	 UXAL4mrj1/Dysk4fQincmPLtyMkuoF62doA7fZ8A/3mNuZR/2OHeAvJNVtu241of59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S+zVJ4cE4OQxl/HaqTI05PpADpFYjAXm2OrRAdRUOMY=;
	b=E3qqPKccwICtSo3cMUGNOnIFflU+c3eL5TujTYz+04Zv9PteHUsjTPTXGr/jOCMgYWeN
	 KCeJMnlzVb8winxr9plfwNzq0BuB9CJfUd3JUwo2wtQHBuR+JonKs57cis5jVVflapO7L
	 CgmajInpBQj63kj24BIAE9V3uSn+TGTJ8X9wMYXw/XeGfe27Jp0WAYHDGDyeou5VWbcQ0
	 OIH1uSyLmCz8LgwFbe57EZVttNdzLiEAtq2hvj62GLvD1xPsEfTw46kimHihnEj/65wGs
	 EdqNGUeSMeQNW0pZ1/6ZVOM3bJ8bo0JEehK+SKT8q+curWKEphvh6nZfUTtNyyMXTtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=aLDBiOXM;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2964560A2615
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2964560A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=aLDBiOXM
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr9-00FZ8M-B7; Thu, 31 Dec 2026 11:58:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=S+zVJ4cE4OQxl/HaqTI05PpADpFYjAXm2OrRAdRUOMY=; b=aLDBiOXMEufW+Xta4hvKnP0XOt
	A+2wYwKBG5q1knKB1c/aUtNgmUcnsRBWdbZ85rhErx0O0g3eJDKlt1+MM8r3zybCrSZB2m1AXK3io
	X9Ok71W7jBwb4FWS56AJSkEvXiIb74/3HovHUmyOzUdMlyJT1sHMvogW3AGkij0qDuYdfUHYKN8L5
	BX/k8IaGRz1k89it2sJx3s3KF7bNHVK0n0zD5lHb5NoCttv5R9pNYxA0XPCWv92+W2lgebDwUjKtG
	Mo46wI+UTrobwDz0wt9nXqdd24Rln1pdSf3GlopxeFvVKMLX0pRzlY8t2/8an96bxsczCedynwZVB
	DODBinYg==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqy-0000PP-T9; Thu, 31 Dec 2026 11:57:53 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDqo-00AKxS-UU;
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
Subject: [PATCH next 06/11] rcu: Explicitly include trace_printk.h
Date: Thu, 31 Dec 2026 10:57:20 +0000
Message-Id: <20261231105725.293069-7-david.laight.linux@gmail.com>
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

Currently the code relies on it being included by kernel.h

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 kernel/rcu/rcu.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/rcu/rcu.h b/kernel/rcu/rcu.h
index d60444bf3a02..a1ee8f90a8c7 100644
--- a/kernel/rcu/rcu.h
+++ b/kernel/rcu/rcu.h
@@ -11,6 +11,7 @@
 #define __LINUX_RCU_H
 
 #include <linux/slab.h>
+#include <linux/trace_printk.h>
 #include <trace/events/rcu.h>
 
 /*
-- 
2.39.5

