Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797736654;
	b=pjYwgfNBXeET8YPlIhp1HXxoGikueNnhQXw32gZbxDgsY/kTsZbdxCGY/9DpnAlxk8RM
	 cZWrntk6WtTb7/bjfUDG0k0ZaX4swhZtJ9lHMQJuJTnhfK6l0AMLCY+hXCx5m6PZSjmPs
	 ahprplLxmzP81vbZlprUCb5hpku1mKBlWiT1btn87AN8Q+0E2oL0QLDLakxX/dGEHg09u
	 qISplntRH7TGquls7GtYhpI03HdPz2veM0Sy3GBNgeiyCbafiiVXvF6Otce6muCM73cpI
	 /h9L7EsSx8lEpVK2f8O0b2RBp2NkEWmFaY1UQFuRCY8Xjggetkbc8OspxW8yXyUlb4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797736654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RRcQLup98+8XvLJu13Iit8BcHQfvsdNJyOw+adO3lc8=;
	b=lCfByiqfpXGw/FdSJRlq4IG08tgjV7eGj8jINsNkGZsUqpFH65fmbgbor4k/qtx5otRv
	 tvarZRmG1/nqguCZbxCqDX/VErP6JW7O54tYQ64PqT/D/tTeDGpRGrandlgCZBbV2JAeN
	 Hvsnt5ZXGKv585crHROVkN6YVMzOEI/Kqh91E+jZCKevfEitvJbk39rXBTDtARrEmdzTG
	 3uAMR9WeabOhIpEQ4kbbQbRBjlyYdItugUTmWtB0Jux96LlEZiYJ9yEV4g/SCQhk66vSi
	 SIW74Swkk+weV6E3e12XlX1LjHvG9emXn05wYe1AxEKti1EQQVM94N6vINhurifkUrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AD+VJFqA;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB5E606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AD+VJFqA
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so1197762a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797736653; x=1798341453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RRcQLup98+8XvLJu13Iit8BcHQfvsdNJyOw+adO3lc8=;
        b=AD+VJFqAt0XIm1OyABC1hPWM549++q0YI3DOLStfLG4dPxNnIoIjnE/hM3A/nyVlVP
         zcX0tw/i4jedDTWgZO3WP3TsQEJl2MbgCiduHAu4HQiHPeFR4rORfk2S/nhoXtIRdgGZ
         eqbzJXoxHvHI0eJVwQcOa7YmnALWCdVCzUdxKXGUavH7T7FAf6k/DZZaBvxLRPDlZA1N
         b9jubr2suFmhL4wcORilpqWFbFrlQsPEPZgNtA+fUCI+wk8dVh6CsCWmlK7czqqWHFpB
         AtDMHr/iJADcdU1iPo3Wkav8PTiPf+J3eBfTlzo1FpuvYmQdjVFfn1oshSNMgfkGt8iZ
         p2kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797736653; x=1798341453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRcQLup98+8XvLJu13Iit8BcHQfvsdNJyOw+adO3lc8=;
        b=NB8IFFlfnDRTk+HyWFm53CK+w4P2OaciO4+J5frYc1rctMbW6U9Fe2LtKZ1OnPYIa8
         UFcy7Uv+h5T8UIIWsUyaMpi5sHe1bZLJp3jcOFwMUPQoHV+Avd9ZofK2jfA+TfErRAfS
         U8FnjVX8d2jj4SfhNwuFWkI7CpyhoiXl6y0G6xuYhdqppc0hIS0teaSqsS5v9IeJKx5l
         xUqXQehWP+Y9/uqQUiLxAEBpzQ0Pavg/Q8+0+6xDQiY/8XM/wA0EJesRQryzYxpCBO5/
         vxGrUarE3uuFkrBEEpmW+m4KF0DL3rD5AzlVdGx5BqpaPT++lU6hUm54yYrK9vFLXwvQ
         qsAw==
X-Forwarded-Encrypted: i=1; AL+hErEYDIgq7oQfrU0yaZkXhg/HuDOmpNi09zdNT4vkMMkM2/VuRjBzWBHGlEWoKGngs2QMXUsinlsSgJjxXBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbUHw49J7DNYpmMRT9borLvoUf/AsAGuP7saXng03E3o5zKb3O
	YD+k0OBR8wVhp/BH9O+YqY01gHO55NKggS1AzhX7sgdGPgpjOoFs9s90tOaIsJZEePJa/yZn
X-Gm-Gg: AZFdTZeINxmWjZ9aXYZj5eMF6P8O6hVqpQE+j0AjXxu/dpvmp0h+8pOEd5GsZefSLS5
	1g+DaW4YSrOn19/8OYO9bPZCrggcdysqr9A/Aq8rkNVJ1k5QY6BTMZcHIVVTx7xDSxkmtFVPeUw
	qxQqht+RINpELG0ZcOigL1K/LquJD4rPkgiceaWTBbSKAJbNYpRpJlDhqitnB0R1YmTQd5Fjs/Z
	yTsMHEoMNa0+7LPVmDn7emk2p+7IhfLiZJppvLd3iDbsa7KTUH02SUO29MguJmxGkLubukxOxKO
	63Q/dakfjD2B2Yz1dWx/y12N/+xD6z/PM5Z9ryNG128zpH6lOpGyPJA3Jjb2ib03kpw6Q/KKoan
	PpGcGQNYhv/dhFeqI7ZXKVwUgbvrlfRZWKSjqSA/xlZDyIE5Wmc5lGWojTkRiZiIL+Mo1d2cs+l
	ZXK7Qk7ZNO9AgSGt1KYVYAj85xaHGbey8ttuv4V2A+h61NUpkjiNqgLxLgnabCW0fLqkBxsFa1d
	T996bRCbaPpE3aZ9ePYk+a3Kf3cl7zq/4ewuoYgOE6eCLj/6QJtNboIawES5eUBqxD1XvO/9YZ8
	wJRThXvK6yBVjcx9HcsPEzbAfQ0B/YSy1jGGDGansuEiy7ir0WE3wTGcBKChkEXa1UzDIu2Clzf
	sK6z4gOBy0MV7IhVauUp2ywbK25NsLadi4Fw5a9YoM9mnexmx8bw61QM=
X-Received: by 2002:a17:90b:5908:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3b9b421d091mr2701726a91.29.1797736653072;
        Sat, 19 Dec 2026 19:17:33 -0800 (PST)
Received: from mac (ec2-13-212-93-132.ap-southeast-1.compute.amazonaws.com. [13.212.93.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm5962116a91.12.2026.12.19.19.17.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 19:17:32 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tools/workqueue: fix wq_dump.py when node_to_cpumask_map is unavailable
Date: Sun, 20 Dec 2026 11:17:18 +0800
Message-ID: <20261220031718.36162-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

When node_to_cpumask_map is unavailable, wq_dump.py calls printf()
after dumping the workqueues. Python raises NameError instead of
printing the diagnostic and exiting normally.

Use print() for the diagnostic, as in the rest of the script.

Tested with drgn 0.3.0 on arm64 QEMU guests with and without NUMA.
Without NUMA the script now prints the diagnostic and exits normally.
With NUMA the original and updated output matched.

AI assistance: OpenAI Codex identified the error, prepared the change
and changelog, and wrote and ran the regression tests.

Fixes: 07daa99b7fd7 ("tools/workqueue/wq_dump.py: Add node_nr/max_active dump")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/workqueue/wq_dump.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/workqueue/wq_dump.py b/tools/workqueue/wq_dump.py
index bd9a26213..ff25e5776 100644
--- a/tools/workqueue/wq_dump.py
+++ b/tools/workqueue/wq_dump.py
@@ -356,4 +356,4 @@ if 'node_to_cpumask_map' in prog:
         nna = wq.node_nr_active[nr_node_ids]
         print(f' {f"{nna.nr.counter.value_()}/{nna.max.value_()}":>9}')
 else:
-    printf(f'node_to_cpumask_map not present, is NUMA enabled?')
+    print('node_to_cpumask_map not present, is NUMA enabled?')

base-commit: 119d650e6a1bda81b91f92e9b8c053e7d29951f5
-- 
2.50.1 (Apple Git-155)

