Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552153;
	b=bp5f30ix5Ahhs5j1J/RHJxWmpE4zs86rRRq0zn6s7uaiwX0i1aFGLYgwU30SXshl5cFa
	 5e2iAZVQI7B+lAyxM+W9iv8prnNrjfPk+X8fW/m4kjIMdDg6W+edbBBX/+dVKTPStwjBU
	 EPdI5rKafmmHz0QA7CvQpTV1U3wWX8NklEPG8ea85cadHi5nkE6enlf/zkn268UsoO1Dc
	 5GB9SfQMFmakN7FUQ69iPoy5vXPtO3nFHwWw/H0Yv5KBWQCgw27bD6yf1Kt3WCZe1g0a+
	 RYObFT9RvCX+rOwUcdhLXNaPrCT9c8BUi/bt3kQjQx3GGyHkCzDSJQvzglTZkljJnRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+d8TJ6GZtXe6Aiw049eUd46ZkcMpuY5B8at80R3/ASM=;
	b=GJnnktGOBiIo0FTE5LJPkNuS61UUNe66VIc2yEct+vXIKIplf1V0Mvtb0rPA8xDUMYaE
	 HtyOJ3e4e3FN3WuAQOuNsCYGIxmB4JSGKS8cX1jvSYN3sYcpWDFJT8nc+WnWu6vGlEqWx
	 Mde3HCf2HJr1ZoziogbqQm3mpnFvu02MvcUD5mNPdXx+jjFJ6cD+v60qGHtXhr0V+4vah
	 nYNavygjEWe35peAOGRd/PNBP1pRU+Dd5Rdq+GDF/TyeHupNFZiGiyJIFNu0JUDvbkjiL
	 bg58JAzxBcQV2saKfmaW9CAPB/Mrm78r/2YAAnygHoBo5IK+QaD9TQc6t7H9Lf0JhHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTJOYjne;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2244606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2244606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTJOYjne
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so41267eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552152; x=1797156952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d8TJ6GZtXe6Aiw049eUd46ZkcMpuY5B8at80R3/ASM=;
        b=fTJOYjneU/JkVj0x9jyVzggFox3xbG9qi9r07gWDeq17YnQy/zshNSIc720KcUDI1y
         faQjOHvH+nqDQQ8iUlCv9WcfCodh7wo/JC6NrLUM1jImixARshJg8skozedlu3uNi8JS
         xQkgbRw/fLAc3sBrorLIXVkxO/ASpvOJ9rFYglJ3KrarUOVyPsf+HaXvK57ucoN4VxOT
         FYyiyOHnZ6z7ODntmGQYqZkxlcCIlKUoPqp58VAFdlO9ZnOzA+RuET8G/r/6WZj80fgQ
         ASAA/yaJ44DK2Clof1LvmzK72LUeCAP5oJ4mJvIS1dza72+o2XyfdRkiYlpze0Ao2hVs
         D9Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552152; x=1797156952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d8TJ6GZtXe6Aiw049eUd46ZkcMpuY5B8at80R3/ASM=;
        b=DR3lVuryqD6h7Mh2ESGtdv6ZmpMSSCpQRohsUupiq7b12WeAX62PTVqwi1y9PSdAnh
         Lb/z58HtdNz1fk5DFSOnM8yka0Mny8VZZGjdZbpcuHO8vUNPV7OMm+Xt+l25CE8oBCGU
         cZPu+vS4dvD/bitYnTCpSY+En9ONLEx8xPA1p//mT+jfvpccFEhTHlsRFVZQtkjxtbJd
         LYKOS3h1L/rmHeYBUOLFTXuOkmYdB08rGTByailpdOwGf69pINutvPKL0leiGXVAO4bd
         89HjbX6fWje4eZItUg/g0LZfBiilI4tvAv7ihYq5fQ3wnSIdF1xU/HnV6Mlg8UU5mpxN
         f1CA==
X-Forwarded-Encrypted: i=1; AL+hErECNR00HwnhdYLz/xSIXVibqQosmjykJdtbARGDK82k1UH/7BIyqq+M5GSa5eg59PbgCVZum6ddIoms6To=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HnR1yK4hGHgBCOODGNV/92CZlD73ePKkQcgCbAD7BrGuCOmij
	pqfSeLPLJYq09Gbbc4CRlICCYLRwNgES1y/CVYIn2f8eVDOVNdmjp0HJ
X-Gm-Gg: AZFdTZfTLbFDzQUSQxB0xwJAhKNCWMTQuVS6b7PCCGGpXmhPp4dNuD6EmYw9emtnI7E
	OJ3r/5Nolxn8qO/Ew64fAuvpIK91dHiH6yoqzy+kD7j8grKFUD0EPII3+m1dcHeeEMwGH0AuZ2X
	W/88fTMIp/qtCq8Pfguzs/JbG1zeyk4wds68hb3hyqh1gKBGEE1jZ3ABBfu6mteqQWlsgNlxI1D
	mux4tAzXiuRpZMHEW/lLmEtWtL+rqVEbaL4q37lpjUhE2qZQgUqxaiAvZiIArFIX4fRUDDOOakI
	lZTOLwQxjbIOoswIcE5ey2StdxV8f1LZmFck3UVMEfgn9GAvipy3U9cLdMkLLte8THvgIo6KASt
	VVpkull9VQk/n8IxaKIpp2But7cfEx31HcS9Jn8KNUNzhWIlkuAaNMAUDfXeNJl8t+VzJMMM0rm
	4Wf8wOET3qfbJwvt2BZV7OeQhJv7q2VlIWe35o6F/ockM+wUy5Y1psTumcWaeZAxJ5aSjAg4KSX
	QLy8MR/OntfXCHi9HxceL5SIjP1Yjk0Ps/4rzEl2b+qnbRa2PzgBgb7tFNq24gqs15mBCzbDR3x
	K2/fdz7w8BtgKmmEF24X4uw20kw6NTE952heb0jlpYIuX9poGw==
X-Received: by 2002:a05:693c:60c6:b0:385:774:fb23 with SMTP id 5a478bee46e88-38752169a4fmr7456599eec.6.1796552151993;
        Sun, 06 Dec 2026 02:15:51 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm30478730eec.23.2026.12.06.02.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:15:51 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Use readl() to read PPCTL register
Date: Sun,  6 Dec 2026 10:15:00 +0000
Message-ID: <20261206101500.2818-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The PPCTL register is a 32-bit register, but
snd_hdac_ext_stream_decouple_locked() currently uses readw()
to read it.

This reads only the lower 16 bits of the register. As a
result, PROCEN bits above bit 15 cannot be detected, causing
the function to incorrectly determine the stream decoupling
state on hardware that implements these bits.

Use readl() instead of readw() to read the full 32-bit
PPCTL register. This allows the function to correctly check
all implemented PROCEN bits across supported hardware
generations.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/ext/stream.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/core/ext/stream.c b/sound/hda/core/ext/stream.c
index 1f96e0484660..23fe9291c04d 100644
--- a/sound/hda/core/ext/stream.c
+++ b/sound/hda/core/ext/stream.c
@@ -143,7 +143,7 @@ void snd_hdac_ext_stream_decouple_locked(struct hdac_bus *bus,
 	u32 val;
 	int mask = AZX_PPCTL_PROCEN(hstream->index);
 
-	val = readw(bus->ppcap + AZX_REG_PP_PPCTL) & mask;
+	val = readl(bus->ppcap + AZX_REG_PP_PPCTL) & mask;
 
 	if (decouple && !val)
 		snd_hdac_updatel(bus->ppcap, AZX_REG_PP_PPCTL, mask, mask);
-- 
2.55.0

