Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402203;
	b=Yu5rQDiWM+L5byaayo0Np5JuPuwKGeINTaGfno+rN9gSDxAbKiFfz/F/3emGTBR/a+IJ
	 C0lBsIXZC0Xt6ge7heyS2TkCeip8ev/LMlV7xYKPf0R1GEDAV1mZCwqS+uUNEwjCsCma7
	 USYQvssSC1wTij/7cEf5kAjqDtoA88OHrwsYWw0VAYutwxPDS8KX7OY7sS2B/87d2DG47
	 3zkGeCMvNINXGr+g6mStwT8WRm9lnQ2bvaBj1Nxv4W5JXBzfb02B0FMxG52Mz76jfKqlK
	 PM3EotnA3c7zoDuXyl44Z0A100FYkEMXBxbydWjRDvhiHHus5MeoOYHXoVWvtWoixow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yBtDg390XssWqUB1VaHbjlBP2kLIyM/oNW7uuTXJDAo=;
	b=Rlu0SX/VdTESOFjPaxAd+pKDk0gVd3hcBbUuRYiOoi+gey9VKoU1FbqIPmRA6BlwXOx4
	 nKhIQidiSjIpXZ8vRTYUYSa9A//MPhCs6CIYQJiYSauMLWobRNL/ocMIWLX5AWK5uVtCh
	 AO0Yetqzc5VH9P2gzwE/ba2BOWWOgCUW6Yq5QJ9SJgoheL7POwZSA8VE3yN4F7ZZUMhd/
	 6F5KOI/ED8dZL2t1myrt8PCU7bh7IGkpQ8CsuyoOMlgwXS9VVX+n4qQVeZT7goolehNaE
	 TYu4tFo07nAdIKGoHh/PpPubFq6gGyyS4mdJGGuscETmVu+DRk4K+fWPsF2ALClCRew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gO5SD5eK;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7363606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7363606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gO5SD5eK
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3ae93a86008so500484a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402202; x=1797007002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yBtDg390XssWqUB1VaHbjlBP2kLIyM/oNW7uuTXJDAo=;
        b=gO5SD5eKG64haMO+jCtSSou3yXnuBnztT5sljhFRwXEjSUU/PoCcI2lHUQYtLyyiDk
         6R73uaCYpfvxMJXZrvLs/ZAgHmYl3753gagmFzUf0mFPqKjSncCx2flRh/8yLCdkJyca
         qay6aNGw39nj1ZcpU3hQAjMnJLP8DOH3XiHsOTIcpKCu/0Uk/q15vvHk/7J98ub2DpbM
         nHJVZUCLYyKszYgtgWoAkgM+HTVQHU7TiopXSb5vY3w1dCmsGlm8bWebPZsjw96Cb4gm
         +zlmismDwb6ycBf0XbOv8f9ye7yUCNyb3apfeeor0YDxtErB3a3/KN0lrsP2GkDfdr/p
         3IvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402202; x=1797007002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBtDg390XssWqUB1VaHbjlBP2kLIyM/oNW7uuTXJDAo=;
        b=ogd1v3ZbVOqFr5nWT0OqspdReKFtcX9dYMm99RLFvv+yPXabV9fKjWDny3T97p9uFu
         WyhO9FDWiKE1KK39ox8tgAcFkibdMwiMSeo4l8gx4V1e4iNYZT/t4dctFIoQOocVB9zo
         MWLxwTGA/e6CI1nSW0lcYsc08yZv1ojRAZ6GRyAsyLH4KTbe3jHTjYroxAuzlnq0PQjm
         sEUiU529UqhR7i/KctWbOuvgWcqxig+VBVtTP94Bp7CqD8670/8m6JnZHTFtWvzE5eWK
         JfqKSggNs7RQGIi+S6n0+3eOMq8d2AQQuwDC5WvrehWAwazbMevRqpDcdCBrqZLjS7Hj
         w3mA==
X-Forwarded-Encrypted: i=1; AL+hErH85K84t0BbMlDMB3makoOyYX/wI0UYWfKdseo1LqLqf0Mag5+JEPQ/5PSs75SrMmmcyR5C4cDhaHrNBto=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlCsYE+aPobB88TVA0G4fjAKQeWeUnoSbcx2xxYofIFIoSZCx6
	gIbNp9Qv9Q4HmpubM2g54VV/izoiu+rhwAT/4KS33dcLLRGvjAFz2qWw
X-Gm-Gg: AZFdTZfbSd7D7FqH1m2JG+/6rIjgeoTn/gNbCCzw6b9fq/AG4RIGXrpbQlXUX5o98Mw
	ovUedR6Uo8SjHbJTxNBqTg2tP2tTaxyu+E3cNWofKWwTMT2V2U6LDMzIuuxqmon+2FOb6EfSOlO
	2vjf2DKAU4L16cPM9BhonIsJ+bkf3V/O1MzW/WKjbkGod4tWtlhGsTooUIusQIOaDcqqVQgaDpF
	Xp7jJLw8J9MZh59J+h3BwOSEmtyumCXl9bixbHempzuCoKOyX5fviO81jkCpF6VQuqZF2xcQL17
	KD/rBClvtOUyvjh5WddQKcYIg7BXiKglaUHAGdaXhjO0RxU0IWvf4E3To51yRCrTpKJ7c6Zom5u
	0PYB/GeSY5TNr2DXBJdh6wWajgobvpOhuYDQUGAsu7uHITlwpbbR7Ds2h7eyOiJ6gfMCxMtU6v9
	F7fRvVcMmhHEjW2R/afnnclGfEMwzsH9FdyZkwvKK2zM5Z3za48VQAfB/7oxCsiF00QINjr/XmI
	qrucoMB+AF03Wl/Hm4fLUMyHDhtHZ8qLX8KDyw6EGuXIb4wOsdBOblLftPv2P0uY7JvpQ8WN1Ws
	2RFySeSKqQamUll3pQGxv4PqZpLRRwr6WGMcFFgp4vKLVKg=
X-Received: by 2002:a17:90b:4e84:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b5e06a2655mr2201446a91.52.1796402201835;
        Fri, 04 Dec 2026 08:36:41 -0800 (PST)
Received: from localhost.localdomain ([165.101.49.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm4682299a91.9.2026.12.04.08.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:36:41 -0800 (PST)
From: EisenWalds <aerovynqueque@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	EisenWalds <aerovynqueque@gmail.com>
Subject: [PATCH 1/2] tracing: Clean up find_event_field() assignment-in-if and type truncation
Date: Fri,  4 Dec 2026 23:36:29 +0700
Message-ID: <20261204163630.17660-1-aerovynqueque@gmail.com>
X-Mailer: git-send-email 2.56.1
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

find_event_field() assigns str_has_prefix() to an int and uses the
assignment as an if condition. The int type truncates the size_t
returned by str_has_prefix(), and checkpatch warns about the
assignment-in-if pattern.

Separate the assignment from the condition and use size_t for len.
Also drop the redundant initializer of p, which is immediately
overwritten by the loop.

No functional change.

Signed-off-by: EisenWalds <aerovynqueque@gmail.com>
---
 kernel/trace/trace_events.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 394d7cde1..b5cbdd31c 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -263,12 +263,14 @@ static struct trace_event_fields *find_event_field(const char *fmt,
 						   struct trace_event_call *call)
 {
 	struct trace_event_fields *field = call->class->fields_array;
-	const char *p = fmt;
-	int len;
+	const char *p;
+	size_t len;
 
-	if (!(len = str_has_prefix(fmt, "REC->")))
+	len = str_has_prefix(fmt, "REC->");
+	if (!len)
 		return NULL;
 	fmt += len;
+
 	for (p = fmt; *p; p++) {
 		if (!isalnum(*p) && *p != '_')
 			break;
-- 
2.56.1

