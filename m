Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958965;
	b=AdQXkxrTIE+l9VOLfWSh7oRBPRGPxaP+CEjiXGjLUnkUq4gLMn3yEKOS+aoHX4tfY4Jh
	 i7216MxfH9NAqgNus/Gfwn47eI7XHwm6cXSgX1aDW/znXVhMDT1lXiDMC3mq/hC0x+C+s
	 ExLA6cQcmq0OdirJSf8uOOq1lgLJcuyghkXICPMGntMGqoO0+rkofY2Fz6o4bQ/cLl60S
	 sDjL4KuCttSjdCRXWpWkuon5LRFUxSjSUXX3qQgq/LLQ1f2Ojw5U8jzkTsRqWWn86W7tL
	 RlnTbZCUVLl9/zK/Xru529tb1mqcf7Cem/IUuIOnIy86UCUxGCpVtOfLCzwhVXL+GmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kmpXYGNA9xHdgfujTbBrKbDEB9DGzsyQX+uscw0O5zE=;
	b=FvEkrSkhKsVMjewT+vObRNCilZt7ij/JrwCoOLuQ1Xy+bdZL4jEG+DrcyYcggNY6qlR5
	 ZfMy5ymbflrPfkwO1qyLHQnHZvM+X+ZQJSV51ACsqd5hg6CPeis3/eSKcBYCpoeYvEC2h
	 6ej09MX3E7YFuGG08mHoZKg5Z1sOJ/UUQ8YzL62AdJ2nLZ3N+qYZwLyvvlJo/nuOSPT1e
	 QRy2WCdqV0o8/BWY7/t5iboEWKhghYeD5oNONYQgPAKuRCWZxdVDoYW5HqEZgVMlAYThA
	 5WIXVFGuJ+nRDOPYyrFnOhJWuYHf9vbxKME5fJ5+8byQ0m4bnqv6oW0+/Shhbdn7mYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTv2Fa1T;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650DB606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650DB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTv2Fa1T
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so6788836b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958965; x=1796563765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kmpXYGNA9xHdgfujTbBrKbDEB9DGzsyQX+uscw0O5zE=;
        b=TTv2Fa1TCdwnIiDZ5xtE/krTSZ3AozSFcAMlMLm3KaX+jOUH2LVbozRTOAfmEi5334
         +fMoYC04TXt21fcwbKdQKQxH8hPZWewGjhYsmRt0vApTW3h4NvfDjshBK4ubGSAfTTUd
         fQEKS0UYKNI8L/xaNO4XF7v4lUvE63zbhLwqUtAilBfxf+3W0P3kL78gB8RPm/1+lgp8
         p9zsfIiETLjpqbhUdXw/iSCzu/dywnhTtyZOlYKTibzOiZhlloX4Iyp/+IKnJ6//eG40
         6ueMe501IgOVmA7uNn+Z8baM+6L2CDFnS6HG1lk/Gysvm74Vla5liPlNpUTQXdDiT+Rb
         TyNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958965; x=1796563765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kmpXYGNA9xHdgfujTbBrKbDEB9DGzsyQX+uscw0O5zE=;
        b=PcSwgV+26xkztlKb8v98lw/uRnzphVtKwWep7kMdMy4C6at7Aic/GSdhA1QGzJkcSe
         aPY/fmZrDicNEYAUF/9wRAHymhMZtDNvSiyP+9/nnFpxhDkmjMeaQ13721AdReX0N34I
         V0Qcy7nu6jcQ+oAOLPd97mBJMsjFtproh5a4zsJ6pFlgMN2WQyQe4TktpPkmkt97xaXX
         wn8on2tRD24Z9iFyDaHehM3nSJGPYYvFiiLxlf53+S05YoTjOlu4cNOsCPnnVIrHCHaa
         NnTnmXW73oc4VhlxwGzWk57SMrPDIyQGwFqTPzkhChM1t5wVhocOhiMasATyINBHEVjL
         y4RQ==
X-Gm-Message-State: APuU4Z+CRoaN6FI1Yhox5iQptEjGPvgWrqyISZFLj+5cryJcUcafRwLa
	/a1/3pnvFTMwm7iZnh9licv+xjCb5sNcioQvRYftYwZHNh36pc+c5nv4
X-Gm-Gg: AZFdTZd4YDkxjThhrgqXr6IXQnQS7YjKW5mNytjepHj4U54lgspm3f9o4TBpnSIvwFP
	y0uCd5WR7YMGLCuCGqFZPgkoA96+UozEqMem3k1KYaoTvB4O3sLi3m906XoQZxUMxWVySlw+ZMP
	KWKS/ENwHXcFafkdLNswF3McAxpFn0T8YiZYReTXBF2DZC/ghwvbpZsO9z3S6eeIcZQR3ccdnt+
	02tIgSCgdnEmsU0aA+YqfKVkBBKXbJVAwo49KTxexpd33ZhS5nPv4RdsKCnGzFPB8ispoC9PFC6
	SUun5oG4/yglUJe9AdsqTih3cHYpfgQxZiq8jI0E4zRoSx3vizN6mulqSDI0hgJStIFYXJWNjst
	CYrG1KAWX6yEdA9BM6TEfQoSzWVyachKgO7BBZI+LwqoWVSCTt92YNRRVN0iPCRm92Zw4T6qWC0
	DKP/5M7MiaDO1wVw0+VzzvXvi9qcPp48/W20m9WfjXq+wScGNJObmRKnlXg9x47B+mqe664+Qxr
	KuAfs0D10D5Ei6gy/4T2+Dtm9X8S+CtPYke5PcJ4IdA+vDhqJ3PBlGWlaXC6YZwnC5Q7Hbu0/es
	MXLgemv5HNJ5r3q6NPND6HgrWuKmUUOiGxodbNUGqMMETEVk/hlcAlHIcCEZMvBk7SxzjBRHTbw
	I3Lv5eKciz3ChgoDLQqA0
X-Received: by 2002:a05:6a00:1d93:b0:899:915:792b with SMTP id d2e1a72fcca58-8c87d70b7bamr29375667b3a.54.1795958964633;
        Sun, 29 Nov 2026 05:29:24 -0800 (PST)
Received: from localhost ([182.216.53.174])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm15647404b3a.57.2026.11.29.05.29.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:29:24 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Check for overflow in buffer_subbuf_size_kb
Date: Sun, 29 Nov 2026 22:28:56 +0900
Message-ID: <20261129132918.852689-1-jaewon8868@gmail.com>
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

The KB-to-bytes conversion in buffer_subbuf_size_write() can overflow and
wrap a huge request to a small value, which then passes the page-order
limit and sets an unintended sub-buffer size.  Check for it before the
multiplication.

Fixes: 2f84b39f4847 ("tracing: Update subbuffer with kilobytes not page order")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 65b9d67647e5..45cffadd52f6 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -8337,6 +8337,9 @@ buffer_subbuf_size_write(struct file *filp, const char __user *ubuf,
 	if (ret)
 		return ret;
 
+	/* Reject values that would overflow when converted to bytes. */
+	if (val > ULONG_MAX / 1024)
+		return -EINVAL;
 	val *= 1024; /* value passed in is in KB */
 
 	pages = DIV_ROUND_UP(val, PAGE_SIZE);
-- 
2.43.0

