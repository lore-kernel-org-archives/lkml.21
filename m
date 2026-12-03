Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266374;
	b=W1UB8LUDv2ilVlSvET9cqWzzwQwQEiQm2BiT0XLZsZGzFib4+i5eHaxSaZoCKGrql+M/
	 rPDtCqcpAbVvwMIFw7JnD6tmW8AX5AMBvwFyLoWfgkXwhJFDsqcFLyM5TsMEWwbkiDtJC
	 GB6PLUmJhpEanErE0Z3Cg6Te+KrpqPQx5qwlZfvU03IRY9GbhGfZL6c4VZuDt9lRdXwiF
	 OliNqr+QXvUzXarTolw+q+DQbTrW7Oh6l1+b+KO02u1ueosjp3Ch3b4gajfqQHVstIkyl
	 CA336GvKqS4/DjYkuelC+dtUBajkN9qsjHYGSKgfhbYrgoXFQoDi9UiiJOhYYnWA1Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+SytFZ9R5aUqrIVAYE+kWEG3TiOuJIyk3LUYjl6zoDg=;
	b=w6aJ7s8cYUR7psPYe/oafXr3/WWs9kQx3qTXCdoAmisd03mboRn5uv0kmauiksNFiECP
	 mg+UYKFnW4VNRAjvwCnj0eDKsiMpPsgRZ/DO/6Uvara9m/9UhaANR5yg/S3JdyV2dr5JY
	 Wn0xyTFz5bR7Uf7g1nLDKCu9DvXJUhXaonILusDFOfy2IbaJb4z3ONfWWiguDcZ15I34D
	 wLH0pQf1PLd1Vgked/1AYemFv6qUlI7Iqrf1/F/fEQQocEjgbKo4lVuFIXC4DPW4Yd6B6
	 5hYhCF4BU2EkXVm+eYCwRJe/X2kZKKsLEz+kBluN6fQJ0t4tcG2FXDCaM0yRlfCCqfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKH1eQAl;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64730606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64730606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKH1eQAl
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so6185282b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796266373; x=1796871173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+SytFZ9R5aUqrIVAYE+kWEG3TiOuJIyk3LUYjl6zoDg=;
        b=oKH1eQAlmA05+aH8Kk8aPS6Ec0mpGYc7yRu6gOZKydkUfSyXQFZtabzbcv3dfT4NYb
         jKlGhir56tKV9hwbXcl5iQLxDy0X1KiZkDJMlcRAQrSJhPQCdbB5oRl6Z86+QZpwHK8i
         j8BQFTiLsBFdvMjCJtA81kXxmdLookG1GV/Q8O7LCqRDKwo7U/pwX6shRHDRdtteRFdI
         97B1lHZ+bufFyz8j2wtZJNv+g7JEFXNY1uKOiwB5jWtj2V+AgupY5HZqb7VhAYWiz1Mo
         h3n2sEw9JwRHAMzHdij1dw/EHhgVRyI6Mb4vByeI7vQrqWtBVjcxvRZbjGWKwY/T5B1j
         5l9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266373; x=1796871173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SytFZ9R5aUqrIVAYE+kWEG3TiOuJIyk3LUYjl6zoDg=;
        b=eWYa/yznbgsgu9oiZUlkQvMMofebYxoKq37S7e4RbfmQyn6Rzy2ggjstOGnyYYuJrZ
         mlPXpJyHYNmmIVaSW/wwCGYV3ktl+QZ80WCp1MRGAQgbDN/6tbIjWQtrSA5k4erKQzXx
         njt2U2Yw868R01lOlK3SPSP9ggndWNs0A2lVB5HR1lvn74qk6+e525CM5eQRMqDe0xXk
         HdmFDB8sEMjazmVxeplPTowQpLqA7b2xKkdZG9iTOeH/nKSvZ8L9Og5KU+LcU8FlpKtv
         rtHQ2C+rHlM8wcbU4ddI0Hw2hxLSPfBauyXrK66ypYZiGZUjelBLzJvLhxF0U9T9y1aJ
         lXHA==
X-Gm-Message-State: APuU4Z/MTAhSYpeG+L4Bhbl32inOFxJicowsX3Pzv3kX2alVSl4PBDx7
	XOt+ZC7U3e1LXGkauORdsRojvPfVFMKthXL2iVT+GT9Ko25h4DpLYkDf
X-Gm-Gg: AZFdTZdm6jwNsZEvUWeEljZQjELbWZuBbvXxJFNidNxpNZ/n+ZlbW0nBKvXRym1nivw
	yTOMkfbgLyfy7WDDJKlaQnT6AqeGa6MnMAwbiJ4JFaupVzMIiEuAaao/qSiLkhpDThxSRn6erKV
	9c31CNwbKtX9IFX54p2imlV4JYYyjo9ARqfrc699r/+XgS/Ut90pRaJ/Ex7fGigJZgayq76nJzC
	NV+hnZWLDMxlpQ+nhp4oahPzLJr6CPa9TdnhqOSTN1H4ZBGyM4NDs3yaqhM6qUP6XFVDaKTB7Mc
	iZaQQooZgMVsu5fBUvFzmDFIR4V6CE5UgQxJysNY7Tgz79fHc25/HG+LRpHAiC11r3JUhJCaShs
	b2fOXqlXfOyhuM2jRuuAfqnP/8H7kDtma3RuUD2h9iKOKbEeRbElfvn+iCGiURUQQC5fSNF6/io
	DMA8xcJAYC9OiMFbs2hugSTcDdHv5NyTO2u90uuRzOj5m/3HiitGCRdpe2ZMsf2C30nmainSaqp
	yntLQPZxq8ACuGKNOwGtcSWqVd+z+Avb+a6GSMlpRnQDAHT6uv6z+9dn6IymSHb8Wo122M1talk
	8e2dNL13GuwAD+EyeWC982H2HvtYDVGPIRGv9DTV9f9QJNIlDSW7E37iGEwEXxiPIeiOPkG0E4a
	6ldGpH5M7Ckp8RokzBz8=
X-Received: by 2002:a05:6a00:21d5:b0:86a:c062:8af2 with SMTP id d2e1a72fcca58-8c8792a48f1mr37224337b3a.3.1796266373495;
        Wed, 02 Dec 2026 18:52:53 -0800 (PST)
Received: from localhost ([211.249.71.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f16b41sm22845141b3a.56.2026.12.02.18.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:52:53 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Make event_enable_count_probe() count atomic
Date: Thu,  3 Dec 2026 11:51:46 +0900
Message-ID: <20261203025249.2117813-1-jaewon8868@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Concurrent callbacks race on the plain count read and decrement.  This can
lose updates or turn 0 into -1 (unlimited).  Use atomic64_t and cmpxchg
for the decrement.

Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace_events.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 4722d9a8b222..a9528c4bdd8f 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4399,7 +4399,7 @@ EXPORT_SYMBOL_GPL(trace_put_event_file);
 #ifdef CONFIG_DYNAMIC_FTRACE
 struct event_probe_data {
 	struct trace_event_file	*file;
-	unsigned long			count;
+	atomic64_t			count;
 	int				ref;
 	bool				enable;
 };
@@ -4444,7 +4444,7 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 
 	edata = *pdata;
 
-	if (!edata->count)
+	if (!atomic64_read(&edata->count))
 		return;
 
 	/* Skip if the event is in a state we want to switch to */
@@ -4452,8 +4452,16 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 				       &edata->file->flags))
 		return;
 
-	if (edata->count != -1)
-		(edata->count)--;
+	for (;;) {
+		s64 count = atomic64_read(&edata->count);
+
+		if (!count)
+			return;
+		if (count == -1)
+			break;
+		if (atomic64_cmpxchg(&edata->count, count, count - 1) == count)
+			break;
+	}
 
 	update_event_probe(edata);
 }
@@ -4480,10 +4488,12 @@ event_enable_print(struct seq_file *m, unsigned long ip,
 		   edata->file->event_call->class->system,
 		   trace_event_name(edata->file->event_call));
 
-	if (edata->count == -1)
+	s64 count = atomic64_read(&edata->count);
+
+	if (count == -1)
 		seq_puts(m, ":unlimited\n");
 	else
-		seq_printf(m, ":count=%ld\n", edata->count);
+		seq_printf(m, ":count=%lld\n", count);
 
 	return 0;
 }
@@ -4652,7 +4662,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 		goto out_put;
 
 	data->enable = enable;
-	data->count = count;
+	atomic64_set(&data->count, count == -1UL ? -1 : (s64)count);
 	data->file = file;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
-- 
2.43.0

