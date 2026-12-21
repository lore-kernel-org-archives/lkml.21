Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869510;
	b=F9jcKy8a9K8YUNJyTZ4N/mpmn5sSihiac9mW3x7qNF/15WH3zY+YsT3r7GmBqtmfqBB9
	 0CQayUjEX+BmZcObnjZT0yiqm4ftNIQug2LNQIk1lp71ZJlJtZsM0lXEPtHBtLfTGJw38
	 FvweKtsl8e/lR7mIXxmFmz6HqcNtsdngfT7F0GQVKWMHLZpBqSlDMFU50wykOrt6JU0/S
	 4hxilNvvEyrv2EFu6ZGtcTz2wGVno6oE1E/KxFUVi+1e+QIkz+Snlt3dYIIM5MLJW39lt
	 fFr5I4IYWaSRMqrBhOIHkjZGhtlPm0Hw3aoMq2udwg/GOQvLu3DgBMwRkVreUjBz5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZyVE1hytvO3HenCkbTtbDWM7cGUveKtJvVzVFQaXwWE=;
	b=R3A8gZol95SOKp9PmQhbLmvW4PHSR1VdvhYDipNW3rQ8YP1hn1Uu3LSiggzw16bw1oQz
	 +mhDuGHt/p9KYfKH0brlBtOrG2gFVIpXTgPFNtXloo0vx+f7RI/q5mmF1u+j/S9IxYWQE
	 ehruJZqui3slGBQiqsdNFIntuJ/yEhZVj80r2uFdcn7Yuey8r905J6iE89R75CujS2QVX
	 7yRzvQHWVZweWn7WMLeb6dFer1pZe1aLAGIxA0C8nuGKEp5G5Kbx346Q6fGwmL1KQRu6e
	 n62J7Ac17zBun7KFby1IawhRj0Kvy89fzonqMJ0HiotZ5mL30D5tu5TWUuJLxOFkINg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCZvyDYm;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BE2606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCZvyDYm
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so3008750b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869509; x=1798474309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZyVE1hytvO3HenCkbTtbDWM7cGUveKtJvVzVFQaXwWE=;
        b=nCZvyDYmMwim4hALkeXe4UGgYiQMGrPbGhRKWnQe4Pp5xB1OMmzDTWnmR3hNRsXNVC
         3duyEBMru1JgjC3F6sskbejFOLm1x8PVoeuMn3rFd3KEA1bF8e5xReOLg6FSvxj4UH1n
         wrAVg895/SAGjwHzpVg8iY42AibXsYHj/EZmuNU7v9EDO1SDmj0edddfdQAp1w859xql
         6M1we3wnEYJZ7t+Rs+wgfIuUGIsAs/AFEgshTuC1M1yEQOwdjzT96PnBU5f1lpPug7Kx
         QkMQMsQar6s0hFOjqbixV608jU4OyexVyI7rKy9wP9qUEqmT8DRdZ7Sg/RUxOwZXOvKr
         tStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869509; x=1798474309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZyVE1hytvO3HenCkbTtbDWM7cGUveKtJvVzVFQaXwWE=;
        b=dHah2JoshfEf/XTvIGqSODD0Ld73XcIvMMnZSDqnOsYtjcnr81kOkcFLrXa1511jjj
         nYdfGxS6Q5lcn+26Htt+E3DFEdH2AlT67InGVONtkRSjAdWg9liLm48LqUq5VOuu/v8W
         0SqMpfF9xn57WNo4w0/n2fbVaIHz8eSwLWbkUmccT659R7cL1WJo9Dr4eoub4lNRbXPD
         KS6ADaND8HHKsI8Ba5jyLPMKmy/6njenliHLrmk71cDHv5y2JT98EXheQXBXgpSLR0ym
         mD6ZKGpL6xNWac7GlAV8Eb88v0okZs6OKdyIfQv6NPT8x3RLsjw6zxtVfxM/3hCP3cZm
         iqDg==
X-Forwarded-Encrypted: i=1; AL+hErGhgVPVzhTinVSsNaju/QJv7w/4PNvurIpShYZRJtYFgGoi3t+yYJOGxyKCDntlO8FUib/+DJS2+2QjYmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmAMwz925VGKNLntznDXgE1Dw9N8Otd+AzgeNOqSNZkGr7xCBx
	NUJW4K16xzDTJPlJQBBfF1aKOWsB3k3wurm/vCExfF/ySq4VYmKNBaFw
X-Gm-Gg: AZFdTZfRtgRUvNvtqJbFNy8GPKFPkxXsmuLu7jThHSb7uRDMrMatHgZgvfOTb58UnUK
	kaZDnDquZRZWOm0Yr/I4ykQnhhvz+U0TYXz74Zpa7/W5WNOoZIkXO50PEhOuIG6fYLjjQRU6ukv
	xfh6Mm2rrstaA819Q2XQPnOOVo/6M2UuF9BRCHs8VXCGjpTBIyxxAlVUSMaVeea/StiJb4Vlhv7
	7Y2JXO0lOjA0F16frxGem1xfSZvlbCAf5CQHq1upwQgIzzz5tENr32ME9LJAp+Axu/qXqUlYZEq
	0dHKb8BIGeuQt1p52xxsAzBEawXifiXCtIdr4mk5yxP58xtQMZJAVHEWwvP7dMGpchjz8bok6+R
	TVxcovUHxfYFb2N23Q5PI4R77D0ChGcQpLMzv23/AY6uNiFf0IDP4jbUM0C8/fXye1nj9FEJcPA
	x/1MTNyyy9Yu1U3g16EFfTaQK13EC7f2J9nhUx0k/8HZaOx4f8OWH1pPx1e3TuR1lJfSEtzJFUH
	XSJ0qTihaol9abQ2Qnng7659FsBslIJUhG4eu+QeQIrdgaKEIlUz7KCGzuljw5siG62DkVR1yNw
	yMxMXid15nlyTo8NnkK9pOt+HMhkvc9wEzufOeA3do0f69v4CrM4Whznd9z6UqwQfIZaR095kOJ
	MQibef1YXCnl3fvBJxqSarPQGfK7QgAgZcteDY7hTIR4WlpWT3yaeaCuto4Ar4zzNkRwwOLkbfM
	9JGzfjg+9XbrE40CWMPPoDd5xcYaGw9PWAdxucvfGt
X-Received: by 2002:a05:6a00:4aca:b0:882:d8c4:17c9 with SMTP id d2e1a72fcca58-8f246d8c033mr5361105b3a.23.1797869509255;
        Mon, 21 Dec 2026 08:11:49 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:11:48 -0800 (PST)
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
Subject: [PATCH v2 2/9] hazptrtorture: Check reader task array allocation
Date: Tue, 22 Dec 2026 00:11:16 +0800
Message-ID: <20261221161123.1111643-3-kunwu.chan@gmail.com>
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

If allocating reader_tasks fails, the loop that starts the readers
dereferences a NULL pointer.  OpenCode spotted the missing check.

Set firsterr to -ENOMEM and unwind before starting any readers.
Allow nreaders=0 for writer-only tests.

With nreaders=4194304 on x86-64, the allocation failed and the
test reported FAILURE.

Fixes: 7fe384584d73 ("torture: Add a hazptrtorture.c torture test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index 951583ceb3a0..46cf74c891d0 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -915,6 +915,10 @@ static int __init hazptr_torture_init(void)
 		nest_acquire = 0;
 	}
 	reader_tasks = kzalloc_objs(reader_tasks[0], nrealreaders);
+	if (!reader_tasks && nrealreaders) {
+		firsterr = -ENOMEM;
+		goto unwind;
+	}
 	for (i = 0; i < nrealreaders; i++) {
 		firsterr = torture_create_kthread(hazptr_torture_reader, (void *)i,
 						  reader_tasks[i]);
-- 
2.43.0

