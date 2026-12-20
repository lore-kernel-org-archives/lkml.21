Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781147;
	b=Rx445wY/CEAgc+xYXH/Nlj6MANSWFJf+cbh22fXrs0j6KECk1XsCj6NMQ15wVyNubdre
	 DsUErjZHW4I6uN57Uof63WyqtvmDhp7ZzBYk1TGSomwBOYrVrEkPYily4rSZHX9vpBLxV
	 ZeQCLgyzJyXxBhMCqJ+YFJhWw9zlFb35w5+kkjzPNfN8nzmdtiBuzrVS216TPxqI/3cEJ
	 7JmLmCYw25VLi+vhoD5sDbQshJCf0hoTsVDk2m1FFOezg69RG4yzY9wEc6RzbZ5Rp7vz9
	 FPbFwvKqLXhtPIDc1vNZ6DmE389J2Eg4xc9pKV9T31RD2ubuZLkmRXobIdW85kjotZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eKWlZAqHRJKc/il8L/i3I4ljwZLNlnXk7thKUJZZRHs=;
	b=oGrYRzn3a7vFvXKKIG/JxYZ4nhI0Snfc/RmNtLFug2fyInF0qXikfNL97Jhfx/+r3lFO
	 +coTBmrxbQUhNrNbh1Qf2s4t7GP23HG8OJ6G/HicKlY73sYyLTBnDjsT64EViVMIQfDFL
	 +RvtMMUt/sTORGsbBUfTQ43w1JWV3BJFhsXc9lNina1RsAyGkjeRSCOIULDB/gt6mw6jq
	 wurHYM2BI7ySU6iTARLz9HJwvZAoVxR3BFNGpdrfq+Sy1GQtK5Skhmz1YHo0P2aM4Hthl
	 6vO89U/q9JnCEqbIawBFeQEwkKgLm0s+vUyN2ueU3mGwc/dhzzow0p0vj+kfG3+Q6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0oic+ya0;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28F4606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F28F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0oic+ya0
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso1653087e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781146; x=1798385946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKWlZAqHRJKc/il8L/i3I4ljwZLNlnXk7thKUJZZRHs=;
        b=0oic+ya0wP+F/E+3lKpPSvpex+xpuCSoPrLg8QAf77+yAeZ0t5YVphap3BKsH5SBme
         vJWup+d4OW2Bumjn/C0mcHP+XmXGVWPOXtVargPwBXreiRDF4J2B5f0KBqe7oYxF2/hr
         nNwIWQjjkMpRSl479kabHlvHZ8/SvmD3ONVVtbXovK4xR2I8zKPKxXmk6+ohY54BGLqF
         mbfGV1WdSonbPvv/pgxnbXyVLNVs6flH5y46GoIz4VUY4yi3QkS2a0p+4rHUDMRnwU6U
         niJ87cc14XWCVfI0tbSFNOMSaAFV16XJMlV9nk2iN7eby49Zlc8JF5RZY5OQOHkdvM9w
         h+OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781146; x=1798385946;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKWlZAqHRJKc/il8L/i3I4ljwZLNlnXk7thKUJZZRHs=;
        b=uutPt3bZKNP0I5eQFsdkovbfwqiOQB9caaJC0N4zZccAZJ9gUtPLtEiA87WIFtFs9g
         hI84CpifP+FaQjnnjuaI+B89cp4cvAbOosFxWUS2l51Sdhn0p/313Suigl9Xwju4OsDJ
         4E0BEutqtgL9+uuwCqRVpqqcDSRhKFzSQEW9DOP9ZrUCk0EZFS42P3IFB6uXHEtofdfg
         KCD22mjZwiAelajrRSpSbe4mLdpL5lzYuNH9adyWfK7Ke7bICzzyAbozkl3mnqC9M+A8
         CM9T5i2IeS69AfX52ftQ/PJrxDxK4UxlgC4B5yXxsaAbeu7TF9EIxjQQQGifpiJIoYA+
         Ndvg==
X-Gm-Message-State: AB4q+uFqzuS9BQmMblCISz35rd9l7SvB8U3Ph3ehHnVds4DZV7LX4k3W
	tNX2iCsUBjH8HJV9tcNoMrVwFx9yYisPgmCy5tzr5yyxlDPGtwqfHjuC
X-Gm-Gg: AZFdTZcRx5dTkQh46eI3rYAWScy5VCTAqHHNSYU7ILaROGlgi8ywuQ+NHaFv+kuOXXx
	XNZYBBnFxgxTI1dPtqkVYI9Bzt2qwDnxn0IK1WC19YbN4zX4jCyokTpFy4tmwZb4wI6aaGrTriX
	AaPs5jPjxV9yPMgpjqhdpVklxMBtaRvfB3P/mwx6nDEO5GYGpp21T5XF/pQpLijrsNfllAuigAF
	SDi7wbjeYviMi+uePO3JwiFuffhSdAtYjmkvaJLii7PErk+7hDMOemhEkO5dDNr9cLrqusg7xMW
	QLeQ7dbv1R1Y5hLGlFVpG6q8upkaSY+1gJIDTMSuMuNIY0C1BL5aZE7eBa4WAuBpjhAjgREn5+F
	A/nr2fCJQEykpBYqQXsMdgg/KMqTw/DGR8lXOabuuWluCS55ekloZhk5jEZvHu3fNke3NcW7gHg
	HlWuRBQlvn5B+2XI6p9BYpM0+uex1P78Us5tvg4IeCo7iOJNBTRwKbTYjObvgbL+0Y7nPHz984g
	g3aYynj8JR8ZhIrUexBuCfP836HRfVZpj2l5Y6lt3N8S5lIGffzFnjFKPvkoYo/001KcvzHtw+O
	7+0nSZ6TfS2pfHdpY6wFbf1ktRpnHcLTBQ4RhT9vKSYjDKJTKSyMkd4qiIgWt8tQ6VqTWzMc7iJ
	8VIf0s+unM2ijCGVrEyTg0uI0NNaSu1BiHP866PbaNl+3g9Op1AmSBvtIehCg+BukynE1Y1ahCL
	1cbrDNsxiAt9yx2VkIAiEtpJs=
X-Received: by 2002:ac5:ccdb:0:b0:5f0:4284:c9f2 with SMTP id 71dfb90a1353d-5f1d4bdf310mr911946e0c.20.1797781145956;
        Sun, 20 Dec 2026 07:39:05 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm1179612e0c.6.2026.12.20.07.39.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:39:05 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 1/2] ARM: shmobile: rcar-gen2: check ioremap() return value for RST
Date: Sun, 20 Dec 2026 15:38:53 +0000
Message-ID: <20261220153856.26124-1-davemadmaxxx@gmail.com>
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

In rcar_gen2_pm_init(), the first ioremap() for smp-sram is checked for
NULL, but the second ioremap(RST, 0x63) is not checked before
writel_relaxed() dereferences it.

Return early if ioremap() fails, matching the earlier mapping check.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-shmobile/pm-rcar-gen2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/mach-shmobile/pm-rcar-gen2.c b/arch/arm/mach-shmobile/pm-rcar-gen2.c
index 46654d196..616cd3ca8 100644
--- a/arch/arm/mach-shmobile/pm-rcar-gen2.c
+++ b/arch/arm/mach-shmobile/pm-rcar-gen2.c
@@ -105,6 +105,8 @@ void __init rcar_gen2_pm_init(void)
 
 	/* setup reset vectors */
 	p = ioremap(RST, 0x63);
+	if (!p)
+		return;
 	bar = phys_to_sbar(res.start);
 	if (has_a15) {
 		writel_relaxed(bar, p + CA15BAR);
-- 
2.43.0

