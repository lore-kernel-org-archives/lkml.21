Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714697;
	b=ErCl69im0SnEMVVlFDrWWwQT+kMYuJx0oAkXr1aX5U4RXFqSNLQYAb4DrkSqrPcYoq2h
	 yJIhmFWnIRu0LzJfNLnVMiIqPAD9YqJJ/ThVHcnXLbNYhlcZcv8Au5ssH+Dyf3A/rBMus
	 wZjzWHCgQxr0YVPX0P0ikhWJuqTbJtR0B/Y95autAUV0yLk3bmN4yEZ0Xd/L8RTVILozh
	 AvOY8rIb8mKebeCDtJw8SpQMe6KaltfT3rGJbrLSg3eeCFEEKkqvzoJZbPXw2dDVr2pR+
	 R2alKJVXfnwi5Zl0UZaRsE5BuXdBUkHefYu9LU3ZqbkH7uwtGgzVMAUbHDA/al1sWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714697;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xep6Vw8XoIiEzTKhy5kPjwg5ZPGjDc4HhQomVGCbg+I=;
	b=HP5T97HOPTNI0ZXvt+TTMfQDw5L7zaOQJSpV1kX495/fBIZTUYQuXgErdn7e/q+uWEOt
	 9LHNHya8LpIcoCJjZStqwN7j8FQ1wQfatUw5TFX13MzxXgxMVn5uPynEsI9q0fiBlfgYQ
	 z+GUzExKGnfwJ5ucs0FQImQ7hP80/J3DgudnJOx6iORpRl5SFDSefpY0esHaJAnNnYrEF
	 51UvD9WPZKE6ZQSOSoSTEB7TP0l/pWATk3mCBMAVZ5ztPBLnsEjI9n21ajwHtr1BFiIx/
	 P/gFKGttkpDfBDfLckgpeGPA7M7fuZNp6mD2hBD5UhKpqY4d0bG/Y2RNW6yiUWNNIBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b="Tk8/znNX";
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18714606A6A3
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18714606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=Tk8/znNX
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr8-00EeKd-Vn; Thu, 31 Dec 2026 11:58:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=xep6Vw8XoIiEzTKhy5kPjwg5ZPGjDc4HhQomVGCbg+I=; b=Tk8/znNXwzpKKgPRi+yuFN5QEm
	du0KI2bP5ni9PIPZVamDUf/q/3BtJQaq51mBzn9vaYXpxpY0Lkwz8i77dG7a27GEd5ajw881VDfd6
	BaGQQTE3S+nvkSIfMxqQHXZdpTQ8L9xS7+S6FljSOwiTDMhZIl35dtwVthlM4DJR44c7AOxA0MTBL
	ci70sjKjDL6HX2FR6fZMAYVPZO4SURQFSAaEHveqiZCZVFExR/3O6/nX3D0ey9VxDBoaoEJwYxTLI
	Z9BmCDx4tjFL95GPjxN63znhvypct7QTvC8V0Zd4t+5F+MkibvyLUaGegWTK+2mhxJcn/UBXvv5cm
	tOnpcR0Q==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqy-0000PL-Ez; Thu, 31 Dec 2026 11:57:52 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDqq-00AKxS-TZ;
	Thu, 31 Dec 2026 11:57:45 +0100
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
Subject: [PATCH next 09/11] trace: Include trace_printk.h in trace/trace.h
Date: Thu, 31 Dec 2026 10:57:23 +0000
Message-Id: <20261231105725.293069-10-david.laight.linux@gmail.com>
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

trace/trace.h includes the headers used by the implementation of the
trace code.
Explicitly include trace_printk.h so that it doesn't rely on it being
included by kernel.h

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 kernel/trace/trace.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index eb82962fda7b..92fe3a67f21d 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -15,6 +15,7 @@
 #include <linux/hw_breakpoint.h>
 #include <linux/trace_seq.h>
 #include <linux/trace_events.h>
+#include <linux/trace_printk.h>
 #include <linux/compiler.h>
 #include <linux/glob.h>
 #include <linux/irq_work.h>
-- 
2.39.5

