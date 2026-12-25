Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183578;
	b=2rIc75rkED7ktTQNhoo8CBFltp5i8T8yk2go1Kk9BOwZnXrK7Y12zC4mcqMpI80EZg4P
	 DeJAIaFX+z6MsJ+jWRSJtP68CrVDUa7QM0WkVzsXDiqi3K5Rk3bn3C1rcWCsbB0NBd5dj
	 JhW8IlqD7w2z0nluhkwWhDq/TvXycxQYPVNv4d3cYnf1/odnCyQUtvg2J0qaCyY8qbsVB
	 kRxl5CeXFqJD03Fr+q4Trcn/EOT22sM+q6kfN2HlNp5+KawTTMqcQziNf3s7XwIZhM7MZ
	 P7foeLHB1nypLupxBdXs/69Qk3OLnCIOy1b37VJhEX1fYn+hqJeS9rZpLzD6nMbpJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9MmVXkmF1X8jEKGz3dkU1mSwuaX71kHJi54L4D/+MBs=;
	b=n+f0tvYPU5ARzKHuHKnRf8qpj6ucMx4fMqqsQXGmEkImsDMVM8T803Ww6loJwGbjEA2y
	 2DkdnqU7AikXySKiDZm//9URhzAB4HSL+mCSXFFQTzeRphZZxfG1gmTSnLE+CBOh9Y9m1
	 PAKxOhVMerMoiU6otZzhqd36U4fowcWr9wkPN4pPPqjYsVR8JcqsOPrdBdEK3VglK6ZE8
	 BqoqQMEnT294nGSHIEvgz/avxh+KBCTGS/Vab7EsULP0xHLFnF1SnF6tJ376VYmPnaSjt
	 klziaJX22aDDxwPo0ZL4dS2kAHapS5qTuSzIb9HzWGCzkjUqTEROHat4GHW1gInQovQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSUPOY9e;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B365C606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B365C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSUPOY9e
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso6911184eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183577; x=1798788377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MmVXkmF1X8jEKGz3dkU1mSwuaX71kHJi54L4D/+MBs=;
        b=xSUPOY9erkiCXE8+BnW3PvYSvK8Fyq+evzeukfxRzMGn4vxKq5dzF1AwKXkOeXBz0n
         nl4A0+lgJ2Z08iXKcXKXEU85zRpLnpw6Ze2lBVSgNEwaFEcPvuff6bAvm/xbezLblzgw
         NSnOtwdr2jFTH/VMOkRn97mcssBaXoRW7NEtQzC6RLH4H/94LBQswVVQCsMuhH13e6hL
         O/Bmzkd2FDuU0nHeh9f47az7BQpd4CykjtF45EXR6mgwpbDSC2lK0Bw++6UCD4iV+WdY
         R36BhT6jtvag3ameUZaFeog9bE6x5vuL4Lv/AjGwkg43VBq63Y2AAjoVGAqyxFXalnoG
         Z8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183577; x=1798788377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MmVXkmF1X8jEKGz3dkU1mSwuaX71kHJi54L4D/+MBs=;
        b=dxU0EALNvtPSL/m434xw6uuOwMy5sAQmMt9cPGJm3XvxcmZpx7Y076bgXhyO7i96np
         TDGyTG3dVqN+t93ov0nRSYkkCFmc18WxpbIpGIcNHHsq2oj5jbZze8v8l5Hp3hjAOssu
         LAN88aBRzpeLLvIP4+i/5AxOsUHBzcPaK174OZW+7a1gz/tO99y7CcGSb1+LdXeL8TDu
         CMFb8Cb/vfPF5hYwsiv24qhZIo85daPjxuyjo72gDIJ8VLJgHJZBnmvz8ooUwtsuGGeK
         O4Gpj14E1iFnwEarGmN6GXZ6Pu2VfLebnm40/NTCt7uUV63znZ3H32L6vaSbu9WeT4P4
         QREg==
X-Forwarded-Encrypted: i=1; AL+hErF6o8783XnE0daQzQ6emf9SLCUud51SPaUeHmS2E+L9C0EB66QnwTC2TWXuYkv0jwXncZmqcv3NeFJ1oFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3sn0SWr+VyhFU1dKHubRgwgVvvnTRRxeXV8RfSHP+2/51zc5u
	B7zpAgCw+h/TYhWPXEI4L4QJ1fxuAnVJ2Gpz2Fmf3Q4cUaAv31WQFD2HiReA+g==
X-Gm-Gg: AZFdTZfA+oBn86FkhVSqxU3bkxQEJ2aZcDdoNhNhs8MUd/3pwr8Djf4w0R31lp3s5m2
	d+jrg+UIjAGWyI08Msvbf6+rpqWzGubeGV8EigP/Gzh6jTE1xQb6c7R9sW3Gn7y97x5h1N8TjV8
	AQuTS0pR/XOt/KXMB9IQPdTi5ir6HTgebyRLS9+zH3cUxf0LawjgX+eKseS44hn3/zklp+8pMju
	iGyWmBG1g8EQI+MuwZZyvBKlDok+zzLgqG/pKC2KGqVt9JZdpLTIbd7AXxcqJJ30uwgLtOYsFtQ
	85nFmSPzHgQxOC3dQ4pqTyP8TBCVFjvoPtwzgjioQ+XNgGXroBTbbcu9ssEjeK6Sq0SST9XQMH7
	fsCIl5c8rfKSY0HBr6QyCq+2ro7uPEf2jJHmovp15hxW+dNG7IWdbU+cdi9Vs/qOVTfoCnTJT7k
	x48w2VfnWQJRHiAN7jopLJhEX9tnw5nqUfMQgq5FS7k331Wa9kFB1EZqkSU96wMtqcLX1lJc98g
	HJDrRG0qVB3unY9+tjnhHtw06GsBzes+lLhwXaETfM/a3IocQ28CVuqUs0ZzaZ1qf2796uOQxZj
	zxYjEzhA4Nux6NXPiFawZD3oHJAKCSbCmKMcZr3UKIBQLQ==
X-Received: by 2002:a05:701b:4594:10b0:1a6:53cc:7454 with SMTP id a92af1059eb24-1c9b94dfe3cmr9488498c88.27.1798183576662;
        Thu, 24 Dec 2026 23:26:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm64490575c88.11.2026.12.24.23.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:26:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] selftests/ftrace: Test kprobe event on module init function
Date: Fri, 25 Dec 2026 14:26:09 +0700
Message-Id: <20261225072610.243810-1-congnt264@gmail.com>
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

Extend kprobe_module.tc to also define a kprobe event on
trace_printk_init() (an __init function) while trace-printk is
unloaded, enable it, reload the module, and check that the event is
recorded. Also add an EXIT trap so a failure does not leave
trace-printk loaded.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Fold the module __init test into existing kprobe_module.tc using
  trace_printk_init() instead of adding a separate test file (Sashiko).
- Use exit_fail instead of exit_failure and add an EXIT trap to unload
  trace-printk on failure (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261224133530.1386156-1-congnt264@gmail.com

 .../selftests/ftrace/test.d/kprobe/kprobe_module.tc   | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc
index 4b32e1b9a8d3..75a86563fdec 100644
--- a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc
@@ -9,6 +9,7 @@ if ! modprobe trace-printk ; then
 m"
   exit_unresolved;
 fi
+trap 'rmmod trace-printk >/dev/null 2>&1 ||:' EXIT
 
 MOD=trace_printk
 FUNC=trace_printk_irq_work
@@ -45,14 +46,22 @@ test -d events/kprobes1/event1
 :;: "Check posibility to defining events on unloaded module";:
 echo "p:event2 $MOD:$FUNC" >> kprobe_events
 
+:;: "Add an event on a module init function while the module is not loaded" ;:
+echo "p:event3 $MOD:trace_printk_init" >> kprobe_events
+test -d events/kprobes/event3 || exit_fail
+
 :;: "Target is gone, but we can prepare for next time";:
 echo 1 > events/kprobes1/event1/enable
+echo 1 > events/kprobes/event3/enable
 
-:;: "Load module again, which means the event1 should be recorded";:
+:;: "Load module again, which means the event1 and event3 should be recorded";:
 modprobe trace-printk
 grep "event1:" trace
+grep "event3:" trace || exit_fail
 
 :;: "Remove the module again and check the event is not locked"
 rmmod trace-printk
 echo 0 > events/kprobes1/event1/enable
 echo "-:kprobes1/event1" >> kprobe_events
+echo 0 > events/kprobes/event3/enable
+echo "-:kprobes/event3" >> kprobe_events
-- 
2.25.1

