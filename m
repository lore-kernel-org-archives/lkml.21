Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869547;
	b=qADu8MwdJ9v0yLeN+ZhSBNbJu3YI2P9ce2noldhmQy/O6bpisq7vT+dTo10xPj5OMExH
	 3gqiWw9/xqi7qOqFIJvi/ZgxLFqHzULuycontQ4KKqTnAjjNSeSLlYgsgcYr6c05uakow
	 LH2F0PZIxGCF10uIG+OAYsERzUA1g+JwC6gY5dBw5D5xC32EUSUjvZLPitOYgxD+VN0Tp
	 9HSRRVoUHOxHSeW+/o8tDg8VUhr9CqLeBv0ZTt4A5siRVEKVxEUHW5r1xS8bDH5SjIEtY
	 SZKnHL7+m5ur1h3B3X34BAr6kgZSF4wCIEB+gotat6H3GWnry61GFlSomEUuJ4rJKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+0E0O5+yG8flbev/o5prh+6Ny8AG5HDCtoPJbo9aW9w=;
	b=2Lhcjr2n5MtOpPNI5hlv5+gGK2tDT3UuqxNCUO6+VZtPcL0ypIkgT1OuyaQRyK7Z3kbB
	 m17o/QkehQX9szfg7izzWliS24P4uEa+eOF5fDReIFiQ/c2cS1rNpYTk8Q+aprzv1d65U
	 +Q3IkBqDFHkHoyUupvVXNe+X7ABiRV8wx4CVqcmEHD7MNviFxcWjK7ajARug87jv+/Ul2
	 5lMkH5/Mz3X9oqHEM6zZYrT2y3qNR989BoHVPyGLYJQoTH7PXvqWc+UQprl9qtFfJHjDw
	 ZxHI/GJg1hFvuiyUWPpiVGeBS7K9e/359CKagm4qA+yVW7ec6q9b2PXfAm197t9WEfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTacxn2D;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212D1606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 212D1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTacxn2D
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso183677b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869546; x=1798474346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0E0O5+yG8flbev/o5prh+6Ny8AG5HDCtoPJbo9aW9w=;
        b=PTacxn2DDt4hBsnSUytwLGlWEwG/CkLTEtSyCWzeUX3E1uvWLVSJ4Qi7j/b87FSozh
         nECjFmmljK3Kk+oQVP9K8tecMyDtV2+y29HG2KEBxSyEbqiIHBxRHLNdwJx2k7kDQzof
         GdBzYHdZbkOrUyD02+aN53rv9K9upSavvmyGIz15vEsc8FiVMsJuuwwMfGub1JbbQKsK
         QaEk3gedSYhbm7tqBLuylOd/D7ymHUl2rqQZ8OX9AxwEO5RbQ0vCAVjpw3iRtF4fT3tR
         5/34yAGZ8PSbnp4BxevZl3szoK6miYf9KuWSwm4/a06nPQ4pE65BWXdxNbliq5tPjhpQ
         o2Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869546; x=1798474346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+0E0O5+yG8flbev/o5prh+6Ny8AG5HDCtoPJbo9aW9w=;
        b=X5DX098mA3+8FuhzpqcWU7g496hVaGOHi1StwyNJqpF4fdp+n/Ni8lI0rFvwszboq3
         qlyb1exQ1jGANz7gNdJDE5Dw9JzeD6o9LU6NeRdE9XNg5sF7QnhUVQ2aU+W7UL5/4MOj
         dbFkZSXLMVtKOkumUEDiFBPPkgTBroeIawLYb2FYSnUSCdvzoQ4P/Y3I54xKETYPWMeh
         savHLA8P05Wh/Rdd8C2N8joFNKldiawBJOcMhpQn7LPzIv1AOwlr/m3pjU6G9OptONiz
         eT5cVEGNRj5/EL/+ZqksAuZubryejdGt/bgj5PZYmSPD7+/55tDaahCgwyIoIRQxIdsP
         SO0g==
X-Forwarded-Encrypted: i=1; AL+hErGs6jk4cbR0Nr+1b4rphGT1Sn5LW5rO9CLkvtJbvrutVwf3Ttuv/t5rpFg//hVHHiQlhRAKDoO7UqUL7Fo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu2GOaAkkNuQdFPyvsc/4p2Jv+1o0Y/JrFd3mMXOWQvAkdIBe7
	PaU3nSWxPkpuvkWzIQXHiKNJiizNsEa+IxsHnf3JqGHPny0GUZ7hMh9m
X-Gm-Gg: AZFdTZe4/mG1BM66tJi04C3QsFE6Wwm+1CuEnJQUhnvYi+Pc0ZLKfLtevw0AQOp7TwZ
	RqSjDf06PA7nPcA0kufe50Pa/oG+BN5PoKq/0etV5FY9OQRuO0CKhUpxoSyxy0mInWtmdTuTl37
	1leDUZa3P5G/Tu+jjWxoEkvi6WX5Cwk+ivKQXxVphLyMM/OLyRqcXyLodSJHYS0z0ogG1h1vlmu
	QOqxBKkUEm/NsVNbqtmoryvYUzVhfRT41s32Ui2v+CuJYpUj5dOCOXKt++nafLQUShnBGd9JnxW
	9C9iFlrC7KRpoq/wTrBsIYa+wYz1hTGTzMVFFx0pkDuf1PnG3fixOGhQrqjBTTJUyg557v/sB3t
	EiRK9lDPpWmkAZW5uwb9uWizhqoCxIO5B2k2MZ5ZnnJXG+MlX9F46Wirb5Mh5pWGH+FfCo2u2Tl
	57ODH1VnSU8k4r3Sv1GtrDVQ0pEJCS1Cd7XoaMTvG9ZSaHjD2+VW/V3uQ8IuZGwYRUZ3ghJHEF7
	LZB+5pkhkM3+l4/k0J/Ee38clHLGM/n+4uPWDu3Nb5lOiL2XiuNFsEtqXiaftvknwlYJDw4Lqr2
	4r3Y3uF2/gCwoOUjbl26uLv5nwPno73yPcVud28KM6KQPLnCyWla21uf8pZiY3qWueV0thBSRiW
	OE9DXLoaqeDgg5sc0oucXsLb1j0jMpQBjCRPMRefwRyFfmGDuI9ympw0GphqmvetsOE6C1EtAZM
	mBqN0sBLG6bTfnYjlMcH2cV/6/tixGSXw07ydP0goR
X-Received: by 2002:aa7:8894:0:b0:8f2:2a2e:fb1c with SMTP id d2e1a72fcca58-8f26f67b825mr263343b3a.24.1797869546349;
        Mon, 21 Dec 2026 08:12:26 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:26 -0800 (PST)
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
Subject: [PATCH v2 8/9] hazptr: Fix kernel-doc for hazptr_release()
Date: Tue, 22 Dec 2026 00:11:22 +0800
Message-ID: <20261221161123.1111643-9-kunwu.chan@gmail.com>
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

hazptr_acquire() takes the address of a pointer and returns the
pointer it protected.  hazptr_release() takes that return value
as its second argument.

Document @addr so that kernel-doc no longer warns about a missing
description for addr and an extra one for addr_p.

Fixes: a14327baaeae ("hazptr: Upgrade kernel-doc headers")
Link: https://lore.kernel.org/r/20261104165504.2430480-8-kunwu.chan@gmail.com
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 include/linux/hazptr.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/hazptr.h b/include/linux/hazptr.h
index 0fb086bf5548..ad8872827d01 100644
--- a/include/linux/hazptr.h
+++ b/include/linux/hazptr.h
@@ -313,7 +313,7 @@ static inline void hazptr_release_debug(struct hazptr_ctx *ctx, void *addr) { }
  * hazptr_release - Release the specified hazard pointer
  *
  * @ctx: The hazard-pointer context that was passed to hazptr_acquire().
- * @addr_p: The pointer that is to be hazard-pointer unprotected.
+ * @addr: The address returned by the matching hazptr_acquire().
  *
  * Release the protected hazard pointer recorded in @ctx.
  *
-- 
2.43.0

