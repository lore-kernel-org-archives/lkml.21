Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324436;
	b=xx7jDQn0tLAXOU/kJzhqDNGgVBbouskVu+mmbMZ3AYYjXxLfxyJgmeLn+65QfR4BbecR
	 Vvz0AxlUT2Pjt7W0hxMdDyVO5NKUvapdkhkQkMZlRbpn0/prYmJYt3+//NxRxpVoOwU5B
	 WQ4g3gfnf9WZS/rgC5Uouc6wgfvn4tbtbl1zVHK4I48NNHedbwzV7La2TfSz6kxZ+x8RH
	 yNO8LnlIpK1wxUjcRp0ZU4M8306ZHbSvh1+Y/nctsBNJd/8dmtdEyxefDZXXfU6Uaovy8
	 z1VThRoBzpqmciyfRrSKRSVEDDGuTP4UeRM+StL69ldycpZoi/1/Tjy/zJNMTX1iVZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ucTQWaiUGxzddP5WHqB8NXrG7q8j2qsS+1OlaDUFy2w=;
	b=20GNuy7ue7mWXVFF+1ifGWvHRkpcAxEFaz+0DScDLT6b5QrLWu6r3NKUiwcqjp50FO3b
	 3wPtMcQn570mV7eUf+3YF7bTBn+DXWYB7EjxHxyjogdjndrcftFu8upt+gCA4ZrS1cJLF
	 CxQa2gsBf/XIl0fYYFiBq8do/30W+FXJuZp4+9PqAvJ7EuHFmsVOogvHUm942LRbT0iFT
	 u2RkcVLixmSO22y4f6yWuM7RB7xnXMbo/ngFsxwlJCtI04rbJTyDt55DujtXf6t3vSsOD
	 92RlS1e/VFVu0EvCK/tjUvUSoWPbPCUQNN1WaNSzM24TC7edOAMlsP6AiOBtsrsZkfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DQoA2WaA;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51052606A681
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51052606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DQoA2WaA
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so124925f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324435; x=1796929235; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ucTQWaiUGxzddP5WHqB8NXrG7q8j2qsS+1OlaDUFy2w=;
        b=DQoA2WaAyMKtRbip1RicqD7skqvem80BhvQ+2Wp43lXJQVpUmhOK+Hv5GjcdoV4i4y
         dL6oOpp12Nsmid9M+xtoNoYmpfEnnzRhXHInDU50z02N810EeaWdMxFUlZIT6hUTRGX1
         brB2kSACwIWPyFWhPKJLuF0GEH3AJZBa1dq25Bx/TsmW8QsIyh/uJY9/w5zjELlwLh+O
         670yMwn789yhuAGIqxUf11K4QyLWh2P9Josj4JxRiINn/AY/YExE8AoR9Ahgf1Jh66nn
         59oCsUtnYMAz11TSc50UVcBBcdqtsMhJiNxUWimpYx2JnTcwDQRJb64xlpRoeEG4mAUw
         +Mqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324435; x=1796929235;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ucTQWaiUGxzddP5WHqB8NXrG7q8j2qsS+1OlaDUFy2w=;
        b=Cw33bGA76QFwByQqQZUo56IbmLlhpVHNs/QajVy6wx1NFfhwQ6pBHR6rIlNyJrmE2B
         Wq4S6ZeNtaCJVqkErKDn/YPlO45F5IoZwrkxN2ZHtMJjs6sJy3L/U3VPVKMNEygiZXp7
         1r02T3J2xToqdDOoRJsvMUnsQ1nnEVHAZXtdSZoSGHjK16L1/ZUZwnjIRYJ5gX+CqeCa
         IUWTCzA95fy8RtOobEMGv6PzDfPgt5nAZTxj7zXVoAx1lK+hQmAz2Tl2Vw4AtOerebkr
         7HesU60yMGXKjsgN98Da6jwEBogRNxWYQUxVt/1LR0aGEdboRtbrgH64mcrg5DZ/XsQ7
         h/GQ==
X-Forwarded-Encrypted: i=1; AL+hErGJy8gV7TY9nOufjd01t2lkXTJMbc9gZ5BPreNm8EHta0eTO3MP6sQgWsdTugK7uyeguuAZYWLyY2PedFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wQDz2vHcfcVPTscK1NmpkEkoXSYqWw1trbEIh0v5FzHCym1BV
	JkkRRCfFLgWVRdUEOjYv7D0BBFlwjCltoeVmsrQEinOjW6yFrDQOq1/B3IppRESm3qzFyEuEnyH
	1zo4uDGIExWON0HXYiqKzDw==
X-Received: from wrn5.prod.google.com ([2002:a05:6000:2b85:b0:4b8:7c3f:5b3])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4009:b0:4ab:7c3:101 with SMTP id ffacd0b85a97d-4abb514617emr88750808f8f.22.1796324434575;
 Thu, 03 Dec 2026 11:00:34 -0800 (PST)
Date: Thu,  3 Dec 2026 19:00:06 +0000
In-Reply-To: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-19-vdonnefort@google.com>
Subject: [PATCH v10 18/19] Documentation: tracing/remotes: Add detailed
 tracefs layout
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a description for each tracefs file available in a trace remote
instance.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 Documentation/trace/remotes.rst | 66 +++++++++++++++++++++++++++++++--
 1 file changed, 62 insertions(+), 4 deletions(-)

diff --git a/Documentation/trace/remotes.rst b/Documentation/trace/remotes.rst
index 1f9d764f69aa..b02ebed4a03f 100644
--- a/Documentation/trace/remotes.rst
+++ b/Documentation/trace/remotes.rst
@@ -19,8 +19,8 @@ for which the host kernel can see and expose to user space.
 
 Register a remote
 =================
-A remote must provide a set of callbacks `struct trace_remote_callbacks` whom
-description can be found below. Those callbacks allows Tracefs to enable and
+A remote must provide a set of callbacks `struct trace_remote_callbacks` whose
+description can be found below. Those callbacks allow Tracefs to enable and
 disable tracing and events, to load and unload a tracing buffer (a set of
 ring-buffers) and to swap a reader page with the head page, which enables
 consuming reading.
@@ -28,8 +28,66 @@ consuming reading.
 .. kernel-doc:: include/linux/trace_remote.h
 
 Once registered, an instance will appear for this remote in the Tracefs
-directory **remotes/**. Buffers can then be read using the usual Tracefs files
-**trace_pipe** and **trace**.
+directory **remotes/**. The files within this directory allow configuring
+and reading the remote buffer (see `The File System` below).
+
+The File System
+===============
+A remote tracing instance is represented by a directory in Tracefs under
+**remotes/**. The layout and files within it are very similar to standard ftrace
+instances. Inside the remote directory, the following files and directories are
+available:
+
+  tracing_on
+	This file allows enabling or disabling the remote tracing.
+
+  buffer_size_kb
+	This file displays and allows changing the size of the per-CPU ring
+	buffers used by the remote. It also shows if the buffer is **loaded** or
+	**unloaded**. To change the size, the remote buffers must be unloaded
+	first. Remote buffers are automatically unloaded when **tracing_on** is
+	off, no one is reading the buffer (either by accessing **trace_pipe** or
+	when **dmesg** is on) and no events remain in the buffer.
+
+  trace
+	Display the human-readable content of the remote buffers. Reading this
+	file is non-consuming. Writing to this file clears the ring buffers.
+
+  trace_pipe
+	Similar to **trace** but reading it consumes the events from the ring
+	buffers (consuming read). It blocks if there are no new events.
+
+  dmesg
+	When enabled, all events from the remote are redirected to the kernel
+	dmesg. This is similar to the **tp_printk** option for in-kernel events.
+	It counts as a reader of the remote buffers and prevents unloading.
+
+  dump_on_panic
+	When enabled, the remote tracing buffer is dumped to the console when a
+	kernel panic occurs.
+
+  poll_ms
+	Modifies the polling interval for the trace_remote.
+
+  per_cpu/
+	This directory contains subdirectories for each possible CPU (e.g.,
+	**cpu0/**, **cpu1/** ...)
+
+  per_cpu/cpuX/trace
+	This is similar to the **trace** file, but it will only display the data
+	specific for the CPU. If written to, it only clears the specific CPU
+	buffer.
+
+  per_cpu/cpuX/trace_pipe
+	This is similar to the **trace_pipe** file, and is a consuming read, but
+	it will only display (and consume) the data specific to the CPU.
+
+  events/
+	This directory contains remote events that can be enabled or disabled.
+
+  events/enable
+	Allows enabling or disabling all the remote events.
+
 
 Declare a remote event
 ======================
-- 
2.56.1.915.g69d5ec7298-goog

