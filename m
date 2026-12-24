Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119338;
	b=ChYJnQCQCC6qnOkCLOArHPBXe7JN1P5lLIDmQDTianYaMMX3/JNRBjoFHUjp+50/V2i0
	 nqN1tHv4p8cP1/5Cd2YrNnBVxBz4O5hFy9qkc5YIvjYvzaXmqFXxHCpbghj6V4K106XdU
	 cfrt0t+/HYgu6bVItR32bYHsi2KhzPsJZws4d2K6/OJySuWI+GilcDOpHEWXy4KCuhU+Z
	 9BogJ6ciSr5/UOU/sX8fJ8jpBQ+uVGAQVnCW2LDP3FH2Tcm4q/UxR47wvlKXxukZ4gdSa
	 6jLEX6k7OZA5AkD6J3+p9z4iefUXOsxq+5zRxeyLQjNhdpM+1wG6AcMtJuH0kMUeBCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CzUoR0DU3oOuIWVldJ3dC4xKiXZOfd/ggUBlw9Pojms=;
	b=tdSWUAR3GKcKVfZdgAPCskZr3UWHC3CJUD4sbF7tlUwEdsIcMEoBngP522o90oTzD6Fa
	 ijhDSRb1IA4oL/tp6Gv3hQuJgZD4xMjZAxjuJtJhWU4PpQlYnqz9TEIeT7DKztmNgyc43
	 XBuoeV0YeBjxY4uYxYHB0/6gQCUyy5Iq/n6CdNBEw4Wao+sY+la6i7bYG9dGFSn1VSba6
	 brUGCN/VKp9Zzf5U+WSG6V0w9y+DlzoPOfwxFESs6oM7eZ/TTNsm6OntRRWAvtD8Q5QBA
	 g5Fc87LWSsSeU01ReRnRtrvejeD2M1mkuhQw97dOFVeSDsTzH7VYj3TMfW7cOSDnuuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojpdZ8EN;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6826D606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6826D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojpdZ8EN
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so3207531c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119337; x=1798724137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzUoR0DU3oOuIWVldJ3dC4xKiXZOfd/ggUBlw9Pojms=;
        b=ojpdZ8ENcCeGhLK+T734WDtobeMoK/0eeiyHE7o3lRKeR5XJGst3q+HJlWpOf/v/db
         h26CLvxZcmQw9bPxTmYPXl4B/RQojH1Q7YLJzZRrfqtSYeQ2n18toMGbSwBjZYAxNEaj
         tgN1EUrvf9KyMVygTAm1md5VzXTqcrKdx8oV64/OmVMX3dFShEEnb4hCLyDfhXojVdEU
         JayvBUoBdPLvwSab6lqHsJW1y1IAu2f8d6RSRBwJp1ykoryqKnDxvzpXytFuxYFkvg9o
         8CQxz8ZDctMXqkCiFZOFiVq4QqAxLJx9Et2Ry9wcPJs49sO3ipZIYVApdBbLWw5YHAt+
         G9ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119337; x=1798724137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzUoR0DU3oOuIWVldJ3dC4xKiXZOfd/ggUBlw9Pojms=;
        b=vC5zZ84pzlyRUjALO2N0szTbGHhuR4ufn5TXOjx4iDKeDFmULtXkwjMo6iJoWsvXs/
         1p1TtHL3WmUbuN67uqdnafH3mj8841sJ6ZJRDzaO28PO7gulnBv94IEeZ/QsDtGwcZUI
         7LiP+fY+8juQR5RqgbA9flLjAzZt+RWceGed64nDG/dAaVFGR+fAoYY+ohZ8188RbgBS
         GoEDzyDjsJmi1/xb+Zjq0segFgi2yqvY8+IW6GbRan+Zpp+ohXTJV6mLbcRVBK25B4bP
         yDvRAsbAVSTWgCmAggTMzXmJe4QfyjwQizpBlis1cMFGr2KFN4PomvAeXLGLsZPHFeNv
         cs8w==
X-Forwarded-Encrypted: i=1; AL+hErEnFQZH2mMPvIijKHnQaDvQU2BBUU2bWgHjauy0E7Ub/G7LhLosiBxKZmLSdg4m+pIXfPvg8uELg7fAgoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMoPLKfrYgcWCE9hTkP+JJ3BauxWwyE4t7eBeE1RhAfF6YClne
	sXx/1OWHHkFzM2sHfN/5XylpN2P/gE3wcvmKgd0dfGoRDT7e1ngswHKz
X-Gm-Gg: AZFdTZfaoGye592j/7Mhf0U0gTbrtUALj31e2B9T5P9pt7vqShtTwADUNCkh8cq4BUi
	+j6wCO+UtcKNccUkXeqbm+/XHlYIdPxuPvGd9IozlQ5uXMdLBAfgRXOyO0BXtYeAfN9oPjf52IV
	SlSbJY04itmFGngZrDk3H1tGZF7oZKjC/OISmw75RJdKwbUAicKf2uGXaPeD61DKFFsPOFHGoH9
	pN2gThAL3vFYco9fcFr7y/kfKqES6KTS7HJBiygzxBsvYcD1BpXXFrGpz5IwMD4y+StYYK3/Tg/
	WboquQBD40bfXwVTLPHebWsTOlhMsrIUNjw9NM+2TvePwzRrZgvcxmwKSYTgGami9tBqeoVvRgy
	HOzcYbQkTicOuwlY2Xqg86TDWoZN/nNNrmcXrpiKgEdwt61w7viIBfWNLQG5eAEqQFVwIYFa8D8
	KiL0EEYXE0rZdmmxjWvoIwWnx6/vVcXIh2yNrljwypxyOns9cwVDjgx+Ltss2p6ysV2VjKy59ve
	xiz4pYXi/6ZOzpuBV7V5jupPUm5pO2/l9XsPlNj6wGtggRp3Da6jFEqD0Lw+cTK01SSHREhzTdn
	wvvJidEpx8y9pAIXFiueh7WlFGLYKF0p6FpZu9QFqdJXnSODDqmwupAEmMx/TmoKCdc=
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr7318971c88.1.1798119337267;
        Thu, 24 Dec 2026 05:35:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm48603738c88.12.2026.12.24.05.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:35:36 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] selftests/ftrace: Add test for kprobe event on module init function
Date: Thu, 24 Dec 2026 20:35:29 +0700
Message-Id: <20261224133530.1386156-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Add a test that defines a kprobe event on an __init function of a
module while the module is not loaded, then loads the module and checks
that the event is recorded. It uses trace_event_init() of the
trace-events-sample module, like the other module tests.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../test.d/kprobe/kprobe_module_init.tc       | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc

diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc
new file mode 100644
index 000000000000..f0513227cce0
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc
@@ -0,0 +1,35 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: Kprobe dynamic event - probing module init function
+# requires: kprobe_events
+
+rmmod trace-events-sample ||:
+if ! modprobe trace-events-sample ; then
+  echo "No trace-events sample module - please make CONFIG_SAMPLE_TRACE_EVENTS=m"
+  exit_unresolved;
+fi
+if ! rmmod trace-events-sample ; then
+  echo "Failed to unload module - please enable CONFIG_MODULE_UNLOAD"
+  exit_unresolved;
+fi
+
+MOD=trace_events_sample
+FUNC=trace_event_init
+
+:;: "Add an event on a module init function while the module is not loaded" ;:
+
+echo "p:event0 $MOD:$FUNC" > kprobe_events
+test -d events/kprobes/event0 || exit_failure
+echo 1 > events/kprobes/event0/enable
+clear_trace
+
+:;: "Load the module, which means the init function should be recorded" ;:
+
+modprobe trace-events-sample
+grep "event0:" trace || exit_failure
+
+:;: "Remove the module and check the event is not locked" ;:
+
+rmmod trace-events-sample
+echo 0 > events/kprobes/event0/enable
+echo "-:kprobes/event0" >> kprobe_events
-- 
2.25.1

