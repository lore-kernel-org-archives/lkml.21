Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410263;
	b=Voabjqffb4Fag64eoT2IKyVaYGQX/jx6KEJspHAqatZjtTDc6EJ1r3Xq9TArMxQ5/q2G
	 6ZEjgs2JxEmLNp8SawIhh4ydKObW+TbHGX292ivU7lGEaNG69UJFKGfXXwKnXwBsgEqEV
	 lTwokfCzOhH0JXZ/Zycx51DipEaFyOohDFhuRdkT7SPwnIwrazexh6JhEh7ATzVSrDkky
	 CKVfrwS+4/7EskDQ/GBopyc+sGgITXdQwpwcNRMRzoYrSUxnslrX+UIfacW5nPfGTY+wp
	 vpFtBUA7K2erBAo6dkvdzei0V2/LchK7YWr/FdU9uQ6cnbHwhsPCuJLo+av+UgXMlQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ao7+B4MyxdEzowbTo4+hCIpn7A03WMARYM2Oj5b7mMU=;
	b=dLKb+1lVkeM7ca3AzeTEUYNA/LjbBDwakfY0JVljQm3YRomZkQeN2lDqt0h6fl4eRUIM
	 k01KCblA0dTpApKq3ekx4GRQXCYxfIKKDj/dUgaENEP4gDte38UTbvJ7Y4PBDKW7EsDJI
	 Yjae8QVBkHQW5Ony37PDqY40tm9SganI/x4gMWgDlWbFtcKZ9GYxn96trPnfAba3DCCu1
	 H0hm425FN/KFNb0I2Xtz6mo06FJ7Thu1yhmLYe8Zf0YzCfffhItQwXX/Bplqs5xh+JckU
	 cTLSowWs9B0lLcuVDFaPf87PdthCXI8dQsLSTy97V8hwt3chyWzjCkxCOuXJEPtNy1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNWoc9WY;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFF2606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFF2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNWoc9WY
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1018542f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410261; x=1797015061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ao7+B4MyxdEzowbTo4+hCIpn7A03WMARYM2Oj5b7mMU=;
        b=YNWoc9WYNkJZBjSbdWjhFxBIlpQj5SCq5pmv83c1w2LWEOGugoqJT/MZ+X8P2Tue8Y
         /UVczUcMDfJ4xgbwLr2kJRX1ZBGC4DwbOSkwX8nOrFdjderiu9ELXVI2vD1vc5V3mqX8
         PrUkWfCM+/tA1xCbxVXCCVpwS77nHsYOugaVouPYa/KPeWu91BW87x3ipDghQb17AToG
         PgWOGhnYO0Zy8ba2gVlpp+s9B81C7+S6L5OcuO3zZq0mXJEzzUjHDazBeGkTX1lIhhA/
         UwRoqMAMnRhJQLffRBshWrLLyNyMf3aDfSUBiXVm+qgufofKtDBeqVsdh/l9xws7uNqY
         gJug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410261; x=1797015061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ao7+B4MyxdEzowbTo4+hCIpn7A03WMARYM2Oj5b7mMU=;
        b=nw7/fizH8dZzsnLNBxv/0PqfM5C8yTHtHmGwmaFNFjNn8LfYN/WpefJo660f3iRKKv
         hlMqq9CJY118kIb/vu+EA+6jr6tRAVM7+zf8eMzWpIWdUpnuS6ovW1U1ICOsSCiLpNXU
         CyPUDulf/L9w5sxpRN/Mj60dCSLmpHvKnN6B+4TTXQ099s8JIUqeu+hQ1BereZYTjqrP
         +e6X+5fZEdss7rr2jiulW07VuJEl5zcN3jypRWXz9bdRqcqbs2vok/SAv5yeMOQHo4VQ
         ZJ6tdi1oye3x75MleCqKPTFJDnqIyRJfvETr1bRqDWYgwW845JUtG+EgOeRqpScxUbXx
         +iJg==
X-Forwarded-Encrypted: i=1; AL+hErFz1YCPPGxV1C2jng1YQ5MvbA8uV7U2V1+ntdNSMNURXXpui6mr4FW6ILkGVNE33dzSF7FydDPQc7nuAZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFfBrX6V3WJSgvP0nVbbxmXKlM2l6BiLFCpZ8+BksOZVUcOb9E
	2JBP5P/1b+Dq0NTsMK0EwiVUFIEMjOY45NZihNWVoG6CmvrD7dzt3gpvBgnZQQ==
X-Gm-Gg: AZFdTZfY3AyQIm8NwqMoJDPT4IxpkiCiPoFdm4rEcMps56RUfesY9MIMJMug5QgD+66
	FOG6cRXv5bwS6/xQxlH9X5z3aCyspoEajp4KF9wGk9cvrctT97dYUa+i+jkkHV3gAS/d0/3XlXp
	r4/xwrsmE4V9UhMvHmcMZb8e9BjAzOk/qhCMfn50VW+qeyO29Z5aRpLHIbau6EUBSVOJwLEXKOL
	TrQGG6g5CNqwY9ctqMPnkWgC35GRwwWls4SU89DSPOakDCr1+pe+ySWxUez6oEmXSFtDnHfOI56
	OTYweh1v7GQU/foha3mlSV7AvOxhOoPe4Ts/ZfYWi4QilHD21JfRm0W25kqRs0Uw7hEcFCHpLY+
	d7qtd6r9w/ttikCfDBuJ5toiDouA1Dvbsp2lwdxhMr/6Y5iuGMVFGad8EsxQOG6eyI8AlvMEOAG
	juy/upwKUalRrlqZSVBooPRUl6WGKSqVl4pI7X3vxPHRfz72GvpVgJxTvFKj6OtllLt7hK+8Sfo
	n02dxDWQEhMFNPw1zsAs0w4PtLkXb9geab8qg4E/RGNuUr2mq8pdi+0VCFYFJqFHd+lgHOcdFkg
	lLgBQQL4RQa6LvABmh84zf3KnhVcGpcvAmEHRQSihYVoiLClXm1tuySM7WHsSx8qALpWh5rIGZg
	nPWsLKGe9fItDwQ==
X-Received: by 2002:a05:6000:4616:b0:4bc:bd14:2fb6 with SMTP id ffacd0b85a97d-4d1e9b1f33bmr5490062f8f.21.1796410260859;
        Fri, 04 Dec 2026 10:51:00 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm7109497f8f.59.2026.12.04.10.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:50:59 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Do not cache the event across trace_pipe splice calls
Date: Fri,  4 Dec 2026 18:50:56 +0000
Message-ID: <20261204185056.207092-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

tracing_fill_pipe_page() leaves iter->ent set when an event does not
fit, and the next splice prints it without looking it up again. The
reader page it points into can be freed in between, for instance by a
write to buffer_subbuf_size_kb.

Look the event up on every call under the reader locks and clear
iter->ent before dropping them.

Fixes: 3c56819b14b0 ("tracing: splice support for tracing_pipe")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 181b565786a9..a399707b62c7 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5626,14 +5626,20 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 	if (ret <= 0)
 		goto out_err;
 
-	if (!iter->ent && !trace_find_next_entry_inc(iter)) {
+	trace_event_read_lock();
+	trace_access_lock(iter->cpu_file);
+
+	/*
+	 * An event that did not fit in the previous call was not consumed
+	 * so we look it up again in case the buffer changed in the meantime.
+	 */
+	if (!trace_find_next_entry_inc(iter)) {
+		trace_access_unlock(iter->cpu_file);
+		trace_event_read_unlock();
 		ret = -EFAULT;
 		goto out_err;
 	}
 
-	trace_event_read_lock();
-	trace_access_lock(iter->cpu_file);
-
 	/* Fill as many pages as possible. */
 	for (i = 0, rem = len; i < spd.nr_pages_max && rem; i++) {
 		spd.pages[i] = alloc_page(GFP_KERNEL);
@@ -5657,6 +5663,8 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);
-- 
2.55.0

