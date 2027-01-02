Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886771;
	b=kKHM8x6opKIkllXmmpV5NWr5JJV17LQW/781Iijp/z7D0J2CuKLYNZ357HMauOob0Mvs
	 qVaR2glBB5KNsxdMop7fxOjsGhHvsyxSegypu4CXl2aFwmyquo9iovInKlbYPqj4ooRR8
	 YkdMqWgXXNn6c5bm2VHOD/cczvX0jnNQNonSFW/PKkQGSKuvVPEs7nMyw6hWWxvmnPMLm
	 BkjrR0TZiOdeSqLnB5ae/R43xqt0c5LVtCROprGbfHSjRcZPQp/9B8AVLQBAxnDXe42mY
	 nxMoVvdFTAx4bCyrqdWrsqrOyfq+/G68V+6hjM4a+i3RZPLXnxlnA4gjEwY3CBXEr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zQlYS4jYWlEJYvBZMulWZ/caFRPGziW7zt6B8hCEaXA=;
	b=vR4uKZuTxe0Lj4KZYJz5mo6rOUpsUDDbyOgGwh7nMV5u16QhZND0yKFz08O9U/4PbcCm
	 N6Lr/5p0HCYVqF9TicK9ZqLTgvr3S/mkCqla+uv5ka7ToWdkCwo5ZXfXozPk7XDybWKGN
	 hMpq0KlTabdCmLOqcECBfI8asrRv5rgXYbv7zxkknA4zd5yjfl9utCw9JLbHkt+MkGeiI
	 CJuP89AAaESOc9gM9q7EFHhjdFQF/WPnjELAlDv242XydfQLozbRf/LXpQQIzNTd1bMJD
	 7dUx8XHiFBlMzPeoXXpNKXfgZA7nwE5Uk8CfJOH2DLSpdCsHdSsiVabOHwS4S6c3R2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjoTgdp;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD97606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD97606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjoTgdp
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso4154818f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798886769; x=1799491569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQlYS4jYWlEJYvBZMulWZ/caFRPGziW7zt6B8hCEaXA=;
        b=CSjoTgdpYMVw0x/jjxvGuCD7RaLFFFCzzFB9zpPfUclxrQQrqxxgsDo/yJxOhQ8xjD
         EuNvH6QXuvJms3/+VYZ/oEm9oCx8eurbWQqVXgJl0q37ViM27ey8QZjwjUmFMCP7mvUu
         +ZpojhpTf8Qu5rO/KCcznBiOaabobSsQq+CMhs0a929AdI4giI/bstQV4NlJndKKSYZY
         B3S7JWXUOcvidRYaxiFHH72t0XaZptx3Qz3gBvjSxOVF0h5W9Z6/5U0xi4ATntA4E2mN
         NRyHy8j97vbkOCddNt3yfucrl720Pv5tUBLO8f2TfB6YALGT0jB0Ekr961Rv+vEwrZwQ
         j8ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886769; x=1799491569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQlYS4jYWlEJYvBZMulWZ/caFRPGziW7zt6B8hCEaXA=;
        b=ADYnyNey7I7BhpRryHjiPwbhGiLmE0mTJcPy0L5v4YNQ9xJu9jgXQh0x4rhZJIY7FH
         EuMTNpXaZD7XUpZNjViwCz2I9mpTVCvz8/xh/26JPsmn2hwoMRjhhIC7QJnOJJ9Mnywt
         AZAewCCfBZSGpsPhzVUWwt5axeA+GFnGC6Jf/1Ds2GcLiDXel22odBUEX2GmXuXWIjUu
         44W4AxNRbMAIHKHUnD+FGUfoewYbfY/hw3euA1AD1UO/SjTlJC9j1YYprC36d1QaZ0Hk
         WNZxzMClfXCs76OH0IZHfxEbSwBRpL5DxFx9llnlBgrSg46l4g0T0lNt+CfDsdU8EzPK
         JFRQ==
X-Forwarded-Encrypted: i=1; AL+hErE6zZorSUCgMCF1tyv6Vtc/6uyAOjFoeQNbAXbJ8uyC7Zpy+RR/UdPfY9r29Puwf48SsHe98J54rou8ttc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIHPh7zpHAfSLxI1Te8fGwDcQclsXBaK2LqayYqx9aeX0tVrfS
	g2CMbXT+4EENYxEfDlptuoc+xkp20Z8cBwHQg1w90v0iOs4UqO3o6FvI
X-Gm-Gg: AZFdTZc7MOC1HzkL1a4DVrGof0XHKEzN+2UR1g6DT9Tx3lxM5HJK/a1wspzn3nrfrH3
	B1C96K72+M/+rg7er7pl+rZELVQ6uJg6QWcwcK9blO24uTNRYcMbcPaP9oyMUYXpOuofALKSs/v
	fPQKu7JqlQ6I2FGyMUDomiYdgcArHrEEqjwax2rVEBmwixZfLlUGpyT0L1jsx8nFA/lO/dmzlUG
	Tsi9oNS5zfcvk9GQ7sw07qafzkGJsL7IbEpZrS9w/cn4KDBM04oDJH6QG/C+h+3PTIUffX/MmXM
	LHhAjnUWnT/V5uumdhThpGB2AHzf9hPrq+4lrR9XfldUxLhU8kdjMbkTi4BQ8/28Or/FLfRlW/V
	o5NFlUXoA+tfoeOzRFrtD/VHjA+EpXyfS9Rn+m+tqB5mbqa21pYfMk/ycaa8L/tgJEfotBUgKVH
	WabU70mwqQKfGBeFQdWZ4JS5kz/Hyc1Ad5+qRoN2twhOJCFDIO4gEXcI9fkdrW6si7KOYhQi7qC
	wjBE3WLG+k4p43uP0HDOfGUsnVru6veSfrc1G9V26Jd3JMfeveuQk4kNcG6BVdQN05DJhlagDda
	yqcwSzqtxEwhzYPKVOpNGtXgIwj7UCKgZq1ZcG37i3OFHFM6NuW71vtAwKGMeFtIXZAjDfINzyQ
	D9swEwL5YsRJtAgZwbJMlWQiM7mfBdfaD+aY=
X-Received: by 2002:a05:6000:18a3:b0:4f2:88f1:d1bd with SMTP id ffacd0b85a97d-4f288f1d47cmr2810022f8f.37.1798886768676;
        Sat, 02 Jan 2027 02:46:08 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm63917276f8f.45.2027.01.02.02.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:46:08 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	vdonnefort@google.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Take a snapshot reference per function in func:snapshot
Date: Sat,  2 Jan 2027 10:46:05 +0000
Message-ID: <20270102104605.68741-1-devnexen@gmail.com>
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

The snapshot command takes one reference per write to set_ftrace_filter,
but a write can add or remove several functions. The count can then
underflow and warn, or leak and make mapping trace_pipe_raw fail with
-EBUSY.

Take one reference per function instead.

Fixes: 180e4e390978 ("tracing: Add snapshot refcount")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
References can still leak if ->init() fails partway on a counted probe.
Sasha Levin's pending "ftrace: Free only the new functions when ->init()
of a probe fails" fixes that.
---
 kernel/trace/trace_snapshot.c | 55 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
index 1d1edebf6f3f..dea4b5a29f5d 100644
--- a/kernel/trace/trace_snapshot.c
+++ b/kernel/trace/trace_snapshot.c
@@ -897,11 +897,36 @@ ftrace_snapshot_print(struct seq_file *m, unsigned long ip,
 	return 0;
 }
 
+/*
+ * Each traced function holds its own snapshot reference. The caller of
+ * register_ftrace_function_probe() has the snapshot armed, so it is already
+ * allocated and the buffer can not be mapped.
+ */
 static int
 ftrace_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *tr,
 		     unsigned long ip, void *init_data, void **data)
+{
+	spin_lock(&tr->snapshot_trigger_lock);
+	tr->snapshot++;
+	spin_unlock(&tr->snapshot_trigger_lock);
+
+	return 0;
+}
+
+static void
+ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
+		     unsigned long ip, void *data)
+{
+	if (ip)
+		tracing_disarm_snapshot(tr);
+}
+
+static int
+ftrace_count_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *tr,
+			   unsigned long ip, void *init_data, void **data)
 {
 	struct ftrace_func_mapper *mapper = *data;
+	int ret;
 
 	if (!mapper) {
 		mapper = allocate_ftrace_func_mapper();
@@ -910,12 +935,16 @@ ftrace_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *tr,
 		*data = mapper;
 	}
 
-	return ftrace_func_mapper_add_ip(mapper, ip, init_data);
+	ret = ftrace_func_mapper_add_ip(mapper, ip, init_data);
+	if (ret)
+		return ret;
+
+	return ftrace_snapshot_init(ops, tr, ip, init_data, data);
 }
 
 static void
-ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
-		     unsigned long ip, void *data)
+ftrace_count_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
+			   unsigned long ip, void *data)
 {
 	struct ftrace_func_mapper *mapper = data;
 
@@ -927,18 +956,21 @@ ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
 	}
 
 	ftrace_func_mapper_remove_ip(mapper, ip);
+	ftrace_snapshot_free(ops, tr, ip, data);
 }
 
 static struct ftrace_probe_ops snapshot_probe_ops = {
 	.func			= ftrace_snapshot,
 	.print			= ftrace_snapshot_print,
+	.init			= ftrace_snapshot_init,
+	.free			= ftrace_snapshot_free,
 };
 
 static struct ftrace_probe_ops snapshot_count_probe_ops = {
 	.func			= ftrace_count_snapshot,
 	.print			= ftrace_snapshot_print,
-	.init			= ftrace_snapshot_init,
-	.free			= ftrace_snapshot_free,
+	.init			= ftrace_count_snapshot_init,
+	.free			= ftrace_count_snapshot_free,
 };
 
 static int
@@ -959,13 +991,8 @@ ftrace_trace_snapshot_callback(struct trace_array *tr, struct ftrace_hash *hash,
 
 	ops = param ? &snapshot_count_probe_ops :  &snapshot_probe_ops;
 
-	if (glob[0] == '!') {
-		ret = unregister_ftrace_function_probe_func(glob+1, tr, ops);
-		if (!ret)
-			tracing_disarm_snapshot(tr);
-
-		return ret;
-	}
+	if (glob[0] == '!')
+		return unregister_ftrace_function_probe_func(glob+1, tr, ops);
 
 	if (!param)
 		goto out_reg;
@@ -989,8 +1016,8 @@ ftrace_trace_snapshot_callback(struct trace_array *tr, struct ftrace_hash *hash,
 		return ret;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, count);
-	if (ret < 0)
-		tracing_disarm_snapshot(tr);
+	/* The functions that were added hold their own references */
+	tracing_disarm_snapshot(tr);
 
 	return ret < 0 ? ret : 0;
 }
-- 
2.55.0

