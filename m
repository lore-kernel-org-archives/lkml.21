Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727462;
	b=MmuZVPfnXEWr/m/ZJ5XtbqRMqr8jtodbgsgiw/a8cPao2ZhCSuQyymjN8nfEZ5603/h/
	 ufmvhp1LKPK0Ovgx9rCK/C5QFM0HDcWRxhpCKiUVpRZGk5ztLj0SZTe8b2pmPjZ4kX8mG
	 vZ3XtKhHv4WW+pwIEf8IjSsy/6kfSbT2m+XDxdQhL+nRa+6FkL8NDfP+mqc2W9Lw2YILn
	 BwyERvgYJmoRuN3fj/SInSOb6TRBjk0TNgFz8a7VxuE5hMXcYU1vIFd704HBErtLJUofc
	 0LxCT6qO2N6HgdHgQz3i/ua2RyUCi1AJcUJnqJPIhFpn7UeEgTOummgi2gBHPeZBTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
	b=Yqo02sNC28XzHUwz5Q4oPPgQf0sXFxFXNB9EW25Zs8YBE8xoY+bE7T6Gu0DQyv/lFTJB
	 C7EpWagaC+j2pXyE9FxxC0OE8F2fV/vDh8CpB72ugbyZFC6KxLsucHMJzux15Wx0+GH1q
	 ymvBLxxefpmxrBnmvQ4kd/n0/SOpPUeLeXO3diOAoGjm7soZpXfmWUD69KajZ91gXb8Sv
	 aICcHt0NPHXWazZXzRQA6G/DS5ddDwTgxJXJfViyf/Atsbw2vZEW80xY9Ra/XbT0KUYCQ
	 pkA7VKAYO5nhI3iJvcRNp3JtMNeHiqMKlOforhRkUipF3JmdJ3HIdTaX2SvTYHdb9aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QQOVY/w2";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C651C606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C651C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQOVY/w2
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1928904f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727460; x=1798332260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
        b=QQOVY/w26t2SVFGWA1IQDtmG3tkMAifyQ8JWrOPb3WPiwq7FUpnf9mNKztUqqCr9yv
         fKJoWu3Fa49/XPSinTVqwWalTbDwqH5qrSU3wcyFLRvjRp8AkclUtRRapwdFjGksmU6N
         UEMNnkHYTBGlxkRRlsJk7yhj1a+SAN0izh6EnfK+GwBwNE5xyRpOv01uKGjZ+Uxfkrtu
         25zAJE6HpLVPJ6ROeChU+3FVBcUZTfyRZGXgI9BIAsq3JP9U1JtgrE65rOoSQOscEJAb
         lkMuyZLbP4hr0VrkS0fUXTc7dY05+lvptsFPzoYB/kaolBFm5PDFw14LmIrWXwZc++MT
         /XDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727460; x=1798332260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
        b=QzA7HtHjvdbmnlSRqAiSM2fEDvmxhzs4PGxaaoptiIPNrlcy6ZuHuiWzpOja5cKQ2M
         q9lmkPgDScwqHTDCteRt1aqiNWFF4vMEkkRG6a6ziQGYEI/KDImSQrja+RQBPYmE0Ze1
         rhyYKae3z1ELus/sV0zZkxbJTLU2rc2LrfoKYJOSKtXmNKL4uEAnVvY9MA186x6MhbM6
         tnLYrV0sa6EJ8iC4XBYxqlw51ZK4y9WkSJggPpPSXFa3cwiiMCqnf1bnrA4BW47dcns0
         kVIrLblFGuO4ML7aI4fmix6ToaR/n+mi9VE6yLOmCiXi8sbC+RJPTF8jjnFYk0v8zq2x
         VFoA==
X-Forwarded-Encrypted: i=1; AL+hErFYsNa+tyRa9fJATDsSWBdzgssMh9bWqQAEaBdZ1cS5NuAeN5Emypw9G9ikKOXFhc/LRnRI/x6IjvFXofw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmY6wNQ63EtjJbiSw4XiD+X2/+OsKWF96Prtr60dEFkwTvmSm2
	BmmWOj27n017wLQUXFFXXyJNeDmq06QbA7gjRHiUOcfw9Lzif6Ql1U0o
X-Gm-Gg: AZFdTZexHFlSJ1TNm4zMWhfgx5kXNHbdZByL+SaLo72sSifT1EzTzoIZaFYc08rcHTJ
	IU+zjhEpQLlLpu/wUx8RrwwdqPLa/Uo2x1KlrHZpU3sUjbfUyW7hpqCBXLsFyDkGYNdhKbCn893
	/l32cFp1OtBZjEDa5mcOepaHXziO2WLZRx78LD+QdQpuj0LXq5FJooj0NeRIZWEoMAh9mGAQzwr
	n1NiIW29dAITU+CjSOKP4FO3N3nmwjCER+rxbXubgiWIc6UexHQdTS4JiTEYcSOikocuAV0Wlyc
	hpIbfTjD0vcR2scIlb2or2L78CiU/1Odz4ck/jFqiKK0SVyyBIOaukt79jcv5R8NxjpmZUQ5Vh2
	Ezi74sk11+QQDayIRPMYQtv0yMce193YEL+bNJUeGF0fo5jyQB+YoYOMK7kJh7XLEZvaSbUqhE5
	h8KjRFtj20htOdcqOEfWBh+cakpvn3R+McDG/B2wRgM5qVWbPdI92xO872DV0WwDjmc6llI4tVb
	tgeXWy7cvODxffnujIrrXVKyogeGzo9Cha/U4C8QEPQ0bZyO+q/uMTyXa+mCEH1CyNzDmezfY8j
	pdXMHo/gDEX+1JPV166eCuDsdMMiyiewhMMhrGyrXZ3quKpD4bCn9iI5pf0Ytfk0Ovv0G7hA70c
	=
X-Received: by 2002:a05:600c:a47:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bdb248611amr54883885e9.0.1797727459971;
        Sat, 19 Dec 2026 16:44:19 -0800 (PST)
Received: from localhost.localdomain ([37.167.135.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm114220895e9.0.2026.12.19.16.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:44:19 -0800 (PST)
From: Luc Bertho <luc.bertho.kernel@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	wsa+renesas@sang-engineering.com,
	Luc Bertho <luc.bertho.kernel@gmail.com>
Subject: [PATCH RESEND] platform/x86: dell-lis3lv02d: Add Dell Latitude E5510
Date: Sun, 20 Dec 2026 01:44:15 +0100
Message-Id: <20261220004415.55748-1-luc.bertho.kernel@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Add the Dell Latitude E5510 to the dell-lis3lv02d driver's allowlist for
the LIS3LV02D accelerometer. This enables proper sensor initialization
and functionality on this model.

Signed-off-by: Luc Bertho <luc.bertho.kernel@gmail.com>
---
--- a/drivers/platform/x86/dell/dell-lis3lv02d.c
+++ b/drivers/platform/x86/dell/dell-lis3lv02d.c
@@ -37,6 +37,7 @@
 	 */
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5250",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5450",     0x29),
+	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5510",     0x1d),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5550",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E6440",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E6440 ATG", 0x29),

