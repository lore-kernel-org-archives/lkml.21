Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324437;
	b=0uVlGWkm40xu177W1gwWFI4ZJHuukmrgleTTOOE1+oMRVL+uacOCeVfu9kwoOoPkXffA
	 atXF2S2cBaOGP7hVIZszaRtC965eS9zv5D3VBD+fQ0kHd3wTB6o1lR2Pvj1fFUrYXHe6X
	 vvrabaRmM41cQEpGeFUoTdUVFPCqjyR9odoWzyG2UUZESpyjtDrM493DvnE9ZURE3GXrv
	 qtL+7zbOmZnVyqeMn/C948uxxkRmz2bq4FLWchWhRuYvt1IyMcjhXUkM/c1PpojpKt20q
	 9jcHkjRoz7WnFnUsZtLl9EXDSWFMTEZtzgnohccaAdTxCoaRisUgGwnhslntdh9qD+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NqK2gBHPJyRBn2YxjY64rIjFbE1l6YT1GEbm6337qOc=;
	b=vh74T3g1NucgnYE31JtvAvAClxelxEaS+EdRAOdBSpcyA2osp/DAz8a1kZayyTZ2o34L
	 qk+bCfrcS79gC4Kceh6xK/8abK/AglfiwOgB5BxbuzFuWrc1cky2ZLKd82YRQEqm/vH9k
	 BuOG88ZSar5SYiykbReqTYC1orQv9IPI/zJhdcfA+FwAflgpq8NiI79tnfuXxHnKNrxXo
	 V89baZE9+XNV+lh9rZP6JMOQHjncH/R7cwv0A9siDZ5OXl6TAa4ZXDD+tl9VU2cdGPtjw
	 1nEyVAda856q3xcIIMR6P8Ymj1xhH2GA4eb8qwiEwhC9u/J/rbnYITlQSR9Pkgq3FPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UVfAKJlg;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A3760A6F47
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A3760A6F47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UVfAKJlg
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4903fc8537aso120288f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324436; x=1796929236; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NqK2gBHPJyRBn2YxjY64rIjFbE1l6YT1GEbm6337qOc=;
        b=UVfAKJlgEJsxmt6pFNvB1DtR02KdjeJI6ooxvg56+KzdHSoVQ8j7JHrzRfiGkXlz/i
         vuM/FWx0kbxF7T6OB+R6P/mKS0EHQ1aE9yT4KcedCS9AY3/BQhxtB5fTRqrDtPH2smPG
         YVyX0wod7iKoAYHpgZwIbQm14MH8KrmpzEzEWvR+Y6n9tgAzVZt9+RWJgccIM25RiHos
         NjWVBMT/ZD9M1YaYVOH6Ryl892aibWAUbLA2CkjH4UG3ezyquG+56k5eiBfybKBuyu9X
         4f6tQs5b+JjvaiE/LQsQ0wJumpb6K2/F0//a/BCAQR5vwb732+Lw2ZAB9q+4A199f8Na
         WBSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324436; x=1796929236;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NqK2gBHPJyRBn2YxjY64rIjFbE1l6YT1GEbm6337qOc=;
        b=Bshf2IrQ+IkXdcd17z1YXFk87dkdwt5LUhhiRBW7Mj9kZM9yJTWoEMwElFd1qTUS2v
         aRtVeCLd2YyqwZg3/7Pqu+a4wDD2/vHjW01xhTxeUAIAEVAxrzldEtJJkpVuetJCXGns
         xjjbc8uqnfuxpMG7+6r97RsbVE/NAF0ni3zvZgRZ6ByFXbTZZ9a7pQJjnXS1Ft2KsyH0
         NjUQ0HDjO2eR5is75uRi9bZ0RPmAyQE+NBOZVZMXENlOV241XC9rkdpyXwE4VeHYTewy
         BFf8Rw6tyTvOU0RbfQ6m98Qj1KwSqQtYtjDTYuKVUgd7c0RJGODuuIH3Y3U+wu/OhiDd
         EDUQ==
X-Forwarded-Encrypted: i=1; AL+hErGb17lkSZ2JwwSeCI5r7y7sdUEw+6chS/3IKc7ISxVnt/PQ5TMpP5BVIM5+xRxj/j1bKwGjIPWZBJCDMDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wwNwOObagDLbrVgYChp/WroKqPY3QinkiAwGzP9wskxT2k9rH
	IheJ5y721f0kLRNKm0r2v/QdWH1TMuJb0QxJx6USyyDBRr7fe91FKecQ4+UiiZs5Oq3oqen8k3u
	VeaThBMLmMHdHJGb74EXWKg==
X-Received: from wmbgz8.prod.google.com ([2002:a05:600c:8888:b0:4b2:2ec5:89f8])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr894581375e9.16.1796324435527;
 Thu, 03 Dec 2026 11:00:35 -0800 (PST)
Date: Thu,  3 Dec 2026 19:00:07 +0000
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
Message-ID: <20261203190007.2431041-20-vdonnefort@google.com>
Subject: [PATCH v10 19/19] Documentation/kernel-parameters: Add trace_remote
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

The trace_remote parameter allows configuring a trace remote on
registration. The syntax is similar to trace_instance.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 .../admin-guide/kernel-parameters.txt         | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 176648941aec..d000bd5ed61f 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7848,6 +7848,25 @@ Kernel parameters
 			See also Documentation/trace/ftrace.rst "trace options"
 			section.
 
+	trace_remote=[remote-info]
+			[FTRACE] Configure a trace remote instance at boot.
+			Format: <name>[^option1[^option2...]][,event1[,event2...]]
+
+			Supported options:
+
+			dump_on_panic   - Enable dumping the trace buffer on
+					  panic.
+			dmesg           - Redirect tracing output to dmesg.
+			buf_size=<size> - Set the trace buffer size (e.g. 2M).
+			poll=<ms>       - Set the trace remote polling interval
+					  in milliseconds.
+
+			Events are a comma-separated list of events to enable.
+			If events are specified, tracing is automatically enabled.
+
+			Multiple remotes can be configured by specifying this
+			parameter multiple times.
+
 	trace_trigger=[trigger-list]
 			[FTRACE] Add an event trigger on specific events.
 			Set a trigger on top of a specific event, with an optional
-- 
2.56.1.915.g69d5ec7298-goog

