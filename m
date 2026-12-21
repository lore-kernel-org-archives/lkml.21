Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869516;
	b=gUtt/lK0VUrjQztb0TQFCleF1zlPp56Qb7mhVWtN7ci/vuNvUO+8j3sniij8E14Wy0kl
	 t5tyX+i3HL4SPhzy69CdNyMOxKunh+DuZTlD5ltYls42sZVBHemg4ReHU4P0x3oqbaEWn
	 jmXF9OjYqM6nw9YmgkPoNH0U2L5r3cy2kMas07ql/h1tcy6/T4oqSOclMQ/Mt5waJuK7k
	 +nFkP/dsnu/9hKtCf1TC0dUnTLPAJvIPnzBt761jb6ZPQreXo6arEFg6PxzsNIco8iHnz
	 6xwQEVeDLjl/rnFqee60ttX2m6049JP/MO/Roqvxn409jQTzn7K7EStVio1ash5yjbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NYjRc311tc6z+MMB1kdxIRlcJRGREq2n2+BR0fQyYxg=;
	b=lhspwhcy8sG+qNc57P2nSebLLcb1lF5bva/oHrTGy4/fAhiNP06DQwiaD1QrFt/7HpOA
	 fJEF60S3eQUF9vj/dP/TVVHD6ZyL0Ylvk6Kq9y2j+1xILrpIx0IZIe0Q7xIYapPLWVWc7
	 bVw/vT9dHP4t1vvBTxGSY+LpYt/U1ejQ7we4FGXcOb8bsruTgKMHQXZ5Gxr82gZ6dH742
	 ubNxz3e7Z5LzQSvLnnRbkdNFNeW2MmCKmIqQCjxrszhstWGk3T1yhoyD7vBt7j3PLfecg
	 /+Uc5Szq7W+ww2jdfQXoD25G4JId/8MYBq1Ma9Nn7KZjCv8c2cQEeRsjkA4YOgrfiyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulGE8qdf;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E6D606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulGE8qdf
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1339552a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869515; x=1798474315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYjRc311tc6z+MMB1kdxIRlcJRGREq2n2+BR0fQyYxg=;
        b=ulGE8qdfpqshfyQt8VPJWdYMWVbR6KZncpABlkiQTMNymjbzLgcFXGfv6PY1qMCA9w
         hCwWPqv6vmQnbWiEytE+OPtFtwDZd+92p6snd336zDHqGpc7av/uSvyzme8KBMxF57Gy
         NBrPpWa3yjPh5vGHafMmc1rw6ZeUguNwOAOgpBS+FyNO1PIrcJVx+nfsWKr8l32xUIsP
         DT5u9SdUWF2/RDsgZVUhkA8ki+uMoCNyoct/xHaDRJxcizosd8zyVs8yiSPqjxjDnW+Y
         hHlHzjP0BpwKgJAFAp9w+wpkQepHaUAnPeE1Wvr712tL9fCxfZjbwlZl7kZGO2C5VCcV
         hdMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869515; x=1798474315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NYjRc311tc6z+MMB1kdxIRlcJRGREq2n2+BR0fQyYxg=;
        b=pMzi9CpX4d9MIZu1I7rO1Y3grvGaouiLQELKXS3ahFZyFTAIMNTGcqmZYe6Bvdp+rk
         Oj+HuBmQaZxIcz0G6SdCgEy1eLtzcDORJ2CSjsyOSvmsW8Vy/2o32I49IjRDinoU1+aR
         V126Y5Ru2a+ilT7Qw9I2+WiK+HSGBHCDqwP6g1V/BW7+vSNzetVEhLgb5yWjBR40EvkI
         dGiMz/r5kkzVtAJ5SWafarYfQyhFsIGNJWAIfisy44/23QRdpZQiHw6qDIPXmNe3f9IG
         3mthB3NXs0LSHBsobbZmmhHAIf8v0ty8JNzzLNKtytq1uEkwEREObt4Dn5MwtSxy0PgT
         rNhQ==
X-Forwarded-Encrypted: i=1; AL+hErEl77q798kCTUhiUbVsjMTDOTgIdfsRVtdoBFOrdCHD5rw8JDyAXagfGWPDVfxfpm1mDE+EnPf77DLFitI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVkvzRDqu75KhuxQdWtQ7ADnol8CLqxAnewPP6W/K8pd+r14FT
	U8ix3rhLDAU4q/63gp54a9S/zfchSTNgZ8Q+m/AOcmEqoWME9wGgRO7E
X-Gm-Gg: AZFdTZcR/YxquBSyJ9p0inBErsxnFsycq4s3cITjqUQqWQVW2NXst4e6pntZgYeXCz8
	Bdu484t2rJbjS742NNDN0UueyK4D9QdcpQkFf0eppDT+Xvq0PiqTc+sY9YifiOIkJ4SQl7MqVMk
	WBgIZOG78XJ/fOWcC95qoVdN+3et+uF/P2/4sInLW0Lag7wXktTS6KVuh8iS0MmnWpBGfs1Bs8Q
	he33OP09PUwH4dGWD0is1AZ1iQ16xJS+VAUylOvqt7MaY0CCXl6UZFQdBVGyh6iwAsBorwh9awF
	R3na5jhp4TnUV0tOrp1FojCJCPLH91S5oZlfXqsaBfMthkwhIJhWPzN/I6dzNj4drKZ/Tpxm3Ea
	hsWl0uSrwZHLMoNzkfdtS/4G6M9VwIzeIRd4gycsmjfdOwr9aq91jQXFcaDPYBmaWT79C/duZvX
	4Nr19OTm9M95hD9CIL7x+Pe3O1NDj/TiRShEsCr4AaY9V4FAHRBpGJ60Y/JoIErUGWM5jxyMY6y
	bKLj10aCfywBUEGR5FWuz66Hb9icsu8kfCiIy1GF8hLAO8LRpsp6ig8OVbskJRLQw3ovojlHKKk
	Qz3TUZiILr+xuNBCDqmFipxHWJ5Y/DdDtl4bRdgQjlvGPkqc7vYQA+SEZUteoBvFSjt8rKJorku
	CarXDlA/Q+UDa+vN2nKnEoSIvvXytSu6NYIwvY8rGedpxuMxXPcMm7f9G2J4V82SNZl8eV2b2bn
	4DNIjLlcE1NQoH6SIT+1CpQ+fg7d6b291B/ooBQQshPA==
X-Received: by 2002:a17:90b:2d84:b0:3b9:5a39:fd2b with SMTP id 98e67ed59e1d1-3b9b34b854amr5590229a91.9.1797869514854;
        Mon, 21 Dec 2026 08:11:54 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:11:54 -0800 (PST)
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
Subject: [PATCH v2 3/9] hazptrtorture: Free the reader's private context on exit
Date: Tue, 22 Dec 2026 00:11:17 +0800
Message-ID: <20261221161123.1111643-4-kunwu.chan@gmail.com>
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

In heap mode a reader reuses its context until it defers a
release.  At that point it puts the context on the pending list
and clears hppp.  Draining the list frees those contexts, but
misses the one the reader may still hold when it exits.

Free that last context on exit.  Skip the on-stack case.

With four readers and defer_modulus=0, I counted four allocations
and no frees before this change.  All four were freed afterwards.

Fixes: 8e1c104e58cc ("hazptrtorture: Defer release of hazard pointers")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index 46cf74c891d0..0e24a6dd2d51 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -558,6 +558,8 @@ static int hazptr_torture_reader(void *arg)
 	// readers exit their for_each_possible_cpu() loops.
 	for_each_possible_cpu(cpu)
 		hazptr_torture_do_one_pending(cpu, &rand);
+	if (!cur_ops->onstack_ctx)
+		kfree(hppp);
 	torture_kthread_stopping("hazptr_torture_reader");
 	return 0;
 }
-- 
2.43.0

