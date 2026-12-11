Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996277;
	b=fbHzYmcBElzZKVJTqQDs1O/XP0SFlhwkdQhe5PPwVq4d0JDs08GGsUWM0OPZ87OT9UZm
	 qJ5mUCxOj62QjxyaUHJ1eOWpWooRfySnS/bSX6Wymm+7O0KKmz1LsIx6FQ7X9IJibaOe3
	 fxvBH30nFYrq/ECAZvJG0EbER+sNitz+jJo7XM2SjZ4xAmMEKH6r2b+PeJHnqplrCIxXG
	 nvf3KBTqGTMAsYhH+3O+nxzN1WNVfocMtptNMfO1MBptYhWZkPb0xJ3+kkDkaW5y5Tw1v
	 NGSFVGaAwel0vUX1oa/C203J+YA2azDW3jp34Z0qABhmesWpbgnVqehcLxE/o5ClLxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996277;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=BK+xC10CvNZ4tsyF9JOBVevFB4JMLcg6bBvvAUyxYRg=;
	b=BBmIGo63vHYFJAtOlclJtIf3lgn6vYwddVA/If1+UxC5a2cc2RrRUyRJ952P6oznPGyf
	 wUd2p5mXda3HrFehrQCLe3ok+HT5T0+FEbm4kpz8YuYmlrFQLBdRzR9Ls8AlxB6Wk8EPP
	 q4CDXI8hu0+Q7eVs4x3Vw4EMPV7tlBrkSrCkzpYu3t4mlvdCA5WLjDS+gNNSP233BnPMY
	 98kFT8fks8ojIt0skboRb0Sdac5RlbcybFTdH+6rKO/gq5+9ogSSTOfm3vHMcRhd9PVvi
	 UyxdWpsMVfi5R+v+Mi3wWuDIyCAt3SXz+S6LpPY0Q/o9BbOcENrdSynjbBQ22kRfWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=XrdEtPb6;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C49A606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C49A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=XrdEtPb6
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D325DC0A09;
	Fri, 11 Dec 2026 13:37:48 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 209C620011;
	Fri, 11 Dec 2026 13:37:47 +0000 (UTC)
Date: Fri, 11 Dec 2026 08:37:45 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Mark Rutland <mark.rutland@arm.com>, Karl
 Mehltretter <kmehltretter@gmail.com>
Subject: [for-next][PATCH] tracing: Keep preemption disabled until the
 recursion bit is cleared
Message-ID: <20261211083745.539aa8df@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 209C620011
X-Stat-Signature: 19qr9cbz37ae39i8h86c7qucy1e6rs93
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+z0UDhIKotF1gDlQG9zN5YY03gl9sCPKk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=BK+xC10CvNZ4tsyF9JOBVevFB4JMLcg6bBvvAUyxYRg=; b=XrdEtPb6XoOwN1zlRYRqzrP4c6wlZPIEa4IggKAJjJuBn4ghOH6gxp+f7yb29jtt1gxBm4zrAAvnPunH0I9q5dc6QEEbHDjLmjuMKEsukNbpfyH6NZd+tpDIGVt/DD4l+OzBAuQBFiFNfaWqs6bJqtBih/dccFSqSCqDKz632AI=
X-HE-Tag: 1796996267-508945
X-HE-Meta: U2FsdGVkX1/MEgrd5yQSoCYy3hDjPevF13v9qtMoEex1VJIPJDMroiCmmsjdH/YzztkucgG4bnyeZxtuvFawZ7NV6oq6DAncYC2jqLE3Z24LLleK0vo0XUCbOqnG3uXOIxLAMKy/3RXYlwklKV3SF625R7O+oPsnmcfZ6l52orhsE+WpZTHkmcZNzoyebSX1Pf7e0tP4C8gzWJxGGA8O9wmAOw3r2jFF6nM2K4a9QyCMda3wjv25VzPoOQHV1Ls/Etm9C84c3Cop48LoWXpvDYxyoHb0jrqD4MFkpVMMdfZl5q3aW+z7tBeq6lTd75YyPjOGx2AK8KJzPosP5OvlBicRqUSBTlTjoPRXRmmIIDguqkSNGC7b1CAHOzD5cU7b8ij7od5YSElSRW7+OEHNCGTT/w/VqiGSbfepJM5V1N/Bhrc+iI5n2zOR2rbf2bivyIY9jFwT4zfDpwlXlGsXff6gVQcSAcIAzw5inav48jBOeoo67/mjD+06EiCh8u0a


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
ftrace/for-next

Head SHA1: 2b0ed53e8e7a48087cbe93f6689162039f24de4c


Karl Mehltretter (1):
      tracing: Keep preemption disabled until the recursion bit is cleared

----
 include/linux/trace_recursion.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
---------------------------
commit 2b0ed53e8e7a48087cbe93f6689162039f24de4c
Author: Karl Mehltretter <kmehltretter@gmail.com>
Date:   Thu Dec 3 02:38:24 2026 +0100

    tracing: Keep preemption disabled until the recursion bit is cleared
    
    Function tracing can falsely reject callbacks for interrupt entry and
    exit functions, such as irq_enter_rcu(), as recursive.
    
    trace_test_and_set_recursion() sets the recursion bit before disabling
    preemption, and trace_clear_recursion() enables preemption before
    clearing the bit. If the task is preempted in either window, a traced
    scheduler function sees the bit set and uses the transition bit.
    Tracing in an interrupt arriving during that callback then finds both
    bits set and rejects the callback.
    
    Disable preemption right before setting the bit and re-enable it after
    clearing the bit. Leaving the RCU and recursion checks before
    preempt_disable_notrace() avoids touching the preempt count on rejected
    calls.
    
    The preempt count helpers then run outside the recursion guard. They
    must remain untraced, as preempt_schedule_notrace() already requires.
    
    Link: https://patch.msgid.link/20261203013824.72197-1-kmehltretter@gmail.com
    Suggested-by: Steven Rostedt <rostedt@goodmis.org>
    Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
    Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

diff --git a/include/linux/trace_recursion.h b/include/linux/trace_recursion.h
index e6ca052b2a85..95c3a066dab7 100644
--- a/include/linux/trace_recursion.h
+++ b/include/linux/trace_recursion.h
@@ -149,12 +149,12 @@ static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsign
 		}
 	}
 
+	preempt_disable_notrace();
+
 	val |= 1 << bit;
 	current->trace_recursion = val;
 	barrier();
 
-	preempt_disable_notrace();
-
 	return bit;
 }
 
@@ -163,9 +163,9 @@ static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsign
  */
 static __always_inline void trace_clear_recursion(int bit)
 {
-	preempt_enable_notrace();
 	barrier();
 	trace_recursion_clear(bit);
+	preempt_enable_notrace();
 }
 
 /**
