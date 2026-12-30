Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648535;
	b=R8QLpTf4DnqYYN+wrnNXUIG7MWIE+VLGPGcs0AeQLLLCnKkO9/kr7Om3NIr51/+9U+hS
	 hVjReEyPac9umN0xCgCQQds/KbxC7Uu23WND24qzlHYC0g5lj2If0jYz2GIDv0qCG+TEb
	 2f/9xzijofWPCrXNPTj/PH0QnhQWyWHvKqqKknjKHA1QS1Q0Cb6yybbg7nxeuWppojesh
	 pkYVz/Cc/4BTkltD16d/TIExUAVbkfv7n/Y/1yHIH0kUybSb4a+h0BEaOcf6xK2xKyGVy
	 kRBAZUCI/upNK2pQj8/CS5e6lkVowHgTY2VZhgTrNtDOYdy2i4E0ThC2DYFhb8q7QkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648535;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8QktG71o6UdODONgws8plRMk3P6Ut6xdzveBR0ERzaU=;
	b=eBFVi7edcPrL//Uoduad9QWwJ7v7mwD7u9fLUnaX95gM4po3B1eFIvcdv6QMFn9I0Ean
	 GYJ2W/SuMF0q9Ph6uSIahk0Zc72KlXaBiAEGPcZkeFDjUgiDO0x7bcL9kEjurjoZYqiI/
	 66jRz9mbzzDwmTEUofWkNDAPpfbuBaQUUALEHNMKyya76XRmgRzO0QcwL/gUGuqdGf2O6
	 LKtBr5ZhnIaY0A8YFnfc6i7dLQml+MXDNDzHOAfrPofOCZKZ9HJXlcvPd0LSsZ3Bv1AxI
	 pWgXuwAU/Yd4vvdij1GMQEXpYlNDtoYImKRlo7WD4+QwqbT8bSLOXP31PdG5Fldc9fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=W6KSW+LP;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F461606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F461606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=W6KSW+LP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798648531;
	bh=93RWyOUHD/UVrtAKUc9+ovQDwR+emYpISW3wAOEqgw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=W6KSW+LPgI5L3f8tyiWVAxwIkiIWoDz1RMZ9lZMsaGm4X2RQ/OSJ2HzpybEhquq9y
	 XgUhOwjycPhq10DDal7OCNNkHyIB9UQKENYoN0uzWubm0UGJVk0ktoAW472IlJhUoo
	 jgoDYLH55pHdW7RBjDzg5frkkdmdjHjhuNfDddhE=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 30 Dec 2026 17:35:26 +0100
Subject: [PATCH v2 1/5] tools/nolibc/nolibc: detect multiplication
 overflows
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-nolibc-strtox-overflow-v2-1-5567bec69a72@weissschuh.net>
References: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
In-Reply-To: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798648531; l=1380;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=93RWyOUHD/UVrtAKUc9+ovQDwR+emYpISW3wAOEqgw8=;
 b=ZJMteEtpNqKoYnHn+f/XE9oy7xdCJ/hrkxCpj0zEaJ3PRqe5JzdJud28nvlCu7dyBApclzklw
 Gd9q9OArRGaDD6SXbV6cf8z0GQ6YmJJZQrUAymOvWj8mQRmZQAzxkpY
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The 'val < old_val' overflow check does not properly handle
multiplication overflows. Depending on the multiplied value, the
overflowed value can still be larger then the previous one.

Add a dedicated clause for overflows in the multiplication.

The test works like this:

            x * base >= (1 << 64)
    (x * base) >> 48 >= (1 << 64) >> 48
    (x >> 48) * base >= 1 << 16

base <= 36 so the final multiplication is guaranteed not to overflow.

Fixes: 0cf24d36bb27 ("tools/nolibc: implement strtol() and friends")
Suggested-by: David Laight <david.laight.linux@gmail.com>
Link: https://lore.kernel.org/lkml/20261220075925.47b4482f@pumpkin/
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/include/nolibc/stdlib.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
index 63024d383667..2019093e38a3 100644
--- a/tools/include/nolibc/stdlib.h
+++ b/tools/include/nolibc/stdlib.h
@@ -494,6 +494,14 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 
 		nptr++;
 		old_val = val;
+
+		/*
+		 * val * base >= 2^64 if the top 16 bits alone force it;
+		 * the rest is caught by val < old_val
+		 */
+		if ((uint32_t)(val >> 48) * base >= (1U << 16))
+			overflow = 1;
+
 		val *= base;
 		val += c;
 

-- 
2.98.0

