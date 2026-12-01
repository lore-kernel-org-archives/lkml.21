Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109475;
	b=Xc8Jb2frAAHMTcTId7upvzSxiJKeWLeYwRwBA1RHZbJDOQ62K0ccSo+qTCUGALtjuF3Y
	 uuf5Y2dG18kIg8VlJVkAdf9XD+3KE+fcJMiIkXh7G89u+8tNsgolQBVVkWStVOiEWevxW
	 40zEbM29e32cBnkrqRsYsLQdWIf0q/YKlneduArksgYsPgylNKvIGbdTFhBlTTc04GSGr
	 AHTvcROSXuUh5Mg62yx6XA5InuIROYJcYbJulg92hTQQSbIqM7B18slvGqYSHKeXna5OC
	 iD52jVFVfdQibWdmlA1xaLmBbJn9aFt950kFu2QNg+H6lYC6JECjoJv/8QQGoLEIxvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109475;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b41+Gcr4NDXdgAn+vYIFKQfhEhP2jBukBjsPOX/b9RQ=;
	b=r0UdvW+rZQ/2dis8E6q1AcmubvXP+bn60IT7xx0RsPSfSMK39wTNfIET0O8LPfdkcZX8
	 uq1XOVwoOoL0XAYzYYtIvS1WSEaXVGIgFGECSmwF2X+uyVaQ4HSF41alE5f0xG9bcu+Q3
	 om/bKYk/vCfOySz4E6idlXO18CNZK2cPEeXKgpPmZzASQ627wDiYtHpjirzXujLG+9mRL
	 xda9rdWVX0V765HM4rbDFpTW69LZTgzTDRxGvFI0swKuyDKjuznf0aA4CZvFK+i28D+Nk
	 oVjPgjzQgOy5Zdnzd+urzUNHD2T+b1XT6fyxZNTPB71xGe4899SmT7xXef0sI84+6Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="l/VBwErG";
	arc=none smtp.remote-ip=91.218.175.156
Received: from mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFE9606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFE9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l/VBwErG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D7IuehVyUj5LtVDRZ/dpU/Wiyo0ZwUy2LAoIiBhnOsc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796109468; v=1; x=1796714268;
 b=l/VBwErGZtzOWz1k1mF2LXbYXfaZqc/Dr85AvL6Gvr+MuoWClNVUEKQaVCHUuk3V+BL5YN4C
 kQJxF8juCWe7MJZTkk+/DSnYJa4eJmp4CzU8CeMTQft8Kta1DW9KP1rqdLx0dtp/KHveyCwKKcH
 eDhIP5dAgeqHJMZ2rg1uglCI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b18b035b87c5756d;
	Tue, 01 Dec 2026 07:17:48 +0000
X-Mizu-Trace-ID: b18b035b87c5756d
X-Migadu-Flow: FLOW_OUT
From: Youling Tang <youling.tang@linux.dev>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>
Subject: [PATCH] tracefs: Fix typo in a comment of eventfs_entry kerneldoc
Date: Tue,  1 Dec 2026 15:17:21 +0800
Message-ID: <20261201071721.918308-1-youling.tang@linux.dev>
X-Mailer: git-send-email 2.43.0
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

Fix a typo "evenfs_callback" to "eventfs_callback" in a comment.

Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
---
 include/linux/tracefs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/tracefs.h b/include/linux/tracefs.h
index bc354d340046..ab7f86ff7e6a 100644
--- a/include/linux/tracefs.h
+++ b/include/linux/tracefs.h
@@ -69,7 +69,7 @@ typedef void (*eventfs_release)(const char *name, void *data);
  * @name:	Then name of the dynamic file in an eventfs directory
  * @callback:	The callback to get the fops of the file when it is created
  *
- * See evenfs_callback() typedef for how to set up @callback.
+ * See eventfs_callback() typedef for how to set up @callback.
  */
 struct eventfs_entry {
 	const char			*name;
-- 
2.43.0

