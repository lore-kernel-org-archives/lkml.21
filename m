Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049731;
	b=LAD/gUNAxVWoK/uaaJ6MSmj546jc9lJQh8kpl9Uuqfg4+j9AE+fjyq/49LO6XzzklMcy
	 3wQll8RAnk6LbaNjiLfekwK/on4gPa3XP6Et2GVSzFK/CB5MD7ZeSIpqc5kw7VcHwCQ97
	 H9lrzHxxrjGKx3P1RJlGpGPSrD7LwLl/G1RiQbzHpHSWooidnz8Q4eyIjsacgGK988I/V
	 ITue3VhJPKc+79UH/S997f8taz/EX2s67tU87mfgUlbRohXRY0CVtBCFZ93BXspCZVP+9
	 Eg/2kyd4WaIUWLg2IKhDtrCFoCuqABl+WKNnDYaLTsGLA6DZ11XrFrw2Rt0kyNQG8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam_score:X-Spam_bar;
	bh=jERskBoPEN3TuYCAyOXcsE5TO+PQHJYW6LGRUdClD9E=;
	b=2N31l+lsjtkzRYy0TRIwCFLwym8qY9nKgo1jlh5GsPD2LFOoygLCYnMRejYXGlpx8pnw
	 BFYwAYAfNivO4Ak39p6JmS/Y53Jcasg+AQ7lO/uohu6sjd8dH4NWdGeq24ozdZfp0dXsb
	 2pQdPX+y8iiFn/tG1ttn5Nw6emVqSdtA9XkHyqImnySZ0xwUSM14tksAhhp4+pFfwV/kc
	 PB0P/V6ZDiPs3BMJEINVyceLFM3VQz2mzzdQI9e2MFgWaK9t+2VUjoFqz+oiY8IvIhZOM
	 IClSlw3IG1HjFxYyBeE0MhkBo1/iC2Y85zqhS6VAZdg17iU1stdcHE5yfeftsgIgY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=jRRuuVLT;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087D6606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087D6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=jRRuuVLT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject
	:Cc:To:From:subject:date:message-id:reply-to;
	bh=jERskBoPEN3TuYCAyOXcsE5TO+PQHJYW6LGRUdClD9E=; b=jRRuuVLT/xc9ldXNq3SdIJZQ9f
	6Td6IYKFnxvNbxDhgYEtViqQO15XJndK9HFZmL/NesyBiFG8WqwBQbMuId7eguIjcvvZG6yd7zZzf
	z+fUCWmf/K5VFwnrMMfNSlYeEXNJ7ACm/QXCq1qeIVXDl++FMhMEeTVsolu0uKJGwVO8=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=pettiford.lan)
	by mail.hugovil.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xY2Zv-000000006Xq-3jRP;
	Mon, 30 Nov 2026 09:42:04 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: 
Cc: Hugo Villeneuve <hugo@hugovil.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS, mailmap: update my email address
Date: Mon, 30 Nov 2026 09:41:57 -0500
Message-ID: <20261130144201.1018037-1-hugo@hugovil.com>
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
X-Spam_score: -1.0
X-Spam_bar: -

I no longer work for dimonoff, hvilleneuve@dimonoff.com corporate address
will be deactivated on november 27, so switch to my private address.

Signed-off-by: Hugo Villeneuve <hugo@hugovil.com>
---
 .mailmap    | 1 +
 MAINTAINERS | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/.mailmap b/.mailmap
index 21af998382714..95e811d97718a 100644
--- a/.mailmap
+++ b/.mailmap
@@ -396,6 +396,7 @@ Henrik Rydberg <rydberg@bitmath.org>
 Herbert Xu <herbert@gondor.apana.org.au>
 Huacai Chen <chenhuacai@kernel.org> <chenhc@lemote.com>
 Huacai Chen <chenhuacai@kernel.org> <chenhuacai@loongson.cn>
+Hugo Villeneuve <hugo@hugovil.com> <hvilleneuve@dimonoff.com>
 Ian Ray <ian.ray@gehealthcare.com> <ian.ray@ge.com>
 Ignat Korchagin <ignat@linux.win> <ignat@cloudflare.com>
 Igor Korotin <igor.korotin@linux.dev> <igor.korotin.linux@gmail.com>
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..15e818baec50a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6254,7 +6254,7 @@ F:	Documentation/hwmon/powerz.rst
 F:	drivers/hwmon/powerz.c
 
 CHARLIEPLEX KEYPAD DRIVER
-M:	Hugo Villeneuve <hvilleneuve@dimonoff.com>
+M:	Hugo Villeneuve <hugo@hugovil.com>
 S:	Supported
 W:	http://www.mosaic-industries.com/embedded-systems/microcontroller-projects/electronic-circuits/matrix-keypad-scan-decode
 F:	Documentation/devicetree/bindings/input/gpio-charlieplex-keypad.yaml
@@ -27961,7 +27961,7 @@ F:	Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
 F:	drivers/iio/adc/ti-ads1018.c
 
 TI ADS7924 ADC DRIVER
-M:	Hugo Villeneuve <hvilleneuve@dimonoff.com>
+M:	Hugo Villeneuve <hugo@hugovil.com>
 L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

