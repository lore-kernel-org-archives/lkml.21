Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869542;
	b=zi8zORnAjWQ8XxAQd7KdS2rYNpse5xyKPRe89iabOS/UxyU5t55NI/EucZHeJVDqHIS9
	 muy3qgQKzEdBfJhFHm9MtBR0Es/hLf/z5ZNSRXe19gxigfdh1M6gbQyfeW7ILm4/Von60
	 SyAwZTfQomlOjBJXMMiao2nfBLZs/AV9w18+2N8BOaNpAU83ZQXkgVy9Qrvov7AXVoiyx
	 z4ldMs66aHO+NXYSZgseTBHEdyihcE4dPW9Soa/tCXAB7ungHRcwUG2GDuFjK7M503Pwu
	 oDBkfLt1/QXp7e3ffUAP5J0+H1x7e00TwbIMGW44HO0B4UFX5xiQYE3RhQyEMfkmrBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R/4mYU5EUdptqg3NCHMGeIEZEG10r/j5wVYB482sWIA=;
	b=eGuUGnFUkifRYtSrBDmah//xwkMDV617fMulaWrh2DySETm5jE2r+Nnmvm2RIeSemDOe
	 GHBA6Mc1QcJa/5DTuSeIU7je48DhOztyqFeFvGIOGTQRZQrE+VEec+AwYvYDa+ueGKZcu
	 CyhUzsm2C1mek7Pzggr+1rvlL+gAaiFhbZ/N3MgI4nbbW8ZnTF+uTec51Rmrb4qa7bE8c
	 BbjxRWaZf8dxy4Mm5kj8lRvs+REajgkArj4PuHMzGl/T/mgTcMelWQmoLCbkyFx0410/T
	 gsM0rU/20BZVUW7k0DPhKiw8czPlBbHyL0JYZezhs0HEG/rfdmPNVwBy1mrBiEeRa6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSpcHUKp;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF1C606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSpcHUKp
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce3f051738eso2617806a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869541; x=1798474341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/4mYU5EUdptqg3NCHMGeIEZEG10r/j5wVYB482sWIA=;
        b=iSpcHUKpNXkk4whTGCbb3fo1U9HYvRJdCAFClHwWLI5ztOp9nVCIdp0d41AJyKOo2i
         CyQlA+sXJIi6bQmW7gNTN8docWXAxQchI2jz0bANekaPAnVJF8AM07MxHWqAQazaYuQv
         2Jvyuy3V2HLQly5Nx6uRkq6TANDHfUoEFMwnT+lLs9wZqW3Rf1RqZ2YQ7YhWwhserRvA
         Ko/092DVIZpeRWxcvCHx3Wxnt+urUQJ/qtOI+sNw7Y8v0cVkLy7cuLJPRLwKS55TCXD7
         RgFz5Ir6lH7IZ34k++koXFFwNvRhE2a3qpJJnTt/Y2+3rA2Wk7jeKO0FMUqIbiddWTJL
         6Exg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869541; x=1798474341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/4mYU5EUdptqg3NCHMGeIEZEG10r/j5wVYB482sWIA=;
        b=2yYLcRcSifV3yeSBJ9LHN+E2HGZTLTcSn7ymGDgmj3geCx1b0vo1N5RW1D7hWsuSs1
         roeiF3W4i27PwQPRsiIuhIaQI5DfKHZysqp8Tn7PcnJpXjn53yRabtXZkEQi+Ned1Zha
         SLSasGQ4BfYLWOHwyLRSDnOJdKBwEH8A2qGSfZLET1D2bm2hLDwtIGDTaqbq9ZBy3uHc
         nOVF8lvcFlH4v9SEWkVK3m9UqXTiu+YI2KVgvtoAVyTLWc3fAPIq3ivCgTY4HS9AAzHl
         ZbNIZq+nfWc1rebqypYmQ4KGzoURlZlqtKOmo6JbCRk8d/Q4Ro/zSPeatPphFrdNEkrk
         Nl1A==
X-Forwarded-Encrypted: i=1; AL+hErGIke19cbX/kLMIevy9avmmlnRC9xzeIQW0rjw188/Vqp9beTH90EY8AkwnjXsH5komHlW8KFyuMAm/trw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCsannmwJpu2WwJtgRDg1CtxOetopQxYpq+8kiGJ2215IsyMR9
	NWg+DMEhYFMP2FWAvsnwncdDItbZEDzfQ4MA0HxktZGsoFuchdJdbfQZ
X-Gm-Gg: AZFdTZfoN2iqF6o8RIFW6IDiYkOsRgAv9gf+hP8VoL4HoaRJM1hpNUVUzbr5pEu4CJD
	trOMVB68iaWAhfeDPw5sSK36L0+jD6hXpEAvDHdNc6RoykBmD/z3byWczxjHqlocvkhqsjsxxyQ
	BRxjpvltOzg8pZP/AJ7W7X1pM1EDzGcdkykCmM4iZUO1Fwf0VQpluFroUZbHI098CbwA2KaRLp5
	4yc0msalNqY71TL8XSsTFTD+rSJVkN8naZQN2pVB8GzP0sSeIJQnQIxUiJd6ADkyHm8m74M3I5m
	iqwiLkt/vMGG+Uwhdi5uy+g0EgB+sF0Ezlj6iJjyUstqTHqK3dYXlzZkfdN8mh/wcavgwnwWO+M
	ogpW7OMznNsog7+VQNpjjaQEHpmDzcfYbJ1Ptb5f4oKuxMoNBKRZf6/ochOyOdyhOy/i3is/1ac
	IvlvcnLd2pfYOX6B1RPuXgaLsv/pA64l6V8rUntNoYcVjpy0tVn3eM98L7579PRYFKTtAagp7cj
	2GIjAPDo3evr0O3/4yDkcgud+c8R3X+j7z6voYLDhVP9K5S3w/DQjtYsvMUtp3WulGzfA4m2mGk
	TJUCrF2JGRQJduAXWTf49f5BslLpU4c9+5/x5gma/vVgHRhlxUc1Xv1dZKAYPURCDvpX6xKbAMK
	503TCFIE+xXpEn+JGWfmySenDFA5s9iGVNYUpl0JV9iRl8EG3God2C1XvV9OTYji+/3LJLR13nY
	5/kx5LFfhLsc5LOW02zsfNOIvWyKiYKVs0dRi44IsZ
X-Received: by 2002:a17:90b:4425:b0:3bb:b2d9:47d with SMTP id 98e67ed59e1d1-3bbb2d905d0mr28585a91.66.1797869540941;
        Mon, 21 Dec 2026 08:12:20 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:20 -0800 (PST)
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
Subject: [PATCH v2 7/9] hazptr: Add a debug option to force overflow-slot acquisition
Date: Tue, 22 Dec 2026 00:11:21 +0800
Message-ID: <20261221161123.1111643-8-kunwu.chan@gmail.com>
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

Sending hazptr_acquire() down the slow path does not guarantee
that it uses the overflow list.  Even if the inline attempt fails,
__hazptr_acquire() can still claim a free per-CPU slot.

Add CONFIG_HAZPTR_ACQUIRE_FORCE_SLOWPATH to make both attempts
fail in __hazptr_try_acquire().  This exercises overflow locking
and wildcard publication.  The option defaults to off and affects
all hazard-pointer users when enabled.

In two five-second runs with four readers, I counted 52 backup-slot
insertions with the option off and 19,954,763 with it on.  With the
option on, neither per-CPU slot attempt succeeded.

Suggested-by: Boqun Feng <boqun@kernel.org>
Link: https://lore.kernel.org/r/20261104165504.2430480-5-kunwu.chan@gmail.com
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 include/linux/hazptr.h   |  2 +-
 kernel/rcu/Kconfig.debug | 10 ++++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/include/linux/hazptr.h b/include/linux/hazptr.h
index d37792af3493..0fb086bf5548 100644
--- a/include/linux/hazptr.h
+++ b/include/linux/hazptr.h
@@ -197,7 +197,7 @@ void *__hazptr_try_acquire(struct hazptr_ctx *ctx, void * const *addr_p, struct
 {
 	void *early_addr, *addr;
 
-	if (unlikely(slot->addr))
+	if (IS_ENABLED(CONFIG_HAZPTR_ACQUIRE_FORCE_SLOWPATH) || unlikely(slot->addr))
 		return NULL;
 	early_addr = READ_ONCE(*addr_p);	/* Early load. */
 	WRITE_ONCE(slot->addr, early_addr);	/* Store B */
diff --git a/kernel/rcu/Kconfig.debug b/kernel/rcu/Kconfig.debug
index 7c3c6017b266..75335cd8d773 100644
--- a/kernel/rcu/Kconfig.debug
+++ b/kernel/rcu/Kconfig.debug
@@ -265,4 +265,14 @@ config HAZPTR_DEBUG
 
 	  Say Y here if you want to enable those assert, N otherwise.
 
+config HAZPTR_ACQUIRE_FORCE_SLOWPATH
+	bool "Force hazard-pointer acquire into the slow path"
+	depends on DEBUG_KERNEL
+	help
+	  Force hazptr_acquire() to use a backup slot in the overflow list
+	  even when a per-CPU slot is available. This exercises overflow
+	  locking and wildcard publication during directed tests.
+
+	  Say N unless testing the hazard-pointer slow path.
+
 endmenu # "RCU Debugging"
-- 
2.43.0

