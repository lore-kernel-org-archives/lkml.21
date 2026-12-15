Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374369;
	b=QRGD8tBSf0/+xf4LSREofSKyjopLUBjcye5VHzRtpoJ+recGFaQPFbMWvJBMUerYuLtX
	 XfeI/KRm1oRD4WzwjzNU8I9jcwGllEKy7Lms/R2hCX9hHu0xl9IEyHr91VpP+zARRaos3
	 InSWLnNPVHAw6cSCFsQ3vD3I0PoQatC3fmeRdljbI4olR0kMHPFmXUrcuyDToMCPriuhK
	 ldr7eSRJHvTC92Z+9QZ5YYzhi42epjG8a4+7O0bamna0F5cEAKAFLYxAQuW0YqAKsShwt
	 4XXEeyRC7jB1XriW621mvxq5gD+/+b4TB0iOMA6TPEy6dRC0oP8wMsnQZHn+mKMv+qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWQd88oaLQPSJLS9ymH0pefPByhsnaJsrzdl+JTDnTQ=;
	b=CoTQPLWE+jhLlAVl8ghUermnApS8gYe/I1ENXD+1aPLXQw2mg0CrGKhRlIRSqjDT8rVV
	 v3Ekz/UXnokuuo496sUO5sBfqZWYrQrAQd/bwzDIBWq0nCaZvrMe+bqjaeqpUZwWaKX1o
	 E+XEXsc95L0Zrw2c+mqybX1hvP20V2mi4S3VRqk0iDWJNYPCZ2OJGEycrivsGlrFszhiw
	 5rgbnhgrYBJ2WTl1EcMTHfzlMU1uWCKhpZRpjwl3LqL3ISHJ0zgkyxAclLFRHRlPq5xx2
	 N8e41Jeab1lhFhFDdOMpOnWxWNJeMccWi+hZtXPow6xr1w21w/WoW4oL/JOVNOT/qqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaAHC9Kx;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DCE606A6B4
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DCE606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaAHC9Kx
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso10558535e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374367; x=1797979167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWQd88oaLQPSJLS9ymH0pefPByhsnaJsrzdl+JTDnTQ=;
        b=EaAHC9KxlIvwFoq59RYCqdYOrSnHWQFL8YpiSOpk1B272uMsCgJASJeKOfiBvijmJT
         POeJh8/Yr9o8dyDoNxJ4fL05s6dLOKa3uCqTSBM3jWK/CQxc6S+d6WLWFfJb1gZGzZ3H
         chRpk7f6B5sIObhcWcnbFDYJoEBS2IgFkxGbGyoIgdv3XOSWoQ6feDIUz4L4sETJ26bM
         XySL6VRuDGXOmYa4lz0PPcCBK6gbAz7pLQH+lEPxM9GkKINmo5b7DCGovxtP5PSvTAqb
         HPE43nrsGw3IuEzO0A6tEeEDeSQr6PnmAF5pFJ5qvaHDm/Xr0LU3O71SYumvk834uV5T
         h2mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374367; x=1797979167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWQd88oaLQPSJLS9ymH0pefPByhsnaJsrzdl+JTDnTQ=;
        b=aM5EkmkNlTsccsdO2bTbK+x+A3oae1KbRIzQmGr2L4wMMnGwn2DekiEYCvpikMSv88
         +zAWLH0Zaifk/QiIlaXORhAWmDVF1QjjKiaa5/oHDBDmx2m0pxjfd57BUsAglHSuNZaZ
         hwXFOqpM1L4thRuRDaK2x45AZ0OTRD9o5VgOhwIGAtP6dx00FLS49mrE0aXsZdayR4CH
         K6h6b/7QWXUDl4qZdbMy1RWIyZxvB/gRioZ+0bS2MRMskdPAV4Gz8NrCPO6YfH9uSZMF
         YLSw1OLWjQ825RXdnHziSlmut0Bkt7sug9lPK1OZUCOeatkcskwdQDQLYchXqebQSiOJ
         jzZg==
X-Forwarded-Encrypted: i=1; AL+hErGep9YgcIiYJ9YRI75QUBbqyLI9STdF+0X1h2SzNY9BXxqURj8idOUxt3T2K0MShY4W9aO72Prh51Tkg8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqQaKu0qj+Jz1yFNlPkffzimx2QzGw1SIOJys6rZxVI77s6s5h
	cnVjh6XqPdLgsbTiRPACKdtI0Pkn7p3ug4YXHjhJM2fQRR7rQeL/6+Mt
X-Gm-Gg: AZFdTZc+09bECYumwJnQYKj0ynHn6aHpbbGX7sYZ5QDpm8YYWxI/WPfWluOKH1nZtyB
	5wyouLHNU8BR/OpIpgRIGBklgMBoT//ML+GWzROWs7Ph6/9DN/uEH7M42clZmKTp2STsei2jByM
	K3a8pJ8dYeBmATG21RvULzZXButl3Dh74XoUm8QF7UXhpg8opRsy212Sch8KyQGejgpPAiCxeJq
	JpsnTzWmfYBUOViN2+TX48rVPm00B2bvjo2rAPY1t6UlW0nVvqYGNGZPp4Kafwu/zW7bT/5+9t6
	ii9zA8Zok1UxJcspu/UlWS0UlRqqMqEt3hXwMOqriFpc7bu8hH765+F7TYKcymLuUX9WHEDbRwD
	OiRmfxqy0y0lAym7/LFaapnm+rdJU24hkitrUAsonRGqyMdCAnfSyuLMEl4vBSDgz2fNIHiV5Vi
	N1XArp3osPPGw1/n4/XNzgvP3ktzpe9HRlyzIfuvU68wAxYxJec4COBvL6wpEJlI5z9XKxgNHf8
	KO9jpqg03RouYM6K3LPGBMUaR16jFgJYk5Up+QI7a42TcEAwCAZbosK2oGh17VfQpHQ9/h2mA0/
	a3ZIyEiA10kQld6jrbAhfzbmhSKJ2T2r1Sc782pfyKSwqpZf
X-Received: by 2002:a05:600c:34d2:b0:4bd:9057:57c1 with SMTP id 5b1f17b1804b1-4bd92c778efmr11920845e9.1.1797374367501;
        Tue, 15 Dec 2026 14:39:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf694sm1307249f8f.57.2026.12.15.14.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:27 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 09/10] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Tue, 15 Dec 2026 23:39:06 +0100
Message-ID: <20261215223908.177979-10-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

The vendor ai_core_reset() calls _ai_core_reset() for both master
wrappers. For d11 cores rev 128 to 132 it clears force gated clock
right after setting it, and pulses it again after the reset is
released. Do the same on both wrappers.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index a38a9fde140b..cf544525a1bf 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -88,19 +88,41 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
 }
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
+/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
+static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
+{
+	return core->id.id == BCMA_CORE_80211 &&
+	       core->id.rev >= 128 && core->id.rev <= 132;
+}
+
 static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
 				  u32 flags)
 {
+	bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
+
 	bcma_core_disable_wrap(core, second, flags);
 
 	bcma_wrap_write32(core, second, BCMA_IOCTL,
 			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
+	if (fgc_pulse) {
+		udelay(1);
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+	}
 
 	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
 	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
+	if (fgc_pulse) {
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+		udelay(1);
+	}
+
 	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
-- 
2.56.1

