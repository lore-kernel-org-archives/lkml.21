Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223443;
	b=iD+ijSM7MF8c7qOZaMcrgxnCIKWLXoGQFE5SqdHaTggax9BYkCNqUt62mU83iObWyOBD
	 LctIJLI4neP7FC00ksJLD6zQCqxwKLNh4pUrhcRuD8+xAtAo/GL9nzJKBbdIU13t3PcGh
	 8BpB43Addybj4qVbo6KYmpOGphH1LGXvPb/u/4IT13E8Hj/4OWTnTqjoaOUIQf+6kz6uH
	 vpwNNY3JEwc8O9/UCzmGblBbORxVILeAiVWTtVH9/0vJl7l6gI6hsfhuoz08lCZGuuVt1
	 BhPZkYBfpRrv1IN8SXnVXYki0d/ItHKAiLk2hRlBrwSSy33OuWW0V+jUHRJYY/1ZoeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0UnAjUTz/icWoqUnNr1sP9dUoYFC+Inr23hCb3Kl4/8=;
	b=qzPgVqw+Li/plqVb4X17mU6LVM9BWHKDIVaeQkILYmDIr4ouppIL0Un2leOek8wPKSuo
	 5HLpYwUyoQNG9iiFA4qG/RVqkQZ9MtEjbYnEi89aRJsOWe0qaxzQIxDKn7rmfixl562T9
	 poBCVVOh0twzqLfDKLu0XFcjYiV0GdIa4bIYMDnyYNAbmxeyx+gMOSXEmgx7dGuAZlsoH
	 Dy8/Y8oep1DYuOul/h2uJsNyDNNHKlFrbqxKlMR+t2bXoMFyQvlPXLXQV2UiDNpKvS7Gz
	 OqscG9jdZbKlcrilxmoSQ0MDSyfqeCfd8k5PfmC9cy10Tm+52RuBgNQb3UE8lOOu1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X7Yc9PHN;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B82606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X7Yc9PHN
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so350851a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797223442; x=1797828242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0UnAjUTz/icWoqUnNr1sP9dUoYFC+Inr23hCb3Kl4/8=;
        b=X7Yc9PHNmevgwUminHPsidUnxX4B4GyzYxUctNEJ6EhVcTUiM2JHTYQ7KNhEoDygQG
         gSVkJBlRneUU4XFZnc4zYCU8tgqCtxpM6jPCZ5c2xtfErMDUT1bNvweffTmaDO9tosYQ
         TqVO9G7NSiAJgqCcEFcZ4eH5GUKlxftsjjMUTNHzdxWtfQqp17fy0It4mY38a6qAcMVn
         8BZV5KZSsey0Q4WlxWrA0SGRo+RMpbsesnatdL/XMxwpHMRkgHLJNFnKQXOoEPotfw8l
         8H0pDAz5fh/Bgkm5kli9TW3MQ28EJ4YOq1x1GeHugWrRp1/EJohSJ+cFytQakGKgIdwF
         TC2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223442; x=1797828242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UnAjUTz/icWoqUnNr1sP9dUoYFC+Inr23hCb3Kl4/8=;
        b=RWvHGT5imt+SDYXNV2K0cyGw4J0BiDUD6Fk05ZtQf8luN8Uxtl8/RlNE4kbgOwQ2ci
         48QRE/oK2ZGKCnV41Vxiw9MH8g+ZDUeFbEhtNT+s1PtPHswgPnzNqQH5A2Skt4Ya2uyw
         YQEIc4ietcpa1yV+QQw/SYt06bR78+Uhksf4X0DAPBqmltDdnBTqv2Lur2Q+ROBqSOqu
         G7O9IY3eUPpsFn9cjWhwdyAWVYz7M258J3Yqj0otxmGJGw+uGpfa40sWjE+MsMyiE1LY
         wJj7JhUEzAoPSCTyOPONfKmtNSqvHPipliCJJDjDS+kRO749wSI2/Y/Gn0m4+6adFvD9
         k7lg==
X-Forwarded-Encrypted: i=1; AL+hErGo63k/K5h3XGB9GytnBws+GDpwEG/sBLCiSL0QR2Sw+SAhXzFXyAfEhK8PDrkWKS1Q5XsGIGJAH5DOtvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UMNRsj1YNSN0lSzNIyKpZghgYp6YPHhFfDeTi6y16jS1orLRc
	tH8ozbM0yYjMGusXqky81JpIqToGXXh1ZX0YFDUq7vCKiBNUmysaghNiBwzz/tnEBbDASjCRNhc
	irrn+3AY=
X-Gm-Gg: AZFdTZe6+4Lvg6C4oO1nm+IIWG5HvtmMRbbLW5GsUuqmu9sbo4d5HZhEoitD/k/g1fi
	B3FKc3KbGttw0oLgZf64OaGcfZ+vKFQG5VUErO2/SB4atKyuAPWq8attgxGH4VuxD1CNoT1v4yL
	raELqdx2ArT95oZMJ0oRhSHsmpqRhf2ZmjN75xTMlgFFAf/6bzKCTJUbwrHeBRcBzeE17Q81gLL
	OFbEJwIFgULrUGgo1Fc/Xu8QoJtDacECBxaQ2m61FWHU3Z539k19Qw8cX1FMhEMCBb3RI7DHjFU
	jqf0ZBoPKXw+6rJRQ2B2IXTV53pb03JL/PP8UbOByMuBDg8eiitLLaH2oji5EToAp260MCP7U2S
	0MiXdg52L6EfLAVhM7m8nZuftBii8pVbfWdUkHj9wtmXqPkTC3RFqd9k2Bx/LnzNbfUkWQ7oFry
	1A+96oo6X6+PFtrf5/Z/KtccJaN6Hc5x6P72YzW4ZMpHUd1M6xGiJ9/yTpgCcnWRiMbgj/k1K+y
	7yy6R7rgQql4qhYVrcH19w8q1p3vizdHa1bGm86s7Qew9/NYUKlPEOcoHbNfGL35ufaSC3sUb3D
	nebh/c9MIuBAU/mu7tDxqE1eOdIIUA==
X-Received: by 2002:a05:6a21:e113:b0:425:b22e:f0ce with SMTP id adf61e73a8af0-425b22ef775mr499131637.32.1797223441849;
        Sun, 13 Dec 2026 20:44:01 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcda97sm2186571a12.10.2026.12.13.20.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:44:01 -0800 (PST)
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH V2] MAINTAINERS: Drop entry for pata_arasan_cf
Date: Mon, 14 Dec 2026 10:13:56 +0530
Message-ID: <31c43a37e5ad6a9cc0544c4c60c2d478a883d363.1797223386.git.viresh.kumar@linaro.org>
X-Mailer: git-send-email 2.53.0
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

I no longer have access to the hardware or time to maintain this
driver. Drop the entry for pata_arasan_cf.

Signed-off-by: Viresh Kumar <viresh.kumar@linaro.org>
---
V2: Drop the entry itself and add .h to libata.

 MAINTAINERS | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..6ac0e8c9b935 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15215,13 +15215,6 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 T:	git git://linuxtv.org/mkrufky/tuners.git
 F:	drivers/media/dvb-frontends/lgdt3305.*
 
-LIBATA PATA ARASAN COMPACT FLASH CONTROLLER
-M:	Viresh Kumar <vireshk@kernel.org>
-L:	linux-ide@vger.kernel.org
-S:	Maintained
-F:	drivers/ata/pata_arasan_cf.c
-F:	include/linux/pata_arasan_cf_data.h
-
 LIBATA PATA FARADAY FTIDE010 AND GEMINI SATA BRIDGE DRIVERS
 M:	Linus Walleij <linusw@kernel.org>
 L:	linux-ide@vger.kernel.org
@@ -15255,6 +15248,7 @@ F:	Documentation/devicetree/bindings/ata/
 F:	drivers/ata/
 F:	include/linux/ata.h
 F:	include/linux/libata.h
+F:	include/linux/pata_arasan_cf_data.h
 
 LIBETH COMMON ETHERNET LIBRARY
 M:	Alexander Lobakin <aleksander.lobakin@intel.com>
-- 
2.53.0

