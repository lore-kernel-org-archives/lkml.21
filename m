Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435539;
	b=06inwAuo4wrf1MwOUaKOBF3/9LK+kSmgoFFynHwJi+bqxP9N7d8tnS5m+AulqnDjN71G
	 gKJlcYTJy3HWuUkrJtSfOMrVqOhnGYwjlEeYz5G+cT51IH+isoaOE81VGqNGNiNE8xkwU
	 dHgBPN9K6pwSdT8ZbfCegaG+KkoE0xrEYuKRuEVY5Si6Em9hLYZr/m8YuqjB0zfdB1rwL
	 xa2mVQbZHRhUayKytQiRVkmnebkntffcx9mTYx9VNq/7r+jVhgSvpQbB3OvVcFe3+Mxvc
	 DFZDLDUmXTTevqOHqJznnOrqOx0GuJi+Ksa7TuoEJ1KoTWoXzaq0B1OnD+sZA6gz4EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435539;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=rB9EeDIL+jTRMpSZBFMsS/cJrC4KYujONdlZN3iTdeo=;
	b=CIWmgFk4a7PinCP3NCcDB5GuKMh5iwQyHlO7B1qle7Jh5E7p3flxGj5vkD+nQn9Kh6FY
	 xpbbZhWcjuDW/GjIJPlF/TjxK02z4v8SjA2AsT+dVBIXaUb2gvG6YddpxCLtpaN+aVm/3
	 /V2v1nHGsBpOFBF7Y00H9mTAGP1zcyeXXVr5MdRzZWXouUPUIxOODS2dZmKehCyh24lx/
	 YTRuHxLhC6f07/nmv0u1Drzmo+1IgsxYYkgvYEvuOozXRuwQ0WZ6tx87Vgu6CK2o1WNuR
	 ELfoyFiJn3eg3pz1kZLjq55p50LUYpYBMkkG4QRm/nN+gUI/SUgSoanvyopdRuYyWOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=md2z8OhL;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B39606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B39606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=md2z8OhL
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4FA89120A25;
	Wed, 16 Dec 2026 15:38:57 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 6BD4717;
	Wed, 16 Dec 2026 15:38:55 +0000 (UTC)
Date: Wed, 16 Dec 2026 10:38:54 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>, David Carlier
 <devnexen@gmail.com>, Kyuwon Cho <kyuwon.cho@skku.edu>
Subject: [GIT PULL] tracing: The last fixes for v7.4
Message-ID: <20261216103854.37d0b6c7@gandalf.local.home>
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
X-Rspamd-Queue-Id: 6BD4717
X-Stat-Signature: w77wttqtftkg6yy5ykqto5ecx6k66p66
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX187DiNfAV1GMdc/nXM70IK3HYSD3BsmMbg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=rB9EeDIL+jTRMpSZBFMsS/cJrC4KYujONdlZN3iTdeo=; b=md2z8OhLDyv62d6Yr13qae22aiR+Eb/eL2r/E17ZPNOyuBTg4RTDtbn4rcBaPrhAN3g5EzJKwIXEOE8Sc4PH1iIehyyZXqLLUHDmYWQPsb6gmS7MfrPaqEL71pljhpcgn8RRyHA9aFf3Xj7UI/TJGDbEyhUW2E6h0cPg50dkXOs=
X-HE-Tag: 1797435535-886903
X-HE-Meta: U2FsdGVkX1++IB3IJUXRWLoyC/ZLxGGnrIP5Koz1notrTRVQkZPZgjYYWDEDvUgr9HKOIgnldDR5NbwjMYlqRRx3dlXF/dMTZEowhVV3THj1SlQ1O2CszbQmLQNeTPos9Da+j5q9TVH3PBJXWZQQVquODg7wIY0E7Py15k8/S6mVoyWtcoqsrhYyyIyeEHakUocES9Y2npgN920vJiNjijjuZ+joHWQGPTs5b7pV8Ov6tSn6S7iqhfeIWhZTEk+80cYtdwvXT6+GwmtnkNsmWpn8QHv1qMxG1FvC2HKmAnlpC8MD2EktW3qvyVtCI9QdVgdCLmxvWBvLJTT7uti6zfwoCVF9OlgX


Linus,

tracing fixes for v7.4:

- Fix double free in event probe data failure

  When registering an "enable event" trigger to a function, the call to
  register_ftrace_function_probe() will call the probe's initialization
  method, and if it fails after that, it will call the probe's destructor
  method and return an error. Since that function can return an error before
  the initialization method is called, there's no knowing if the destructor
  was called too on error.

  The destructor method for the "event enable" trigger will free the probe
  data if it's reference count is zero. Since the caller still needs to free
  the data on error and it doesn't know if the destructor was called or not,
  initialize the reference counter to 1 to prevent the destructor from
  freeing the data. Then on success simply decrement the reference.

  Now on failure it can free the data without worrying if the destructor
  already freed it.

- Fix kexec_file_load system call trace event

  The system call trace events has code saved in the meta data to know if
  one of the system call parameters should be read from user space (to get a
  string pointer). The system call for kexec_file_load has a string for its
  4th parameter and the length of that string for its 3rd parameter.
  But since the code starts counting from zero, it needs to save the 3rd arg
  with the 2nd arg being the length (counting from zero that is).

  The current logic has an off-by-one, so fix it.


Please pull the latest trace-v7.4-rc7 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace-v7.4-rc7

Tag SHA1: 86840880dbc838bad3b0ad3e8138462250569e2a
Head SHA1: bc0a931e0dbc577a668a14e7fa02e261e81bb42a


David Carlier (1):
      tracing/syscalls: Fix the user string argument of kexec_file_load

Kyuwon Cho (1):
      tracing: Fix double free of event probe data on registration failure

----
 kernel/trace/trace_events.c   | 5 ++++-
 kernel/trace/trace_syscalls.c | 6 +++---
 2 files changed, 7 insertions(+), 4 deletions(-)
---------------------------
diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a1..de74a9da718d 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4558,6 +4558,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	data->enable = enable;
 	data->count = count;
 	data->file = file;
+	data->ref = 1;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
 	/*
@@ -4567,8 +4568,10 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	 */
 
 	/* Just return zero, not the number of enabled functions */
-	if (ret > 0)
+	if (ret > 0) {
+		data->ref--;
 		return 0;
+	}
 
 	kfree(data);
 
diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d..94ac05c8929f 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1087,10 +1087,10 @@ static void check_faultable_syscall(struct trace_event_call *call, int nr)
 		sys_data->user_arg_is_str = 1;
 		break;
 #ifdef __NR_kexec_file_load
-	/* user arg 4 with size arg at 3 as string */
+	/* user arg 3 with size arg at 2 as string */
 	case __NR_kexec_file_load:
-		sys_data->user_mask = BIT(4);
-		sys_data->user_arg_size = 3;
+		sys_data->user_mask = BIT(3);
+		sys_data->user_arg_size = 2;
 		sys_data->user_arg_is_str = 1;
 		break;
 #endif
