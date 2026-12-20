Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781120;
	b=D6orWpiK27sF6s0ANMmx6JlJ8Zu7uqW8pGnDEJaZsLeNabqLv5akxONaW8qbciVvF2cT
	 PmANskcCiAJ25YhQM25RPYKoPaOff0rz4TXmPJ7aCJM2P0LmFqS6BlmwwFYhxQOvgA/zp
	 jsOO6yLP5k9cFLvWWsLaBwP438IlcbzHKzs9ZGeiqNsEDmcATT+LjJ+TeGd6IHt/AGTYU
	 cHiKzq4pw+LpoQV9c2eAMbt5i7hLYVN7LHDPy84CnKTHgjleM35QqiQvWowB4sSlhw8Hg
	 R//PksUtbNcXXCV2R1w7cPJk5vXFF2OzhwN5LzXN/KMr2I9qvsmMghW+2lu1MGjtuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lVHmkqNkgLzvyfAeoDVU3/3xdnbaiVQoCnhRCGK1mlU=;
	b=l/g4xhFroXAq1q91yIySDKG9msJkQOqWbEo36nWYXhmTUTvGbdzTAfyJt91kVspMJlsi
	 9ZE8Q3f1Wbw1spSkEX1lecpMr3UXfoHKwLCa+yKBHNsXnnye5MUTkFrKgXhfDZ+ol/6mW
	 Rom/WXvZn7b47Zy9/NTA0YVjUr+gOJdClZNGyoKYq4312u9fBu3A9DvF2L59gU8SDu8rV
	 XOVluV0xMwa+O9Lr54X3JV/uxcucSrKncTXiygwUnSJIoYszqT54WmQHEdRo0b9MO7bbv
	 7bWPqdw1uhsaeoCyM1H6YHLIVR0EZEENftCrMNv2VIvnSs0cqGbZi2ikFF0uQRQcpTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw3Smu7v;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C08F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C08F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw3Smu7v
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f1c79c8644so1511101e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781118; x=1798385918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVHmkqNkgLzvyfAeoDVU3/3xdnbaiVQoCnhRCGK1mlU=;
        b=nw3Smu7vc8vRNynnB9hn/mu73V471NY4cd99gY5ORUmWO3Yul/iqSyL9Fn5fEo9a6s
         b2txZDQLk20H/pnJYXxVutkSPZWAGowlKjOPK0rP478gFIU2HNhLYXND+03XY3rY4Ab2
         ijx8/wYQwf7K/Pp6OLD23z/2K9P68FXvvkiLRhf/zoNUv0I2SnjXbVrwD7PxJw4mXWeN
         0+cBD8pvyC8Mn6X+xTlUmlQXRk7Hly8PjgOCJoK7x96Sg3YWHIxPPH5XoRnSKMD5qROP
         Df+dw4RbpUY+4AWBo2YcEVdfrdZwhYVEyXqj8YgJGwO9vH1joMXOzPomm8gFvtHJNzLG
         rrqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781118; x=1798385918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVHmkqNkgLzvyfAeoDVU3/3xdnbaiVQoCnhRCGK1mlU=;
        b=gKTG+cPijDm2552/2O2w9Co7/aeNScPCXCg4I0lhBXKDrccs7hqZ/8Umti34xW0UQ+
         haPfTJJeEvJFsKIogWSUNOIyp6sTPkWcuAB+Kv4HzgX6Nief6dDZJQik2rIe1WXntKKo
         L+4B4bwgXcpNfoCJ9TYXlxjgwkVf+5bSyAu8z+htH09y4o1/C60eo4kTrOk1tHnWhpvF
         TccA2fEY+EX40nQHovqr5FetMcJxZg8BNWkhs8It/mnnSxH3xyjqDaydLrtzzVy2vXAb
         2v2Nrse/hybOyNDCOXDQG2igpVy2ZHZn6drng+kD+eoFQYQBXYROvtr2KRjc8IEHiROz
         RRLg==
X-Gm-Message-State: AB4q+uEfmo4OvwxGlJS3l20SwyqVlF9G3efUMyNcWZMovJUt35jdip3L
	kVu0BYe7x7WLSqXNBC6x033nAGqn8bR8PMjUadSairbuU5FJndVM/w4S
X-Gm-Gg: AZFdTZfw+zKVYPn+mX8gxbdWSnYnrN5Ct+P+AwBxpmHNPsWjYGfqz59QmvIG5WUw57i
	ZUfYOaHDwUBYgfidMiqvm2tYufd07iLmmckXcf+/QB4RoGC+m/SwKsfhkP2vhKRHZHGfglhE6UV
	ar0HdURgZxig+ZhwcmilCsAiq7c0eDyUdinjNMab8GZnQ7Nl1NzRfQH/gz/I/Q1guvPLSk1wcdB
	5NkMvN5WpIzpiHa4JlWnp39JcjRaxDwGAgnxc1f6BDajSiNIlQNen+AeHytKq+qtxcpe8BOvSpl
	eVIuc1N3of/Ha2DEQOmaXsxRW01dkWe8oqD0XpeoK4zTdPr21OKQj6+bMU+JXoI93r23ykfOlZb
	BgBYKfC4XvaYLQVNj/AvlH6RWRRiHiOf5voHFMcRZyvriDaGA/9Q7iU31H9bzCgz/p1Q6bjha4g
	ofKXrbp0M5VEx1bjvtGFCP9TwOEDILWnFM957IjJK8knh9gag51Wlb6csPlOetS4WPkqYdjYXyz
	9623e1KZGPP+rAVhtrBd9cEwa0J/83r15nmwDJ0xsLuPLc6jcTz0NIxvujV78sf8uhmKHsOOz+n
	FXhWHsARcqxAV5X59UYbeTAVbjWOiafFeuOLs54usf/MhFmDRCouCcMgEmG5c87QeWvOhLFFTpf
	vdRdaTt1M4FKZF8pLBn47ufVqsinpWCflpxVcQSqZoVoH2gQsFxCsU2Gri8LhJk9AWPq5GG3x7I
	nkbsEKJcSArnObaG15BrzIFAKuLEGv7Q50XsbHPhRn14RW
X-Received: by 2002:a05:6123:2c5:b0:5f0:340b:a282 with SMTP id 71dfb90a1353d-5f1d89989b5mr1544257e0c.19.1797781118387;
        Sun, 20 Dec 2026 07:38:38 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm475195241.1.2026.12.20.07.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:38:38 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] ARM: kirkwood: check ioremap() return value and unmap cpu_config
Date: Sun, 20 Dec 2026 15:38:26 +0000
Message-ID: <20261220153828.26048-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In kirkwood_disable_mbus_error_propagation(), ioremap() is not checked
for NULL before readl()/writel(), and the mapping is never released with
iounmap().

Return early with WARN_ON() if ioremap() fails, and call iounmap() after
updating the register.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-mvebu/kirkwood.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/mach-mvebu/kirkwood.c b/arch/arm/mach-mvebu/kirkwood.c
index 73b2a86d6..a0a1cf0dc 100644
--- a/arch/arm/mach-mvebu/kirkwood.c
+++ b/arch/arm/mach-mvebu/kirkwood.c
@@ -152,7 +152,10 @@ static void kirkwood_disable_mbus_error_propagation(void)
 	void __iomem *cpu_config;
 
 	cpu_config = ioremap(CPU_CONFIG_PHYS, 4);
+	if (WARN_ON(!cpu_config))
+		return;
 	writel(readl(cpu_config) & ~CPU_CONFIG_ERROR_PROP, cpu_config);
+	iounmap(cpu_config);
 }
 
 static struct of_dev_auxdata auxdata[] __initdata = {
-- 
2.43.0

