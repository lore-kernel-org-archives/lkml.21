Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301135;
	b=3DJahLMT9BK4E7LYfjYtvBwIwfGPky+OaOLHAXufq1CwYyJJvStaAWJEhSUa7QXHhHog
	 7Gt6Sckf0ER1RnJm0Gxp3wJqUwvtFCXw5WBj9YAVswrv+mkclRJWMjiV0xp5JkC++4Njd
	 W8FJ01Yhp0/cDTVYZONG3SG9RoY9S/f6ARvPZwEGaSjxKva76IyE+cIA5halczwJQS1YF
	 9kiBJYDAwVQXtihN2tvpuQg/gNp0josiULeSbhzQLwOukIqHJ7br+LOZga7K3u7rwf1n+
	 +ciYfoYWOIbLpfVu6qglklxeQDG3X9X7XPC+X2RXEvNQCjujIhg7abzrMK1rh3QKfwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utycsePFVT5NdV7+hA3Wg+bf5sGJBmfT3HpJb4NCzl0=;
	b=glaHbasR4RSDNX0uGP8Zm48p4IAQyfV/kn8I76ng/lEXCdlcGh3kLmN2JV5j3zlztwgg
	 7pA/DR0c+OTVRM/WqX/cYP0f1u1Fi04pezzCN7ZXy5d7VUZjG7lzPMGUYFlMk7EMvfTYu
	 XvkM61hzw6GKk5DUNEFb/iP4QmX7KuFARFO2cHKi47bPRHLQ3Z7b3ISIThPZrPSfclcI3
	 +tt47+cyUfPYV6Af+KUTPlMA+YMOxhm1ZRS/+Ewqx7BOQviGwnyuTPa1j4Dqaxm8lFhVf
	 qGtPR2uCzTL7iFSOLeOLoHJOel+KfkGDqLMJNqrXkoMyYqYnAs0FhpNCsRB3UZ/lEdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D4N4ulvL;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BC5606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00BC5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D4N4ulvL
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0464dd6b6so88029005ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301134; x=1796905934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utycsePFVT5NdV7+hA3Wg+bf5sGJBmfT3HpJb4NCzl0=;
        b=D4N4ulvLB4VN+UUZVQI/5qbYvihp/LyNx/4BTuWH0Cu896lJnHtxoNLNiHCr8tk0+B
         I8qCphbTob7M6lkuApEv/W1oOb1f8087cBfSlWuFB5r/M/1LTbBkj5K/hY8LmyiguKXQ
         xxJ903EaYU7Yx0RKjIXNb12u/2pg2Jqfc6tParYPnhAEoUUgmrctzC1uInTvMEcbJaJ1
         vafdgEcLcKtDt/iEW5dv7j8LCQZ5ojGDU0uiDJhjfNUeKk9WqD/T1m2zNSElqiVMHvUp
         9aBMy+hfEFvfeM04q/rGZgfiqfTOY/pS0vr7LPZUGhNFTaCv4q1YHSW6TLzGBmLf5MxH
         KXvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301134; x=1796905934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utycsePFVT5NdV7+hA3Wg+bf5sGJBmfT3HpJb4NCzl0=;
        b=Q0nHBUl3SWK/SCVtsfnu6ymziQtuKs3NfbU9C9QfjLOXq5tO+3p8jpf98pC1c9eHSD
         WpWKMOMPrs78SqTaOhwG4BTks5T6I9TRTKsMJWqqc78tfscQkpiWvqdtzitfmhpsSmnp
         5nxnFDEqZIHoBPbJ7ygpP6C3SZi/ZoaPpQnH6gfsd8v5tYWCSTcqQEJ2DDXffLgNukry
         5S+Neb4b00W1ZUhxG9EgBgyzqWRJsJHkqgrqCNTi9DCKREZZ2ChIwX+l7Z+7HRi2qx22
         Z76arHz1fqnC/5xpoYTieVgQNtOzZ9GRv/I61Cdp2H7cs0Vo482tgX2av6K9b5tnw2YN
         fx5Q==
X-Forwarded-Encrypted: i=1; AL+hErHvpQOWhInYMkM0nzdtsIAJgOiR/wW+sacFYvtzRMlcyNUxWi7K1VANPp9K79G2uLpxd5mgrOLcG7M56Ok=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hKBNm55pC6bRuLMimES3vTT88Z0Dp22AVHBH3lpNBM0qsnbwB
	6L9CjsXCOvumZz69jyOPNsTLUe5+PztnbD9GBtj3X9rByIrLaN7obwfWGVRSmqeQ8wM=
X-Gm-Gg: AZFdTZezKhu2Cbu16WX+PUJuBCq24WVzHFOcMs9nDDtekIxmAmDV8Qh/u5HXS8mk5Il
	B6yhGPL6bS4z6K4fKFjCN0jC6/F03MSD9lFKzrVMTHwzi4BTESF1VI8iU/FnlcGP6sCKX/Shim2
	CYotGJ0xITwIhoZdv43wLj8J7o6yNJ6JYwXE4V/hbKLEnshOSbSl5ChNbXfkSQZOMR00eW1wBlI
	+yO9+SdkJEUrzdWTrCo1cIuaWzvtpGLbFrmr+/VBaa+M2YScgDg0aCQJ7Rd8mu8i5AaXHgu0kcZ
	rhSMpfhwtR59erjNM1LbE1G0UO/GXfjrbHHNRz7TR234vnwEyNMK7OMMV/uAzwohzrMFdvZW6Gl
	I/yx/Q3puaY/sZ6VkfKLKIsaQbbtGzHLVyj2PN8tatoIWX/rKJXofJyPWb4JfgrEfEjNGknT9yW
	Bqpb4ksGPCWZS0pw//1+T6y7HR+nRJyT8nl7jFYk+n6qBMHZHh11/3BSx0qyGB5YLvfoZzwcLyI
	uI/eLbtm2w+yWC+fGLFhSf05J7ufq/BhBGq9eWxbnOcCILPxO80lz2zbCJW6yhHla+sTKXOCgq+
	R85YC2nWFaN/Fr8y4ffhiOriyZkFx58FhZD4Aa0L+RSigrAy+QdFY5gXnMtdBNX9HRMUiLQXxWg
	jATpPSw==
X-Received: by 2002:a17:903:3b83:b0:2f1:95c8:a71c with SMTP id d9443c01a7336-2f195c8ac4cmr21170645ad.18.1796301134092;
        Thu, 03 Dec 2026 04:32:14 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.32.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:13 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org,
	tglx@kernel.org
Cc: radu@rendec.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Subject: [PATCH v2 3/5] irqchip/riscv-imsic: Wait for the matching vector move
Date: Thu,  3 Dec 2026 20:31:45 +0800
Message-ID: <20261203123147.32183-4-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
References: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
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

The destination keeps move_prev until its local sync observes that
the old CPU has completed the move. In the meantime, the source ID
can be recycled and begin a move for a different IRQ. A non-NULL
move_next then makes the destination wait for an unrelated move.

Wait only while the source still points to this destination. Order
the old CPU's MSI writes before publishing completion and pair that
publication with the destination's acquire load.

Fixes: 0f67911e821c ("irqchip/riscv-imsic: Separate next and previous pointers in IMSIC vector")

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-state.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index 07e703989..cc27fd624 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -192,10 +192,10 @@ static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 		mvec = READ_ONCE(vec->move_prev);
 		if (mvec) {
 			/*
-			 * If the old vector has not been updated then
-			 * try again in the next sync-up call.
+			 * The old slot may have been reused for another IRQ.
 			 */
-			if (READ_ONCE(mvec->move_next)) {
+			/* Pair with the old CPU publishing move completion. */
+			if (smp_load_acquire(&mvec->move_next) == vec) {
 				ret = false;
 				continue;
 			}
@@ -238,7 +238,10 @@ static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 				writel_relaxed(mvec->local_id, mlocal->msi_va);
 			}
 
-			WRITE_ONCE(vec->move_next, NULL);
+			/* Order the retriggers before publishing completion. */
+			wmb();
+			/* Pair with the destination checking move_next. */
+			smp_store_release(&vec->move_next, NULL);
 			imsic_vector_free(vec);
 		}
 
