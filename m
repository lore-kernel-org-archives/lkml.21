Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164496;
	b=xOHMHOgYz2bVPGlblml2ZCKptyv9iTrMqnuL1LpriJurD1agY3nP9TeE0kIIFB4bMqIv
	 fP3gt5/2L7b2YFMNu0N+heZxNix2kHbtALqqKpHmh37u79SQQGj5GZfbAGvX26zvUCHJj
	 C7ZRpoIwQVd99IWAABpgE0GEHAPGbrY1J31g8E9pN7WzEFrsp5fu5mugz9PGHU5A1eVYp
	 6hR5GS+uAdaYD6rma7nD1pY9QLDaTN1m8h5Nae+RIHKmujG5q/OUpmCYoS7X2Uag6h2k2
	 07f6vRSY4FgG9nw81RLdW7TGzPpJ0UKVNc8ocskYNK3GZBvfTmUoDljJudlsW1XkChQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yCFXGEuhsI+I+FEr/fE3vtFXwLZ7N/WA+h6TbxkOgOw=;
	b=qpZ9REWr2Y2tS28xUzGIqlXAt3uyD8opFAy2WTv7OTsuHT1Nks8LZPLjLGTs7Gd03VX6
	 n3WN+YvHw8MlkaoPWYWv1q+jJMMofO3aVb77mz/nkY1qyBcsSn6ndab+8x7NWkPHN/E8J
	 AaqSdpR3vC3Tyf9BaGaXXLaYtICsukKn2dK0RNdft/f9NG/kVvbK1Jag9Y/78jU/8PDHv
	 kAlctneeMiY+tzEjE2Dr2mUUHuxpOBN08AMyzZgttfvnjxV6+znK70yHHFDHhMZ/cyyIw
	 9QUzeeklh/+xha4P+1QTd5QyC7nQLns5FWUORl5YneMo9rQ9gh+zIseAbTHox5bC1Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6fMoGSW;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD417606A697
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD417606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6fMoGSW
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2485997a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164494; x=1797769294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yCFXGEuhsI+I+FEr/fE3vtFXwLZ7N/WA+h6TbxkOgOw=;
        b=k6fMoGSW01UcLhOUXNvVC9fxtTAUZhhyvJWvHkKbE8dg2D9tMr9JMpIs+he8xpZpIv
         gcyhZa5hzhGLmmnVnGWctmScKty6ECIx9M3Qb4W/TtslWdYrc6PTlNcLSuNIBt+rbn4/
         PAefM1rrgSC6UKippDatgvZ+d0UuP8Mw0Xncnjtfn2l+uXxD8lQZEpp+pf8R6lOLCfpC
         bU6Ce4BL1WOHd7DPbwwd0IYrFULCWunyf2TMVbj3ONMlw93Cku4mqn2ATnWIFjDpDQKO
         qw/L8IejLBu2L7iylWUBxyqz32za2DgGzG5WyyyWEuHIUQDMIGrECjCK4Q25r45PCyX+
         qoYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164494; x=1797769294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yCFXGEuhsI+I+FEr/fE3vtFXwLZ7N/WA+h6TbxkOgOw=;
        b=0pgIouvP8hA8Y4ybFyzMhFu4XX8nUVm4V8vu2qI+eT+0XUGfp8STwGY0plDysJol/z
         +ctxAd1685G9InF9xf2Xmps7ydXMmdmjhcG7aJmQ5pRqB7y8mUkSkw7OddP2Kz32sx66
         IJdq8iNmgL4tL9yvCDHGwKh/wlIU+ax5N7Rj8c1kDQjWmT43pU6uZKMjZDSjXmX7k6ly
         2DsI0lEfVr9Nr1HIzL/AtuGmm6ff024nYpRkINnoT89YZBs5l5ngwuzfYBahxORcVU3m
         zwLjm4UJ79DylHXr9aJE7+DNkBsy9z0hMnrv0WxlzDx6ngmzH8P0DuQN12W0TYcw8K1D
         uzqA==
X-Forwarded-Encrypted: i=1; AL+hErHbWf2V6L98GyBK5K1GZOfEUiF7gUWP3oE8eXOvW6XsyFNpCluVObrHRUe4ltfvKtNqsVo/kphOmYYZFTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiRV5+Di1bmFhRirGCqYGpPzdR0oWfiXnpezuziVg0QKO/p+wr
	W5SXQstCcIRorGeDETN6gvndAHUe0WYRCA1NMS9rQ0ij94h/RrhvI+gipY56ChYS
X-Gm-Gg: AZFdTZdR+1MfBEidcF7RPma6fXuOZYoZrLxycNQ9hcinFG44hTcwKB36PmdEMMoQqFv
	eA2hcIJwl6rnXfSajcMKx6ME6KktcOyX46udvGxT9Dnui9Owo8HvyAyVti8XixvVqIrblVLAhfg
	YfEmlNj28mZqdO9F//Xril89UlZqjAGCaB41oV/LidaHcb81vlF+P9YCRGD5d9ohfeMypE/XsmL
	ESlkQhIqWcveUZfvFdpWpUNCGN6zSINZ6U0i5qQPUAqlk+jhwSSqqo6FRBQYCYdqrRLhu1IvGQ6
	o5MYT0EuWW1ri7y4yPd4gpLsm+Rp9/PnPq/XT7y0AV93udIwbWvXNzNzqAdHy2U56hCG14Yn/T8
	9V2qi1zalfFhd6aO6rkKHlXUROXeb1AJvks3a8Z2v5s1COqLnupNmmXtLU/KO39MLg5xNxsL7sz
	Noj79UGFRRnRQAlIPue+qVAP/krnq29l2xKHjGknZdqVLGKyiS9x5GXrWIReRrbeuhGXA/xemIv
	JssMBhODVXEUM5lzSKYFK2P+ssZRRxRoFDNgqIdOWnEwS7T2FQxsAZtr/EZlNwRjRH0d3rNGb3x
	udbM/2Dd38fadjpR41K2QDyiMbZ90Rn48l76mCNj2DYNxJZUlTrxFqnm5f7SDBksqXJJAYm1AI0
	R5ZfwWTUSxxkfIYBGUg==
X-Received: by 2002:a05:6402:274c:b0:6bc:ab23:9866 with SMTP id 4fb4d7f45d1cf-6c3c75110e9mr1756670a12.41.1797164494039;
        Sun, 13 Dec 2026 04:21:34 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0f6d5sm958279a12.24.2026.12.13.04.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:21:33 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: davem@davemloft.net,
	andreas@gaisler.com
Cc: sam@ravnborg.org,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linmag7@gmail.com
Subject: [PATCH] sparc32: pass the trap registers to sun4m_nmi()
Date: Sun, 13 Dec 2026 13:21:23 +0100
Message-ID: <20261213122129.2744904-1-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The trap entry calls sun4m_nmi() with a stale %o0 on UP and the CPU
number times four on SMP. Pass the saved pt_regs in the call's delay
slot so show_regs() can report the original asynchronous memory error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
Build-tested on sun4m UP and SMP and on LEON SMP. On sun4m, the
disassembly shows the trap-frame address being passed in the delay
slot on both UP and SMP. I have not triggered a sun4m memory-error NMI.

 arch/sparc/kernel/entry.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/sparc/kernel/entry.S b/arch/sparc/kernel/entry.S
index a0c444ea1107..5844e1093ce6 100644
--- a/arch/sparc/kernel/entry.S
+++ b/arch/sparc/kernel/entry.S
@@ -749,7 +749,7 @@ sun4m_nmi_error:
 	wr	%l4, PSR_ET, %psr
 	WRITE_PAUSE
 	call	sun4m_nmi
-	 nop
+	 add	%sp, STACKFRAME_SZ, %o0
 	st	%l4, [%l5 + 0x08]	! sun4m_irq_global->mask_clear=0x80000000
 	WRITE_PAUSE
 	ld	[%l5 + 0x00], %g0	! sun4m_irq_global->pending

base-commit: c95443b98771a74c6689f5e7bbc56794fe95f550
-- 
2.43.0

