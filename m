Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324434;
	b=R8sKprSb1pIkEkx3XSu1wFwxDNku/5mwQpgVOqDH1XeDxd7BJnrFZQuj3qneDCOcoNJg
	 giBNj+RnYhvGsk1DevRBD4uUXNPpQEKq7mHcGzkAiLSDxjth9TvAxA9BxcJuZT+mWWz0i
	 ViKKmrU3xQAE3tDcU12o/LtKt/VLEoPEY+9HBdL/c5ZNmjPo7PfRH8FRAjF5/WMKYFbQD
	 ncdKyH6jIRYiZFFiRzxxdsZz4WQzCCygiC67z/vbDBg9AAc0F0X4MxsvDj/U1k2EkTqI8
	 HQpb7ymcRhKdLxmDA22iHMfgwh0bYR2hpVacCgbaalZnV/U/3bk8qLKfM8pmdc8QEig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1DVpIcAxfkpANDpijMu69GpW+YLqrs8GmPc6GGLPJQs=;
	b=xYLtFI+mVVfXpfWlkc62XcPS2/nST7w+Pl/v5NvPyMuheZoQm7SGzuzfuXUTvHtRf83K
	 7G7lkimyOg+yL0bVpUQ5d1ET+XpZFLs4FR2PwAe1pyVPumy0fJaELQBJEBDrhJyI/Fd9Y
	 0clNaSDdPC8snyvcBnKZKWpdVda8NmsEeoFt8vCZAk0qebQ+tKW6H9tqmm0EUm+xSQmYM
	 PNI7xE0c0xoEqzlUr10tqp0Fp8mp3MWQDxB/WRXzKyuKTGvBHQqf50SbQtz44ObHtpOgH
	 bJapBk96hWSRBJEMv/AdAZjyG6oprHUQ7qSEsRToUnGzK4bd6ouv5htqpDzc+/qAtMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KSijA10s;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AEE60A5BD7
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AEE60A5BD7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KSijA10s
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso1256085e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324432; x=1796929232; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1DVpIcAxfkpANDpijMu69GpW+YLqrs8GmPc6GGLPJQs=;
        b=KSijA10sTadDlMHZEYdTuArehu7MxXvwHVNpyMne3+JasE4mDdBDZVr9CnwNcd0iyM
         8A8seKasOdwRbJbY7Ue0owfOcxVollybLyKiE43SjIe+J7dF9Yn0O2PVCHi1SGKhn/YE
         JSOt0nNtvY1cfhgE3wPXATfEW43HRxtXZr78D6x5H8QzqTTxSMkCo9lm2uu/5mD62Kqx
         cNKo8j6U9Y1ZbGAZDnJg/c4v2SqGtPNgAz4wDgwviDKJ9Pd1QrbfNfRxxSUqjTAZ1cfK
         TMABiWeTk0TMrqICN0B2wgiRLbkMViUFFdMCjade/LcfLuJwm2qBlJmkSwHNBQYSvU1N
         joaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324432; x=1796929232;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1DVpIcAxfkpANDpijMu69GpW+YLqrs8GmPc6GGLPJQs=;
        b=0qZMRY0eLuFF/HRwE8Rk3gFR4hX5fH0M5Qufe+b4+wtNacxOIrXMs+aqSnvabO+bz4
         g7w6srFkdl9BrlkoI5Aj1FzyBuOu093cJbrmHy2V1qHHGpbfvutM4cnJgH2+1NO9kTZo
         m+fPlBqNU0t7tbSoGyrjOGSLeQ69o39iKy4vD4IDmYyzjX406CiTatOGYqyqPao58ocG
         Dj1GuAKEjKS0YihI242psFIoOsuHS+dRXV4IAe/qr4F88SlNV8UaNqVcQS1+xIHulqod
         WGTuMvIQ+fvJ8HF2tnU4SVOW5YUyAhSg0bBk9f/5Sc+O4jj+WtN9gxfT5B+hkolRA6bT
         6ufA==
X-Forwarded-Encrypted: i=1; AL+hErEnFX+AKEwcNwQIylMw3qhbHbDim3b5BdrtfNR5r3sTUHWrypCBxVtyA9vWMGvhwPPqbdK/+zjCPY5vV8A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oaIbM478bLbWaiB+DJkVMg5Cwiiw7AJQwwrKowKRKnK0MZFtD
	80dzlf3uPL7Am4kvGC4p6za8/pFqEwWtQs5z/s8rTZ9Obl7isJVrAef4FGt2wj+SfEjJUqMJWXz
	xzZ/aeGCRQjhqlisoX/2Tlg==
X-Received: from wmg16.prod.google.com ([2002:a05:600c:22d0:b0:4ae:2747:b6c5])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b31:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bbe1972225mr54461055e9.6.1796324432081;
 Thu, 03 Dec 2026 11:00:32 -0800 (PST)
Date: Thu,  3 Dec 2026 19:00:04 +0000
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
Message-ID: <20261203190007.2431041-17-vdonnefort@google.com>
Subject: [PATCH v10 16/19] tracing/remotes: Add poll_ms tracefs file
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a tracefs file to configure the trace remote polling period. Keep
the default value to 100ms.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/trace_remote.c | 44 +++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index a317a417207d..7a79e43dcd46 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -1137,6 +1137,46 @@ static int dump_on_panic_show(struct seq_file *s, void *unused)
 }
 DEFINE_TRACE_REMOTE_ATTRIBUTE(dump_on_panic);
 
+static ssize_t poll_ms_write(struct file *filp, const char __user *ubuf, size_t cnt, loff_t *ppos)
+{
+	struct seq_file *seq = filp->private_data;
+	struct trace_remote *remote = seq->private;
+	unsigned int val;
+	int ret;
+
+	ret = kstrtouint_from_user(ubuf, cnt, 10, &val);
+	if (ret)
+		return ret;
+
+	if (!val)
+		return -EINVAL;
+
+	guard(mutex)(&remote->lock);
+
+	if (val == remote->poll_ms)
+		return cnt;
+
+	if (remote->poll_cnt)
+		cancel_delayed_work_sync(&remote->poll_work);
+
+	WRITE_ONCE(remote->poll_ms, val);
+
+	if (remote->poll_cnt)
+		schedule_delayed_work(&remote->poll_work, msecs_to_jiffies(val));
+
+	return cnt;
+}
+
+static int poll_ms_show(struct seq_file *s, void *unused)
+{
+	struct trace_remote *remote = s->private;
+
+	seq_printf(s, "%u\n", READ_ONCE(remote->poll_ms));
+
+	return 0;
+}
+DEFINE_TRACE_REMOTE_ATTRIBUTE(poll_ms);
+
 static int trace_remote_init_tracefs(const char *name, struct trace_remote *remote)
 {
 	struct dentry *remote_d, *percpu_d, *d;
@@ -1169,6 +1209,10 @@ static int trace_remote_init_tracefs(const char *name, struct trace_remote *remo
 	if (!d)
 		goto err;
 
+	d = trace_create_file("poll_ms", TRACEFS_MODE_WRITE, remote_d, remote, &poll_ms_fops);
+	if (!d)
+		goto err;
+
 	d = trace_create_file("buffer_size_kb", TRACEFS_MODE_WRITE, remote_d, remote,
 			      &buffer_size_kb_fops);
 	if (!d)
-- 
2.56.1.915.g69d5ec7298-goog

