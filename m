Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324421;
	b=miwHxd7hwoIldFvMo5b1K+Nu1klNIoDmw+3nhtdyeD9Rnd/izRhRsH7CmL3H/1gCjbUQ
	 dWFEEXpzgBdMHHgooh7QPazP7Us8/UXb24ylcMgJvoi5DN6TVJiW2FzMxIfyCEbzdJLtG
	 ilhnQ1jzu0JMY5NtfVzPocjWIs4T6waNfmPAYj5lGoXXZbFdhmrCrazdJCjBHYdCk5+9b
	 1WBmV2S4oX9Qhxt7gd0WcAgEqUwW/xlYljjkiXNePokK1+FoW3+2XOpjOnsPDX9jRp6RV
	 BAXXqsAjGv04uMA8RtynjA1J1/HY2jIIglKLiZoQymeRtV2nbMuKz6qZ0hMQdClm1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5ZyDFT12IQXZV1DO6RYxjj0v6RZU7VEKxQGOSy/g0o4=;
	b=kHEYJjN2+TG4JjO2nlER7mH9v6iHhQvKLnCzad1o66AFc9tk0e8VlVqkrZwhBLoFyBtU
	 6Hqlbw+pOlJOQmxBi5LVs8J6+twBzbhibjcBC63wBrR99SYVX/ychX2FhM4TCHVodtCYq
	 h4Skb2LTLZVvTgIMXvzfziklaZ/Dy3han3Ju0UmZNW/ZuigWjhtzLumGc8SL38RerBs25
	 +8Y5qalQURwm/y3esNYZSJ8hO3bhMirsnMLkybYRX/tkbACnf20X/Td6Mv7J8kIcNJQ/u
	 qwKVnpxmVoQKqjGCBlKxxBJBWFyDFp+XcxBeFTFWXkBkQEbGYPb5vOjil0Bz2sz/k/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tmhrg0Vb;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D03606A68B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D03606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tmhrg0Vb
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso471635e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324419; x=1796929219; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZyDFT12IQXZV1DO6RYxjj0v6RZU7VEKxQGOSy/g0o4=;
        b=Tmhrg0Vba2pQhepuOXqcS7wnZDTQBJdSEQxW93Rq/+mqkuBMt1j2Tgxsz9u2Tx4a3J
         nNHDkipRUYhQvmVwNoiR5ha+KPwz35s434LBccE+v/Rk2eag9Bis0FZZ8S3t6V3NX9t3
         a5YGs8/gT47aOaDFRYd0duN+rx+DL+V8HfxlFEGdsb44mpX60aAP1t4sOV5nnb2JLjIU
         vB1/ElbDF916K3c1QvQ3D92z9JXya5oVudJ/psgweOnKbtQbVqW+Cm8I2GRqCF3tp4eQ
         qsAqexJFYPus9DjbVMrst8b0FL1NaZOGGLYtSJN+GwhfmYc74p6P4edQfFCGWkpMEpln
         u55A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324419; x=1796929219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZyDFT12IQXZV1DO6RYxjj0v6RZU7VEKxQGOSy/g0o4=;
        b=ft+V09Ftdf7QbEtmdOPe75GXAt2bbu4hc7dMMmk2tXTCIvFb8d5WeEU1MfjPrT+eLI
         cDMUCWJy7EOmJfbIdM+sV4wztJ2weGeqJuGR15KKxG4dmGhMx8jEhRvnd4UiMjqAaAsG
         H/4AXh8bis6lh4atrnfWYMSvB0eCkXnsuvVbsh/FMj5vB7dWZRs/ytg3u/2Yx+VRpqdm
         Aq24gOzjf8V6GqPr5NM9JvBz7gqF+vmGBPqXhBHrvy4U2J5VjVgGBAWD5kq0s3GzcEQL
         QjwTTTP69lqH/zY/HkK4nbq6XilC/u3lMccGleHWFKjifc0+CrQ0Dg4QxZc6kS5VGB+E
         MJmQ==
X-Forwarded-Encrypted: i=1; AL+hErGstuWyHLEuk525xMA+RL96pn6wuOyZM+5zGJS2Ol59OD2Nld6BI92jiMhS3eUYI4rth3BmSySkHr+UQXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9h3vYQUsDI83ZtOIDUPMhp93rJUq11UsDSItR/MT/K2frWH18j
	YomBFfnvNsbKleelUQ/MgRz3igoKdYfrHn/vXVWshitGijzA4BuXHj8rUdl1PWdo2LqMvVskk74
	ZT7UgV3xWZLyhO6moYO01jw==
X-Received: from wmpo40.prod.google.com ([2002:a05:600c:33a8:b0:4bb:5dac:6e16])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbc5073e19mr233607645e9.30.1796324419402;
 Thu, 03 Dec 2026 11:00:19 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:52 +0000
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
Message-ID: <20261203190007.2431041-5-vdonnefort@google.com>
Subject: [PATCH v10 04/19] tracing/remotes: Initialise pos in trace_start()
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

When *pos is 0, trace_start() passes a dummy local variable i to
trace_next() to fetch the first entry without modifying *pos. In that
branch, i was left uninitialized.

While i is discarded and causes no functional issues, initialise i and
keep static analysers happy.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/trace_remote.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index bd1b26cd981a..6e514e78392f 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -748,12 +748,12 @@ static void *trace_start(struct seq_file *m, loff_t *pos)
 
 	trace_remote_iter_read_start(iter);
 
+	i = iter->pos;
 	if (!*pos) {
 		iter->pos = -1;
 		return trace_next(m, NULL, &i);
 	}
 
-	i = iter->pos;
 	while (i < *pos) {
 		iter = trace_next(m, NULL, &i);
 		if (!iter)
-- 
2.56.1.915.g69d5ec7298-goog

