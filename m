Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040570;
	b=ZYxOvqubIP11mnsDB0pIZwEqe172qIlHNE7ntgIV0LUj3e8WqBJgkKNOGtm/9BSAy63A
	 gLqHSVrdBUUFv81qb2wMOJ8E8F51njMA9cwDA0xHox8X23ndC5I7gxX6Ymf6Do4lq3EPw
	 F1ln7PyhtGkihW53sm5LDx64YkS8NIUHefVWa90yzOSYMQGhpr9KfsFuwQNUIAJHQzN1k
	 Ru7QwwZX0cSUqwBUnS2DLrSs22i+KWbVYos5qtxqBFRwjI2n4OlAwIN49gZjcMKk28yZf
	 RtyDLP7RoDU86h6ryIa1mtqApnNP+fYG6szcxLN0tGsu2ODJcUPdvlsvboxmwuFjTgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=soInvM1chIJIxQoCeJ0Nt3th1nyIqcTAw+ueG/ivkso=;
	b=KhNvysyp696/JmpuSJQbEaV8XVreQUXn/k2P7vlbcNCKKt4FgLvUOvt6V6/sIwtIMlNh
	 MOhQbRVAJppHG//JXGkj+8lAFnkraAI2zE3yLy+uD9J0vOMInMffFM2ZyTb/H4cHsdGeR
	 DiixVmMuttFfEAYp3FzI3xcMmTdHaVnABNpxd10jvCXk/psrAP5awM0KGBcVoiyaCn8BN
	 +6A5h301SJF8ZA+SVt4m6cJ6vIPoGPj/MKjgdCl6tYxvEYCpTUxrCzNylGGkYWWHCGETI
	 U7SVu5o4uncYw6vIujzdpnJlw3OqYb1cTUPpozvlcClDEh6Pe2gUOItDMs+bNWlnxPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgqPFgX7;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9523606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9523606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgqPFgX7
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-72fdbc0d8f7so1071773eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040568; x=1798645368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=soInvM1chIJIxQoCeJ0Nt3th1nyIqcTAw+ueG/ivkso=;
        b=AgqPFgX74APxfPVA+xeoth55z67D/pJSqonJ0WBLXH/fly44uzq3LrSt58kYkTmgjE
         IhuxTDM9JE5ZkudsWMCMcgCIoqTdeAE6gvnBwIA7uBhk6ZxJW8aQ6LaMh/9cKBLGTfzU
         kmKOe12cWtLDc31KZiEp9MFqrOkc7j7bCmWJzX4RDBdwIvHKkyrJoVWOa3rZlCLV2oAS
         PwG3nAsxGfw4P/RjAS2WvB4J1U8RvRDnlIwMXKXSCRZA8WaOnoKzxlgsaV4zH2dt/qPI
         NskEN1WV0qNhfjOQB4dkrT0l9QUAyTKfOOZhtm6vGl0V5YHm3rvPzkmh11pgRVaU+lNE
         u/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040568; x=1798645368;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soInvM1chIJIxQoCeJ0Nt3th1nyIqcTAw+ueG/ivkso=;
        b=fiULoGMh3dE29sqN9/XNUwI7HQ504hrjWpklmzqZMrsw6OIVXZJXVb0aDwEh6lr/Q3
         KPdAnolbapdtSjYPUR06foxNLC8UU5RtPSy8/rM8o2rr7uM2vnqXf+NNsHt+Gt7gjNsT
         TGAAb5C533si6QsfydhgTtpB6gB/r2fnGOCcvwImfYK7xl6DnnXO4GsjSY2Dz7KQPPwL
         3mEYd5byECnZlaVJqnE4qPp/SLKk8MQvoN4LZNR6wJCDtc69lLkm4o5Go/LUwegzv+Wb
         yjHHqvcxsIaj9JHrEjN5qW782IFFm6H6cnjL3dQn7V3GNYi//nn0prHB4X7FxIOlkNzb
         +aAA==
X-Gm-Message-State: AB4q+uHm1GN/LEcW946pODRhuXXNwKOoU8TZ9bwUEaPyPzVthILEQPHz
	lr0uNHcRquj0YvpUjVSbxjsEJrTexOLa8DT3uQvkAM8n4k+iGw0k+LhmH0ii7+7Tew==
X-Gm-Gg: AZFdTZfht8/HjSA69NoVF7NhFBX2Yesp2kk0l3NBWPSbVqBGTkwZk0wYEk7yTMHyCWH
	6VRSGxoshb7RcVRsL0q0CZ8J2pPmxM8TdzJJ9xgJZtbjDqfPQ2e9ddUsoBT4VEqp+OYU1NklOVf
	+XZGrBd7qDDXAE2/X8jULl7cRR3gbLCYBq5jhF09C4FdFXdo8qNiQVTXgWMJTlDgm22LjWZjkWI
	muuIgQ/6R3UTZFKP09FGNuo+E4CqxBIyZnWkIcWg3lXF2d/qwMyLxWCLdAl2hFOTmUQHXAjidP3
	qOs1ZMUai8LlguQQeHns96SYxL6n3m2jyKpfWexJEs0JcD+/wX0cIm8dnwigKQNUvVJAN+LVrWM
	YtJXWu3pTedyfRrlnNcVNq5E0MZU10NuOUBRaVrykPb5VCpRg04aBAWlLuNXeqZhTMFC5U67GYZ
	T5+C/sntgvgoTlTCuOy6GlBIc1I6XnMM7Qxiddqwkg/LmYKXMR0z8r4p1LT2a51AB+IHk7Fb874
	3vjsYI4GEahZBV8bPWVjKFzEFaFGDya7o7zXYoICJ3ZEd0yiYALR/zwbMV/2TThwQsRpR+gnct1
	AL469YdzLxiEddnVLFKHqwWfES9tFgA9iLjE+rCEJzm4ZP6rWv2fU/sRsqAhZBahwmDehG4vjTI
	qiN4CXCJJ1Yo+Q8OwVFczi7w=
X-Received: by 2002:a05:6820:8183:b0:71a:dd93:296e with SMTP id 006d021491bc7-73ac49a2b56mr5024602eaf.17.1798040568489;
        Wed, 23 Dec 2026 07:42:48 -0800 (PST)
Received: from miso.lan ([136.62.61.36])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm12045480a34.10.2026.12.23.07.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:42:47 -0800 (PST)
From: Matthew Laux <matthew.laux@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mehdi Djait <mehdi.djait@linux.intel.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	Matthew Laux <matthew.laux@gmail.com>
Subject: [PATCH] MAINTAINERS: Add myself as a maintainer of the Techwell TW9900 driver
Date: Wed, 23 Dec 2026 09:42:32 -0600
Message-ID: <20261223154232.6980-1-matthew.laux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

I've been improving the TW9900 driver as part of my work on adding
support for the USB3HDCAP and have 2 devices with this IC to test
changes. Add myself as a co-maintainer for this driver.

Signed-off-by: Matthew Laux <matthew.laux@gmail.com>
---
original request:
https://lore.kernel.org/all/axgdS0p-KFKxq3xT@mdjait-mobl/
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..d7662c1658ad 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27515,6 +27515,7 @@ F:	drivers/media/rc/ttusbir.c
 
 TECHWELL TW9900 VIDEO DECODER
 M:	Mehdi Djait <mehdi.djait@bootlin.com>
+M:	Matthew Laux <matthew.laux@gmail.com>
 L:	linux-media@vger.kernel.org
 S:	Maintained
 F:	drivers/media/i2c/tw9900.c

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.47.3

