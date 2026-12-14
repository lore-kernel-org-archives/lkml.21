Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224925;
	b=oHajiUqRjEoeduY7i/LpvXTOj/piIvC4HpiHYXoOWFkddtVISy32XYoU9XebjGlZ6oPt
	 hNHO/otS81f2AuCkKAqdaGjn3xVd02Ham6CNvLA5zcM6RWWxDOMx3NvG425yeEnQgrz2V
	 niofnX2nXMldQPgVxDU2yFSnezxNvR5hgouTGDyS9H33iVeUwxrGDAg/RQewm1AHnYyLy
	 qbeWE/uhLtO8jF5F2MiLqcAGg7/es/KYUnpYrhgu80EFaQLBKjzR5QcbR7rcNPPwnrjRj
	 Bu80ImnHHGiJonmJaCT/dAnI9Hp9T6zrcPoBH3AH6K8apTLcX7MFwI4g7USM5JTkg9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224925;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=Ap4JbjBB9Ag/18uVvmschPJSNobrBQoYI3AcOwBpG9c=;
	b=NHDnMDUE+3oree4uAc3MCItPe5bTY5M1EpyLh6erHg8QDInZZ96iutNiIRllKlaMBXC+
	 t9cr5uqDUw/dsU+9KJ8J1AyxboKuzPf1tk11E0bHEHkyedwi4ZPaHVBjlwL31C6mxSx1I
	 EWC8Jy2Gkvplj4BD3H6JuX8JAbROsqGGao570PA/tZ6lC0W4DK8zExAMLTohnEc7aCA1i
	 ErQJJnl0LopfL/AR5LlgH6lKOitE+TEmC2RITFqwGt+uBZyIcSMWWwQkH3j3Sl9WcC5Tc
	 W4Byn5cJbbdfhpy+LxCLyE/3mC2e+esgPiC6rhP9dgMTZxwqeJzgHzmyu4yd5Gn1VEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=gNzogWCh;
	arc=none smtp.remote-ip=198.54.127.154
Received: from out-2z4y-a154.jellyfish.systems (out-2z4y-a154.jellyfish.systems [198.54.127.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11066606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11066606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=gNzogWCh
Received: from fedora (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jnp9C4n25z8sWP;
	Mon, 14 Dec 2026 05:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797224898;
	bh=Ap4JbjBB9Ag/18uVvmschPJSNobrBQoYI3AcOwBpG9c=;
	h=From:To:Cc:Subject:Date:From;
	b=gNzogWCh3p5vwY78iaP+PSBsy9EpyWMWLoH52E2uNuHgCwbCsGuxaNi2wTJSuCH1G
	 0Fv+J9Den8Nd0PiyNnlRdReFqoIThXpHy+67f/kQbKmfjucJNlxYWM8HmFFlMZ1Ud3
	 UQm/KBrgFB9onywFxe0xSpSdmvw7DDIzHjtqn/LhzX5cTaMUvN4at5IAUZayRUGiZE
	 JF2cEqlCOobtraEb0wVcarTjnMMUn48el5qZOC0h3VS6oQZnTEtDKqIWiWjld/ntzT
	 LDaAvy+lr8gyiyZUQIRQxwpKQxb/kdseYOOSo/ARfruCRjy3K3AjKWw0N9dAat4sJg
	 +gGj7bmB8SYJQ==
From: Tianyi Chen <hi@tychen.cc>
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
Subject: [PATCH] docs: tracing: Explain how uprobes handle file replacement
Date: Mon, 14 Dec 2026 14:08:08 +0900
Message-ID: <20261214050808.2913602-1-hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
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
X-Envelope-From: hi@tychen.cc

Renaming a byte-for-byte copy over a probed executable leaves the
listing in uprobe_events unchanged, but running the copy does not
trigger the probe. Re-enabling the event makes no difference.

Explain when the kernel looks up the pathname, why a hard link to the
original can still trigger the probe, and how to trace the replacement.

Assisted-by: LLM
Signed-off-by: Tianyi Chen <hi@tychen.cc>
---

Notes:
    On 7.3.8 and a 7.4-rc5 build, re-enabling the event kept tracing
    the old file. Recreating it picked up the replacement.

 Documentation/trace/uprobetracer.rst | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/trace/uprobetracer.rst b/Documentation/trace/uprobetracer.rst
index 01f6a78..b4ccd68 100644
--- a/Documentation/trace/uprobetracer.rst
+++ b/Documentation/trace/uprobetracer.rst
@@ -18,6 +18,16 @@ current_tracer. Instead of that, add probe points via
 However unlike kprobe-event tracer, the uprobe event interface expects the
 user to calculate the offset of the probepoint in the object.
 
+The kernel looks up ``PATH`` when you define a probe. Uprobes match mappings
+by inode and file offset, so running the same executable through a hard
+link can also trigger the probe.
+
+If you rename a different file over ``PATH``, ``uprobe_events`` still shows
+the same pathname, but the probe applies to mappings of the old file.
+The kernel does not look up ``PATH`` again when you re-enable the event.
+To trace the replacement, define a new probe at the appropriate offset
+in the new file.
+
 You can also use /sys/kernel/tracing/dynamic_events instead of
 uprobe_events. That interface will provide unified access to other
 dynamic events too.
