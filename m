Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926282;
	b=wjI/N27T0xN3wuDzAS3GTK0EGS+sdBJFbRE1NfI/0W5aqLLTKyqd8hLzcCjYxEcoIYua
	 +Dhy7O3czPy9t/NDl0YX4pWz7ymLm3iaCxKoP/yIzdKKFS2cE+H4MVRaO+3op9vsVa8Xm
	 fV2sAsUg7rII4onP2M+yDnssf+QHO8IhRjd+KF5xP4Iacb/kPH1vlwdZ/Uz6LGHRNOdUT
	 64al71y9MPbwy1e/hy5S59lRwaEO6Rl5n+XPfUKLDNWMd+HOhKhnUS135R1ZHgMQa5FkF
	 ysaEWK9igT87gEfK93SzqBWE4+g93bg78ch7L02PA1CrJGJphZJ/rXoqbra3Eo3BkQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GtHSPls0iNwwPYfgyCvNJcqrGDrP53FDma29IkBfUaw=;
	b=vG/ink/elHli+2K/+WUDc5ZPlMZf5ywnAPOvmgYdMuovvnJovfWcKq1rkc4ZRY/RkDUo
	 cVKKrgHE7ifx5sSqgnMM2gvHHQQAXrekyaUx1usH/WMuLqHTayqFH7Fp19cyCCl6/geWd
	 7hieDn+d9bngGqCPeLWby2YXJUSkgFRrirElwQIzDtNBAayc8nmJ67FxmLNd4HYsnCG6b
	 XethiJmDy9AWb9IB03uRnj9vLsxRiswI6YSaaB243OKCX7JP6kAs+DAk8nZO1HiWW2JVw
	 WGJ3SfBkaO5hGWPIToCzJEE6s5FoFgvdx0YdOus7qyr1fel243Dx8aeA02X6XcPhEaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V4K0PfJI;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD22E606A68F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD22E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V4K0PfJI
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ddb61414d9so13292f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796926276; x=1797531076; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtHSPls0iNwwPYfgyCvNJcqrGDrP53FDma29IkBfUaw=;
        b=V4K0PfJIKi0iCThmTHMQSUQCAu8oXiA3rYPL4lZGX0UVG01JatF8nyXt2BO1DG27mI
         G3UhCl2PS/d56SC6Ji/PAdtEJMZnLT5Bj+rcbgs1qM/bMWanMDuBpwzs7sooVz4Syc8v
         K1F062LbhC/UEJGE/Frzl58SVRB5jgMcoPyK6+cVDiaHEFjmYir9xwBFpQqBmCjebDlB
         KiaHzg+jfu87Kd62xEPcgF+FIOBaF3P8FNpMPrTPuYu+z2UTAUvTL2LUcl0uVkWlZTLr
         JvydmWj2PacOORXD0ZVnEylOiGZGFlkidvl3WF2IKYy5rVSeyJZISd6Unh/R8XVk7eV4
         aeew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926276; x=1797531076;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GtHSPls0iNwwPYfgyCvNJcqrGDrP53FDma29IkBfUaw=;
        b=O7ByI2r/XsEXCRqxXSON9j4kBj3o9MyEAH4For0FXQQPvUplUp+3KoXS5pBAjFTiOA
         7bfZp4xntqoaBlO5ZkgWzO9iVyq4H5GnuGVFAnUgjyxhhuRZvYKpimoI/EACprc4fYxb
         V228lo/CKxS+t1BDa48YX67pRbB/j7zFbKAU6jo3E5kf05GRtXEeTbchXqQqn2TzZFsg
         lB0abSR+LAuCS1GlVeUQx8ZubWT7LKJi1lz0A3+meIERw4uakowWb4D7OAZGI3HvFMB4
         Y6e1lrlnF65n7n4y28yeJ1ju8NBUk5PeAqTeX6AF9/D1gzOnpRsuM6iiBM9KDNYMVr/A
         +8/A==
X-Forwarded-Encrypted: i=1; AL+hErGCUgFcm10BlN8Cv3ONb4EznNOl1ofPiIDKzGcGHhbXTOgZfG1trArmtSxcQf+kfE4K1VYT1I5mosehgRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWp6AXG12NMVEb7NvPkIh4dW6RZMn/FsbbXbg0hV91hfjnRiYk
	7xAKX1nQjylJ5gOg6jI3ca8+aroXg1e3Kib1rIGG38Npa2S6oIw4MPb6+BcyjqeRytXrhz4Uc9U
	JYAktJmqSNaPADM8AT70lug==
X-Received: from wror2.prod.google.com ([2002:adf:f102:0:b0:49d:572:f312])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5885:0:b0:49f:800e:aefc with SMTP id ffacd0b85a97d-4e33cba825dmr85335f8f.14.1796926275950;
 Thu, 10 Dec 2026 10:11:15 -0800 (PST)
Date: Thu, 10 Dec 2026 18:05:38 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210180542.276431-1-vdonnefort@google.com>
Subject: [PATCH v3 0/4] ring-buffer: Fix reader swap race on head page update
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Here's my take on the race reported by Breno [1]. It introduces a new
HEAD_UPDATE link which will let the reader spin until the outer writer
switches it back to HEAD.

As suggested by Steven, the third patch adds a runtime verification
(RV) automaton (tracing:rb_head) to verify the head-page flag
transitions, link counts, and nesting.

In this model, each state transition corresponds to modifying a single
link in the ring buffer. The update_head_update state represents the
intermediate phase where the ring buffer contains at least one
RB_PAGE_UPDATE link and at least one RB_PAGE_HEAD_UPDATE link. Only the
outer writer can reset the state back to "head".

                                            |
                                            v
                                 #======================#
 +------------------------------>H         head         H
 |                               #======================#
 |                                          | set_update
 |                                          | (base=c; u=1, h=0)
 |                                          v
 |                               +----------------------+
 |            +----------------->|        update        |
 |            |                  +----------------------+
 |            ^                             | set_head_update
 |            | set_update_nested           | (c >= base; h++)
 |            | (c > base && h >= 1;        v
 |            |  u++, h--)       +----------------------+
 |            +------------------|  update_head_update  |---+
 |            |                  +----------------------+   |
 |            |                             |     ^         | *
 |            |                             |     +---------+
 | set_head   |                             |
 | (c == base,|                             | clear_last_update
 |  u == 0,   |                             | (c >= base, u == 1,
 |  h == 1;   ^                             |  h == 1; u--)
 |  h--)      |                             v
 |            |                  +----------------------+
 |            +------------------|     head_update      |
 |                               +----------------------+
 |                                          |
 +------------------------------------------+

* update_head_update self-loop (all require c >= base):
  - set_head_update   (h++)
  - clear_head_update (h > 1; h--)
  - clear_update      (u > 0; u--)

  c    = current cpu_buffer->committing depth
  base = outer writer's committing depth (latched on head -> update)
  u    = live RB_PAGE_UPDATE links (nr_update)
  h    = live RB_PAGE_HEAD_UPDATE links (nr_head_update)

For testing, I used a small buffer to maximize the number of times the
head page wraps and traced irq to nest as much as possible.

  $ echo printk > /sys/kernel/tracing/rv/monitors/tracing/rb_head/reactors
  $ echo tracing:rb_head > /sys/kernel/tracing/rv/enabled_monitors
  $ trace-cmd record -b 8 -e sched -e irq -e timer -e kmem \
      -- hackbench -l 2000

[1] https://lore.kernel.org/all/20261105-ring-buffer-head-moved-v2-1-05da40cebccc@debian.org

Changelog:

v3:
  * Guard the head-release loop in rb_handle_head_page() with RB_WARN_ON()
    checks (Steven).
  * Mark TRACE_SYSTEM_STRING[] __maybe_unused in <trace/stages/init.h> to
    fix GCC W=1 builds on DECLARE_TRACE()-only headers (lkp).
  * Gate rb_head_page_set_tp on CONFIG_RV_MON_RB_HEAD, drop redundant
    unlikely(), and use trace_call__rb_head_page_set_tp() (Steven).
  * Use raw_local_irq_save()/raw_local_irq_restore() with
    lockdep_off()/lockdep_on() in rb_head_page_set() (Sashiko).
  * Skip tracepoint when !rcu_is_watching() and defer monitor reset
    (Sashiko).
  * Strip $(CC_FLAGS_FTRACE) and set KCSAN_SANITIZE := n in
    kernel/trace/rv/Makefile to avoid recursive tracing and KCSAN NMI
    deadlocks (Sashiko).
  * Add comments in handle_rb_head_page_set() for RB_PAGE_NORMAL
    transitions (Steven).
  * Add Documentation/trace/rv/monitor_tracing.rst (Steven).

v2 (https://lore.kernel.org/all/20261208154602.828769-1-vdonnefort@google.com/):
  * Avoid using ->list.prev in rb_handle_head_page() (Sashiko).
  * Add the tracing:rb_head RV monitor (Steven).

Vincent Donnefort (4):
  ring-buffer: Let the reader spin on head page update
  tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
  rv: Add rb_head tracing monitor
  Documentation/rv: Add tracing:rb_head monitor documentation

 Documentation/trace/rv/index.rst              |   1 +
 Documentation/trace/rv/monitor_tracing.rst    | 108 +++++++++
 include/trace/events/ring_buffer.h            |  21 ++
 include/trace/stages/init.h                   |   4 +-
 kernel/trace/ring_buffer.c                    | 133 +++++++++--
 kernel/trace/rv/Kconfig                       |   4 +
 kernel/trace/rv/Makefile                      |   4 +
 kernel/trace/rv/monitors/rb_head/Kconfig      |  16 ++
 kernel/trace/rv/monitors/rb_head/rb_head.c    | 226 ++++++++++++++++++
 kernel/trace/rv/monitors/rb_head/rb_head.h    | 111 +++++++++
 .../trace/rv/monitors/rb_head/rb_head_trace.h |  19 ++
 kernel/trace/rv/monitors/tracing/Kconfig      |  10 +
 kernel/trace/rv/monitors/tracing/tracing.c    |  34 +++
 kernel/trace/rv/monitors/tracing/tracing.h    |   3 +
 kernel/trace/rv/rv_trace.h                    |   1 +
 tools/verification/models/tracing/rb_head.dot |  15 ++
 16 files changed, 688 insertions(+), 22 deletions(-)
 create mode 100644 Documentation/trace/rv/monitor_tracing.rst
 create mode 100644 include/trace/events/ring_buffer.h
 create mode 100644 kernel/trace/rv/monitors/rb_head/Kconfig
 create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head.c
 create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head.h
 create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head_trace.h
 create mode 100644 kernel/trace/rv/monitors/tracing/Kconfig
 create mode 100644 kernel/trace/rv/monitors/tracing/tracing.c
 create mode 100644 kernel/trace/rv/monitors/tracing/tracing.h
 create mode 100644 tools/verification/models/tracing/rb_head.dot


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.987.g2ec0ab4260-goog

