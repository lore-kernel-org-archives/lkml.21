Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749008;
	b=Gnaj1G0pZ3jYlGX0VM/aWbmtJsVS06Chpc4Hx/KPuhUqb0P446P19bLCJ2K66Buzjq2Z
	 gadJcphhCGgh82ZeMfJzB2Gql+pMfDwzUcsAMThQDPPZwEEXbvfibJPSPTCldMdFPa1Wt
	 tWK3BEqqUJhV0Q/FhN3UPfQzILOzpgvNHAcbOKwDxsIl45/wmB4ZPof10V5xQ5+JbUmBK
	 KFfYMmTv1s4FFd5YRWkqqe/ByYkumU3DdeDQSk7qhKkbSYtc+v7aK8UhSfXbZwx8ZMXwS
	 /SJV82AEg7hW0EU1VHkWqMZkIQjZXNncn/6MBe0jVYRfuMUKNquFBHMAe6sNrCCsASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pkAMwvNaddubRNmn46u0ZyPgqSdt16S2aPFegvJLICU=;
	b=KQl3ODhYlkU6fImN15upXXsbFaxgM4sVzEagOnlgQp6Ox1hbTwQ8TZWrEhNr7NlWieLu
	 QrndN0Cw7VpociJqEPlR2FWRNEbjB0XsVpsKlxoubn/F7ZcJBtUzIj88rqpCNUyA0EWtN
	 WorTA8EApBLeF9axAB1bn9QV7Hc5plrHmuMBBiWX/Tkx2yiW6zIxJSFfYv+IWUmxMYxw0
	 Wfzl72Hp/qCUDkCfIBOlD3J6Q+5RvrGnzugQ4o/066vyHTJe88dNqY5yYK4t0HuZxL6i3
	 haoW8NrAyGtKl149LfopCTCUle+0ya+e+tBc/jCFHQmG23HRU83xNoZywimjfq7OaVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2L08kqT;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09424606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09424606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2L08kqT
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso15353887eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749007; x=1799353807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pkAMwvNaddubRNmn46u0ZyPgqSdt16S2aPFegvJLICU=;
        b=C2L08kqTsKdWgJJL/os9kc9us49wkmoP8O3SdtduGioeeQWWJBmijU2amiNfcXuRgZ
         1PS5JH9KAGd+iy9GYm3upTPijlc3iMRHrZLwxuE7IDDQp3f2E/G28ySHiek27edPWTb/
         q5N1dFLcO/g1X+DSwLe27XrOIhhujo49bTWO0DuGzKzOF0L/2n3GtCU4SsdaAo3t/n8Z
         KDzLlBFb2KD6ev/e+gDSa9FxpXBRVeYQ9cMEbD0Oqtyq9dFZvqS/VlLTQ2988TGp+pjG
         o0oUDS41WAMPQLEgJrSyxuV/CV5Xpdqe41IHUamwjbb23xOcmmZlZ8CKGJnvN5ojfZ++
         6TPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749007; x=1799353807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkAMwvNaddubRNmn46u0ZyPgqSdt16S2aPFegvJLICU=;
        b=V0KqWy89vy/oWuut0YJH1G+0tdAhbXTFB0H0V9iCIo6WNPsm3j5oTS77pteM1gHU1r
         UKJ2yA74eI10+hqEAIgfvDtQxEZ/1tjkXQQkhZdRne1U1ZTn5dGTuan997CF7S6ZMtxF
         56ThvQxwX/zDWUy44dYhcwS71vSGNh8P3r5yL7IortRuhhcS1nJctqCnl56COsDon51T
         GZH4Rwt7cYycEN69ZwVRdelTYHNeyjN/zQ4PI29CddljhutGNFU2Na4aS7ctlDnxML+2
         cr1N9LJhNz8pi1QpN959qFPM5xGd2N7GQ+S5KU5h89yp50Mv5sG0HwVk/h6zqtELA9+F
         bRHQ==
X-Forwarded-Encrypted: i=1; AL+hErEzaNme3UX8qBmR+QZV9AFhS4AzjYNVO//sSgKNLjr6Sz+YXR2xVheG+sBo+2+Kkk3Xgfyfta72YGMqLPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0xOtBCQF0B3Y9toUVsgRmKXTjKRXF7nwtUm0jW7470ylo0tEH
	DpAWc1rMxa4VeiEfvKJfxd+IbGZfYV1z9hYL+Dy61uUZKT413vJScOFX
X-Gm-Gg: AZFdTZehS0BTVfGnSBjC118M8ym62nRcMXg3meiSFLtGsvbHw7b78HGZEAN6LI/AzZt
	bVj1I9vOlG8I1fQ72z4jI4w5zLGLP3y+7sdZBHvZKRCo89eyphTfya5Ddx3ET/DSUF1SpebxSTI
	rHHMBeAu6n1vR5ZO3/fKyWWOFMaMUjTAGPXTdaYIZneZ8VwmFGYWPDUG8fl+XBrcgskpM6n91nh
	xOHMyo8Rj8GhftTj9tQfP2aY91N9iNNyJpgd/34uibwecMMQzjKOAOShQosS31YXGrZM+nb7S/n
	KcdQduNavFf5NsIXykblE5jQRX0BfKUgmnVUFKdqxHZCgs+M93mPzXWQW1hDTU8XcrtRouklgzv
	YC4lt/42bBF/mgkxe0jr9bvk+SLUSeicZfFq8Mx5SlghkpRvz1sGcmUK8oiioLpalSh9VW/pnEe
	uE7zoHXEtp7RFy8DamoAV76In6R+7Mf/31/5WtazdNIHBdmpUcyjK+rXj4sqwh/DT0KXjoEdjxt
	RYO1P/wef+xe2dO/PzEa80QvDqNyIlsZM0zfPkcbLR/yAxJeURsJnQRd6Z7GowxQnEoj3+yMkUm
	sLVhdJCghU9PKWY9edHYNqmkq1HJ+KZiDuk=
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr47493174eec.11.1798749007028;
        Thu, 31 Dec 2026 12:30:07 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm72740811eec.20.2026.12.31.12.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:06 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tracing/osnoise: use xchg for timerlat kthread release
Date: Fri,  1 Jan 2027 04:30:02 +0800
Message-ID: <20261231203002.3226915-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

stop_kthread() clears per_cpu_osnoise_var.kthread with xchg_relaxed()
and does not hold interface_lock, while timerlat_fd_release() still uses
a non-atomic check-and-clear under interface_lock. If stop_kthread()
runs while release is between its check and put_task_struct(), both paths
drop the task_struct reference and release also overwrites the NULL
written by stop_kthread(), leading to a refcount underflow.

Use xchg_relaxed(&osn_var->kthread, NULL) in timerlat_fd_release() so
only one path takes ownership of the task reference.

Fixes: b484a02c9ced ("tracing/timerlat: Drop interface_lock in stop_kthread()")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 kernel/trace/trace_osnoise.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_osnoise.c b/kernel/trace/trace_osnoise.c
index fbba422..51ad5b8 100644
--- a/kernel/trace/trace_osnoise.c
+++ b/kernel/trace/trace_osnoise.c
@@ -2633,10 +2633,15 @@ static int timerlat_fd_release(struct inode *inode, struct file *file)
 
 	/*
 	 * We are leaving, not being stopped... see stop_kthread();
+	 * Stop_kthread() clears kthread with xchg_relaxed() and does not
+	 * hold interface_lock, so take ownership atomically here as well.
 	 */
-	if (osn_var->kthread) {
-		put_task_struct(osn_var->kthread);
-		osn_var->kthread = NULL;
+	{
+		struct task_struct *kthread;
+
+		kthread = xchg_relaxed(&osn_var->kthread, NULL);
+		if (kthread)
+			put_task_struct(kthread);
 	}
 
 	mutex_unlock(&interface_lock);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

