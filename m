Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688366;
	b=JdFEjrC9eLBZimoSlJWpJttfO2X/k6+31P8V5NPFi87x/HBUZ9A9h4Ut6mnmQKzczEis
	 ab5C+pFck4otIrIsPjOUJCX62UMTqmQPM1j5H/sun81J/mXNWJ2TXXJu2x3H6t0zpu8/6
	 tZByKDy2nl1j/liz1Sc2lVMBRlOfISsEmklXxOyj+ldKduQp9oo/klFThWtlIKUGIvBba
	 cTwe8X+3s/BUv6QKZnP8Au854DTpPrAuXUTbm+Pg2ZIrzsPaMDOYMfkJxPqAo9+apUf+m
	 phfTFYXa5HVHzWDDG/1ld+ML/v5Vmz8r1NGMqLIbzbbENif6JobIkvRVwwh3Hfg4NKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kNL5DtDa+gG33mIIK2p190mm2GJUo4BG1RuIVAIxyP4=;
	b=4BzVVOC7wOnRf6gPr/oS00JQbQBM3y0N2zm1cMo/kSBZIt8Qiy7rg/2Bm/iOWbhe4wXA
	 h67hTjhrr7Z+yhtJ0dE85K21JNmujDA+i+3ZVyGGEdoRtkK+iBp1bhRDBacbIGv9OXDde
	 A7TCWLTiZ2Das3JtIm2vTccjpYGr0x2qBFWqdM0hd4yet8T+NWL33vt7qkB0YZbSq28qJ
	 16ZM6dFChqJe5vGvAQH7OqAZnmp3Uqt99LP9EXW5+M+bv7u48FUrzls7SGkLnjoisqAIY
	 hVjKVA+8sTG3I480SZZeWZGzajZ6OcivsJdiY958z9N/1bb2vTtMlZSZkKFN0Kgha7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VblOX4K0;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11AC606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11AC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VblOX4K0
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso2877350a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798688365; x=1799293165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNL5DtDa+gG33mIIK2p190mm2GJUo4BG1RuIVAIxyP4=;
        b=VblOX4K0ERuG6zrGlP/cdwcDfuP3pNCIAwyeN4WPp/cocWE2mH3kWwgaGPR1jB4sMp
         CZmbU7v7/LuCINQKH6gNNrShVrXpHAvUu+07bfAks3fdkfKWYei+kgBLwFoNtX0o3TxV
         4V+SfqO3a4v+5gt7nMau2qAl40hf1I+RgObcutOeouqL9XGzdKXwcbzZNeTUJ9Fe6UVB
         blpZl0z5AI7Ioc3RpF1usbdIEG7eelzWFsHtr4avu5aKpCzf9/uPpPOuQ7aKncdSDzI2
         Vwez2gnPZS5mGK8NJvXBioPqhkMq1B3I7cVjI3fPWtSkUTyhrfZ4k6YZJwynSOOSS5T8
         SESw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688365; x=1799293165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNL5DtDa+gG33mIIK2p190mm2GJUo4BG1RuIVAIxyP4=;
        b=DGUWQROKLesWzxWDW+WwJJp0wR0gbYN7z748pw8g5Npha7hiLfHz3w1dkGBvdDWlxy
         SrwfqLHtBYSqILp7SU4M3EU+KiKX8XgxspdU3mFPtFEefDbBR+d0UnlVrsisXTlpDNyS
         m0ml96DEVC/WkYMZdGkWFscbnYw0jyMOPTfiaygFWmhn1R32XBIGMvxDeT/6Z/GtXm6Y
         FqkNZw8OGofQGr/CGaUemJiRa3STBPhM/TCBBVpITmd8dVF2p+Wo8BXyPMeXqpYcIKuL
         jLsS9hjaF7+wV6GyC0RX5wzkkRozukXdqhqICchOjc48y2guXN5baF0WWSF2KPxvwXEX
         fVUA==
X-Forwarded-Encrypted: i=1; AL+hErG9vLKyldBT7E5ddcbxD7Lf66SPGVjrl1s0VfGDuAYsFiiYpiE9Jt0G+/VZBxmHqFSLlfzn2PEoqFyWO3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzrcpv/CfpDKfdu+UUE0XKr1BomTwz6Puczv1XlVP0Kr26s2Wo
	1H2oH2zA/Wy7/ckAR4vB+n2VZiptjwqGO/1Xa7uNJaYnjYcDFd4JS7kMz3/mFo5H
X-Gm-Gg: AZFdTZc9C1IFkT6eeBDm+wTuA1XCM4yo7O3VAuRD4uIS3610Bu488dXWp9LORdiPGOT
	Q7dYceQ9RF6zCegc1gQqSdMJhlxQylnPDxowepHqH8qHRkyNFqIuNh6M/K2E6lKIYULHBgxL4hf
	rqgmEYmnRCDDPa6jgvQrCRGUccQ9Ai/W5O+bS+RWmbAQyL85sHVx1hmqhP5DbUdBrZBekT1S3DH
	DjYPwWo4usX8B0oAQWHSFLNfkcnO2/AOXB04VFKuNioTRAsKHcQYRdD6tHK3bRqhx4+/CMbPzd3
	UoTQ/KaPojfNJyUewA/6yW3IfXzjJUjyWBL9YDppKtTWAoRnC+3AvNl5Ug+H5jFWKaLw3IVhqc2
	Qk8J6DuToPO+0OBlqFqleZf61z8e/i9fNrQ4fFWwP7qgFDXQg0V8TDFOqokF3fowPvbIbXTLGV5
	iczbvhPEe6zf8nxJULys+VbQ/+EmzBHXqRMuFldshSf1KVClll6TZ0vuOegqsuKROMgM1qLUF9U
	r/mY2Q47lymiqY5xKhAOxZy1RVFpqWlVKP0OhbdOgQGKeSQGejztUsga2POYg+h7qZqE6AZNayD
	wh8mpEGSUQmXfrNnl1i3uZOuqON2Rhi53CtX7lZ1Jp7dW/C68BI6Fz0zMQRNmlTKMTTt2P+IcP/
	f4RFd8MhAyA==
X-Received: by 2002:a17:90b:2e46:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3bbbb7dc861mr19420462a91.62.1798688364949;
        Wed, 30 Dec 2026 19:39:24 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15812081a91.2.2026.12.30.19.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:39:24 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Allow event actions without histogram triggers
Date: Thu, 31 Dec 2026 03:39:17 +0000
Message-ID: <20261231033917.521985-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

With CONFIG_HIST_TRIGGERS disabled, boot-time tracing rejects even
simple event actions such as traceon. For example, the following
bootconfig leaves tracing off, although writing traceon to the same
event's trigger file works:

  ftrace.tracing_on = 0
  ftrace.event.initcall.initcall_start.actions = "traceon"
  ftrace.event.initcall.initcall_finish.enable

The histogram dependency was added to avoid a build failure, but
trigger_process_regex() is provided by trace_events_trigger.o under
CONFIG_EVENT_TRACING, which already guards trace_boot_init_one_event().

Pass each action to the trigger parser and keep the histogram check
only for the structured hist options. This also lets a valid action
following an unsupported hist trigger take effect.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 6fe7c745f2ac ("tracing/boot: Fix a hist trigger dependency for boot time tracing")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Booted x86-64 under QEMU with lockdep. With CONFIG_HIST_TRIGGERS=n,
the example above recorded 225 initcall_finish events instead of none.
In separate instances, traceoff:1 stopped tracing and a filtered
traceon:1 fired after an unsupported hist action. With histogram
triggers enabled, both raw and structured histograms remained active.
Also built trace_boot.o and trace_events_trigger.o with W=1 on i386
and arm64 with CONFIG_HIST_TRIGGERS=n.

 kernel/trace/trace_boot.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..7a9654dfb3 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -586,16 +586,16 @@ trace_boot_init_one_event(struct trace_array *tr, struct xbc_node *gnode,
 	}
 
+	xbc_node_for_each_array_value(enode, "actions", anode, p) {
+		if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0)
+			pr_err("action string is too long: %s\n", p);
+		else if (trigger_process_regex(file, buf) < 0)
+			pr_err("Failed to apply an action: %s\n", p);
+	}
+
 	if (IS_ENABLED(CONFIG_HIST_TRIGGERS)) {
-		xbc_node_for_each_array_value(enode, "actions", anode, p) {
-			if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0)
-				pr_err("action string is too long: %s\n", p);
-			else if (trigger_process_regex(file, buf) < 0)
-				pr_err("Failed to apply an action: %s\n", p);
-		}
 		anode = xbc_node_find_subkey(enode, "hist");
 		if (anode)
 			trace_boot_init_histograms(file, anode, buf, ARRAY_SIZE(buf));
-	} else if (xbc_node_find_value(enode, "actions", NULL))
-		pr_err("Failed to apply event actions because CONFIG_HIST_TRIGGERS is not set.\n");
+	}
 
 	if (xbc_node_find_value(enode, "enable", NULL)) {
