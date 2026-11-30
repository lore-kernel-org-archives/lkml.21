Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052223;
	b=SpI8UpVEggDnbNV4nJ9zIlPa1NaqMk2Qazr9dMGpwGOyT301TUfaXKjIviy8XI9JTozH
	 JUxM2UDMzDgivkOGVDRTx1KAnIm3Cj+9cmk2v8krucxqMvyPbte9YyP5R0h/niSZr7zQN
	 CjN3WWNvbqjSm5/XaB77ZDmS0t5LIQBV5jo32ek6xPrlScIs+9RZTm7mRfHJLZ7Ie5GS0
	 Oj/QsL1mxcZ9LOiYRCXX3n9HH+TjEQTE2rhrRpHFfVmuo/9I6krV76bDxbHv2aGviWoFJ
	 80BDSDrzFhV10auXSmEjzcaH4Y1EdHXU2T103QBZfHkzWyWWWeGtJglpGsjiKCuiwJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0FXpIDKYGUp1xIOj/pKJ+gHVVvoTNkLiawUzkoaxX2A=;
	b=CZysvNEvq4qpCLzLImG6gAhX4tNEatCMrNDRyGUghXswq57x49+Iws4AyFaTAZhH0w1H
	 LiIyjesDZaeAYl/+BK6bjq8e9i/eh+RH9RWjI8+xnp3xHa1IYRnpT/0YqOElYBAH2WwjJ
	 bn51gCoNPE50DC1beTGSa7j5VW/BxbqftxmLhf4V3CBGVGhdOPajrCzc9DpObm0uyVodF
	 8fU5oDdXx0N0R/7pJ23LAI4MV1GbIF0GdL0aiUxbzLPE4S1/6oFZNXSbL9boQplwgDqtM
	 DcIXFig0H05JUIzanlSZG0bmPWxMr5fX+KqF/oB9mCCcczqjkdNjRT7mg/apZ8LhELA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WpXb33CK;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81DB606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81DB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WpXb33CK
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4ba01393800so29130505e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052221; x=1796657021; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0FXpIDKYGUp1xIOj/pKJ+gHVVvoTNkLiawUzkoaxX2A=;
        b=WpXb33CKAnXA0YmHj1LbKD7b5/Ea57WOPBdGWyXx1HlpzMRuHtzEIOkYtHggW0g6u4
         Cu3iAAk8fX5MEaAOSaOjtAZb4CdHhpFX2cemlMpJzYaKgXi/TakeOEtl6AhqlR6QVcKw
         HvcsnU3oe6aM0h9kbmsf9NTE9uX4eVWjzUjftOYWj43LLBURg4DSK7PVHTabsScKnysg
         ljpKuzFamoKdMVqC99C2kuacwcuAOVeL3v3Jzuqtqo1KKlg+auiI/Xp77+Ln2p9ejnp1
         DZEBpDiEkX91cYMqzd7T5Nn5zMtNuSks1vFqdyFcC+s78mpE9nRnzVs6kAtPQzjpkWVr
         O/bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052221; x=1796657021;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0FXpIDKYGUp1xIOj/pKJ+gHVVvoTNkLiawUzkoaxX2A=;
        b=EAOw8VZAPtRTI0jiY7wHVAOqEonR+okVOy5n8ohIKJjZ/4qKQKyvyX85YiTcTUjWho
         awRCN/cTOgK1z3CxJdrsd4JChFndnxf/VU3/jelsF5Pf5tEIrMlSg/ZwBcTyXclomGjF
         4OZYiM4lLRGSR4czaVL9Q1LQIdRrz0IGz9YGJlvyO0qajfsQyl5Ch7umy308fiwR7YwZ
         LvkA5LK59s9ujulG7bnmtXjShTG5Jh98znDlfpG0XmmCKeYKQJm7fWP4Fko4iJHZQ0sV
         luEeUQAiMqEUbTPWB0+brpxtv1+dy3JcckLAiaDrPEJH7vKkyAmPkk8Mi+c7OuWDkggg
         c00g==
X-Forwarded-Encrypted: i=1; AL+hErH4clPhqU584q96VLrT5iMlxuosBltFyhNfGrdjYcO3fxYidc5SC0MDKjacVXElVOK3LjkS92AUk00VmnU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+r2aCKT/Wae+fx5CPynTBH7QMX60k0i7BfSr2dcpEssUVTA0V0
	cr3cyxIwcx7nCqIifxjA3ntCrOdEtkGt51UffOTZ3dOcVs/G8TMRa6eElfJaJCoZTbBIm3X2skZ
	m7DzlRx0ff174WXiLBWNZ8Q==
X-Received: from wmg25.prod.google.com ([2002:a05:600c:22d9:b0:4b6:4096:72ad])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a08e:b0:4bb:647d:dabe with SMTP id 5b1f17b1804b1-4bb887c3afamr722564415e9.3.1796052220856;
 Mon, 30 Nov 2026 07:23:40 -0800 (PST)
Date: Mon, 30 Nov 2026 15:23:35 +0000
In-Reply-To: <20261130152335.2304881-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130152335.2304881-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130152335.2304881-3-vdonnefort@google.com>
Subject: [PATCH v1 2/2] ring-buffer: Avoid reader_lock deadlock during panic
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Although reader_lock is taken with IRQs disabled, panic shutdown can
stop CPUs with NMIs (most likely if the first attempt with maskable
interrupts failed). Those NMIs may stop a CPU while it holds the
reader_lock. Use trylock when panic_on_this_cpu() just like in_nmi().

Fixes: 289a5a25c5d0 ("ring-buffer: Give NMIs a chance to lock the reader_lock")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-trace-kernel/20260924151509.23AEE1F000FF@smtp.kernel.org/
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/ring_buffer.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 9a268361762a..59ea54990d93 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -22,6 +22,7 @@
 #include <linux/kthread.h>	/* for self test */
 #include <linux/module.h>
 #include <linux/percpu.h>
+#include <linux/panic.h>
 #include <linux/mutex.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
@@ -6323,7 +6324,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_iter_peek);
 
 static inline bool rb_reader_lock(struct ring_buffer_per_cpu *cpu_buffer)
 {
-	if (likely(!in_nmi())) {
+	if (likely(!in_nmi() && !panic_on_this_cpu())) {
 		raw_spin_lock(&cpu_buffer->reader_lock);
 		return true;
 	}
-- 
2.56.1.839.g22a8290db9-goog

