Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719002;
	b=LEmc9ZH2UwszaA5tWgzuYc7KyvbqNAKiiobuhJiOxT1iWV7voGUyzVA7xmE0XVuCz5QG
	 7pn4gVgFpJv9VSwmHzObC1glxCawvorg4HlJcFVx2I9gWQoygPL5X1sNYhniQ9JLDYdqf
	 iHQZqcwzRoNAT0mrk93E4djJmp94vFPmk7ISgma/mw0jS2stSBiX6EB7tqk7WH3fKAfDl
	 fBUJ5OXX8/KmWxaBpaL5VTXW/4axEdReNpVhDb3YzRCEHRx/JL5ej/2O6yrMNAVZm/zbc
	 /o6evHFY7+RQLeR5+3H4lXfxTj/tb+5bbTGsS17bE1qNI4gix8oImulIcYvaczm8p/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719002;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wy7tOeH5mVgauZQOuIE1WZi26nf4YuFG+ylTPAbbZ8Q=;
	b=EuztfgOamwr5z5sj9KS3KjXZc964z4A0r96xs2lpvDNUaeK9F9e9dyvpU/zalxKli26j
	 ix2QfIbw+gEe9FPnjT2cHItm6zegjHl4sObdsR4/H7SbrKGg1/kZiUbyMvGC2TOWwngl7
	 mhfQYrQ9z2hKCmatYze6cbdamN1xlQyLo2pQY4Vq2HfhkPS0MKkc8/Tzr53RIDE06cm69
	 C+7rYhBIYeX/6sQC3h1NzyR7oZAeHgQsI+McEl/cXV5twujrgr9pPeHfSWowVLX5kI2Aj
	 dPMi3rzCiigsOXAj0ZCn7uG1CwBacwW7rn7AffMF6z0oPDp8wJEh12UnZ3jRfoLE2rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o7YaKys7;
	arc=none smtp.remote-ip=95.215.58.131
Received: from out-131.mta1.migadu.com (out-131.mta1.migadu.com [95.215.58.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A62606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A62606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o7YaKys7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XtwiWs+ryo96LifsmWEKFDvNIxJxOB6iJulZZ0MIHpQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798718999; v=1; x=1799323799;
 b=o7YaKys76PdVx7ZVwwF+n+bIZnQO5rOuEKJqvZbozEWoQ2hhjkCXF4g9usDwGWNSrlxcIXPk
 yZW5LNADEUX81UMX+zIK6D2FvRYPumFP0Bqov4LJtilSil/wNefhqUYSkaoOdWaeTUEsPRmwJ0m
 ZU0cGgUAguPtmPm7vP5m0e5c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 48fb902a4737b0e4;
	Thu, 31 Dec 2026 12:09:59 +0000
X-Mizu-Trace-ID: 48fb902a4737b0e4
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Collins <david.collins@oss.qualcomm.com>,
	Trijal Saha <trijalsaha2012@gmail.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 4/4] MAINTAINERS: Add an entry for the SPMI GPIO bus driver
Date: Thu, 31 Dec 2026 13:09:31 +0100
Message-ID: <20261231120937.36072-5-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231120937.36072-1-luka.gejak@linux.dev>
References: <20261231120937.36072-1-luka.gejak@linux.dev>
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

From: Trijal Saha <trijalsaha2012@gmail.com>

Add an entry for the driver of the SPMI bus on GPIOs and its binding.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
Changes in v2:
- No changes to the entry.

 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e46e382292d..2636dc946e66 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26888,6 +26888,14 @@ F:	include/linux/spi/
 F:	include/uapi/linux/spi/
 F:	tools/spi/
 
+SPMI GPIO BUS DRIVER
+M:	Luka Gejak <luka.gejak@linux.dev>
+M:	Trijal Saha <trijalsaha2012@gmail.com>
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
+F:	drivers/spmi/spmi-gpio.c
+
 SPMI SUBSYSTEM
 M:	Stephen Boyd <sboyd@kernel.org>
 M:	Abel Vesa <abelvesa@kernel.org>
-- 
2.56.1

