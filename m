Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569096;
	b=K5p7Bnb+AjM+gRQ3WQUKfUAnTx6e/gMLz+fQYPiZHG+iFW+1Z998K1LTNVOL8bnCK7wp
	 OtrdWLYmkL303GhXQy4cka9UdpN95B7hQA8Ey3XjuDcA3Er/mW3sHJDiZZTJGSAiYnwng
	 S4CwMK6FkCRY7iuDvwXXJrc64EGLqNz6/Uw2LYjiWtACA0rpY7w49ySYJdbd6GYyHeHzv
	 dPzSLMzEWqnZz4xYpJsG0Uyt/Qmr0NgIVcazjy9HzK+DPjMCz8G3Hb54mlnyCAqakQTPd
	 Das92H/4bxip8VZ0XZlPyBzbdK4WRiprweqj3D04Qx8ku6n9MF5JiRRbdo9VjCzoafA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BBfBnhyBayUzkzYQnk0GxcUfZAE8fIR213DHRagnAik=;
	b=EIGMiFAf6645q7GnB2v65PrePYnCOlsKW5qkS84/pEsx4Z+DtY32fGzfA890DE44oFTZ
	 lDACAt4q89auoBXqVeSDL3bMBlEsoTOVljqogd/HTElzQtZneuj9vR1Cx3abLhZOXqgS1
	 Y+2/RovZwjx424h18IyOE15g9yXii4WaAPy+3rKKm3dWlVkc0iOLMDv0NL2AJ/C5U3Mw8
	 mcZW46xXbb3wHtPbcqqawAQTNxgulnPOtNL2XrOlQB7uORIgiSldl6FOeNrzgurtop/ab
	 TNJkyLNCiLxaV2zc647TAv/YFP3zF17Rj70DJnIwWRQz2zNsGXHMBpmK1WxJtV2K6Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X3sQcTZ/";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54763606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54763606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3sQcTZ/
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2353603f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569095; x=1797173895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBfBnhyBayUzkzYQnk0GxcUfZAE8fIR213DHRagnAik=;
        b=X3sQcTZ/b5+nu/W+cXxy4Q69xgU6FIBgcryD3W7i2UFIMNVUJ3OWr08yQ1vAslMT1i
         wMm6fytImwOrf/T/V8YJ0ZSp4VJqv813Y3zlp6hzM9Hhn1fpY/RSh5JpiqbT9Ez9cEFu
         U6YwKvOPOZj9Ev2B8AugfAht5F2kJ8ZN5MeP/zlAJmVmOM3g+jUptMSJuW3rARq28ZID
         X7ILfQlArTz9jmgnjhIdvRTvT3XYfOImFuG0/1NmzFkhp6rTU9IJZu/HLUnliqBrHAqH
         vLXOli6beuNoTwrWF+lPELd102IvTpDZeW8EHuIFHZvXIDskhucLlIeX5Hc7YzuQnV3e
         XgzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569095; x=1797173895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBfBnhyBayUzkzYQnk0GxcUfZAE8fIR213DHRagnAik=;
        b=yzVc8z34JiRGld47zO2P0mYkmOcmuaQk05H6zo+FHmrvMU8lJ9HeqSvXDDJH6n2m4s
         qQViYOu4mco5uEQtATBfjqNO/jtXAbygF74L4kZ9HHIhy26ahIz2zlZsJt28MGgTp3W4
         iE8ARXVTOFQQm0zvY1yNuNGC5V5Hvk9rtBpwL16YIU+1XObQ6eyc+PmHdvxpY1HUVhrg
         s2GjbO2ReLNR3dLlJJoPtt7ZVRqKXNYSvFI40UNze4B5PEqw5Q62NTshxxKfJ4fNaaTn
         +gV19s+lp6WJZsSJXRnSPdsudmNNn7Br1NiG6KzptvLgfQUjXmHuj0Zfnbbtd+rLwpqK
         bRBQ==
X-Forwarded-Encrypted: i=1; AL+hErHajSy+sR+S1TwmJ8frSiKNLvECzMATho/a72HLTtj0fFQiDfV2ll7FkTrrFv22hlVat3zcNLFEqQa5c3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rAc9eTDDr5f/CXYOe/qxgFTe6FlVqm/4YgKXyRmhergsmog9r
	gLObK8Scr3kgV5FyzRSL8NQlQmc3/kOUxs6pMC/m87XdAffqI0p7c7ur
X-Gm-Gg: AZFdTZeDumijRLvztrNl2W7Dvam1yDss8jlSgOiemsXfEGgrhkrNQcP33JK97aBZMjO
	OY2Uimz7cdLpMpZQ+2cN2pKerFhqDuaRCqQGcHbz7amI8yROKbqDae7ve8UNzngFe88KwtkQp9Q
	XdJaZzMftiQtsMWuqIfa6+c2/PAh4+8GI4piW4NIGqMCxZmnu7BsFIXTiOMI1X/K5SootXhX+QH
	yAD/0wIRUrBeyGeBmMgxZo3nJOvfbbzFQsH7/u/59tnJUijZkqJhdWYuBtZCtF68LxgFOarIeph
	1SvcsXQMkq+wFDDYjrxP00IGYH3GqJ0Fd1Nm8ervPwCrxckwEfnlT2UMlp9js1xHXfw9LcWOlzq
	S6rOyDdIIo95fUmIP9/UcgPHwpF7obUBcg1J5LX333bDzCo5KpMripy+lpA2eLaxJZh87O9+vm6
	Nunqc1maqSMzze7JDt0BnTdRMJtU0mxZfhZDMEZkyugwHsnJSZyymjuvPK3boE6bOJ5uPznP3E+
	DJCftKt9meBcY5XaITItcjrR521u0twGGw366j9jlj7XToHSD+1bPmOTBaHs2EYW65BkOiLCuGk
	uY8QImHplEsne5+L+kxHfJsrk05PyHQ0m8+Z2nTWVoA=
X-Received: by 2002:a05:600c:3ac4:b0:4bb:e68d:786a with SMTP id 5b1f17b1804b1-4bbeb8bb2ebmr167013645e9.14.1796569094749;
        Sun, 06 Dec 2026 06:58:14 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:14 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 2/8] serial: ip22zilog: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:39 +0300
Message-ID: <20261206145751.25751-3-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/ip22zilog.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/ip22zilog.c b/drivers/tty/serial/ip22zilog.c
index 3fb8fdf8a853..96d964ecd732 100644
--- a/drivers/tty/serial/ip22zilog.c
+++ b/drivers/tty/serial/ip22zilog.c
@@ -24,7 +24,6 @@
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
 #include <linux/slab.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

