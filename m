Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302242;
	b=nRZncezrol4yrZGXmLBqd25dIGrweD9J9ZR/LpZaZf4/lWQ19QBSfCVM4jk2UTzJbdbz
	 DCvcB9ZEeq/tiWjojVv/seTWp2hVYGRG6DGMgur64TaE/jhl5Wgueb9ux1eCKpu0YxQ3h
	 niODM5u4jpgtLRxjM/NyuhgJGenXH4ZSKC3F7ngPGDAam6qfDwyxZ2nY5sKD2PUnOqGjy
	 bCcnvTnDHCHD5icg/UAd6VqQK4Mc9OtM2TsOXTghFA/xA6q70Yw+CS0x1bMDmW59I8WlP
	 w9o7veXl2sOjHd3oih19/cn1rDfZfuwgqIhH78E0xPnAlHHIkIxCFVcvFlKauLWy/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZeF6Y/3NLIAJmLIryG7QO7wgkeWIExQGvp9r8OTO2AY=;
	b=m46+Gvy0GUzMWxFZhbNqaz4+El01fRFE7u65hKUoXuYc+dMyv0ecm6X2IqKC270fM1/O
	 Gcu5jvA6Dv0GwyHAvEn4qwnqkq0meEQwXvbhOjAe+qS9cgUzTLLzIJICwUZKRKhcdoVZg
	 jSJgjPec9P/k7ZtEgLt8tbCnHOuWB/PfEXzt7Ckda+2rqJAQ4myWIDQ03taquzrL/fzth
	 POWh6uzbnRaUe+Gnc1tmCt4kz6GytCZTslzRKVl8Unk3z5gmYXlUuRGDt/ejxTUpHsq8t
	 oF7kRLVYzL+bXVvaRw/ME5BuDgFOonpdRQkTa1udGGHFQNfNE+ug927y06XIHfXRtWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkjgeATW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E625606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E625606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkjgeATW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so1858005e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302240; x=1797907040; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZeF6Y/3NLIAJmLIryG7QO7wgkeWIExQGvp9r8OTO2AY=;
        b=FkjgeATWFTPJyYdJcekvKX2kS07ow1/onhdXlY5XGg3yVRz7zf9ZWvcQFABeS6EAyU
         X75/bvFB+FvH8/TrvFqLbn1ch3n5ogEu3m09quXQyR9bk+6Cy4oxu34H2o6nIYrBISW3
         +AAlCTkyou34Lc6DHsDbI7z++rSNauKvTC1ADwBNSyyU9W5hAuD25FdipB2IdszhqQQN
         2dCgkqZeZCwztFBop2oAJ49S+WV85rVDsUlrr1cT4+Rwnq6eU+PqGWvTw629z9ILrTKU
         MNglXrbIeGfd6hBlRVxITA6YXuA1AMYEk47JgRdpkiwpgczRwuB8Rf2+TlZVun8izBQx
         ZxAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302240; x=1797907040;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZeF6Y/3NLIAJmLIryG7QO7wgkeWIExQGvp9r8OTO2AY=;
        b=ArWJkbPlKkUBsBsF4/XreANGGTBhFCrZjwkAe59jscxwAkQIKwr2LNz5EjXni7op6s
         1t6GcdqwGY6O8oBDeAMD/CK8fb7EJG9SCBHkxJ1GoHTL5M3RHHiUDo2CV3uvw7R0kTyR
         e4FntrDR2ik/DDEj/hRdLgvV+gJro1pwmkNeHdr4A4jJ+Z/Yg4tH81M/d4NePZBtQtjx
         WYqWzz5nRLmRP7Fzo043y7cKpLNkKAiXrH3YGDqApH/ztTBxsCspXLnvapIbi3+tRl7s
         aGT0/tGHDV+ftgtp67ZHNHlJo5EkWlSCBs2pyGmXAYME5DtwbrCuF4IlU2rkIQ43/KA0
         4zKw==
X-Forwarded-Encrypted: i=1; AL+hErGVIDJh3PSCi2njyHslhY0RfbUU2UzE6sMrCRBU8+LlphNmjY3Pyxf0K/ZozY0GHapzIfIEHOJs+l2Vbv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C449t49kirE5DvcaYCGUAhWG7oos/XZRAkQQrmFgJRiESlYqt
	b+ZdMpyQ4vyFwZbHW5AzF1Cvge6P4+j6XIEpD7ij5Vku7GflBkCUL9/z
X-Gm-Gg: AZFdTZeFnFQK64gzCjVbfnUx7V8ar5pckhVXYUf/WwbXffk93vqYk59P3fGZkVb9zSv
	rTTqw4GE6XKxbyoqkU9XT3sL0CDVgK8DpaW7nia7PELFhybJ1N1WyzoUq5VbgXO6q4UBqo0pPDZ
	q72iR+aobh7WJ9lIwbumwaa0Q/OECtUyPJdQ17WXbj4CtD3xfCGr+Gd9+r7+DWgqCVv75/tQRPo
	oc0GPms9GAZrcghKa6fz4mBHvruu7H1SkWxFg/oROvS/hZ9en3JtAAA+Mrp/wd2OlkoF7uqK62Q
	qh3mxP7JjYYg+HxRemn7tOw53uhmtKs+54wYsXDhUZ34Hn36NX1Xtfr+d6f0Vz4Z5jPDAZvRUlH
	BFyhYH3PaTflhQeDAgUA6AVmhej/E3Y981FJWwjD+gfpsOKVnvMixRfSPZPIiZUKcMx9HqV6q2d
	JBc1jaMe/A9F3I+CIKdUwSHynWAx4cS77AaGr4gI7sVadIHY0Qelbp7xxdKjbfI2t7Nx6Bo9bVL
	bo6ERcIjWIHf1yR52esinfFLJtMOSbM6xounFitdJ4v715fH6Z+efUAghIRffJb7r0i2+bRZs8y
	VOAZRAUpVNXcjeSI3K/VxY6xKri8J/kwCrV7Esc6NdvoH+W2UAqv0gDYezg3O/aFrXsxccy8kWo
	KY/jnB/XYvbh0wr1fiAUODN0CzCM6c/DbGArzcA==
X-Received: by 2002:a05:600d:11:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bd8c2f12f0mr6977655e9.19.1797302240578;
        Mon, 14 Dec 2026 18:37:20 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:20 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Date: Tue, 15 Dec 2026 02:37:14 +0000
Subject: [PATCH v2 3/3] kconfig: replace XOR with addition for
 expr_lookup() key generation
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
Message-Id: <20261215-b4-hashtable-fix-v2-3-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
In-Reply-To: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1562; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=/0iBYYRKWdAW/C0TFWkmbmLtNvx41qUSdUD3+CT69l0=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy+/cUfWRfmTo/uP7/4hC+0tV94I3eqfIXlLk9PT96
 1F5KSO1o5SFQYyLQVZMkeXXKsvU3689xAVrfJ1h5rAygQxh4OIUgImoRDD8Mwp1Ll9ib7+PU3i6
 aNn3FYnrS/7rLWfe1bBnbhHvJWnRTwz/Q07qNf3es4UzW3u/zrHfytOX2WhfSLcyCLD7rp6m5m7
 OAgA=
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

As Linus noted when reporting the 'make oldconfig' performance issue [1],
XOR of the hash_ptr() values will clear the shared bits, increasing hash
table collisions when l == r. In Kconfig, this happens when two sides of
an expression are equal, for example 'range 1 1' in fs/erofs/Kconfig.

Replace the XOR usage with addition, as Linus suggested.

With this change, the longest bucket chain is shortened from an average of
35 entries to 24.
The number of occupied buckets has a negligible change: from an average of
16,381.87 to 16,382.31, which may just be noise.
Benchmarks used across 100 runs of 'make oldconfig' on x86-64.

Link: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/ [1]
Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/kconfig/expr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
index 26b0a64b5cb5..91b4046caa76 100644
--- a/scripts/kconfig/expr.c
+++ b/scripts/kconfig/expr.c
@@ -35,7 +35,7 @@ static struct expr *expr_lookup(enum expr_type type, void *l, void *r)
 	struct expr *e;
 	int hash;
 
-	hash = hash_32((unsigned int)type ^ hash_ptr(l) ^ hash_ptr(r));
+	hash = hash_32((unsigned int)type + hash_ptr(l) + hash_ptr(r));
 
 	hash_for_each_possible(expr_hashtable, e, node, hash) {
 		if (e->type == type && e->left._initdata == l &&

-- 
2.56.1

