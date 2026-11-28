Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795898906;
	b=ppI6iLBV1U/+glyqVcdW4NL7qA7fQOaq3uFRpV6AN+muH+/T0uxVleEY3A+mIlXt18ny
	 N3FREFptrjGH6ezo7yjrJcoFwipCzOgUe78umhIQuNCgKA1N31VfeJtTd7XlNJ+jb8FI4
	 NoD8I7I1j28XTfB1xh//HI6KFwEbdxYXpwCyVHn6QN/YE2LhkDwzRfH1ZLz2Oze2LJOAe
	 ByTf6h8sJ2utEYK4e+Hom6M5LZbyw38wsPNIpQBqYqzC/HkptfxpFn3LIRyb1Eq0zbJWn
	 eVf7yvsns/LsFs2w92u1UKfWWCYFrkTha8J2mdQhqanegd30H6ZuWlhGpdrl8H6AVXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
	b=NsY46HJ+ulA8nvqoFwH5i6OxVIzlzFltdr/FNvGmt6HX1rXnKObF5jN5UuW04rJ8/PAQ
	 k0MCRQ+/lB5gin0MYjkbQnm3kQmxAINyFObP9rMQvf55QJ/U3OFRwic0O9DSv1GknURhH
	 xpSI7b6tkGly0PF0h5PFkXWEPPmbpRdVTakpgC9Fl68EVtEmSbx34WY6gz5hwqpXOs2Tr
	 HlEujpNlvnpJOURvPDVdTNLXZsZpSP9NkbEj9NVByxG+r7X4vgSQ/redGXaHZWQDaUYpC
	 qrRnEjakQnF9R17MjnmdlkMZt1esZIpF92KlKb4x2qbJawHBiXqfXtcPga4wmTqfbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADYGFosc;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B193606A325
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B193606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADYGFosc
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949657a20d7so827760685a.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 12:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898904; x=1796503704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
        b=ADYGFosc6w7L4CeHQxpjFDPt+GWFEqJa88YkKmwPxeKEkS4tb95ObEUPuBDkthjFg+
         kN+1wLsJfYOOIZUZJftfwIt5QAML+hLc8pW1iAkyDFfG3ULdLPaeZnMMbZP0r8L4Rf/M
         0TUWcHhQgjQMdzqvcAndbt0dqu+sR09/W0GMnTcXA7evLODKYXrlbgQqUAw58dEb/NYc
         ivQwwSuvBG050NvN498NxseblNQLPsBW39a1yABIVTAgu2FADOHXEq7OQfhiOh2F8Ew+
         Dvxy+0t6V3EYdHTHX7czuVJyXXroijv/k0iZ30tvG3SXulXksEC0LuREBcMtH6NUwGKu
         nemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898904; x=1796503704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
        b=WsZin2p2Dp4Fn233U6SpcgsL6VQe7x1bMaOh9mQRCKq2w5T7uxrtbiKVuxlJkNGQ+i
         GfQXJDJadPxqDIWk5USMM033Rl6rMQsZirZDj+bH1m/30uBUu8P5g7t2iNEfCdI8Pz24
         SilWKiNJVlwz2OtVmFT0wGHXJxTT42Ll3RE5LiQ936ytFWbPgYBiMHxZuJ0KhmQZLsAq
         C5K5WZe+uCdLjtuFPVnhGjjM4ZCBCUVu14KDg2oh1Bsj2obgm07Sn97tGgKuZrpIpSmL
         Bg5AyXxl+6xBroClKfV7ci3vZ0WiZoxF+DP9wDuuBfdMonI5Uf07+1C7pkx9SgOS+e0g
         PjxA==
X-Forwarded-Encrypted: i=1; AL+hErFAOEztFO0MLdXSqmHTD3P383IiU3EsZBYaezlK9r7XPWk8xckXid3xw9/Vb4FIhAHPkxfUrzg9F0X6nyw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8F0ATILhO+E2R7C90Zc9mq1TVU4SWPEXvTHFuT0ulR+zD+P8DE
	w/q/6095nUMvzWwJeDJ/87o/uvteeIoC5pIxaU7DMU7rFkZHj2mElYo4
X-Gm-Gg: AZFdTZd8XDGchrl9Q2IeQFfm944BNtqJeEoDtkKaJLQcYwwF88ZsFr3YbCMC3DHAksg
	9yIZNuhDm6aMjxdvkLbYT7V7olysiGm68ko+0sDu/qe0bXq9TYvMg3QSkf9Wfryaa6f4DpZRG4W
	qXfrSUmVtgfCpMtu5ENrmsgZzgeGS4tZUoMpasNWHpsoPXaHKHmaPJCLX1MZyvoVjndjzGQihHC
	JiAnjX4UN+9L+piOKsmZvgCQOSVWyXmZHu5avVbI6hRNXfBT5hkDkdnwTdVEpp3tyFdaGEQ82IY
	NhXRd5Cqqt0fxI14lwlGbVcBoegqWmnGThWUSyVH+Cw4/CMVgIbkzNtdQDXKe3EkqkbkWpDef47
	k6e3D8aEU4gDLK9l59WcZVb3ArU3tFljrw8lNJhr0iyf+YBqJimMAZGlhwK0MMTBYBCUqMyN/4k
	EC8VFLETRov5QgvnWwGnBu5dSsenlahuk/x2fGAzNYRxVE1HMRBXs0jAdRpKPYskzNXa/ff+EAw
	Q2YtzeafiaA6dAVlJanWMSAMAw9Twxm4RaxJb5iE5EazEocQzVWWbDH/7TPgb2Vv07UePLKgRxq
	WKSE640upOtcDVoJmxQjWUvD2Bx9H4bEygU2EOurQ4NKfLWXl2YC1m9OJtpiwAP9HQ0+QpprJ2C
	7vgYU8H+ezXMR8aYWDsVgwBue3iJ7VquYhwiA
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr5182999485a.61.1795898904079;
        Sat, 28 Nov 2026 12:48:24 -0800 (PST)
Received: from BOOST-MACHINE.localdomain ([163.252.152.153])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb349db3sm2129739885a.7.2026.11.28.12.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:23 -0800 (PST)
From: Timur Kussainov <kusainov.timur@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Corentin Labbe <clabbe@baylibre.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Timur Kussainov <kusainov.timur@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] crypto: rockchip - fix inverted hash completion poll
Date: Sat, 28 Nov 2026 15:47:44 -0500
Message-ID: <20261128204745.1044083-2-kusainov.timur@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128204745.1044083-1-kusainov.timur@gmail.com>
References: <20261128204745.1044083-1-kusainov.timur@gmail.com>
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

Before commit 37bc22159c45 ("crypto: rockchip - use read_poll_timeout"),
rk_hash_run() waited for the hash engine with

	while (!CRYPTO_READ(tctx->dev, RK_CRYPTO_HASH_STS))
		udelay(10);

i.e. it spun until RK_CRYPTO_HASH_STS became non-zero (HASH_DONE set).
The conversion to readl_poll_timeout() inverted the condition to
"v == 0", so the poll now waits for the opposite state. The return value
was ignored at the time, so the bug went unnoticed: the digest was read
after the 1 ms timeout and happened to be correct.

Now that the timeout is reported as an error, every hash request fails
with "HASH idle timeout" and the rk-sha1/rk-sha256/rk-md5 self-tests
fail.

Poll for the HASH_DONE bit, as the original code did.

Tested on an ASUS Tinker Board (RK3288): the md5/sha1/sha256 self-tests
pass, and 300 digests of random buffers (4 bytes to 1 MiB) computed via
AF_ALG match the generic implementation.

Fixes: 37bc22159c45 ("crypto: rockchip - use read_poll_timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Timur Kussainov <kusainov.timur@gmail.com>
---
 drivers/crypto/rockchip/rk3288_crypto_ahash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/rockchip/rk3288_crypto_ahash.c b/drivers/crypto/rockchip/rk3288_crypto_ahash.c
index d3482619a..922980b66 100644
--- a/drivers/crypto/rockchip/rk3288_crypto_ahash.c
+++ b/drivers/crypto/rockchip/rk3288_crypto_ahash.c
@@ -325,7 +325,7 @@ static int rk_hash_run(struct crypto_engine *engine, void *breq)
 	 * complete.
 	 */
 	err = readl_poll_timeout(rkc->reg + RK_CRYPTO_HASH_STS, v,
-				 v == 0, 10, 1000);
+				 v & RK_CRYPTO_HASH_DONE, 10, 1000);
 	if (err) {
 		dev_err(rkc->dev, "HASH idle timeout\n");
 		goto theend;
-- 
2.47.3

