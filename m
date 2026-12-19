Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686953;
	b=XnNm5sKwalTqeBefK4LgytyF5kyq5F4eX+/NmYFAZ37Tgh+xW4HLwV2BOgJbgA3zgSVr
	 YgsK0bAZ9/nxBxX79fYaCj+4BFBwptLqnIWHPckcQmTRmn+yo9+dgWQpckRcxykTq8ulq
	 by2GPfmpORcFPVKpNdfGxcOvq8Qi6Fv2pG88Captm45Pg5uWewoSkzTlIffI0bU8EWK5O
	 KtxTVk6wO+HfNAVBRrl5NiTWfRAeVKNXdcKV+tHsA7WUeZYBBqC3pb9RMtz5L3ArUmiJE
	 NnHBntjzKnofBYj/I1363GdyP6Mmt6pIG/grMcv/y7ltFotO5Dgw+vj9KGE8g2UBF4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bO4zlhjx0twd3ResKWIi3nVFKtE8VjDi9og1R5NoIDw=;
	b=w/VYtl0x7qNMYnTK6BDg4dBKD0uti05HYx/W4XNnxM09imut0ar3g2GVhpZDn9nyRR0e
	 oiHrCk5C/s5EfgSlVlEAYRnLPnKwF5NjGQ6rSRnvzjxzNLCOfA0PYIg1/oh9cwj/bBLPZ
	 1JYe+E2zW/Rq/d4jJnQ7vIN8Vh7gjFEuxd0yNPoAhgTl4ykLqLXZn03RiDf1HKojzowMX
	 H3fkg0iBthwabkHpk8FV/uQvotTbPplfsKXkDqhzmnXwzBQBLpLQxhwEMjTTRQEfbEj50
	 M8z3Fyntjfdpcu4Mziw3glIsmi48PUdI3WfwSzMou3+05AAwJVZqDnhtNQOH4MlyzKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGbXxHL0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A53606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A53606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGbXxHL0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20436225e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686951; x=1798291751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bO4zlhjx0twd3ResKWIi3nVFKtE8VjDi9og1R5NoIDw=;
        b=BGbXxHL0pfdY3tn2LFA81NpdTxifIIFGL8pX0ngi/ZZmH8C7FymP/HW1WOsqDo81ok
         8QqtKe8EVHC5tsiKUdU3P28xiYxJN/0gpwFpFf2XssyZey06ms4bYxg6GtgpZFNA+EXF
         iyexI149jKmScsYofMGGVPZg+Guii01qn3wUViP56W5EdvIn89R8jyOhSrjDUUJMUhQM
         b5+JQX9+6iilS6yL+hZToFpTeDF7+OI0baapNOrm28iFaRj91KSdvFVyiVMLDiosQAr5
         v0h9UwIxMUYGiROgW2hudl89+uUuDae/LYg5zZM+SjeFDAaM0I/WSJ3AOxbUDKEYOEx/
         gxmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686951; x=1798291751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bO4zlhjx0twd3ResKWIi3nVFKtE8VjDi9og1R5NoIDw=;
        b=tVHzex9aclI5d69uFLOHa/wJn3kgZ/vOmJPcLGMsHkUwoTHzvfj91O6V+ybjlB9wJX
         C5g3TwiQ8m4pvT99YSyFfVaDEElsX4k6qB3OBJW3yT+zxas3le2exP+LswRs1poTV95X
         QwAYJ5VFaIgeu+aeki1vh9jGJ2mTzHQhooJK/dqGkaZmPLgt5YvuR/fNmIfSjUeSKiWJ
         OEwm1BQsmJu10yzLPa7SATYIBMxREeBUcF0IfOl3Ms9XfpcB/Bzev27MIBNI//nuB2fC
         ISnPxzdAmZF5dBc2WVAxf4nR/5kxydXynMFJhzp9eVTBq6mjBiXKYDA0Rp+b4RVJ07uc
         zogA==
X-Forwarded-Encrypted: i=1; AL+hErGDtHqyFVrvcEGYZreGi7vls3c41aCa7kUm5rOKkwHb+bFfFBbLR4xWdhYpX0tliWKxQ8r0zpC8t/bGh2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfaShqFpWoBRAZqSe3je/NPEXME0/Fv+FqZbZB2xh/uw7yqlxa
	fLShO9YKKz5/zCOwBwND0Y26Nt8Jr+Z99BQ130YBfsuRnrLG2t294iAa
X-Gm-Gg: AZFdTZcNOs7EpWKT1Je+1TMDDrG0BPxvWGXOyC7sy9XRzQSzunLc1fjEx9dS9+YmD37
	DC/fs9QGSpCI5IojSwR/ix32vAF7411h7/fOcy7lgdVWlZ3N8332Ujw+8s6D6dBMl4kG/4qDRyo
	eFQbK2k439g5u6M7TLpFrk48HrmFlpPqIsDV0oJga98LJwv4mA5zXpjBZ3Yx0YoOJHo5xDTSR+u
	EU4I8Mue5o66ez3tZuxV+iW9W9XEX/MVts8xsUrJBk1dunK6SKzWaSDE3cvQq+M6t1RPAsI3bGs
	aNVTLaysEGjqWnrpcvDXiySxA49aUaAggARK9nbivxarnfCGR7DIyEtXAXFmRfo3mCZcE4iawwu
	ULe7yG2zcZyMKfloJG5iE4qeWi1+8SSZ+C48cJT4ZR4qjpC3o4Z88D4kgWJ4/C+Zcu33+tM7YWS
	wKNQFKtyJ4x5fZDd0oe/v+yg9whdRDkDqpfT+m0JM87OmkRPOGlDir1DDudlmcgg28V7S3ILu8C
	tIh5ZLaNXn3kYxHduI17o1f24N7A/kVhlVls+JvmmTZ/8Y0FWfI46Vh8KVJD7PXiMqHJyEd+C8B
	EKyQMplb335DqWUGlc/vy0Z6x0O92Eht9gW9Plup9ao5V6hSZDlGWe4g43jr+VpE0tvUeGKsd75
	6tdIkz4aNgrrlaCqIPBxjomC/3oUAQSg4yKI=
X-Received: by 2002:a05:600c:4f4d:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdb28c2766mr24194295e9.34.1797686950780;
        Sat, 19 Dec 2026 05:29:10 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm3156504f8f.17.2026.12.19.05.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:29:10 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Drop the buffered event ref when removing a filtered event file
Date: Sat, 19 Dec 2026 13:29:07 +0000
Message-ID: <20261219132907.132188-1-devnexen@gmail.com>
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

remove_event_file_dir() frees the event filter without dropping the
trace_buffered_event reference taken when the filter was set, so
removing an instance, a module or a dynamic event with a filter set
leaks it.

Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_events.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index b7246a0c6edd..5a22e449173b 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -1364,6 +1364,8 @@ static void remove_event_file_dir(struct trace_event_file *file)
 	eventfs_remove_dir(file->ei);
 	list_del(&file->list);
 	remove_subsystem(file->system);
+	if (test_and_clear_bit(EVENT_FILE_FL_FILTERED_BIT, &file->flags))
+		trace_buffered_event_disable();
 	free_event_filter(file->filter);
 	file->flags |= EVENT_FILE_FL_FREED;
 	event_file_put(file);
-- 
2.55.0

