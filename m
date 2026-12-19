Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712365;
	b=dYVriGCR4Sh3A6QVPFDxgJzXPdA48Qswxp/tyA+nEwksNqS6Qk7Tc5/Jw1XFX3kof6is
	 3CSapuaBXkGeV5O6vbo1RteZU8owbW4XyX5uqQW6FQjk5WHgUo4pPiuhQdEnYjeBKqWoG
	 z6G4I1KxZmqWgEcYEl1Tq3ZQwaF4I7KkMgsGX5qtjh2GydNo0pYzWeBteEKVwjcVEhIi5
	 qCrr7Xhj0L+dVDENqUv40MIZAIr88FZCZPWJxhjWOEa0aLpYU1w7n2grRGaBQZ1rPN3fu
	 1P/HzbeeCNhG/0voKltpsluALMYPezq4Jbos7JiNvsIn04BEG2O36Ym9kcUVHBYCPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yPZ0MREKxbIrS8yhhGd3rrEmDFXWZ2pgnv4nrTduD5A=;
	b=gKi9TuFIEhZlQ8/FNywORuPGmwsDoUL1Bru9m7VVSQ/hiRUitmxcvU6t17Mj93Scy4dS
	 hKDS5cjJjV7NmlnuQA4ftVA3JXej/qBJT2Ax6XQlHXQyofya9uGiHe5/xGSXopF7JXwFH
	 TwJUm9vnJGJo+9zfxOmWIhSxj7svKqCXj9wpqGV5k174FHoGZyuh52ONMdMZ+q1g2Iplt
	 oJ6jUPqa4Y7YNWgr8zUsRPCTWTI6QCRCKTegeKYlWJ5u6kcRVg7uSUNUIo8DmsTMul7B+
	 6UayMfwzWB7NAZj2xDNJldjvMP3yWHoPGqd5x23fT4ZA3SRUQqB8BY6G2NFlmr95Lyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnElhd1o;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8A3606A68D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8A3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnElhd1o
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so27496945e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712364; x=1798317164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yPZ0MREKxbIrS8yhhGd3rrEmDFXWZ2pgnv4nrTduD5A=;
        b=dnElhd1o7/p5EibMOtO8zjkaD0qafmh4AZ21Bu7NWETBaAtSPDxOUokZ5yN6IN0gB6
         0SPixb30GeTLfHObPJB7pOxjOZ/k1vTSuczovjvSKxyOlUdxQiaRUQn0IhljfnxYhjJC
         HbLo0qIA16aB/NGBkxGgU1cOCTfNP9tU75HCwoWEnkVrGLF6qZ5vi0qAfJpwBsad4b37
         qDnQYZRFFmEiHKRL6SA1uLJIhdRHJogkyI5YFe5Ufx1TcGxcWyQtyPQCmmxTpYC1wYvX
         RfcBqdK81jIr6MEhSoaXHKEDexgmQEdNaIwpasqdOy8QOBq2U+d8720Blr26XH87QvfY
         emqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712364; x=1798317164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yPZ0MREKxbIrS8yhhGd3rrEmDFXWZ2pgnv4nrTduD5A=;
        b=tL/ktn21Z1oHVQMDNMQ6ha89fcxZzZamOxGHWEkbfEynjrd16tRj1zMlSSHDEpT2iw
         1LL3Ysmg6nSwqAf+9lDpRkjup9LZW0mJI1YHlBNlCk7zZeRB0nNY3uEADggCox6EnZjz
         L9n2RMwhHn1NeGRTWbSZMg1VQk7h5m0EH0kfr650pmc8At4wbMO+FWBlWwIIa8PWsVwH
         ZqaDCPdfFj1QjOciTxTZFt9Dmv0u68PxZg9pQZOCk4GVXkEyg6CXZEAVL0wfMBqDNXel
         lOvHK2tzMknjqgVSbcEONKG9DvzyhtIRHnb5iC7T3iiL5Nm/7KbBUZjg2nWoCnVFJ62r
         f7PQ==
X-Forwarded-Encrypted: i=1; AL+hErHrK/ZgmQsEqX/66sLtpQSC3kGROT/l8PJ7yX4UPvAKpMHvrKJjTXNSL1l34S5Mudh/Jct2CQfkzMCrkLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkgUfS5ulXI66mfegmc7izflozRjxx+7PXlC4U0TE6cG5eBRMB
	Khv6ZoOPD5A2fNZkidHFfaplcBj+ymLwUSWg+cjk2PqO6vykBP/ZztV2O0MUYg==
X-Gm-Gg: AZFdTZdF1pWIZ/Pweg9AKcG2bUPw2FA4kJSWm9IjtkhxTQJg01kqDotwrdesJdVJDZO
	lgRIvqJA2RbtUmtQOvhfTuP1/scV3NLS6ZtWHbsBPvQWV95nlaVNH2vkI9osGA1QB1qS4zkc1Fg
	6jXm/DYOf2zvdgHXSF4mrGzP91suNY7NUn667r32DUvZSoXaasm0/0ae0eDLWySRHolnZj/ggWy
	YC13U8s1tK6Ib4865QmUWKlxLFHriZG6mGQNyEn99Kc7/C4kKwy/8mCf1T4UwoY9y4usCgTTawL
	lgS05qIwYSiw4UduyLdCA22ZqDqnJVMr5L4Q8zmUuZPrycKHHW+MaBH20VjIq17AGp+LW4NW4/w
	rSEShv+nKSg5xPdf6gw5i1kiY8gT7R0a/vvvhn27yFNrU18dnxFLyTmZk+8gW5q26Brtf9+V9uu
	XJiYfLxg0ApZi5++tqugCD6ryxkh9PWP6YTjVQhx0ezeejdA9V7YNsuf0jnax7L6xtD6n+QWSKJ
	8n9y+gXY6f3TID/oSob1jVqxgyGRG1SE8uc8QiHlncAuPeBITdArx2Nyj3mTW8Sl1mRCG4v/GRw
	FOClA71mbZ5eCMzfTaJ9KfBO0xsuCzLzhm64BEtQx+pge+kRp8wdS7tDWHb5z3sg5UR/fhxEoL5
	75oTGUZatZpl5cMYhNCIGXrhYmOLVD4Ppm2MosoU3OazWIZd48dYIvzuLzHQrq/+H
X-Received: by 2002:a05:600c:a41:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bdb25402f3mr44761615e9.10.1797712363625;
        Sat, 19 Dec 2026 12:32:43 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:42 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] arm64: defconfig: Enable Allwinner A100 audio codec as module
Date: Sat, 19 Dec 2026 21:32:09 +0100
Message-ID: <20261219203215.343285-7-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The audio codec embedded in the Allwinner A100 and A133 SoCs is used on the
Baijie HelperBoard A133. Build its driver as a module.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21c..b21a453d6df6e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1138,6 +1138,7 @@ CONFIG_SND_SOC_STM32_SAI=m
 CONFIG_SND_SUN8I_CODEC=m
 CONFIG_SND_SUN8I_CODEC_ANALOG=m
 CONFIG_SND_SUN50I_CODEC_ANALOG=m
+CONFIG_SND_SUN50I_A100_CODEC=m
 CONFIG_SND_SUN4I_I2S=m
 CONFIG_SND_SUN4I_SPDIF=m
 CONFIG_SND_SOC_TEGRA=m
-- 
2.56.1

