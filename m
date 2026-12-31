Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686676;
	b=wKoIob7v1IHRaazTZlczJ6zlU8aLHw8C22DS+qP5TlBoeh5XvS7CqrxXzJq0kE2SgWz6
	 2KJeimNB3usbVF1P3nvXpEpl1eOrlp9xZJuIyYQoicNVp6vzQYr4k2vSx5lyCQJvYAp+p
	 Dkx1XrNWM4kFlmkcceuXKxTEy7fsr0r5GN0ovKAX9uEspmHISZektmOvr58WlWN7DuqET
	 Cnyyg/0MCaL8V5KQ1uNQWAybBvhDUFUQ6shelrtoW9bvDyy84UFXbgK3hW4u1nGy7KGnT
	 x44ae2Go6mEQnamwP9vkUs+CriE19uUnSl/34TxVjuTUnVcvn+rEcgdG4BzdkcHPGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ck4ZoL1QxdqNiFjOSR7Cbh9+BnAzonF0rfqwSjRSQHE=;
	b=bGEfcqOSVtmR4QyjB5w6RkT3WPfNmrlxFzUECWJKlxvYenStKoJ0W6Ru+5sM9pdS61Ip
	 SZsot9JDhVoYBew4y6nqU1oiuLRpAaAuiHePeqS9XOanILSUhT6ZtkcKLVn+Z8FwiZvkg
	 rEIX+PbUttsrDI5qRu2IzJ4rjFXuAfEAYpO2U+PuvivbrQoY/xqyPPqW5lsHIyB+Ix5Lo
	 2FNYpHPRs0ZWOz6jr13TDHIDar19A3VCgTJVIMd9ccT54wnDdsHrLR4tJIZgjKQmLZoiB
	 2QiBcyT7N6c5krdAMePvAsgmWSRbh1XdsOAxaChZwNZ44JApseCD1fm2gXw1Xuh/M5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OrE3/Vx0";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40A2606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40A2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrE3/Vx0
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso3853690a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686675; x=1799291475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ck4ZoL1QxdqNiFjOSR7Cbh9+BnAzonF0rfqwSjRSQHE=;
        b=OrE3/Vx0Tqa7ZXc28rkGc9ge5nGVsoigHXoCanjVQ4h8UPEPW882CzKiYVApLeLfJh
         pbh90KE4pOJV3PNWqxkV7nOVibqhH7rX0U/RCaf1Gbi68XxQFIVUB6tIwCjO+tX/33gh
         VD3VJEmMK7YPW3lNEx4z/yVkLOvxFs0Lqerj0AVkQjaC3kNiT21pRw72SCHmi1ng6G+a
         frGI47PDhZX/aQWPlNvGxPQbQnHx5KAJUdqCjLZ3JvvGQxOfBOD74J4rCfq11pJStg1c
         RbKY34v73KJcLCPnJVjYKDLR1ryGLzf5S3xeT4powWXCbHKCUm6Ur4ZSpD8AM9xQ9WGV
         ofVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686675; x=1799291475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ck4ZoL1QxdqNiFjOSR7Cbh9+BnAzonF0rfqwSjRSQHE=;
        b=SVusDF0PJTZifItjPtwA/086kxf4/GZs3QB3LztW/sJFEgZZ0z3nv4kQ/SLn6xCzZq
         Vy+xfBS2Mv0jhSqYOwpIN01ilxcJCSBO0kH9Rfon7AOfL/8mZ/psH+B3g7XGBSVHIDLq
         l/+v6MStJcYpyl18Bb4MxR43AugJ6I4JbLlwEa+rtC1idmqNOTurqoxiZfFO61ogqDLO
         NhBQ8J20zrYmG6HDLW52JaKreUncxYt3NJzbevkeV/u1HtO1+HM7NTJDeTyH+y28/m18
         a0yzlQ1opw8GyKqrPkg9aQgHU9/9+JL5p9LbXC5QRJilu1BuO8iBuHNflr3+wuaVZZCw
         2pFA==
X-Forwarded-Encrypted: i=1; AL+hErHMfF805tck7AbVnUbBr5yiCsvlPnacplJl3C2MOx2bLH12WpYaY1bfcmSAKtx/wOsbgZt2U+eYdaIZS5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4ZYiB/AoEyYuTaH/azqL0Cnx0OEZUdqn05rwLk0PCevs+3Zdz
	Mj/O+QB0NoYaO4rPDLW0XL4ZtocgO/q7p7vRTDeRugLQW+LtPPhOxvtW
X-Gm-Gg: AZFdTZeRMrVqBo4vRRtugFwFC0tGsiO3eEDsye7mHU0mERHkk/hWdYgkg/BawJ5rHjJ
	BqlQ6y48/5zQqFLEtDZBcIwwH/MI0eH6hYYkxeuFKCsfV80Nd8K9CrXQA5FMP058zqa1gcb0T5g
	V4EYtno3Z0d0cToDvbj/DkFGP8hkR4iUhgsXca25HdlY89K/fgtB/GitGzbonoLEHcC6lewoIgc
	ePU8w3R3zdRzlmjr641A6qqkfR9WDKw0gtXrgCzOwef9SZRYOp+dZ/1ZMSUbPtbZOCHiHCQonQa
	iCsvzZBdQasD9PqR20wARrKDrCCxURM0h/7XRBosNupYhIV9ZFfOFkM7PCK6/KuyaWQIN26oQku
	4Cxo04X/I2mRXqiB5wnPOH/AF8axZEbPhiNNr4SRMvMvooqerUlyoDxA2R5vkjaSFWw/8baBwWt
	b/f0Iye+8DZYRqyDGF7aSy+5LUjDZfFmZNcho6MgowgACNzdYcdz3CUOkZtBYqarRNUxhwqWKHM
	DCSXA63mWI24HvMcKs1CGjJkOclRwbBDT3lZzB2grw4eprM9P+3+9DhWXYkGHxmklXhSCdG7W6F
	HU4qDVoK38expwxNhqLB9PXwmyTgj39pIAaKsHt3Y0F0SiiMIGv9IWw/AAEEbiHI3uSdn249OLr
	mQeN2d6Ilsg==
X-Received: by 2002:a17:90a:ec87:b0:3bb:f37d:effd with SMTP id 98e67ed59e1d1-3bbf37df437mr15039014a91.19.1798686674939;
        Wed, 30 Dec 2026 19:11:14 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm31537660a91.0.2026.12.30.19.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:11:14 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] function_graph: Check the depth limit before matching graph roots
Date: Thu, 31 Dec 2026 03:11:10 +0000
Message-ID: <20261231031110.515885-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Two function graph tracers can share a call depth but have different
function filters. If one tracer accepts a call, the other can first
match a graph root in a nested call at its depth limit.

For example, set max_graph_depth to 1 and set_graph_function to
__x64_sys_dup2 and ksys_dup3. Trace ksys_dup3 and __x64_sys_fcntl in
one instance and __x64_sys_dup2 in another. A task calling dup2() and
then fcntl() can leave an unrelated fcntl() in the first trace.

ftrace_graph_addr() sets TRACE_GRAPH_FL for ksys_dup3, but the depth
check then rejects the entry. No return callback will clear the flag
for that instance, so subsequent calls look like nested calls.

Check the depth before changing the graph filter state.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 12117f3307b6 ("function_graph: Move set_graph_function tests to shadow stack global var")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 kernel/trace/trace.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 748cab355b..1d81b365fb 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1218,12 +1218,15 @@ static inline bool
 ftrace_graph_ignore_func(struct fgraph_ops *gops, struct ftrace_graph_ent *trace)
 {
 	unsigned long *task_var = fgraph_get_task_var(gops);
+	unsigned int max_depth = READ_ONCE(fgraph_max_depth);
+
+	/* A depth-rejected entry has no return to clear TRACE_GRAPH_FL. */
+	if (trace->depth < 0 || (max_depth && trace->depth >= max_depth))
+		return true;
 
 	/* trace it when it is-nested-in or is a function enabled. */
 	return !((*task_var & TRACE_GRAPH_FL) ||
-		 ftrace_graph_addr(task_var, trace)) ||
-		(trace->depth < 0) ||
-		(fgraph_max_depth && trace->depth >= fgraph_max_depth);
+		 ftrace_graph_addr(task_var, trace));
 }
 
 void fgraph_init_ops(struct ftrace_ops *dst_ops,
