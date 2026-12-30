Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639075;
	b=oPTos7p/404yGj1sneVGXMsClFQHgdtDDuz79cuFlFbH3mZ7ix4+TFk/PATeErQDCj4I
	 CRywfwkPVYvztg7frCDdB61j/BVi2saizkhMsoAifgBwUSB22vX1bRvE0g6z6ihFCNPlW
	 2c7Oez7w+1AA0OaUiJxE45zJlTCgnymTr082ihzPacgVcTt5JE++FWcOurxfrDKckPpXQ
	 8qUzr5Ikv1LwADyTcoGx8zD3YGjKGXq8fLr+69zuW2WCkMiuNQ14BsYeBKASZHl1NiAoc
	 TUQ9Qva3/oeq6yjXOd2TEfEn2M8p4edXqByYpF/ArWJB7SYNGTSc9OMJbrcASMMMqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lv4i60i05+dt5oZGCyirSKuhMZz+QRvh5n7DPNrlXrE=;
	b=hkviyVC4iy6fkruZu0UZZeqD5OC5WLcSgqX8MiCLqprHTLp4gChCBf9rL0omDXO2Fdex
	 Xd6DAmTDpZBkLkRzD/ylmGbWvW6LTJvIUNUT7GPPKeEzWAmTns83NbTnMVYcVJxpYE5H+
	 b+rf/ObdKJFjnXk9OZmZe6zLt55tlonNgpFKpScyTwAvwMFLRsYVxIB9bgXl71ZX8LZpR
	 Z8fZa3r5RJphXRIWgnv2xDCpWQKHui5+CB9VIlAcWnok+N+/RFu3yWA5vuBBP9Vi0d47C
	 f1jS4AkcapL4bIrnndvl7je3HtLSXJcglmAdG+K7G/IuJ14t3YncTSJ0adVAmiHq1Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrK+boq9;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E315606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E315606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrK+boq9
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-734e9f2ab98so4320195eaf.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639073; x=1799243873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lv4i60i05+dt5oZGCyirSKuhMZz+QRvh5n7DPNrlXrE=;
        b=yrK+boq9aZCSSxWrBDqXT52wlrRVxhAcHooghBjK/iTcVf58lTmG4dZsPxQjI1saxM
         iovXdk4QUo0xs7IBJ9l6yGgQrz2OWHdztMMDU/5ri6zUi2lNRp3ZCIw3UD3oW785OTve
         bf4kvDA2uCLZ1+eti/t+4h9SLg51nfN1QrSG2NG79r4i7Cr52RunCjQ3r+4wi9paP9gp
         AvygbpHm1EnOCw3PRp4xW8M3BkhLs1/lK4K9wJ2rb1N3Ney9N/fPvF6j21he9WR6ly+/
         uSBXkFF8twgba5o5FN79mBLNZn2aKRdlbnevBLKcBQQw/2g4nLZohYPa5I8v0ZSUHDtT
         nHQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639073; x=1799243873;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lv4i60i05+dt5oZGCyirSKuhMZz+QRvh5n7DPNrlXrE=;
        b=2j0qwXPs/iyQVtamYoKzzdiKN0vdwH02V9wX5Y0AmdTnAyrhb4gJTdQZxNDO3w85oB
         HLmHY1QO7jC66cHtC8+GKvXFpxP0LxwDM/J+bp+p8ySFyDGBZshTuR2EA7Ct0gq8mq2y
         agNR6wVCsCMqFRzsw9OzWfZadMtHmpuDka2jUHyJohpphpAd/pj9L/GsvyAep/hwPBlK
         L2yp1JXn6mX/7XrghgnH8SgU5P8TMmXTF65P0F98yfUvDaAlEJRoWktWeuG7MAVjU64F
         IV+wLaD+62w5aShyrDP9m/p7WiN0V0gPaagXYUs6OFCfN9kUpHX7gqiaCm4F2Qy94bGM
         SNow==
X-Forwarded-Encrypted: i=1; AL+hErFDKapECwCgZ2PCJhCZRuiYw6fgbE/xIkqt59wGeH/If78H0+eh+3KydCv/5XPNMWORD6yjqSdkcnVPgUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv+RVYEX9RXLP//UCQaVE6VAr9/ZulGX0/4H9BUpWJ+MFmOJGo
	GnsHenGjNP42yK7WGzSYWnWzGBcY7EZJxPudVQWn6yVM8cB9CgfP0xTQ
X-Gm-Gg: AZFdTZdZJLKuGcp76QXEBvvxMbvajFRzVniCXMQTy1Kb2xPO9zFzFmpbpY0/lg+OYGr
	o97QB6NLDrACnvJRfdc7i94aa2dYYl3GAnlqk0GLIz6GeqYcU2VZIR69B/Gv8kSsKcOPFPHv72V
	X/EnGtyD2IaFVJqPULwR96Mv9homNHSYP/PJWtbyXOCe5jBHwUZcT2oTxdjbREWgTZLiByYjZ3F
	HlJUDe0K23eGqubp2nG5mv8gYAQKX1SOBbfJRfzFkIhHJ2MZB8R5XNo27FXqNBAXS82HFkVPFeN
	GIBGyQm0AdInvJ7dMFf1HyY1ozlumsP+1nibfZGXTsgw87dAbwFVfGk1/ozCwvpOuJFRuMSbTMc
	TE1hWXAFoZosg7m+KUc9nYGRvBpnFu6Bz86/ZhjI71uHvcjW7pU+qACEgllob11s7EAhHuVdEbn
	3uHTyXUBSZeQdAPBPYFwtkgUi05ubB2L7Qu6YEkJmwuVgS+rKwL+u9O8Th8ybnRKPa+0g0e6Vre
	cMgDcJZ9NF9DVyrZskimNbttX4XlF5xFp6iF9l0FThPdWVrhFoEjv+C7exmveSItriNKxYTb4ig
	rBOSGZlEXfKJesDyrZG6A77MlCNHxRIweW+xodAW7jCjP+bWb3uLVyFXk9kExnMhyhzeyE/8jIn
	YXxy7COXKL3gZxYiR9A==
X-Received: by 2002:a05:6820:1985:b0:727:90ac:bf16 with SMTP id 006d021491bc7-73ac505a870mr18487168eaf.37.1798639073030;
        Wed, 30 Dec 2026 05:57:53 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:51 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 1/5] selftests/nolibc: add more tests for octal numbers in strtol()
Date: Wed, 30 Dec 2026 07:57:43 -0600
Message-ID: <20261230135747.406694-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230135747.406694-1-danishkhateeb03@gmail.com>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strtol() has a special case for the leading "0" when it detects the base,
and only one test covers it. Also test an explicit base 8, a single "0",
and a digit that isn't octal.

Suggested-by: Thomas Weißschuh <linux@weissschuh.net>
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 tools/testing/selftests/nolibc/nolibc-test.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index a924d53260fd..f8f1c30bf5ff 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2110,6 +2110,9 @@ int run_stdlib(int min, int max)
 		CASE_TEST(strtol_base36);           EXPECT_STRTOX(1, strtol, "12yZ", 36, 50507, -1, 0); break;
 		CASE_TEST(strtol_cutoff);           EXPECT_STRTOX(1, strtol, "1234567890", 8, 342391, 7, 0); break;
 		CASE_TEST(strtol_octal_auto);       EXPECT_STRTOX(1, strtol, "011", 0, 9, -1, 0); break;
+		CASE_TEST(strtol_octal);            EXPECT_STRTOX(1, strtol, "011", 8, 9, -1, 0); break;
+		CASE_TEST(strtol_octal_zero);       EXPECT_STRTOX(1, strtol, "0", 0, 0, -1, 0); break;
+		CASE_TEST(strtol_octal_cutoff);     EXPECT_STRTOX(1, strtol, "018", 0, 1, 2, 0); break;
 		CASE_TEST(strtol_hex_00);           EXPECT_STRTOX(1, strtol, "0x00", 16, 0, -1, 0); break;
 		CASE_TEST(strtol_hex_FF);           EXPECT_STRTOX(1, strtol, "FF", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_hex_ff);           EXPECT_STRTOX(1, strtol, "ff", 16, 255, -1, 0); break;
-- 
2.56.1

