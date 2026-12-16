Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434043;
	b=WLjTHTzQJGgaWG0SVzLFu77O9QsW5tNmvK85i+0n/WvtHTlnmCquGbY7hAomXWing0HI
	 OGbM/Utt36/8yfanKu6q7jACkZ2x26WVI3JzQ2QZ4kdguVNFJI4+wzFbvTgJlvnSZtqYj
	 sMlHeHNjTnN74ZGoTA8aEGXirqQtF4ZNUWGLNRufzA2wc7Q/kCKJBqdZwdFg9jqP6A0CU
	 Ii5DHkr+cW4v5dPogpNDwCL7gak11w+oRbjcNRAU7xhLPELAFMApM/NEFTJ6/P4G1HDp4
	 H+CxpdrYjAXpOBf/3SyfCPDHGrlw+BF1KrAbqgWQIYkKy3j6UFgPyxNemoB57LeFOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434043;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:From:Date:Subject:To:
	 Cc:X-Envelope-From;
	bh=BFxPzZKQDVSbm75XRxs7CSA2pWwRQ+yEcluH4p8SzPA=;
	b=VO/DNtKAhrMay7BVrKssuS7mUucL7JFrCbTuoEoUdUZcoTZ3gouJSE62Gsr+1pSQNwxi
	 cF9Bs1P84cGTLemTBInfpWRIigIQ+Hut943GvxnurvBXpK1eo+00slYVYduvGHMQxrGuf
	 +1znoGpSZoNjM22EIgXA0LLDTyxu31nibX5dHYCPrbrZbxiodTbL6Ukixk84c7eDVt9SC
	 BEfm8bhn4LIRAyjZ0DZLhWok593i8aVhmCWff/9ywhi8KfJHjQ2YnKYZxvfnmf1jN7eyu
	 vdld5jL8/KoAdL5/n8+6BbcDB8rnJ1h0HEhQpktKZ5Az693LYQOfwKESyDiVEf/Vbag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=DtdHS3A8;
	arc=none smtp.remote-ip=198.54.127.153
Received: from out-2z4y-a153.jellyfish.systems (out-2z4y-a153.jellyfish.systems [198.54.127.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CDD606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CDD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=DtdHS3A8
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jqHW407xnz8sWS;
	Wed, 16 Dec 2026 15:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797434034;
	bh=BFxPzZKQDVSbm75XRxs7CSA2pWwRQ+yEcluH4p8SzPA=;
	h=From:Date:Subject:To:Cc:From;
	b=DtdHS3A8HuGmeNlz9mGuzWb8haa/oJY4IMD/hXwnvH0dE/uN51fH9uDG1VO4lcqxZ
	 zBlyqzu/bohLnsiY682F8An/pNPDWoglGTY+6HPrIWSajKXpHFXaMcJ0aYsCJux8IQ
	 9cxFIpk2f1Dn7T8GHHponTfHd14cR+HPHhotb+Sh7QiBNXE3i0RdmMJN/q1KJc43bh
	 Vc35Z7x9L2V0RXnWcYdgKWIrr1rYjLcC7VJt9iWQ9BDa/MWEFMRH2mVRcdYxqy0aqv
	 AI002lIwEQxbFHc3q+XbZfGrgYnpi/sshudY9t/PPFUFnERCVK4Agbpeg27XvOpL1q
	 7LQEimYGyiuEg==
Message-ID: <11e7c5d637ab86af2942bfbc2942a74886cc44f6.1797433998.git.hi@tychen.cc>
From: Tianyi Chen <hi@tychen.cc>
Date: Thu, 17 Dec 2026 00:13:18 +0900
Subject: [PATCH v2] docs: tracing: Explain how uprobes handle file replacement
To: Masami Hiramatsu <mhiramat@kernel.org>,
    Steven Rostedt <rostedt@goodmis.org>
Cc: hi@tychen.cc,
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-trace-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org
X-Envelope-From: hi@tychen.cc
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Renaming a byte-for-byte copy over a probed executable leaves the
listing in uprobe_events unchanged, but running the copy does not
trigger the probe. Re-enabling the event makes no difference.

Explain when the kernel looks up the pathname, why a hard link to the
original can still trigger the probe, and how to trace the replacement.

Assisted-by: LLM
Signed-off-by: Tianyi Chen <hi@tychen.cc>
---

Notes:
    v2: Explain how to trace only the replacement (Masami, Sashiko).
    
    v1: https://lore.kernel.org/r/20261214050808.2913602-1-hi@tychen.cc

 Documentation/trace/uprobetracer.rst | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/trace/uprobetracer.rst b/Documentation/trace/uprobetracer.rst
index 01f6a78..83752c9 100644
--- a/Documentation/trace/uprobetracer.rst
+++ b/Documentation/trace/uprobetracer.rst
@@ -18,6 +18,17 @@ current_tracer. Instead of that, add probe points via
 However unlike kprobe-event tracer, the uprobe event interface expects the
 user to calculate the offset of the probepoint in the object.
 
+The kernel looks up ``PATH`` when you define a probe. Uprobes match mappings
+by inode and file offset, so running the same executable through a hard
+link can also trigger the probe.
+
+If you rename a different file over ``PATH``, ``uprobe_events`` still shows
+the same pathname, but the probe applies to mappings of the old file.
+The kernel does not look up ``PATH`` again when you re-enable the event.
+To trace only the replacement, disable and remove the old event,
+then create and enable a new one at the appropriate offset in the
+new file.
+
 You can also use /sys/kernel/tracing/dynamic_events instead of
 uprobe_events. That interface will provide unified access to other
 dynamic events too.
