Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538080;
	b=Sy5Znv6ljiSgHOBBC4IMwDReqa555PppCVgmxreGfonzrbM7/BkutRv/ohiHwkYWmXQb
	 lm+Z7ONB3n7MZUhvK8Axl4u0W8gVIN2q4lqvQTBk1DCe61FEq9M94MIJzA9jALDvQvhdo
	 jh9AG2IrD+UHEYthcZlP3uPvbMQH5f01UGzjuazynLHFgqU8MGvLKKB+PpthOH/GwQiel
	 ObgGGAYamJAQAYkoG255VHhRRwP/UBwec71ydmu0tCfB0VZO47IvhziVeaDWUKQYhj6kH
	 kgv2wt1s/W6rmOtHgmuqbQD8s886aIhW7jB8UvKM3Jw73M/qX3A7XHSibf/WaAFnRgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
	b=dXhhVkUHSrTSiVKrKOuu3YR8MD0X73CUwRkVpZNkVnloXVo1FgWyw9decG3OWKeFE2HZ
	 4bi1QNsLZuI2yvUrEJ0XbZnUTmaR/0aFrcjrZj+tjson8JcFggfhEjfarP3M/0RlhGgiR
	 gJc4tlTCyQdhwFpjQiJmHYkSjnI90MZCQjx4ha4XU3mCAU75TZrSNi46KkXy/7mfnmr/R
	 pljKaL8q897Y2ydy0M67WCCg4htdfbzpC2FzamBrZ+s9I9dEGSLmGNGWvxppGkgldDKvV
	 536BzBJp3hrJ1b9yN1oIKVSOSRbjuKnQd03Fh/BrwUHFksT5ekRoJdTr9GKJ0zrVRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im9w9ApA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECBD606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BECBD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im9w9ApA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec860521d9so802592f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797538078; x=1798142878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
        b=Im9w9ApAULyD1qOvaiYt3WHggT7pXd5dN6DEugHTieX5MJ27SiVLd+IEUAzk4+xaxh
         9IlHL99BAEoQZD7XBL6t+hwQNUBSk7U4jwJBQb2xXZHRdgc+kKxvFfKw1X+8j0dfXB1M
         OtBnU+gjsiTmfV67XJHIPV2/8aJ1DAAzyHYZtG1BMTtmiiV5r7+g76SsaNdqcCICjtHM
         0OFDPx4ldZwz4mfQYijaOcjIhjQw/XESUhGSXcThDHbCcFvypE3YRciGEcVy31mbpDyO
         l43fgmczwNaRUfvzdq/AMVByE0bb4BN6nY8L9Ncc0LuQLPj9YF2dtYY9Uy4sh6rVATa7
         Q+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538078; x=1798142878;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
        b=pZtgLLJMQr8BJ7gOFRFEG4kYVpawP6/t43g1uWXDy2IOr52MP9nPXMwtxTB4b2BrQA
         dnGioErYrrKWrCvMlsgvLeYxebSOb8YBi1QgNgAAR+HOOBCEMfWhvpYj02yMwTunjdZZ
         pkm0wFPN7J0itSEcRQWSRoOuKTtgAgOdNfOCwRNg3HKY/yBOTsAQCVWxs4zogoCa6V3I
         zwakRw2UvLhMSNkOjSxR4kxogeyo/uet5g8W1/o3oQZ5EC+sm8QyITUzwqNWi1Zx+ePX
         UHC9lJJlR6UB7FDhRfn0BEB686Q3smCG8+/ovXqmLsA54toCTww6+HPS1aBJSkZ9PqJP
         QrWw==
X-Forwarded-Encrypted: i=1; AL+hErFMtY0vPv3ZAqj5CnhOihY770Wd/DkgaLyxX5rjeqOmkqU7BUE04CTvtkmz6L6HxSJWzxU0UzIRa5aASmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdL/C2m5uuziE/Cf2eaVdvbcUzDV5AjsQv4R4zEzRTCCk21kNZ
	xS9FctmhQ1MDBCYcza1mIaU8fBJdjJ4cj79pT9RlQFGwG5LeMQZ21jso
X-Gm-Gg: AZFdTZflUVIQ8gLQNwq+HVBulL8aHJVdaN1VEd5wPxls354tAkYb29nrKII2RGdBmat
	F4jIwNkyt03HdOsausVRb5lU9tsZDGxWSH4VXGG9hGjqk1KAOm6ISzn/eNl9qmcBzGjHdsFjeX5
	8sa+RGIA5WGXfbIuwqWagYe8jS0+hpeMlQxMjMmsnzvJYQtrjOAzMpL/xXebJXZRrazWm1OPJvE
	IYQbKDIHs39p6WRE0AbUnmhucGb30a+Vq27gIDITlE8Wc5GDBobFY1089FpEW+BEX7lNqajPJrx
	jIPWgh7c5yMUhGrfYuOEqMgjOul6qCiBBYnrRE8fw91hiDt9lfSwpCN068LCnxtfKLHvuMTrB+m
	QM9UjHFr/X+9cBg2WsTXaaiBjU+XYt06+/e86ZyxrZh6l1EzMrlfhFD3SjyAyqgJhpw2VpM00Ws
	aw2q8IGeGf8Z2tUDb6BaIUUyyQdPSueq6cYdJz3A/7cAzGV/DOfvnM3nmaSAyhaG0A0AtMZl5R0
	hVcwQNoOD54PYTY0agXO83f/b6xXzNklxZptWbGltx5UlMB04UAyDnsvgGcRmd52pkJXRsgbP9U
	tGhMFSBCRSTYeJBsMCenHrfvg23P4Vq5lQdwkwD7UgWAe0yOQJBbLN43+Vl8h/3naBA=
X-Received: by 2002:a05:6000:40c8:b0:4e3:a4e:4370 with SMTP id ffacd0b85a97d-4ec1f1aa4bfmr5846352f8f.34.1797538077912;
        Thu, 17 Dec 2026 12:07:57 -0800 (PST)
Received: from Matej-PC (Cust-249-48.Ada-Net.cz. [95.140.249.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7a7sm15060544f8f.17.2026.12.17.12.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:07:57 -0800 (PST)
From: =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
Subject: [PATCH] staging: fbtft: remove excess gpios kernel-doc description
Date: Thu, 17 Dec 2026 21:07:15 +0100
Message-ID: <20261217200715.71375-1-matej.pacl@gmail.com>
X-Mailer: git-send-email 2.56.1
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

struct fbtft_platform_data no longer has a gpios member, which causes a
kernel-doc warning about an excess struct member description.

Remove the stale @gpios entry from the struct fbtft_platform_data
kernel-doc comment.

Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
---
 drivers/staging/fbtft/fbtft.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 9a9c68b70..55878231e 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -122,7 +122,6 @@ struct fbtft_display {
 /**
  * struct fbtft_platform_data - Passes display specific data to the driver
  * @display: Display properties
- * @gpios: Pointer to an array of pinname to gpio mappings
  * @rotate: Display rotation angle
  * @bgr: LCD Controller BGR bit
  * @fps: Frames per second (this will go away, use @fps in @fbtft_display)
-- 
2.56.1

