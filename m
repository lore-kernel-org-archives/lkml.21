Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661069;
	b=umfefLzNCdT1ogk8J+hAj7PdS8xSuxEgGkTHrxWTaGsGY/W3EhiYS83rbLAxX0gwCShK
	 S+2ju30/SvSt7ZY7U1kxD9saPLhXJBN+F48aBEJgaGekHbA7xw4cwgL/OaOYwS7IVbkyG
	 0x8dLEYWUJhaiaaWISxiDpiyFPjrUEzA8xDmyaYDl7g9m1m+SBfvlV5pU7vr/cmQmhlG/
	 dpsuLY+CRrcFVRAwn0Fqp6d+hsMT4QCVKtIybieTSQG35xQWPxAk5LL8ql8cYjZ8hNWvB
	 p1JRgKswvpdJ+jv5euO3wCQqUhBBTZ18SOWkEEK1eN+q+G4Z2viBkal/SA/l4nDF+wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e8g5+8YE6gsVSF/8I0SdjN18+QjIjpBlugeyREefb0g=;
	b=xFRswtOIN1IiMOD0RGSQuyL0/KoS2kgLdki6H6uNgWsPWokFXdO9PDIaGD4V0Wq83emz
	 HlYTtB+Fr6y1S/cPdLDHJsJoZ1IM0sWV4PRQlTN4kZ4JP5toK/JMf8xKy0DTOJUj4OyHp
	 qOE00iecrNXf+Sssz9EywXnUUwv/NnNcI/7v7RB39rVo+xm5uwt5D3tguM1ot+dlpAMeb
	 o09qe2bambWT/LW7iBH4LDLPdWT+c43TiMTFhZpYnUfjSozYa+hDfnjFN7olOluYZTXZO
	 ylx5lQi4SOUUjtr2QxZNABGg0h/wbPDnShFwEgQlLXFiDXZ6oEiQ3OmvkZls5UynbTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvVBPh29;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4287606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4287606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvVBPh29
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952e98a9400so877576685a.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661068; x=1799265868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e8g5+8YE6gsVSF/8I0SdjN18+QjIjpBlugeyREefb0g=;
        b=ZvVBPh29ZzMMN42ofZ1CkQv5eM/XFkc/oNHKBgt+iMTg0tkFnWu5Ow7rYus0nvdmnt
         6ix+yUYPw7z2VSfltyWg3Iph7RtZrzfRvILqHW2qbPKDaW8TFIidg7/jRqp725ZyMHVU
         BYu8hPmDVweDSIAN2H1nXNp9GT+4p8o0X2Xf0MWJUYhf/eoDTIo0xD6el4OH+CpNUFXY
         FnCX7UbIScaulPL5IXRqcf0BKnFgU+HXbJVfJ6iL8iLTBkWiUdIc67WzmQXVI0dShAAX
         8r0LCYH8a2TWph9Wf166wq8/8U0BJdpgtB4VWQWJFGyyXC/Yh5HNapb7zKp0zBnB9Riq
         oAQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661068; x=1799265868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e8g5+8YE6gsVSF/8I0SdjN18+QjIjpBlugeyREefb0g=;
        b=JEQD36PJmLnFEGnN2IAffX+JsmX7MWmgVL7NFcJBl4TuewE1BFNLcHWuOYZFkiNVVe
         0YXRQa85WXbOX9Ca/WBU54X3RirZjWOQG3BpBcOO6hAt0l3Z86gysbUznTXOI0zjcQGe
         c/yitN8+xgEHVowpy4o2Rk0pic2AaqqiTOjpa/O5lLWSfOKIrP5G3inhWxnzOG8gsgc7
         ErWrRp5V+2eeq5+ddNA6hz7yuOG/BS8TfQSeGofETdlxVAkXmIVe6ZPwv0DOupY17itB
         9YjFVdK8m1lH+s6m44Zwb0A+vmtjiX86CRv5mHuS6SSaDP2L+ghipb+uYH70AJ3E7pBI
         iRfw==
X-Forwarded-Encrypted: i=1; AL+hErFMNfF2Wla1meJtCUcJ+C68B73Z8ZyGkekHx+/vbt2+n5W3KvZ0VzZ69Yn17JcN4kKYjuxQlgtbJFaEnr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ39oNJQTpfXYHP/H1gW5wNycrNqV7lgH2B5nLecvN7YvxGKyy
	SeKCJcCr8jDUygAmjlmd0k0sD5/LEBszZfx7e/bID03YruqZ7GqtaK4=
X-Gm-Gg: AZFdTZebJUMx0z94xhpoxmeWqAg1KZrp48SP3P9Kcb4KU/fdZ458LxllQPkYDkgTacu
	gVy+XpZAFzNluhroDy7KjOFXZgdd60AshX7InXXVohNdeQW9ME3LkSa9NnPe+1uAMve88xj6n0D
	f4uXI76maxfnLB1ln61ZYUAYJDz4jke/5S7/NFEs/ko0c8SHKXgAWY85jcS4WgO70ISolWz8sMe
	U40WsMr6eBRO+jnH7JEo73eX6wQfpWWbrx6LG5p73k42s1IOhwT1RkDX36TKtfdwU5T2PHkz7fs
	qOLcQox/+N7b5Kp/BFeUSP/g6spFQjqxtRao+G5txEBhK4XvR1+fxW1bAQwlwLBeB8/T5bvF5hT
	sIMz/YLaVUMYjBAGFfgPAeLSImewik+sRjNlLqy1LA9/XbUHQdV5mCiQiT1FJVHvnUDy6Rm9kKL
	PeaXfkC7cRwth/gEo3WEyN7Uh/CnXlr9k86X5fMPyXLJ+Kcio7tysiRZfwtk/rFSbVXmsj/sC+t
	F/kVs9lFkWzuE40PMFErcd/R3RDmVO8ulPZ5WQkBa2WVm5tBvs3m3ic0k2Wb/0yXQXwy9FTjAkS
	3spb4au/R8m+BzOWfUIjCPGDpdtU2psxOEQwCLHPblN8trnyhKASPRFVmkGat/WcxIfoquAggvp
	D/jQ09IbacsLrFmrYvrVE60mTU2joI9xBWLhOsivw1o1lBejEN7IgziZ2sskyP05wK2eQTrdc+5
	JjRAjX0xNVQcQ=
X-Received: by 2002:a05:6214:4018:b0:924:228f:39ba with SMTP id 6a1803df08f44-9249fe0555fmr469171846d6.53.1798661067593;
        Wed, 30 Dec 2026 12:04:27 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm290702556d6.25.2026.12.30.12.04.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:04:27 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mark.rutland@arm.com,
	mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ftrace: Free ftrace_func_map via RCU in ftrace_func_mapper_remove_ip()
Date: Wed, 30 Dec 2026 15:04:23 -0500
Message-ID: <20261230200424.36481-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

ftrace_func_mapper_remove_ip() unlinks an entry from the mapper hash and
frees it at once. Functions that still have the probe look up their own
entry in the same hash with only preemption disabled, and can be on the
entry that is freed. Here ip1 is removed, and ip2 is in the same bucket:

  CPU 0                             CPU 1
  -----                             -----
  unregister_ftrace_function_probe_func()
    synchronize_rcu()
                                    function_trace_probe_call(ip2)
                                      preempt_disable_notrace()
                                      ftrace_lookup_ip(ip2)
                                        // on the entry of ip1
    ftrace_func_mapper_remove_ip(ip1)
      hlist_del_rcu()
      kfree()
                                        entry->ip // UAF
                                        entry->hlist.next // UAF

The synchronize_rcu() does not help, as it comes before the entry is
unlinked. Use kfree_rcu().

Found by fuzzing and confirmed by code inspection. The KASAN report
below is from a separate reproducer, which calls a function that has a
traceoff probe with a count, while such probes on other functions are
added and removed. It needs no added delay, and the same 30-second run
is clean with the patch.

  BUG: KASAN: slab-use-after-free in ftrace_lookup_ip+0x181/0x1f0
  Read of size 8 at addr ffff88800c182f80 by task python3/176
  Call Trace:
   ftrace_lookup_ip+0x181/0x1f0
   ftrace_func_mapper_find_ip+0x9/0x20
   ftrace_traceoff_count+0x16/0x90
   function_trace_probe_call+0xb2/0x150
   __do_sys_getuid+0x9/0xb0
  Freed by task 169:
   kfree+0x204/0x410
   ftrace_func_mapper_remove_ip+0x101/0x160
   unregister_ftrace_function_probe_func+0x946/0x1000
   ftrace_trace_onoff_callback+0x1dd/0x220

The ftracetest function-trigger and filter tests
(func_traceonoff_triggers, func_event_triggers, func-filter-glob,
func_set_ftrace_file and fgraph-filter) pass with and without the patch.

The analysis, the fix, the reproducer and this changelog were made with
AI assistance.

Fixes: 41794f190780 ("ftrace: Added ftrace_func_mapper for function probe triggers")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 kernel/trace/ftrace.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 5b161959e701..5cb2d66dce92 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5319,8 +5319,9 @@ static void function_trace_probe_call(unsigned long ip, unsigned long parent_ip,
 }
 
 struct ftrace_func_map {
-	struct ftrace_func_entry	entry;
+	struct ftrace_func_entry	entry;	/* Must be first! */
 	void				*data;
+	struct rcu_head			rcu;
 };
 
 /*
@@ -5429,7 +5430,7 @@ void *ftrace_func_mapper_remove_ip(struct ftrace_func_mapper *mapper,
 	data = map->data;
 
 	remove_hash_entry(&mapper->hash, entry);
-	kfree(entry);
+	kfree_rcu(map, rcu);
 
 	return data;
 }

base-commit: bc0a931e0dbc577a668a14e7fa02e261e81bb42a
-- 
2.47.1

