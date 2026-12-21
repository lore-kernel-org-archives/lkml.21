Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869505;
	b=3oqpg/gfZZWeIha2q0DcQv5eqg3nymMJlc4hNk1LwW08aLGRPkFzQz1RM0yv4LhyD+WW
	 xSiP9Vu3VKGCfYxZhkN5HLp9/sAOuqC6HHm/y/iO5jdEZAWo8tv8J+PfugsdadUi1lGc0
	 ymYI0VqBuq0uuE9lVnrJ6+HxXog0Qq6ia4nBbnIKXuoaDJmRYkZrKYToJefglFe0/WLFQ
	 XuCnXe3c4H4ifS3ve22BZOLYNkXbXvyaEcire7UMa1WoG9TmB5OJf/pnRfALDVqDCDAn8
	 eGC/O0jkivGvG+Jirq3xECjWIetFv5ANkLh/wDudaoaUY2zZqt8OYe2Hd9IMjtf1Y5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U7bo1lAUXWjtm88G6of3mzgVcqtHPHaRA/o0rZDjlhA=;
	b=BL5/4Ov8d2bDik/qMZdvmXku9crwjVlbjBCDzBtTGUitd2666hZ5GDgyw5mtkflMonFd
	 t4pdEADtNgWhElFDDllYNqI80e4/wTDL1CZlaY16C2LChAirlKY09x5IxBW+ywwMGIhMq
	 U0lEkcINllx3Rhroi30Rm706QN5FDoZcwadiUOgeAVv2oNe2psjvntOXYDQGcuD2A2SkK
	 FXfY5BouUdqSW8rRCMN4Yjq+tTwS4c6ImXg+9MWa+8A3ljIpW6HmD83uPLEossMPmnxM1
	 TDnfsxSvKMvkQdMqRX05E7WDsjPAr+rYrBR7qyOr0MnxGv79GZqWOF5ZM0wNaZ5G2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJkGw1fb;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9DA606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9DA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJkGw1fb
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f22973cad1so1793966b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869504; x=1798474304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7bo1lAUXWjtm88G6of3mzgVcqtHPHaRA/o0rZDjlhA=;
        b=kJkGw1fbq4kDV1uSoswVi1aGGFZXtAtwDADltirX7i6qLHjfxioP6pLLYCBzpXz2e8
         U7APH38sCu45Z34oXFA6pen8N2hUdtXoWQhcXZHUEP6wohDW90fWLTzjqnl7DVqXTSsK
         GAb/zfC2oQpseBT+cyU9wapPb8uhH9VSyhVE9DiQ2UHqKXpq9sL0L8XX+4HZAht/Es34
         vjqqyMwWQY8ONuKFZjQhxQatdc135GWBJHYeCUW5sONYo10NZh8/7W+yAaLuBchodCaT
         wbBKF3bTvtYYa2629T+ljf1mMklFY5xwtDRegj9oud66aOUdX3qDX5IijWfg6R5AEmPA
         tuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869504; x=1798474304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U7bo1lAUXWjtm88G6of3mzgVcqtHPHaRA/o0rZDjlhA=;
        b=vq9AVbFnSLuNDjdbtw2H70LaXFEzvcwQbu2iAHB8CWeiacPoPk71YHqzXXCAxizQ9/
         FD59uicLUIXNfhuVtM8i+KwqGPQ+jTrBeJGnoGSHuoUBWVBiea5cae86FNVSZxYxT1tW
         nJRIORL/det1jlTTquHnygy/Y5NH2c/qYCa/NcjWfD2tGdU43+VffFjPoF0/ItYPHPTT
         /SqRS8jgXf4aesk5RZtIRkhE1pPec5VQNXL9u8UK+9Wcpmha/6xVO4g+hhByZ6ek6lL5
         SEYOjOPcj7nT74wTLTF+Q7oeipbSy9NVY8I6wvTKpKETW9Y23kgy2xgLYLbIIFSYgI/w
         /9Xw==
X-Forwarded-Encrypted: i=1; AL+hErGJd6luK14Vhv5q4aYo1zB40y71PsdorG6to7ZcVioh+Ddwd1vTK/FM+7IS75AcP+mzrg2YBVlPydUuAgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfUjwB0SDafu+Y9pQd56d033dgM7Ykc+umUkC1AbN+62j0/x8G
	wn9fCgLtv3OX/J9MemdetEJAEEx9vKLsZ17p9zTbm+/PfaAeOTXpcxnf
X-Gm-Gg: AZFdTZdrapkbK8Vp92Xvgwme5GkKEkTbAn0Gyi/AVZ2aCZ1dKc7/syW1lyGT+d4dMqQ
	aAkn2REITJj+JopRCG6F7o8YD3uY98XzoKF7VACP4vkzwYbnq8XZnbljgK8eQn4T8ciuxZnG6Ww
	GgYCgjTCJLn8ECHrwFnvQaFEsA+1PCbEWLYpKxsGDKgy6H2QMdGkAd3bulu35pigy1HMgCybrQn
	eN5bA/6xWkok11K/XiVoW24jVjhHl8CkboBIOIJMXAqj17muPaAotiqSiJxmB2udw3YJjpbJYPA
	9pYgMQlecjlbR4PWnF/pB8uzkvlxDqZNBQMrwPy9NG5rpekuzeOga8fNcxF69fq8/qz+DBSNpfv
	ScHYJZ8YEPvPPHJXZXxf2NKSyZ3uptUQRZ2WZ/h6WhJxQfNSTzRv8asv3a4ztkyIrPxH6AJGZlj
	T4xAfRRLm+Q8TI5Anbmu5P84t2qTlDSXL+WhjXIgQYSGwsYXcaeangZ7KtRtSbfrkXXjNX4IlDo
	Yw2tNZY91Rzpm/8WSrlEU5PN5u1Z9T98iHtPJUkklpXvpb+MiH0rg5GDtzJFXuYDtq1Z/rEj+Js
	P0tFClLqM0WXcMREb63e518q+S3yRu8/4hJysCyBC9Ezz1wfZOE2HVaE1iQWxjTzvYIF4fY3/61
	t0JG1qThK0d6GgcxFw672J6ET26kSQg6vsYce6Y/AsluOB+/bXOiSrv8yaYMcKdRcJOwrg9iaDE
	6v/CiWiFcRvWB2ry2sH6xnCiGLO22XNFSPFNcOWOEP
X-Received: by 2002:a05:6a00:2c89:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f246122945mr5589863b3a.47.1797869504047;
        Mon, 21 Dec 2026 08:11:44 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:11:43 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 1/9] hazptrtorture: Report setup failures in the verdict
Date: Tue, 22 Dec 2026 00:11:15 +0800
Message-ID: <20261221161123.1111643-2-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

When setup fails after selecting a valid torture type, init unwinds
through cleanup. Cleanup can print SUCCESS because the error counter
is still zero.

Count the setup error before calling cleanup.

Fixes: 7fe384584d73 ("torture: Add a hazptrtorture.c torture test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index e001ee9e750a..951583ceb3a0 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -965,6 +965,7 @@ static int __init hazptr_torture_init(void)
 	return 0;
 
 unwind:
+	atomic_inc(&n_hazptr_torture_error);
 	torture_init_end();
 	hazptr_torture_cleanup();
 	if (shutdown_secs) {
-- 
2.43.0

