Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273935;
	b=pIq4nHlwCG1S4yEFIb/4B/cDJTbirB2XBEeJ0BKMhfjH+kvTUXQ8MdMBru+BhVF9qeOU
	 9p6V0hX77Yv5EpbQJLnG9/QiyJlBdKQsHfBwaf4TKVhGFMf+XqikMxYPlOVmypR79nMSW
	 ajDqpuvAFRA/yJ56H9U77IjGveYd2d4iGrGPG+cIBDIAhwQpMCxYyHIFN1V4suMiUJFUo
	 mt0qsNUdL6t2yXfWLKGya0Mqyh+NHZJK5zjaWg5z/txWsRXB404shkY/zU3OrE8y69ni0
	 wfFnGqlWkwwGCszBcw76PX7m6qqXPMO/ulV3kpgqAi3Iqx5yn9yabLHToIaGil3VA6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CwEPubGY1h2Dt0luyMdKb6azl4bl+AAsouSEl8wlEFY=;
	b=bjljPnSJpUx4pxwjNkD5p8u96ehnrWOEBwG878fMsfyGkP/DXiUGpa4X5TJ2MZPBU2Gx
	 KKMIQATu6+BJ81sQI6JK2gsUvIfHp+fHmd5kuje7z/6Y0IrFpTw4EKs1MWkeHU8VJlI9+
	 tt50hMTjRs4zVzM5IufEmNCRKn+ZTwwqLKjiuSq89HXiwdZgYd8Tz6zzleahYEyRq4bHF
	 H/255+7/Tw3huDnFp+zWko/Uj/iFwVY6c4iq5kQlyYI+kurc6SdS3Shqq/2hTl8G4WA7p
	 jmsUDPFJwajV7yQ65inkQ3KBckn0xpVSrwX2IfFkw+M+PdSxHpolOoGe7kyjIK8ytmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHydOy7C;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F418606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F418606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHydOy7C
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0464dd6b6so85368195ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796273935; x=1796878735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CwEPubGY1h2Dt0luyMdKb6azl4bl+AAsouSEl8wlEFY=;
        b=lHydOy7CTmaSVYdbgqEsSe5JuyxWFFbFTtdZtc0F6WOdYOoAeGUBWZ6MAteetUhJXW
         gXx+dathINTpDzFjpvLwa6WyrE3cRWIn7ZZIKwQXGVUvouqzVehKCGvA2S164dbkkwhn
         UK4mXpKxfFoA0rGfe7iRo88OjEnwt3zm0rWg3zSY42hGapGGY8oVJs774sM2S0tmxqsB
         oWmMkvKPRb437lsvk2wUggjQIuk0FQR/VVleCPgrC6jBPXDvGgHHHd6kncqti2bAtthF
         ALrrnUIouHXZvbJvaEJ5GqsLxuMrvpiIjhqYjF7F4U1PYheJOSSO/LGEBGBPjR8BryQc
         qr7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273935; x=1796878735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CwEPubGY1h2Dt0luyMdKb6azl4bl+AAsouSEl8wlEFY=;
        b=cjW7wMipvnwLDUX26yfxlLS+ynDhlRn8Omb2+abFYx1lnII+vRpZZQdhPcnZC9Fflq
         rspol3njfD3Jk68NPXc9YIhJskI/sgatpo9XuS6sq5zXeTdnCo3Wfm13UeVMm3xv9Ohw
         /BphN4OE7RHOeUADJ1wB23/cKgvvDHmEAkW0DWLxRsK86HIs9uCfO67ZNVchhmlTWt6x
         nX0ekgojqSA9ivliGRXdTSY4Bxc1GiSDNBQqz0g/gG9NhP4FGKeacjgsh7APAHSbb49r
         Yf7dNiYmNDzJzUKzJGiLYgCuGZZofW6SXi+nBI4LbGQjZ6W8NgfgGjh5ilcIEtRXnfCj
         EDyg==
X-Gm-Message-State: APuU4Z/+mhDnd/wVN+JK5eY2YNDoFT8ybBGhcajcd3XjVpozdEFkN4UI
	CX6aSGP+uLV1dRjnbqFixni4O3mCUwqcviuz3z7lYFYhycxTGovFcwET
X-Gm-Gg: AZFdTZdVtomV+/J86DpmR86wvdIFcZ0UpKfyVeXSrw6L41W/A3NXJ4neH/ckf/c/zbI
	xKJ6yPd/o+b/UIw/kgPftW3xGlai2RgqPsu7hG3bNaI2fN1KRE2CiiAx1nCJDm5TLDxED00zKy6
	nFSIxTmWj/cV7D+RBXSR27Rpi6U0g6YDAkBtMpfDCH2JuPl9naFFtKTaw2VKz1Uxiu8PkgQZ8g3
	Ot57M3DZtzSpSMYu+RRX9APSUhOJwkN7veTxez0AvEMOnqKCd5fHAzULkUnQt/34IQqJliOTYiK
	QxMfJs9edgmOqbL6ZoxhhSwengxUJNc2cXwtNUT4eOd1W9gA8202O9Mg3w7sZII1/Zg8mDuGOWc
	U0vRM0iSRbotr0qZNr0sZqPRzIrbWOS1P2hHLhWPdd6VrzF9y7CNNTBdCLL+oFZ23aeLt6Hxcjj
	jNw2HoSoCbfNkyGdFKNDbGhthrTrK89BdgYD5LztiqN8MuPJuFXAZlzHdkx+JfEKSQ680P134mK
	d6h/G/XarebrrOIafN/s1fy7zcBHEHeBhklRuyiwZcy9FhPXl7SEx0wCNQTpP1UKV0brjDjTDhI
	KffvvMGHxRVZVqbDsBGscvGeCNhl0KWIPnkBbXxIT6j98E9NvV+j7psvkUWMEBhaRXyUiHc/NFc
	lUtlaovKJYbP0dsxcOMo=
X-Received: by 2002:a17:903:fa5:b0:2f1:7881:8202 with SMTP id d9443c01a7336-2f17881833bmr43046435ad.59.1796273934530;
        Wed, 02 Dec 2026 20:58:54 -0800 (PST)
Received: from localhost ([211.249.71.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm213965525ad.63.2026.12.02.20.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:58:53 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Make event_enable_count_probe() count atomic
Date: Thu,  3 Dec 2026 13:58:44 +0900
Message-ID: <20261203045851.2243395-1-jaewon8868@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203025249.2117813-1-jaewon8868@gmail.com>
References: <20261203025249.2117813-1-jaewon8868@gmail.com>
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
lose updates or turn 0 into -1 (unlimited).  Use atomic_long_t and cmpxchg
for the decrement.

Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace_events.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 4722d9a8b222..1cc40213e2a9 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4399,7 +4399,7 @@ EXPORT_SYMBOL_GPL(trace_put_event_file);
 #ifdef CONFIG_DYNAMIC_FTRACE
 struct event_probe_data {
 	struct trace_event_file	*file;
-	unsigned long			count;
+	atomic_long_t		count;
 	int				ref;
 	bool				enable;
 };
@@ -4444,18 +4444,27 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 
 	edata = *pdata;
 
-	if (!edata->count)
+	long count = atomic_long_read(&edata->count);
+
+	if (!count)
 		return;
 
+	/* Make sure we see count before checking event state */
+	smp_rmb();
+
 	/* Skip if the event is in a state we want to switch to */
 	if (edata->enable == !test_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
 				       &edata->file->flags))
 		return;
 
-	if (edata->count != -1)
-		(edata->count)--;
-
 	update_event_probe(edata);
+
+	if (count != -1) {
+		/* Make sure event state is visible before updating count */
+		smp_wmb();
+
+		atomic_long_cmpxchg(&edata->count, count, count - 1);
+	}
 }
 
 static int
@@ -4480,10 +4489,12 @@ event_enable_print(struct seq_file *m, unsigned long ip,
 		   edata->file->event_call->class->system,
 		   trace_event_name(edata->file->event_call));
 
-	if (edata->count == -1)
+	long count = atomic_long_read(&edata->count);
+
+	if (count == -1)
 		seq_puts(m, ":unlimited\n");
 	else
-		seq_printf(m, ":count=%ld\n", edata->count);
+		seq_printf(m, ":count=%ld\n", count);
 
 	return 0;
 }
@@ -4652,7 +4663,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 		goto out_put;
 
 	data->enable = enable;
-	data->count = count;
+	atomic_long_set(&data->count, count);
 	data->file = file;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
-- 
2.43.0

