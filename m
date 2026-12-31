Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683217;
	b=REsMRW25DvLRC8LO83gxcUnIfS1aF8Wot8S3UB6l5YANASs7+PQNov4X632HXVqzgSDa
	 /CVX/8b4mAi2KkxbJ+qaSQaMSpZT0XsHcqVVJUkrqtQflfgdBjIoLObZJEeV12HGgnLLM
	 bcF9LHCdOnss4IatPKiqmwrWLlT69sdpv3rPDg9tlEqYpTHf8ur+gqFzSLw/J9VJcHmHl
	 atC9leC+Ufem/VOhHgj/8RdMifUI5/sIkI2Yw/DuQOTDQ6RqSBkgykdtfPlOIktpGmlmy
	 uC5SszRJuZMO8mLT6dGUZ5KgFp59mtPaM6zp1BdcfjuTRwrKvv11CRYHvVM1qxv3X/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bepez/R0EbOb1IrcaK7stzYobRvLoZngRozDwbxNTb8=;
	b=DDdXDLBKNpPXBJj89aSUXUKeTmxgogiNn6gxfMzjpaB5veX4o4skR8yt6yXOxH4piOBz
	 6CONhPG8P2KhX3MC/QFH5aKVPRbibCMCA3GOyWH6sy5PBLLXp9SXNH30gRVLxskGte8F0
	 Zhy3a2RhFqvjlDzqhPCDfmvYB1Z72E338RKaDOJtMmjTfPIC+8CL3hNAXK34Hojg/U8MU
	 n0cIqC6zAmzHm8WO+UmXc7MXfoqKzC/NXVYE+iv1OizdEEG6BNErJ1ISIaAeNC8mrpXLK
	 ajCoFa6ewLScFGXz4Bsal674g3fZMOBZpX1YrbjCPIs5h06h7dA8PMFi8d6/MZDEz9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEEoMIju;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B8A606A6A8
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B8A606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEEoMIju
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c649bfeb0so862224085a.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683213; x=1799288013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bepez/R0EbOb1IrcaK7stzYobRvLoZngRozDwbxNTb8=;
        b=DEEoMIjux0hWm2LfZXK5EvNm6uHLsvxHgM4oqjb1O2XTC4bjVSZGR9YdaoZz+/cjYO
         T5X2kQmgT2MTwGjExPUkS8SFiI+gLlfDoFks+iSbLicEIdOf1rbM5Y/kdct65vFNd0Tt
         sgX3rOQUv/ykzF6cukIRWAogbgtxorwETYo1/PycqkWPPR/WiP96wYdYFaYfkOihOrdg
         2ECCDwYb02rVf17gz0aSkRKUXI3cxO4uP9Y/mQekgxQb0bdTvAofL/Fab28+WQgGlHQk
         FTw5yl+5Qq5kkRlEguOOO2yctB6aKmIGAWtLMudBqYxvE2PQzTjXhngRItymxR891WK8
         fnvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683213; x=1799288013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bepez/R0EbOb1IrcaK7stzYobRvLoZngRozDwbxNTb8=;
        b=LGkixE2sOSv/pbKPQrg440H12MHjQHufa0DtxF91uJfvZvGg9fbaYfsGhW7zqoVqx2
         mFXDSVl4riGsrtdBPU+84OtdU4dTa3/k+slsXqPBjhGHFvdXtsrbBXGZ8ZZQUsoqjMkn
         3Ama0dQmLi9BA98bTr83TOJOJcL4fFaFAPdcvGrF0mx8EGxKkiYFBAycB0z68pLzCl4K
         psvavxaeRPHA7l4BkoB1ywn4yhOBxDuO5hBPjbrjSYGG6o8+zUcZreyL+ag4d2TngU5B
         U+Pct728UkQuSdF6cs+0sM3amnhAwNirjlIOMXFrZ4SQbKAAkFUbnAIl7+7qrCJ3CtXa
         +Hag==
X-Forwarded-Encrypted: i=1; AL+hErEX98ch4PCmTykxRxAGqzfAFCM25hVFwUiNZ4BDG3b9c3M/bjDBYc5WVWRMdeATq69+Fr6J0GjdNDD1UV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHQ7xqNCVdh6cWx25R7hAB0hkiptJVH/95X1e6+h9/qODrlLfg
	YYe8Q9srFK5P5rAtXuzkQg/kjvXo7I+mUzyyiXSyjqBj2ASt78HQxNNo
X-Gm-Gg: AZFdTZdq/ehco5CIqgiMVCEhroYSTzGpVmFMJuWmzTUyOJskEpsTZPq5wbVHXreqeWb
	NsebHSIwhuaZtypl2C8B5frPY9ERo9yiAVAJMWqfSjCjU9bFkG5mFuqwzcPd3ODykYxJr9brNCb
	sAEYAz6zIYYSOk9+5/XTWoBBakyQ9okByXj/77uCY925dDFCM/2CarRR4Yrmy7hw5hcA75BRS5r
	TA69M2W9Hw6cmCKUYd2wceOaoRhO13OtWUvz7ndN9okxGeqrM3OIZ7wF/UbXwAr+yXlbGUCQ0EN
	gcmjoB5AU+iPdGQJAtBVetCQ3zEYg1voepuVdfS3ILuEOu3HY3vloh7528d3EWVljPDZz77+DXi
	CFk3ayH8ZBP+ODG2vMCDUPeIGzqE/sYkly1Qe+G6QXpKLVjtkRl8t8S6mZy7Fkc5HVJAsiISYoX
	mdBxN2FDgsJxn6O059lfsEot9FtJ4r26SPcdMTij15cJFquqL3a3IZZAdpDdKsORvrBgMhSHHYi
	ARuHWk9cFxPc2D1bkixSwgRXEtbMPgCohAnyptZEVq4nr2Ph6OPB6KCsuwPcpr5hoVJdzdz+0fs
	3z1piZUmTdIo+66Q6jLVfzHON+V2XANm1sDIIB2jPtgs7goXdliW7qpBGw/btDmY+dZrlG9XzGD
	OnQsEcbRP1JyMIWWhrkBIhf0nzqdHrF1Gpodjjw34yE6X8XFYdp83zxvwV+4QiDRFJXVN5QAR8Z
	Ioa9ufgQ==
X-Received: by 2002:a05:620a:7018:b0:94a:6de0:5f9c with SMTP id af79cd13be357-9562d656d43mr5424282485a.80.1798683213040;
        Wed, 30 Dec 2026 18:13:33 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm2681632085a.20.2026.12.30.18.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:13:32 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: sboyd@kernel.org,
	abelvesa@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	luka.gejak@linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 3/3] MAINTAINERS: Add an entry for the SPMI GPIO bus driver
Date: Wed, 30 Dec 2026 21:13:25 -0500
Message-ID: <20261231021325.365078-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021325.365078-1-trijalsaha2012@gmail.com>
References: <20261231021325.365078-1-trijalsaha2012@gmail.com>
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

Add an entry for the driver of the SPMI bus on GPIOs and its binding.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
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
2.98.0

