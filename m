Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634975;
	b=nvfPdXQjB8lUQUOP1kpzorwyJFz8bVZkGLzgjbLJID6Jj19JVSpMEQc4Vxt7+tshUoWs
	 E1iQPmQiXhdoL3S9NWSBcsvr8aI2wTL2+ZzBIY3+6Uot55OzDiPdxA2cLWT9qsAQ51b9K
	 eI+Vf+ijZx+cxBzUJ6nndpauOtf7D7/+OBB4b++pxY+ufB5arVN/UrsCXPE23JXAUsuy+
	 VTdTv9slhCVsK5SUXLgWz2t3y4F3jRoippH8W05i9XIm5VXWnYeqbwTzSR5qw/OUp30Ra
	 46r9rwrmhH9yeIBNuNm+5dwLPk+EDkd/06A/y0kgqgar07D/0uM3OsLDH3iBi7TycEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634975;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=zvdxTbG83sJql8mE3TE59TFaBHT5XfUre3ztvNxj5lA=;
	b=IiorrbN/4CgwP+RwEjzTosW2faSBxa/fyJuA+RnjNjMYuhP4+zt0uWiUnAjvRhdmRqH8
	 erbk6tZoNuC0PivxYb+eaGpHDAnVfuyTDq8iNJE+pPvh2w9U1Yydy4leLBfj8LLx80xlw
	 8AOn8NliHmCtis3tyqlP5eAgqjAiOAvbHyT1eQ3Kl+3A0gMPtSoV62QMBRrf95Gje37XT
	 JR9mq/CU35FQHIhP0fkT/IHdND0W239v260gJm4FW6kq9rvUsN1EPEqv6N1QhMOzL5GDO
	 /ovZrbD2QABZi7pOkdIqO80jZH/DcDRwQCBgPo65CudXqZZ9fk52QsRFmlrchYm+i3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b="sNnKxm/p";
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F05606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F05606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=sNnKxm/p
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 206BA1497B0F;
	Mon, 07 Dec 2026 10:16:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796634973; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=zvdxTbG83sJql8mE3TE59TFaBHT5XfUre3ztvNxj5lA=;
	b=sNnKxm/pDcYDxouF7zreHHB0Tjz8te5bXLH1aswKodbItN+6+sYV2KBz7naHVtQxvAUFOl
	HRXwMJFeShuKd2rdVq4hgTXbifnpfdmsTqZFftXFXqcFfuiJGfk4x7+h/d1o5JqEr68zwY
	/edFz0O2Dx2xpiHSP8IQyZ6ezFUsteF35NK0w4sEqcuw8C9FLLffPX5na2TkjNtOynztXz
	h1EYYjCBQfEOkj+EOA0DK8SQ3qCUe6oLooS3VT9T0PC865DLAhyyXkazA7e/ubH/kHT+Or
	EAugeEUqThRpcwkR3t0KlhoYS3a4DZP616hPoUnO0p41ZbLd2BjxXop4wzOzkQ==
From: Alexander Dahl <ada@thorsis.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ryan Wanner <ryan.wanner@microchip.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 01/16] MAINTAINERS: Add sam9/sama to (AT91) SoC support
Date: Mon,  7 Dec 2026 10:15:27 +0100
Message-ID: <20261207091603.37152-2-ada@thorsis.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207091603.37152-1-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Will catch previously unmatched files in include/dt-bindings/*

Signed-off-by: Alexander Dahl <ada@thorsis.com>
---

Notes:
    v5:
    - no changes
    
    v4:
    - no changes
    
    v3:
    - new patch, not present in v2

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065d..3ca145c68e0e1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3283,6 +3283,7 @@ F:	include/soc/at91/
 X:	drivers/input/touchscreen/atmel_mxt_ts.c
 N:	at91
 N:	atmel
+N:	sam[9a]
 
 ARM/Microchip Sparx5 SoC support
 M:	Steen Hegelund <Steen.Hegelund@microchip.com>
-- 
2.47.3

