Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324421;
	b=jGTyAZ3mCas7Su+O/+ZL0a05Hq155MjbJE//JTL6ZqEisfDYitd5G8w/EaRh5hg3iJNt
	 FLXdLUVQ7kXHygwU+Ossx4DhNz+4Z6DYmKHmj7QcwJ6bXvgmlINuSZVVd9sLYpYk8VUOR
	 Sz0ExtgUMz4dU4Bv43juy0RqcbYswu8yTN4TdcbtnGx/fJNhrFjgh7eNnanHlRkjrbtLG
	 OLJ12z42NVeX99VlTB0AxVaNorXBH+6+hvLq/A7s0S0GS5glID5W8V6ULZcYsFey6aq90
	 nVM77pCFldehmk9ZDwzhbXOZDWjihqwUkxZjqv4/H43Q12x4WVbqXxRcSDBzNJlt1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vJSDv58OtcaRWJA0emqCumw2bU6cm/f2IkY3P8QZDbo=;
	b=3J4oy3T9EeDvdF8KkVaVh6z+us8oT9nu85vJBS37o5WbuB0AkOcZWJMGF/WRfVakJ3yW
	 l2t/TkEgZ1JRJtTrqLxa3ZgPYwVoeK3RHFGrEIB9bx3AIAQxp4Gdn47uZQRAu0ZOJ00kA
	 y1FJWmKH2qklo/+45USMMJ2iOBbVxsHiTmRz6JiN7Jfd79OPufXLZuHkGW1bmHfA1A4P7
	 GysZFVQwAjXfXl+cdIQ7OxH95PsPgVt9rbq/v2a9M5n6hKspN0/Fh91El4W3ynpaJGfyt
	 ul7x4SrPcUFQN7r2rCbbY/txfcfw1/patGylNTsZuax/v2snH9nYskN3RaS4rIRI0Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J2yO8zdl;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A4A606A686
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A4A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J2yO8zdl
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso721405e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324419; x=1796929219; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJSDv58OtcaRWJA0emqCumw2bU6cm/f2IkY3P8QZDbo=;
        b=J2yO8zdlm9wzsN9mPCCei3rKq/q8WjTYFbo2iPimKBI8IbX7RAG0+yOOKYmhJl3Z37
         Ls1PfHXyNhadOiOfD/0U787L5QHKdjpaHETxOF4WBy+kzl+KvqEUlbEey4E9Wo6v9SR2
         5baK+rFt3yqt0jgKt7f8NtU6XhHGs54AW85oiEACa5jaqE90oSlf0cVnjD/D7J75Fyhq
         F18v3gWX7b+TbBUBmQOY6TT2QnZoYxfj65N7X+SrF+e/whbUYsqKMJWYlln5Ub2o6qUV
         cown5z7XDiM0Xha/VvLNeAf1uRgXMDsAO2EXdhNWnPMN71iCjAU9MvRpI0glyHDDxf2V
         dbAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324419; x=1796929219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJSDv58OtcaRWJA0emqCumw2bU6cm/f2IkY3P8QZDbo=;
        b=eD3mJQvhCMcdrvBEuLFlXWz87pBLdEBHmnkV0y4M9QIRP2fbsahzhODbK7rdvqw14Z
         RC6aWxJx4Q/cg8X5Fa1gXqw6zKIMHoUEQqbiY1Xk7HBRw/1w75RTxTAMeifGiOXWvSsY
         2iPdrx4W/vbv5AK9G66Ga6T5ygimkAYT0ElIclSAJN6L8By3rq5rv8zKKR7Q0n0SSKiX
         EqrryrzpUKw3BksK8e4EAq3DhiNDcDQl/g/HsuHBoeL4WL+Fyb5tVem/HcHrTgppqUBS
         3v/2x0vzzlvPjKic9MNJbz9zZlPxNwabnLi5SdzVUiOHYchdC0ZcNgo8RMS+u6FeRz3h
         iS7w==
X-Forwarded-Encrypted: i=1; AL+hErGr933WIzBgYBJqtVFmxUzXfoX++vvZEW5OXaVK9EbiP3c5sLLdezJF68CHqFj/SQ3y1thyySPZ7ldlkd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FuHlvFey+TTI0hnM9xRIUSlFte5raBe2/geXkbqfK97FNRn0j
	eaUCHp566Fj8Lf+ox8uvzNNcJBGlb9e+Tp6SJkQuJf/it/iQrU3kWoxDAia0ko8x7gHDFQV+2n0
	GCOyKR5t6aZAHUGznY/CL0w==
X-Received: from wmpd38.prod.google.com ([2002:a05:600c:4c26:b0:4a1:e780:89af])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr487496555e9.15.1796324418486;
 Thu, 03 Dec 2026 11:00:18 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:51 +0000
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
Message-ID: <20261203190007.2431041-4-vdonnefort@google.com>
Subject: [PATCH v10 03/19] tracing/remotes: Use kstrtobool for boolean tracefs files
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Use kstrtobool in trace_remote.c where possible. This is more user-friendly
as it allows a better variety of input strings.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/trace_remote.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index 8a1a0c4ea626..bd1b26cd981a 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -235,10 +235,10 @@ tracing_on_write(struct file *filp, const char __user *ubuf, size_t cnt, loff_t
 {
 	struct seq_file *seq = filp->private_data;
 	struct trace_remote *remote = seq->private;
-	unsigned long val;
+	bool val;
 	int ret;
 
-	ret = kstrtoul_from_user(ubuf, cnt, 10, &val);
+	ret = kstrtobool_from_user(ubuf, cnt, &val);
 	if (ret)
 		return ret;
 
@@ -1151,10 +1151,10 @@ static ssize_t remote_event_enable_write(struct file *filp, const char __user *u
 	struct seq_file *seq = filp->private_data;
 	struct remote_event *evt = seq->private;
 	struct trace_remote *remote = evt->remote;
-	u8 enable;
+	bool enable;
 	int ret;
 
-	ret = kstrtou8_from_user(ubuf, count, 10, &enable);
+	ret = kstrtobool_from_user(ubuf, count, &enable);
 	if (ret)
 		return ret;
 
@@ -1235,10 +1235,10 @@ static ssize_t remote_events_dir_enable_write(struct file *filp, const char __us
 					      size_t count, loff_t *ppos)
 {
 	struct trace_remote *remote = file_inode(filp)->i_private;
+	bool enable;
 	int i, ret;
-	u8 enable;
 
-	ret = kstrtou8_from_user(ubuf, count, 10, &enable);
+	ret = kstrtobool_from_user(ubuf, count, &enable);
 	if (ret)
 		return ret;
 
-- 
2.56.1.915.g69d5ec7298-goog

