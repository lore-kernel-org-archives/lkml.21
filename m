Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568297;
	b=dba6BLl5K36+xDiRb8Uk5D4rhxAvNDZstGs+HZdGDmKshxyiHpscXZwDdiZVA0WiU8Y1
	 eo08ROLxDB1Ou9cj6zu+cILRLb3i9k+G3GN2q7IKHeA7+gPNxyHSmDdB5og0zqkMxF4MN
	 usSrHJVh0p4s0U/oeReizRxMXLaWZTJ6rT17UIpPWjRMb/VKy55prGeODBa0vLr3cKLzR
	 o/4Rs9PHCo8w0taLebj3w0tAvKeLPRS1I4wx4/Ix/flE0VyQSDQdfI5rm6nnfcj9WXhpr
	 aX+u99+ZCd4ZI3ZBIVA6aL94kbQyUaooUxiDMl6aYocf4ImXctHdXNgEyxpq8WMLC2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AAoXgqq1dii2cTCgVkEi2cN6USgIHRPSiL/NLmsqQ6E=;
	b=S5PMLMBfkD8LB3Z++BgoMqLaBxRk7KL/DFLrwzFi7l0dpyGnnO8m2k4YedmJk+Zxeid5
	 nt3XNmssEiNLYRbUCU3i8E8vC2BwZKC05vxeg3LhQ6cugT5Kwt6l9qNXbmQvHGEFAM32D
	 EtDmKihWqGHL8DMrse07cl/tU/KXzEqnV8C+quYaKL74XA/y0poU7bHjgzlfxNcUAnQSh
	 Gngy4kp8sQ9epgx3li9jnNXyIgWUvTntBZwknGuUijqhMzOJLynhhfr0aD9QpZtczbpRC
	 sdXWSJ05ThMiPOrtQh/HWUFGpX0pbcSYlJBqKAVcuVsVRdSMhsG4LjOeARj5s9qyuBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0CRilPc;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EB3606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EB3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0CRilPc
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so371808eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796568296; x=1797173096; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AAoXgqq1dii2cTCgVkEi2cN6USgIHRPSiL/NLmsqQ6E=;
        b=Z0CRilPcFmenvEJZmjttwNP8ai9s06ty8fS4L4lPsEOWpW4zSjqlRz0V2Sw1mufr3H
         jlk2RMvsg8nefTSkeYSHPDEQPDpjYlryhCG//lIrlvZHtUVb3Lmrstq/5tucm4imq+Hh
         CmxYv0113ZtP1lXqY8J69klnRd5szxKpWrC606LtrErGXA7rDJ21TwwZjvjPf6ifVzRf
         Gy+qPbAexqYxFqcmN0U/jl0RmpUL5DntAiysmrWOEu40gMUY4RzU9DmndlF1f5wdVbF1
         NVCbaDDonsey67TN7gRzc/HmGqRW7GEr21UjApONurnaExjGTHD5DIuFYB1cdHfT+lw5
         PJvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796568296; x=1797173096;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAoXgqq1dii2cTCgVkEi2cN6USgIHRPSiL/NLmsqQ6E=;
        b=Um6mD5aIx5Jt6t6fVGvGoz3ta10405SYlhqmS4eXiDclOg6G6DYMXn3F75e2HWboAq
         tmwxS8Vt876B38R3NbPOA7x4eSAn1supD/XiGUY03+Fx6GVoktF/1CCcXOteOWzHAj9U
         0Gjml67S7V6igFHImL++Dt+c2rzAaCCI2owQvDzi2t++0bJYiBmjmGmEssrm1Vdvk/Oy
         L1LNE0f1EObAMvQeXJKo2oJ07oBc+7CswzGJaYF1nEUhcMU7H0yP+20RPo0+BR/W7Uvu
         2WOcpkM3DRUzBD3B/tv3fCgogfrFEWiIaXuxCS6/QZ9XQCWqoW1PYVjKSRXpspKiU7v8
         A0wA==
X-Forwarded-Encrypted: i=1; AL+hErEcD4oN04fXgziFfgun6OUDcYweM0cuYnxcvoAiTKUr7RSULU//s1vcne38mGZbNb14eHJBT6Tp4BPzS04=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+8gBycry0Mnh3XQijSStHYm/G4LJckFL6usWB6pjfEQtbIkwW
	j/B7Fxnp1A1awTIaOymlFqUD1ChfzQJ21Rvz4ktWyF4kGtYKznfgjqkl
X-Gm-Gg: AZFdTZeCPiETM0QV8RsJWLG7awaKsFFIL/ldCnDQatVKySkJ5XcaXRtmUwIcXGKW3v3
	gMySei0CeE4Ryth7x+2VpbZbizN0zM+d7aBog2dYR+2sPgmBkKqET7amPCsAE1TgE3pZ9wvba/u
	gdYkBjI1iDMAEHtuO+BG3c35i6Pz6laVmiWml1Qz+F4GpLbBffE6/q3LGJJ3SzyEWd7FigBTv8B
	9E1vF0dLmlGhwKVJ9Nn9B0Vsscd6nLtjuZhmKvvy4etgCRsnBUcYgsNesmQdZsuNcQPqgFT2CiX
	ATF1vPLCUC5AQERZHfkOLC58FZm1IjmR0loobEcBdMYs/HQSwYe9DJq3yIv8WD6+vmOoMUJHsNo
	OGdkyu+ZbdddPkHbAmxo9aNldzESMUyz7hjEjjOKCqsb4KZekhan1EbpWrOy0SN67+FEo6mJQPR
	ipntCmhRPf+mmG087CgSvlru09oQZK+Hw1sjfH19snWzBzQ2BIKk+30Ob/qYRA0jbrxBEUsVtEp
	Zpxy0TSpiz8zcubmRFNI5+VDC3GkZpMwn4ziBcVygyKqFkAM3Ltt93OPDzjkdE+m3AzyKQg3t+b
	kpNgJVmkmMibtKN3N0U/NcDNSRB29O7HKil2rwCGVoLnyGoGzJIhQpfO2DJw87wCHpykXl9Ynhb
	Z18bXRkEs/IpTxpuQMVbNuWBsUVYmxAo2SwJq+sgOB8xrL6bKLVzFcOsuLGvhYVHfqvY58ez5kP
	ok6ksIdqjA9OI=
X-Received: by 2002:a05:693c:8310:b0:384:b001:4350 with SMTP id 5a478bee46e88-387521cd479mr8196363eec.24.1796568296094;
        Sun, 06 Dec 2026 06:44:56 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm28623252eec.16.2026.12.06.06.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:44:55 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Sun, 06 Dec 2026 23:44:42 +0900
Subject: [PATCH RFC net-next 1/5] ptr_ring: drop the unused gfp argument of
 __ptr_ring_swap_queue()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-tc1-txqlen-commit-v1-1-ec9f34dce973@gmail.com>
References: <20261206-tc1-txqlen-commit-v1-0-ec9f34dce973@gmail.com>
In-Reply-To: <20261206-tc1-txqlen-commit-v1-0-ec9f34dce973@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, 
 Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 John Fastabend <john.fastabend@gmail.com>, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

__ptr_ring_swap_queue() does not allocate. It has not used its gfp
argument since it was split out of ptr_ring_resize() in commit
59e6ae53248a ("ptr_ring: support resizing multiple queues"). Drop it.

No functional change.

The patch was written with Claude Code (Claude Opus 5.5).

Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 include/linux/ptr_ring.h | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/include/linux/ptr_ring.h b/include/linux/ptr_ring.h
index b851a9c170bf..4e710397903b 100644
--- a/include/linux/ptr_ring.h
+++ b/include/linux/ptr_ring.h
@@ -590,8 +590,7 @@ static inline void ptr_ring_unconsume(struct ptr_ring *r, void **batch, int n,
 }
 
 static inline void **__ptr_ring_swap_queue(struct ptr_ring *r, void **queue,
-					   int size, gfp_t gfp,
-					   void (*destroy)(void *))
+					   int size, void (*destroy)(void *))
 {
 	int producer = 0;
 	void **old;
@@ -634,7 +633,7 @@ static inline int ptr_ring_resize_noprof(struct ptr_ring *r, int size, gfp_t gfp
 	spin_lock_irqsave(&(r)->consumer_lock, flags);
 	spin_lock(&(r)->producer_lock);
 
-	old = __ptr_ring_swap_queue(r, queue, size, gfp, destroy);
+	old = __ptr_ring_swap_queue(r, queue, size, destroy);
 
 	spin_unlock(&(r)->producer_lock);
 	spin_unlock_irqrestore(&(r)->consumer_lock, flags);
@@ -673,7 +672,7 @@ static inline int ptr_ring_resize_multiple_bh_noprof(struct ptr_ring **rings,
 		spin_lock_bh(&(rings[i])->consumer_lock);
 		spin_lock(&(rings[i])->producer_lock);
 		queues[i] = __ptr_ring_swap_queue(rings[i], queues[i],
-						  size, gfp, destroy);
+						  size, destroy);
 		spin_unlock(&(rings[i])->producer_lock);
 		spin_unlock_bh(&(rings[i])->consumer_lock);
 	}

-- 
2.54.0

