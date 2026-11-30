Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051885;
	b=xZO4C6C71+Z3udWhlwm3s9l5X6Nz+aVigfadrafJI/fQasJP1Lj13KYVbP3jsj+UYv94
	 1eE/zoU+QH363oBxDSxgFMOfz5DA2Pjm83ezIcj9z+i6GcUUEfPhhHohZBVXv/QHjmCMo
	 LJppVWBrZLp4a1gzXzxSc5vQCfbOR0ASX/UPnbI/sSvsmhksb6bewza9xJUjTu/wtP5FP
	 1Xw0EEiULyT6aMPP4d0t9XIkrHFDABy957RbALOo//OcEj60dTTZRrGukeM1reQUaXL/9
	 WKpSjZ/rCt3cL1P07etE2TugCMu0Od24LaIS/juVcW3unyZ3yKVGZ/hmHNzW6IQm8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jNRSU8BiDhRkwuvQ3l0f6kQvcnRhRohJUxaP79bao2I=;
	b=tMOej23h9eD/kWz8u6oLvee43fuBKlIfY7ojLXuuHZVrEM6QqgB6By4og/x4TabcA84Y
	 l2s7bvJYg/Fz5hNUWcodfLCvqI3jcDv3RL5Yf173rxuAzgLtUcxpt73TE171reo6h32T8
	 qAYxyHdAAdhHUVgZq0rDpyvSAPI9CQ9blanmhR0JEZBKrOUrebdpjyVYKHlQ6iLNONDqq
	 axIyj2xEXCytqQn7T7ii/VV4wUC/4o02oXSGwe7V4/kwgOAYjIvOtRuv+1fyK9JtYYyeI
	 bMYwCmiidsxns1CubkzTFDbTJaQjFMX/NbHEQUevZyeNwkH7CzRYp05OTGfF8mnIbKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOIVXlmD;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EAB2606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EAB2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOIVXlmD
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a05b210703so4952762b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051884; x=1796656684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jNRSU8BiDhRkwuvQ3l0f6kQvcnRhRohJUxaP79bao2I=;
        b=xOIVXlmDtu7tKxyGCFJEdUTG29zDPRUQtnn0TxLDbQweReNS+dhVknciuA167+y9mI
         OjsrtyzTUBBherBEYLREYdILbUxh4m6UUSy7E+/8pFzPIgCtEZoeouTvKZhV6Qz2Fnbx
         /X/ncHs6iVkra6yOr+QrAwSZcjBeeEjGfrmwwxiViEL2GmqjkvYeXkzw7pUqPm3F2rES
         sz6CyKAW9bH7s1l7SmDU3LNQQaSb9xP6F73I9E0RHPxkZswov9q/FN+ieEyhzyeL5Rpa
         O0hJOM4K95DGmwPmIjHoGVv3oUFPfqlnFLzhJy2KyAbLAVYLz1xN5Q42b9yIYlq0TdW5
         o0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051884; x=1796656684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNRSU8BiDhRkwuvQ3l0f6kQvcnRhRohJUxaP79bao2I=;
        b=qcw3+DwV4avfovUMhw6QNV+tUnr5bs+8I19fc4s1hpGopSrE/uj68gYJSKlKiCnXd/
         OI0dB0cDiHp2cHwIb/Lkhu6VN7FObwmgKPJ3nK8R2UjjMnNKtf2ifSSppzoIt8u0kVWv
         rZ8f3sOb9GswKZJYTdAytFiD3ra0WwFD5rBFTDX6kWo9ZDD3DLaL7ke5nSTcwUlsdVhd
         AOEDrUXORpPf0nCY1KmPP47N3UYHChdnl6wCyKsH+bAiWUIdSn5OIE/3EI4xUA6nJqf8
         QcExBRAZmBGIfkQGh+FmRosAUbGGch7GEr01kxRSxJPBOGHviVJuvz9wUA3QjR8EKTiz
         z/Gg==
X-Forwarded-Encrypted: i=1; AL+hErEke8P3jMlgW/qepjLAyjB2X8pz0Jnj8CUpEDlQ+Ca0gYJkqdGWzbPq1uOE+SHi+CVNQds/Mn9jjnvmy4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JEIO2uX//sPn7kyxjbeuzDgMww4m3naEb2IyeyhR5kKjMaKRN
	LVMra0ZsKBoe5OeVaacp9oMK6xtG52QknVTpUba7VFG1OZ4OMWVCe+Ql
X-Gm-Gg: AZFdTZewupy+mbUU2NkYeeru4CgHIbtQ5CkSQUaldH08bJGHrYiSPyQHnfNJA6uxOAe
	wmyjpsOEKikyZ0vGUwTWkXwVfWxtZgID+qflTGCIzoa52AfxQG2iIsuRLCiqZJ20O8DCjLWvAbE
	tWJY+Z1XUbapODquVKSFaBT1QByk3tLBSuh2+ygj4kWHlOiAoAkvH9KbQdVpmvKfzREWDH7lmQe
	agVVwvI85I/UTaxquKpWiGGoggw6AMP9DWj+my+NtEHgS06OK0v0Odi7EiYSFgc4eGQ2Y2jDjrq
	p6SOHVsUwePWx1/ZqNmns8KYKcR5i4BFcvftIypAPgaJs7P04zVg2fZ959YWqdIVyQsbzDqzjTU
	K2/l2aqHvoDVUkrg9oPsNK6DWMrLC7zVpytVq4Zjk97HYdVFLojQIqekIiTQjFXdFzOiP8w1fpr
	m2qojXX587qeTpkz+O4s3Fh9eKsAmlm3sovGsccQy+V4nyQtd5lqXTU4ewq2Swh4vW5PJXVtJ97
	RfH8EmA4r2A9B6kK5uqGCdHfjXpH6nk7fYhNoH4yTPtad+rJU0f06s9uol2aCgRY3vBf4hmBitT
	OAvAAYWtsZKlP4xs0/1VZoUS0KP8yLhqnJmzMMkpVY5YJDeNRCaIRUVI0UYWapff
X-Received: by 2002:a05:6a21:170f:b0:3e2:7643:3098 with SMTP id adf61e73a8af0-4014c34e75amr38237433637.67.1796051883589;
        Mon, 30 Nov 2026 07:18:03 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm17888499b3a.44.2026.11.30.07.17.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:18:03 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	kpsingh@kernel.org,
	matt@bobrowski.net,
	ihor.solodrai@linux.dev,
	emil@etsalapatis.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf] bpf: Take the RCU lock inside the raw_tp recursion guard
Date: Mon, 30 Nov 2026 15:17:50 +0000
Message-ID: <20261130151752.1529419-1-rhkrqnwk98@gmail.com>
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

__bpf_trace_run() takes the RCU read lock before
bpf_prog_get_recursion_context() and drops it after
bpf_prog_put_recursion_context(). With lockdep, rcu_read_unlock() hits
the lock_release tracepoint, so a raw_tp program attached there runs
again from its own unlock until the stack overflows, even when the
program is empty. lock_acquire recurses the same way.

Disable migration first, check the recursion guard, and take the RCU
read lock inside it.

Fixes: f7d327654b88 ("bpf: Have __bpf_trace_run() use rcu_read_lock_dont_migrate()")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 kernel/trace/bpf_trace.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 19e6b51bb2f0..69cc4d23ff3d 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2134,33 +2134,31 @@ void __bpf_trace_run(struct bpf_raw_tp_link *link, u64 *args)
 	struct bpf_run_ctx *old_run_ctx;
 	struct bpf_trace_run_ctx run_ctx;
 
-	if (sleepable) {
+	if (sleepable)
 		scp = rcu_read_lock_tasks_trace();
-		migrate_disable();
-	} else {
-		rcu_read_lock_dont_migrate();
-	}
+	migrate_disable();
 
 	if (unlikely(!bpf_prog_get_recursion_context(prog))) {
 		bpf_prog_inc_misses_counter(prog);
 		goto out;
 	}
 
+	if (!sleepable)
+		rcu_read_lock();
 	run_ctx.bpf_cookie = link->cookie;
 	old_run_ctx = bpf_set_run_ctx(&run_ctx.run_ctx);
 
 	(void)bpf_prog_run(prog, args);
 
 	bpf_reset_run_ctx(old_run_ctx);
+	if (!sleepable)
+		rcu_read_unlock();
 out:
 	bpf_prog_put_recursion_context(prog);
 
-	if (sleepable) {
-		migrate_enable();
+	migrate_enable();
+	if (sleepable)
 		rcu_read_unlock_tasks_trace(scp);
-	} else {
-		rcu_read_unlock_migrate();
-	}
 }
 
 #define UNPACK(...)			__VA_ARGS__
-- 
2.56.1

