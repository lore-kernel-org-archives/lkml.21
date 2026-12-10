Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926284;
	b=uuqKl0b/a++HVV5lUsiRpJXCJIcktC+eFkpl2TeF/3DGPOZZOowIsmFTT8Uk+2jFsB7Z
	 N5+455LCvadGPY6SaTxK0D7Vc1mCu9jLzEtZCy0GvVkLyauVzl5Hgsb9nwsJTKVeyMJ38
	 UFsBqmPQ8cXQBtwPFZISWVeBTstazQ6hKIB5dY+WDFFvfb8m7g63oSuMY3vV46kFNdB9m
	 X7cjLXuMJop7eVsXArCfeZ2VOqkQPzWQAWyG6b2Oi+24TEtsU0hSqWYvggjbKgkL//V/a
	 EgXvWrcyvajG/+ll4f9liySYLsDFKuuEotOS2WOEMNB8Tzkt0L+57GRaGVJj0zQ4HrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xJKCBGXoX96YiGCBhSonrtYdQxKUfMu52k2KZr6lZ/k=;
	b=hs8yPQNIe6D46r7I4/X0yCFVp4vqwt37EG3z4qONu6Lp+eq6uNZXGaHp7noY9mjIe7sE
	 lWTa6Rta/pVYNPvDToWXNZbQoS6aEqbGW37Ab36afUzaxKEZT/ZGUTr/1S8bk+Aqx7wiR
	 53A4Lon36N1UmAUwrkoJe+VWZcpYV6QiSfhxBPZ2KmG5u4Dd9bOFwFuRXDr5jXOVKge9h
	 I0Quy0v7mr6eMgOWa7naebOep7SKEMOWOq8el11x5i8kpUbwjUz3sg+VyIrQ/d98mQ/kp
	 0eUXFVFIIQN4LmK3CCtudKF2J9ZPLUwBiV2sd8aTwbzmOyi9lg/XbUgvBkeZ9ZwbUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZLbLWc78;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C531B606A6A4
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C531B606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZLbLWc78
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so886905e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796926280; x=1797531080; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xJKCBGXoX96YiGCBhSonrtYdQxKUfMu52k2KZr6lZ/k=;
        b=ZLbLWc786RT8PuYHqU7IA0eQd0aK/0bH2L2iT5lm1LCEwMj38TdsxfJBpLxBBVdFL+
         Kl+Xa0IJkv0KiEM2iJQduWplp9U8y+30tgAeyP6vzHOCpWWaqBRUZg8XzuptQ54PFYic
         ygIV6T3mnnwATXaG+vQzAcH2cBgohAv/3QMLWITfan0t5KW19yHayA0/CFRwWGFMi/jd
         K/ZuzBpKt/BKB1NEl6lyGUnXVrH9NFw2omaOLSEJ1b+a0ICd0/+yujLZc0ivYEDHUarj
         Y8fT1vllBEczB0SBadaUtIdjX10IJXQ5aE6ZfnKtvdEmUUIIb0XCZLwlR6fxhojYcCVE
         kSAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926280; x=1797531080;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJKCBGXoX96YiGCBhSonrtYdQxKUfMu52k2KZr6lZ/k=;
        b=CCLWOPmz1rhokmEC1cgVeUo9fjFjHdpvWL+RyxLXN3N72FVNp2wLmhRTw7MjPkyIFx
         Zqr83qwYYv7baMA5IS4DwxX+W1oiAS+Haj3SYDSNOIKlGeKb17EOToEXt0/7uIbKWsEW
         g3xT5Wr0ueykkgFHo1PqT1xq6EyPeyFGSeLUiVejkLPTuyaIP6kuJOyz2PWRBHdwhI+0
         UZnl/YJed8ZHieUwCqoey5CZLyAqqYbjePoYhOWv9hoUOit5J0OfqqgeNrAfXxBmVA+v
         rR9c9/vjTDBefmNjTe3PXVzUrZMQKYnGFc03JdQgTV3fMdMvX4rXiqQ3b2C9r+oVbJC3
         X7wA==
X-Forwarded-Encrypted: i=1; AL+hErFzJwPlZYPm9AP4SbK3Jv8oxlt07trxuiU5CNdibwBSoWIMuCdLylrkPb+4I8NyA7XRC17zTv6sil/IOhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b4yKTVwBN5HAEVv+c7dbTW+1qLgqwEnSAi3CIN/BxXnSQsDFV
	U0N9DRSTnJnolgzMeLIlbPiZoc9WuytROaD4v0uhZIq3iK2Foqi4K77iU6+Cs+ZpIWHAC9b0VzT
	uVvnH9l9pBjSD1HvIPy+27g==
X-Received: from wmbil48.prod.google.com ([2002:a05:600c:a5b0:b0:4bc:22d4:4c97])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:106:b0:4bb:e1df:7a8c with SMTP id 5b1f17b1804b1-4bc27a0d9e6mr1934075e9.8.1796926280029;
 Thu, 10 Dec 2026 10:11:20 -0800 (PST)
Date: Thu, 10 Dec 2026 18:05:42 +0000
In-Reply-To: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210180542.276431-5-vdonnefort@google.com>
Subject: [PATCH v3 4/4] Documentation/rv: Add tracing:rb_head monitor documentation
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Document the tracing RV monitor container and the rb_head automaton for
the tracing ring buffer.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 Documentation/trace/rv/index.rst           |   1 +
 Documentation/trace/rv/monitor_tracing.rst | 108 +++++++++++++++++++++
 kernel/trace/rv/monitors/rb_head/Kconfig   |   2 +-
 3 files changed, 110 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/trace/rv/monitor_tracing.rst

diff --git a/Documentation/trace/rv/index.rst b/Documentation/trace/rv/index.rst
index 29769f06bb0f..6b334a06d6cc 100644
--- a/Documentation/trace/rv/index.rst
+++ b/Documentation/trace/rv/index.rst
@@ -18,3 +18,4 @@ Runtime Verification
    monitor_rtapp.rst
    monitor_stall.rst
    monitor_deadline.rst
+   monitor_tracing.rst
diff --git a/Documentation/trace/rv/monitor_tracing.rst b/Documentation/trace/rv/monitor_tracing.rst
new file mode 100644
index 000000000000..88f8bdc49c06
--- /dev/null
+++ b/Documentation/trace/rv/monitor_tracing.rst
@@ -0,0 +1,108 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Tracing monitors
+================
+
+- Name: tracing
+- Type: container for multiple monitors
+- Author: Vincent Donnefort <vdonnefort@google.com>
+
+Description
+-----------
+
+The tracing monitor is a set of specifications to verify internal invariants
+of the tracing subsystem.
+
+Specifications
+--------------
+
+Monitor rb_head
+~~~~~~~~~~~~~~~
+
+The ``rb_head`` per-CPU hybrid automaton verifies ring-buffer head page flag
+transitions in ``rb_handle_head_page()``.
+
+When a writer moves the head page in overwrite mode, it transitions the head
+link from ``RB_PAGE_HEAD`` to ``RB_PAGE_UPDATE``, marks the new head link with
+``RB_PAGE_HEAD_UPDATE`` (keeping concurrent readers spinning), clears the old
+``RB_PAGE_UPDATE`` link to ``RB_PAGE_NORMAL``, and finally converts the
+remaining ``RB_PAGE_HEAD_UPDATE`` link back to ``RB_PAGE_HEAD`` once the outer
+writer exits ``rb_handle_head_page()``.
+
+Each state transition corresponds to a single link modification in
+``rb_head_page_set()``. The ``update_head_update`` state represents the
+intermediate phase where the ring buffer contains at least one
+``RB_PAGE_UPDATE`` link and at least one ``RB_PAGE_HEAD_UPDATE`` link. Only
+the outer writer can transition the monitor back to the stable ``head``
+state::
+
+                                              |
+                                              v
+                                   #======================#
+   +------------------------------>H         head         H
+   |                               #======================#
+   |                                          | set_update
+   |                                          | (base=c; u=1, h=0)
+   |                                          v
+   |                               +----------------------+
+   |            +----------------->|        update        |
+   |            |                  +----------------------+
+   |            ^                             | set_head_update
+   |            | set_update_nested           | (c >= base; h++)
+   |            | (c > base && h >= 1;        v
+   |            |  u++, h--)       +----------------------+
+   |            +------------------|  update_head_update  |---+
+   |            |                  +----------------------+   |
+   |            |                             |     ^         | *
+   |            |                             |     +---------+
+   | set_head   |                             |
+   | (c == base,|                             | clear_last_update
+   |  u == 0,   |                             | (c >= base, u == 1,
+   |  h == 1;   ^                             |  h == 1; u--)
+   |  h--)      |                             v
+   |            |                  +----------------------+
+   |            +------------------|     head_update      |
+   |                               +----------------------+
+   |                                          |
+   +------------------------------------------+
+
+  * update_head_update self-loop (all require c >= base):
+    - set_head_update   (h++)
+    - clear_head_update (h > 1; h--)
+    - clear_update      (u > 0; u--)
+
+Environment variables tracked per CPU:
+
+- ``committing`` (``c``): current ``cpu_buffer->committing`` nesting depth.
+- ``base_committing`` (``base``): outer writer's ``committing`` depth, latched
+  on ``head`` -> ``update``.
+- ``nr_update`` (``u``): number of live ``RB_PAGE_UPDATE`` links.
+- ``nr_head_update`` (``h``): number of live ``RB_PAGE_HEAD_UPDATE`` links.
+
+Events and corresponding flag transitions:
+
+- ``set_update``: ``RB_PAGE_HEAD`` -> ``RB_PAGE_UPDATE`` (outer writer starts
+  moving the head).
+- ``set_update_nested``: ``RB_PAGE_HEAD_UPDATE`` -> ``RB_PAGE_UPDATE`` (nested
+  writer interrupts an in-progress update and moves the head further).
+- ``set_head_update``: ``RB_PAGE_NORMAL`` -> ``RB_PAGE_HEAD_UPDATE`` (install
+  a new head link while keeping readers spinning).
+- ``clear_head_update``: ``RB_PAGE_HEAD_UPDATE`` -> ``RB_PAGE_NORMAL`` (revert
+  a stale ``RB_PAGE_HEAD_UPDATE`` link after interrupts moved ``tail_page``
+  past ``next_page``).
+- ``clear_update``: ``RB_PAGE_UPDATE`` -> ``RB_PAGE_NORMAL`` (clear an
+  ``RB_PAGE_UPDATE`` link while other ``RB_PAGE_UPDATE`` or extra
+  ``RB_PAGE_HEAD_UPDATE`` links remain).
+- ``clear_last_update``: ``RB_PAGE_UPDATE`` -> ``RB_PAGE_NORMAL`` when
+  ``nr_update == 1`` and ``nr_head_update == 1`` (all ``RB_PAGE_UPDATE`` links
+  are now cleared, leaving a single ``RB_PAGE_HEAD_UPDATE`` link).
+- ``set_head``: ``RB_PAGE_HEAD_UPDATE`` -> ``RB_PAGE_HEAD`` (outer writer
+  releases readers and returns the monitor to ``head``).
+
+Because the monitor state is per-CPU, switching between different ring-buffer
+instances on the same CPU resets the monitor to re-sync at the next
+``RB_PAGE_HEAD``. Likewise, if a transition cannot be paired with the
+tracepoint (due to an NMI, recursive tracing, or an RCU extended quiescent
+state), the reset is deferred to the next observed update.
+
+Graphviz Dot file in ``tools/verification/models/tracing/rb_head.dot``.
diff --git a/kernel/trace/rv/monitors/rb_head/Kconfig b/kernel/trace/rv/monitors/rb_head/Kconfig
index 0b11dde9df2f..7a8c1b802831 100644
--- a/kernel/trace/rv/monitors/rb_head/Kconfig
+++ b/kernel/trace/rv/monitors/rb_head/Kconfig
@@ -13,4 +13,4 @@ config RV_MON_RB_HEAD
 	  This monitor is part of the tracing monitors collection.
 
 	  For further information, see:
-	    Documentation/trace/rv/runtime-verification.rst
+	    Documentation/trace/rv/monitor_tracing.rst
-- 
2.56.1.987.g2ec0ab4260-goog

