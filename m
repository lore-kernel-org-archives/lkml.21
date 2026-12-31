Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714689;
	b=q3SkiOPZSwmhuYZTkN3qEkbk2NYXrXiYYxlkVCXFJuln2k1bp7hshwdo1rqQtfzjDmj/
	 ZjJ2qR7lQpmFEk2ozTwJ6TPh1JrdjmOmfdCAo9bVZOQEGMohCf4AhMcdvkm9di5rusOuY
	 ZFAaywlmUi6SUDDaF34L8fQIBKAgfg/dVHVW23ZSGrmfndZyOZCjwUXJ/PwtcwQNsrGGb
	 DjjnLlbK14Ba0L8P6F6kAKK1TC0Pe65OiGfzFqAoR481XJZc47dRTdbiQinpS6mJAEMBv
	 3V7xUfDozmSCljf+YzJnvYOBzzMnO5jN18CipW1WGraKdeuSPsGYPiJycc6LMJIyAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ClbyiALkXGHjhSD22WLsBPEmIbxv5ZXpuaxHSuq5PPk=;
	b=0keC02Bcgbj87t9PF9KRSAW9xmNAJXOEFW2x2Stg2lUH782GNbmHobykxMqEhw622PHw
	 dYMV7lJGH7OppAmDQI7cc/DaBTUiJDynd6acHmySQuluxlGI02nah3tZKpUQeGoEp32sP
	 r8x3rw0M6zEhXy85hQyOq8Q1m7cHN12SA2+U5kztujo8nGnwSVlFe+92i57aD7fx2KShB
	 ttWLG5QulmILLhNlIbhTr/pwWGRxYzwhGje2LgdfP3MV3hhG60f5mWU+cV6NuT3vK6TXM
	 BJqwM56LYfdNKKcMBiCGs+bNTow3r7y5fTOndFPsE4BCuZ4vdbsVgKRSImfdncX1EFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=M84z9cfJ;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6310606A6A9
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6310606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=M84z9cfJ
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr8-00FZ7o-AQ; Thu, 31 Dec 2026 11:58:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=ClbyiALkXGHjhSD22WLsBPEmIbxv5ZXpuaxHSuq5PPk=; b=M84z9cfJJAQN+Fqtq5UQaRkrwV
	iCO+QFGRmxGNdDjHONEMcJztY6ORc+acQdDCrQ+inS7YK5zEBzXcACiWtxiYSs+eTr8wAYWkyTNWm
	E7qui2gVPFoUStBym/TB1zFx5oYU+6vo6ecpcM+aY7pHA0cWMJDfvJf1z5svXF3HgF4U3CoabGylC
	BbF89L6FzeMnSubf0okO1pHJuPQRUWvW681Kor38TG3H4l68JOPS+GOd/uRxzr53DGyURR5uYyOfH
	HLsDJQzUkgk0BOHsCAoSydZJBwyx2mH9EHIdnTZ6hWoTi1OdaiteV68FiERhIfcTBzRA7lbdZgRZb
	uJQoHNIQ==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqx-0000P9-Ln; Thu, 31 Dec 2026 11:57:51 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDqm-00AKxS-Uk;
	Thu, 31 Dec 2026 11:57:41 +0100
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
Subject: [PATCH next 03/11] sunrpc: Explicitly include linux/trace_printk.h
Date: Thu, 31 Dec 2026 10:57:17 +0000
Message-Id: <20261231105725.293069-4-david.laight.linux@gmail.com>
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

The code currently relies on it being included by kernel.h

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 include/linux/sunrpc/debug.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/linux/sunrpc/debug.h b/include/linux/sunrpc/debug.h
index ab61bed2f7af..7524f5d82fba 100644
--- a/include/linux/sunrpc/debug.h
+++ b/include/linux/sunrpc/debug.h
@@ -29,6 +29,7 @@ extern unsigned int		nlm_debug;
 # define ifdebug(fac)		if (unlikely(rpc_debug & RPCDBG_##fac))
 
 # if IS_ENABLED(CONFIG_SUNRPC_DEBUG_TRACE)
+#  include <linux/trace_printk.h>
 #  define __sunrpc_printk(fmt, ...)	trace_printk(fmt, ##__VA_ARGS__)
 # else
 #  define __sunrpc_printk(fmt, ...)	printk(KERN_DEFAULT fmt, ##__VA_ARGS__)
-- 
2.39.5

