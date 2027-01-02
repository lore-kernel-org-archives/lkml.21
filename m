Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850193;
	b=IvEu0I0U7QKsHoE51Bd7j2fx6/U40BlyHJqpUGSc87oJdy7Z96LorTaFv0bCJcpL64d5
	 XOSSEIahPXEu3GteoMe0YcWzsTJ7l1y8kOU86lKVO4QYFSSERE0TaUKMN5ifCYEXDKL69
	 fmbooNLj+ENQZTBNbRXQX7gTXBF1DW2Omqsltv7c4V9kl/7YukTf0PoJIXu3/hM432VD4
	 a1HynEtAnnPYMKCVXwGdU5T3IQZ2eb4CfCRi3Gsc9S+KnaAixYtMN2ffb/No/iqRoPc9J
	 TkxQqh/0uHDAHgx5k0JoRFuzlEavyQSAGTrylhzSmdBI6rr39jNjKONUN8ro0lSmUEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Maqxia6jMcJQ3tNIF7E+TnegFL7z7C9RGH4MF8jY4k=;
	b=oOMQt9+R45TxV7BPb/beTeWYe0alsWPrXwp6ym11s2uZQzIY/MjV14q9b7xcrVrfEQIp
	 1M3lQ9qVfQb8ne/NrqtGorcxLaev7h562W6joZr6P3YRTIo2XRWwtmc4m0q1+2ctAFHwu
	 +2ghRiUbJT8r4cbsTbTYfKfw4gYRObmAKkR4zOsLXShXITFiBfz35Gx81ggllbwScFeXH
	 JXLdzThCpL0hXxxAoZ/HOxWqcNYt1IelwLA605xlyKo+wATRcEgu0GSHpdCVKAOacogpG
	 dT3Hbqy3fC4qZLjeyJYWUQesZ7eXVaTWWdRwt5BvELSf3quw7oIa1iqjMzLI2H0jmpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivJDngs0;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32749606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 00:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32749606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivJDngs0
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598f0c533fso1255524066b.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 16:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798850191; x=1799454991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Maqxia6jMcJQ3tNIF7E+TnegFL7z7C9RGH4MF8jY4k=;
        b=ivJDngs0X/taWYHJnHupnDUx3mpxKEenrDUExqS6Bp3wTkLPaC47Nlt7gGjH8IXW0y
         J6JyJxj5S+UedH1E2g1xEIxt3La3u8IP40UyUQhuqbum8p+dEgH+3XT+rASEKyFCgUfl
         hwuz+SF49d+pzJ4a8TwYGsOn0Pc11Mro9AgS25NHUJhDzKJTXb3rLCSc9b2wRbqSa7Rv
         kSv31UsHB/N1q0MGBZacbyDaxVdXm/nsz8x3xvxaKMqO7qqepz3C41FZ/pEU2vXXje4X
         mw+alCxuCW3/xRQ34Xyd/I7Jt83+s4TqvM1ShP9PrtS80Riqw5mq7HCZNoQgyZzToeFN
         YWgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798850191; x=1799454991;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Maqxia6jMcJQ3tNIF7E+TnegFL7z7C9RGH4MF8jY4k=;
        b=zxbOlgIBjVFP8OBUZf6FVN++dnbpgDO/RFbhTzH0rSAlKxPsnAAJOVHi/n6v1iiVDz
         3n5ZpCRtc3PjBgt3dAMCaOvUqaS9fdeaRiedMeYnhNruauLeW/xn6O+xhbkzO7r2TYkp
         Z0r+akdlpDleyjk8idNKFRs3+0Wq1gS9KSw4EainI/daBuq581XEmn1jPmWmB3IrPjN5
         1XLj83YAlW5nuXg3LkCUMMPxpF3ziPbBfxrhujFaOc2ERQQhpP1nozkXq+kdG8X72B/7
         73aWwv6w830u+k8Y+IXiNQFPXLrZG+wU2u8yCBzk5osctl6xyVfdEt3VhYrySvUKWvXm
         zkcA==
X-Forwarded-Encrypted: i=1; AL+hErGTjwUErOcCz5lXc+ZGUO6iUwiaefk6CKF/adEd/MVubzZEdUTk7LUlYNHs0AfLXwk5pZSLY4N4J9fOxTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX8aE/R+SE3Foyflq7MCBa62xjbaOyzUb1j4x1vn8lDEO9KKVj
	unTZ5zqVGuZKINzZ2kPIfxY3eVsnmadi6BH67BlEYhYzouP0QsbM1P+s
X-Gm-Gg: AZFdTZfJbdx0ZfGsp29Lq2AWaxwx/9VFHvUhP13MgPSIGRZksI/Ir3x6fGSB4MhplYJ
	RtgjWfOW2fQHAv+BhynKWzZZPHfwgO/hpd21DevI2KBU8437R88j2xjrFzbG//4lp14KADgsHFZ
	yY7wJ8cWuN3xpgXED/PvbZ7/IQMc0wuCXAhArJgyn2kCgoiOMjpJOP1M5LsLnp9NdDrYVN5Xbp4
	QVycpkZQ0BQG4Qh5I9QZMfBquMohjU2RlL4bpNc/FFHB+coc2WhXbK1kIgzTKHCXl+t7vHsu2tb
	UgACJiSvKCIkoDcM7+kLamEb/wDJgGsICfUN8glheIrfFO5FNync7rJC6Vrau1H3xjGBq3nekNU
	+Mzuzix/LUJNXW9wTyau3CN7pFII/JbTDJuEjDhk6UCFmHcvKIrB4GCzHNdSSR0Fftrw5L8wTTr
	FgpEBomvbwPrH0pyDxqfjU4JoiIxjgfLrp9SJL8QDcnL7tb8btsIRhV9198rUenKXXGQm0CmQkN
	5wxzkmc1iS2qm17LGWiCY1cf0E3VodivlDwx609ZflC1LwLwcj4G1GhAx66Iuu1X4AW1XSyqCOk
	Jya4LV4pqWtSQcK78eWMxYWy49qvbo1Eg0VRVGRqvzy8e50q2RDugisM5OpLQHjQputfdPAxWlK
	3nQXeKzKOKRHwmg==
X-Received: by 2002:a17:907:3f0a:b0:c59:97a2:fbb with SMTP id a640c23a62f3a-c59ea7fe0f2mr1872550566b.8.1798850191313;
        Fri, 01 Jan 2027 16:36:31 -0800 (PST)
Received: from Mac.localdomain (536d3368.bb.online.no. [83.109.51.104])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm1257540466b.10.2027.01.01.16.36.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 16:36:29 -0800 (PST)
From: =?UTF-8?q?Moritz=20Andr=C3=A9=20Myrseth?= <moritzmyrz@gmail.com>
To: broonie@kernel.org
Cc: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Moritz=20Andr=C3=A9=20Myrseth?= <moritzmyrz@gmail.com>
Subject: [PATCH] regcache: maple: Drop unused debugfs.h include
Date: Sat,  2 Jan 2027 01:36:26 +0100
Message-ID: <20270102003626.17204-1-moritzmyrz@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The maple tree register cache does not use any debugfs interfaces, so
there is no need to include <linux/debugfs.h>. Remove it.

Build tested on arm64 and x86_64 with W=1, and on arm64 with
CONFIG_DEBUG_FS disabled. The generated code is unchanged.

Signed-off-by: Moritz André Myrseth <moritzmyrz@gmail.com>
---
 drivers/base/regmap/regcache-maple.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/base/regmap/regcache-maple.c b/drivers/base/regmap/regcache-maple.c
index 34123a19b..067640fd6 100644
--- a/drivers/base/regmap/regcache-maple.c
+++ b/drivers/base/regmap/regcache-maple.c
@@ -6,7 +6,6 @@
 //
 // Author: Mark Brown <broonie@kernel.org>
 
-#include <linux/debugfs.h>
 #include <linux/device.h>
 #include <linux/maple_tree.h>
 #include <linux/slab.h>
-- 
2.54.0 (Apple Git-157)

