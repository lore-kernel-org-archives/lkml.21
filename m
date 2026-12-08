Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744766;
	b=Z8eOyfd1GxaL/QqBnirjqoMYnYbhqucvowMS7Rb0n0Rnmcq+g86dUsdAp7KopYKqylG0
	 DxHUaqu2HtVj2NO2fJ/Pod5nXjB6gjmQCaF1SSKUKCk5opRg7GPLq64mg8c+u3KKLsLOS
	 4zlfLskJDJnRMRJp9aqRumdBz8H6ONBK1c4sYyrUt9Bm0pW79PbS9juwv/zihjloYD9gj
	 1MNFDWdoshZVdzEgSTIIUiv1qsW3Pqu8tjfkXE/BrhSdFLtZ0puNaoSmobTqVw41a/Zdw
	 KOxebrkyfEuNojBXIS/s129/EqOFd7GVLXwm8u3iJhMcm0soeHefV8bgITaSd7dKrTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ftStfNgM4sVa6DESX7IyJxvcbal6fXgVIxUHwazyix0=;
	b=LjJQcqaMb4rE/rcUctDD1Lwq23EsM85tAQ1enH3xri4uIHjwB8gKW8FMsPA0e0otpUKL
	 bzWHb/Zo+SbRAy+MrA6cSXYPHIGLxnEIIiT7PuM/HPmh8L8Pii2OGRckY3Iu/2Az24eVK
	 WnHRQ+MiZAOWlqDin9NT97sCc3cmFsv1jtOKzYtsq6d6C235iFlDVPLvMzAY2idqFStX0
	 AAzYZu0ih2pKOAhEeUfc3qUemzDiu2KW3jVOh0WtNHY4RYqeDjYIOFiFfBp1zvZagKSdm
	 e/+okRdfqOYSxYX0ExCEEVXcC9DUKH5z2835pBRLZOLUMPhAWrHS6/ugkC9luuFU+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XdmSq2Do;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D70606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D70606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XdmSq2Do
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c554524041eso226831866b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796744765; x=1797349565; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ftStfNgM4sVa6DESX7IyJxvcbal6fXgVIxUHwazyix0=;
        b=XdmSq2DolrWVEEu8mOryeDMyc02QNgUK6K5rvhnw8SvlJA1yEFOKWBvWWPM95rjxJ2
         9hack9WOe5OikQbeKS5JcYeg3gI/boB/CpAy6R81+n8foYoOEhifhcl+FHnm5P6bjSJs
         bDofa8JJG9QipGTGplS42H0MtiyaUW8kEvvvpU6Tb7EEovhdKJ90YCfpdEENwUt7v6Bw
         g1EgfCfdI+CVKfoD4V2w70SdXeBRD4LFgcZHYvx4pYFJAyl3srLIZQpY+u7W/35+FurL
         Sdbl+7ZJlhqnE89Da5m6wxaOYqabM1Rx/0/w/PhvTKqww/lGuA/FtlN24pwjcbFvTb8y
         EsNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744765; x=1797349565;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftStfNgM4sVa6DESX7IyJxvcbal6fXgVIxUHwazyix0=;
        b=M8x0Z5Bpci41vWQzK8xJTzADcx8jv7pcScuetGX80hZtbYlpB2fQgAhSWF++kO7+LX
         q0OOlWIL1yxaJJnHw/eE6sdSR5RwCz+XsH/IjqOkZ1LohZqdw1eMRmbHF7KOkHJ8KPf5
         X+LaPomL7kEp3MnpY6xu0p6ZPxUTLjt/izGZq3EH+iDD1QXTe0PmSTHQCsMpN+2MgDE1
         ml0M3JMmeAAHplJispmFrTdlOCexW4HLwkvMzuP1Ixf0YYjCJVSNE9BTP70pHUJSMx69
         GOUl17t7ABXNmx4tcoxVxWpm+UeQnZfUG0Dlr4izIUc1l2LXAZZ7D2C/dvMmGBJb20Un
         qh8w==
X-Forwarded-Encrypted: i=1; AL+hErF9qPn8gHr5aKCjE1RcdfoS/BIE1htTHxTtH/Rgi6ydmSwJwf/HOtb9iINN5gLOAe54sGKxoyYnFBQpnjU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jkH5v+Er0DWZdr9216Uyo7C6ZGLy936tBksIx1Iq05ir1QRsE
	rM45RkcdDf5J+zxs6Lep7nXUU7h+BTbYc2R9hMfbKNTXmUDl5HKyrYSiYiD7vphstjEUnNPulny
	4PeISTDH/RfJQYC7wP/pL3w==
X-Received: from ejzb17.prod.google.com ([2002:a17:906:d111:b0:c50:71f3:425b])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:3d86:b0:c55:78a0:cf5 with SMTP id a640c23a62f3a-c5578a00f31mr221314066b.36.1796744764348;
 Tue, 08 Dec 2026 07:46:04 -0800 (PST)
Date: Tue,  8 Dec 2026 15:46:00 +0000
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
Message-ID: <20261208154602.828769-1-vdonnefort@google.com>
Subject: [PATCH v2 0/2] ring-buffer: Fix reader swap race on head page update
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, leitao@debian.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Here's my take on the race reported by Breno [1]. It introduces a new
HEAD_UPDATE link which will let the reader spin until the outer writer
switches it back to HEAD.

As suggested by Steven, the second patch adds a runtime verification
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

v2:
  * Avoid using ->list.prev in rb_handle_head_page() (Sashiko).
  * Add the tracing:rb_head RV monitor (Steven).

Vincent Donnefort (2):
  ring-buffer: Let the reader spin on head page update
  rv: Add rb_head tracing monitor

 include/trace/events/ring_buffer.h            |  21 ++
 kernel/trace/ring_buffer.c                    | 100 ++++++--
 kernel/trace/rv/Kconfig                       |   4 +
 kernel/trace/rv/Makefile                      |   2 +
 kernel/trace/rv/monitors/rb_head/Kconfig      |  16 ++
 kernel/trace/rv/monitors/rb_head/rb_head.c    | 214 ++++++++++++++++++
 kernel/trace/rv/monitors/rb_head/rb_head.h    | 111 +++++++++
 .../trace/rv/monitors/rb_head/rb_head_trace.h |  19 ++
 kernel/trace/rv/monitors/tracing/Kconfig      |  10 +
 kernel/trace/rv/monitors/tracing/tracing.c    |  34 +++
 kernel/trace/rv/monitors/tracing/tracing.h    |   3 +
 kernel/trace/rv/rv_trace.h                    |   1 +
 tools/verification/models/tracing/rb_head.dot |  15 ++
 13 files changed, 530 insertions(+), 20 deletions(-)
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

