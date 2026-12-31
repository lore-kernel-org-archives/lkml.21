Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714687;
	b=P7ix3kNf2AlYowvWfeBJinai9cjRI+HIMC2MM/L+biBmfzlJQKVeS5vmQhW8vmQRMnPF
	 8OTYMQNBAfJWu8F1oorsV23wvzS22GGg/84aktq3blCO2Yo8Nxx8olZRmNDcVNZcalc/D
	 GJyoGbHND1WMYlZxd0wlCbZpY2D9em28gIXcIpa+toALhDCqL6rm2D7eecBJzpE+tFNtu
	 EMU34tfPX8DxWAZTksmcOM/SJxaWYAHSouUVY6TJb114f9IPj9ycR+BpD/6YDr0EnCBr+
	 +SaAf3HaOrBywgphxtcKCRAA04ftwFtvWnYuIDp5/xLU6j0kRCQlC0deretfRrFv4YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TnUUduQhDNrdysxOxEAPhq0CZIl12lqYvGemVH4OrCo=;
	b=I0HOy/HLsJy4tZd7brBPD3YfB2J2NioLAf4GPtK8ndJHMCQ8Myz6heH0r+RzsvK1sckS
	 r71yHgtLcyhaDMNg0qmpNFSxlhsTUTDQswLd4RQWWbe8tnHSAmIY74pO4qDzCspTPIH8t
	 UXJiIXyr10HXiz8Acrzy8w4ZT6im/42cPJMheIa6lyYp3AsNN3UvB+zVda2sLMxvm6dwk
	 To7ppEN8+lLSz4yXFgSRJ05hCB/nBXl56DLYo+sV/urRQKnVdj1UWrMZMC370E229IejC
	 G9VNELGhS38M7NvDzWFQSe4qqUHq/50/ZbUI78o2qKxsCCvFEt1jqrpCL/OSoepX/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b="LH/D04Wp";
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CF7606A688
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CF7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=LH/D04Wp
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr9-00EeKZ-02; Thu, 31 Dec 2026 11:58:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=TnUUduQhDNrdysxOxEAPhq0CZIl12lqYvGemVH4OrCo=; b=LH/D04Wp72dZl7tGCaGPzf9tLD
	MlAiempnZXL1h1jTuLKswjvdBnzsWtNLmf+l0VaMk+dQYA7/Fe9396VOwu0LGUu95v9Lr74xdDtM4
	cFEySKb5xxZEgIdZD4W4FZOSWMy2fIX7wlFvbvBz2crq+eOFReW79tmwB7dN5fFyrkswhQsIgH8yO
	9TmZ1JqhCoRn90Z+tQoNMhNFuELP8YRKfgVrxaF+KR+3s8M94qtUmBZw/nrvXDTOmMu3sBD+TOp57
	p7CqwAKTqGKAS3FxmksZHRROuoVr9/WikMHUpOVq7PW2K6PaRYg+qHAVYpkNN8Ppv/WPa8cfK1/Nn
	i0kwCszw==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqx-0007Fl-98; Thu, 31 Dec 2026 11:57:51 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDql-00AKxS-LK;
	Thu, 31 Dec 2026 11:57:39 +0100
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
Subject: [PATCH next 01/11] tracing: Fix nested includes in trace_printk.h
Date: Thu, 31 Dec 2026 10:57:15 +0000
Message-Id: <20261231105725.293069-2-david.laight.linux@gmail.com>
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

Remove the unnecessary linux/instruction_pointer.h and add
linux/stdarg.h

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 include/linux/trace_printk.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/trace_printk.h b/include/linux/trace_printk.h
index 3d54f440dccf..6804e4ab2002 100644
--- a/include/linux/trace_printk.h
+++ b/include/linux/trace_printk.h
@@ -3,7 +3,7 @@
 #define _LINUX_TRACE_PRINTK_H
 
 #include <linux/compiler_attributes.h>
-#include <linux/instruction_pointer.h>
+#include <linux/stdarg.h>
 #include <linux/stddef.h>
 #include <linux/stringify.h>
 
-- 
2.39.5

