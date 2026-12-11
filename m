Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957975;
	b=WY5a4fP9ZiFBgUuOX4kEeHpk32O/i9iu0mZYl7mfeUOa8LOpFiAyMRKLUcXV5Baak3VL
	 1/zHKQzTRekASHX8Z6Zc5Bm+twT2Pn6XnbIk4he1O9rF3BrNxY3DTtIjc+RROMFXcTejR
	 9ovpmm30joBPqwRBDT+0Cuh048icGQtaM4gkRBkbfQqA9EzG58/OQeIx74ni+uxZG7Pqp
	 CS2gOuIOo3/vS9Brs1RN8Gb29tZzaRs+dQejrn3+IMDDs2HQk5EfxGor0dnYAtyIbydAi
	 bI5Br9v1PCIA1coPBfiJufc/AHn3bJafDRh07aYQfoUWqjFsVC9PP0LTPTyewRDlbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xvGPHDp8RVvudixZVybu3b5GazVDwLMi3Fdg903s/xw=;
	b=Irv9p9fMi+j6DD70aBhkTfpN8IHV8nwlEyqRhvsOYRHOqwH4xR2cPYLp9jyVcVbTHmLl
	 J3ss5Ksgr8al8hLgnBlZlpCwGayEGKqofpuf4nj9LG63gS57lein7QeBjIBF7TYgZeM10
	 cWKa3UXTWijQTYACn21aCNexGAMpim2j/Tqnbmv6s37XyMSAy/X8bSrZx/9DvzGwx5Fm1
	 Trrkj3eICaSOfOd5Hc2awf5rFYA+T4ZVuuOcPz/8IuBghcK1HKYypujdiyZc8B+u96zYY
	 9Rot5viOjBkXlTOJrELBKV0zCwFHfliJKbW8hEG1ecEAPL3B/Cr3M/Ms6v2sqkw5hjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6LP5RCH;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBC7606A69E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBC7606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6LP5RCH
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5571d448b2so5813266b.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957973; x=1797562773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xvGPHDp8RVvudixZVybu3b5GazVDwLMi3Fdg903s/xw=;
        b=A6LP5RCHcwEwLaRyVEb02U5iP0PqM6TP89ITrFZ9nX6aFYQwYlwt7OWV3SqwOPT+50
         ZYwev6eLP+rQfntSADVMTv7muNp8jFY3QHWq4K6mdoKyll4nCON9WyBcYKACnjvuSBiY
         HE3+J7Asr2+hSco98ksqhEZP7ZN4oo3T1GfyKhY5DhH4A+/bbFiGgVXZWVECNBQbZWtc
         BZuUyScS4TCuDArPaR0mhoEyamyFYMF4lndaG1j+FSXx1fsCsAWcj1zWjH8mRXJTQT2f
         EDVw+BT7CSP489g4e0DSIIu6oXY4HS7/adR00gj150WJMzvUKLLjYMZTw09EhuqEn7VC
         VK/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957973; x=1797562773;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xvGPHDp8RVvudixZVybu3b5GazVDwLMi3Fdg903s/xw=;
        b=ttZJObxzAZ+EQ4nTe4/sJFcjJItY62Qin5m8jZ5ZtpuNKd5brgug1ImrLv7fxxUU/0
         0J+39TNnWXt7xy+GV4uHLNDSKy1w9Uk3huqUk/Cc9isLVeRgoHsv9VlDtGQ9IskKIBR3
         f6vhw+EH34MCz8f2Cctdi7AHsnlKoYAMVGaFyjqIHKUNpbTgBoBBWmOU0slGEzVmXmWV
         V9N2K1pwzJjmCYNavkFAteX7TmKQBQ8g/qSRsSpBYJRV9Prj8kByHGpN2l+1FU8F09lx
         at9v7RrSQ8CzM2/JFx6MgOAI6/FxDYa/Ya5OojSSpK0fv1oc8hdWbVl3qYG1W1hBDP+5
         lmWA==
X-Forwarded-Encrypted: i=1; AL+hErEbVmGxMGI2GT2+oGtgn6Gjr0Xo1+zXOXKS85eynYMeQNyUaRxjkjG5Dv9Q9iSnfwJHfNYJ/EJqRDTNing=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjvF/SJU7JElQ/H8n+bJwaFrgKSbxx12zuEXhGY/zBuUfzBtpM
	8POycVvDA7PlDYlpYx7b0A+2eZOl2ZiJlPgHVYiIywG/u+yS6GCVjATd
X-Gm-Gg: AZFdTZe+ePlRGvapJ6y30RmiAg8rSYVnSm1SiRE9o1KrvvpmZP3wbKDac/2bZdpEPCi
	N8wbTQMB5nwTMhvPwikCCTqrt3Jdefq55jKhMFLXs0FgMt+BxXbVIpnGI40x5qFLVtsqOfaBb95
	qDucJnpv3HmhYTnmo8fo8RWYyJery/PuQaoxVbwJJI5SIKKb4vRTkeJjoO8n4XSdYyHa4S3uhAk
	Z3K4CwRPBjrpY5q8mkdobT0mOTO8F6oWYbPy6Z3Nr4OdhQwUSiV4j4CsK2MDZQ/JN+8eWBdxKju
	nw10QIq71mIcmbT1uqBsLayqC3Sti4Qb36FOSoFhsUrL2e5y2b9vROoABmK/WVwYYOIoWj7Vbuq
	eyWF5qIf2y1zES3bYZZud5jtC3GI9aPvdB0DxCuC0htvOsIyz8txZVuTqk1RhtN7L96b26SuvaT
	GoReOe3lcWW5lXYxNHRtm52icwevpFGC8MS8FNuHbQtCm4t59xpVNyOFv4oDsWpoUyJ0gvmH51v
	axtKBjdqCaorvW3H8dVrpeU0uZH+kyYpc1gBdED5fNqBNfPhC8gfWVobr8NeOaf5H9dBbP43CaC
	RyvLJdtS90pSAOmVF5hgLwLFxlLnLFTop4hG15Ht698WJa5xu2l4Qypsi5cMZ62v2T63yuSiVGa
	jIuYdUy8=
X-Received: by 2002:a17:906:63c2:b0:c55:71e9:cd85 with SMTP id a640c23a62f3a-c55d20a8083mr52661766b.1.1796957972629;
        Thu, 10 Dec 2026 18:59:32 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:32 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 07/44] HID: universal-pidff: Fix debug messages
Date: Fri, 11 Dec 2026 03:58:40 +0100
Message-ID: <20261211025917.2662277-8-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

HID user-facing buttons start at 1, not 0

Add missing newlines

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index a3a0760e9a24..6ecd1c18ad8b 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -47,7 +47,7 @@ static int universal_pidff_input_mapping(struct hid_device *hdev,
 		code = KEY_RESERVED;
 
 	hid_map_usage(hi, usage, bit, max, EV_KEY, code);
-	hid_dbg(hdev, "Button %d: usage %d", button, code);
+	hid_dbg(hdev, "Button %d: usage %d\n", button + 1, code);
 	return 1;
 }
 
@@ -107,7 +107,7 @@ static int universal_pidff_probe(struct hid_device *hdev,
 		goto err_stop;
 	}
 
-	hid_info(hdev, "Universal pidff driver loaded successfully!");
+	hid_info(hdev, "Universal pidff driver loaded successfully!\n");
 
 	return 0;
 err_stop:
-- 
2.56.1

