Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046666;
	b=MX/GVEBvWLl1R19Ogh6P7zWTQDQ2k6y2qhddM91JWvheuiICaBAP4+2V8JKJnbQwiYLj
	 DJzmFpVJveZVv5p1x49rPAUf1xzauRVMWFoajG3quico8tqJbrTGSJJka8PilW68hUQ2p
	 +dQog0AeQoyUg69fdFw7OvF/dj0Wl0P7dyVIp6M2g1fn72tkcNDOwPtcpG6T1cmV0WJo1
	 iYgA96vppV0tyKQHyQlLgP2xujF65UYmWK5Anr2+hTs8pQVTJEtJneKo96lmu41MJR1nY
	 OjF2aObT8WBUyxmkANg0uhhYzvLz4OHRS+OwF9+f13VisSpUqeFmQQaH8t77gZDEjlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/iDeD6FS0C4trX3nUmfAwB+96CcHDjjaopFod3n4YY=;
	b=3dZJYEkXOeCw5UbOy0CNJoONi/BAzL5TxRFyve6cot+XUKTdroyhS+1gF07HMDniW1hu
	 9XHpVvgQ7Q+9sHbQlf9YK3tudxwws0+UuFTCale+XJsbvq7QOY+UWJvIXj1WD4Ih2ufHt
	 8gjSrFxPR2wpEMxh559HYQX2Q2bcFgq9wEnyDeLaMD8yzVicdvhAOAXCO1zUIVZn+32tT
	 WiaR2NlQ1btiYfP/gKmL6NFEOGRHzB7qW69Yu3r9Xd2vfzLiM7Jcu5tyeJsNrHN2fOqGz
	 ke6YsEXpAd+Q/NLbh2L0AfPLXefUEZ7skMotSMYYZjKHMvrPHQg6PljCg9G7B+5tPdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Xf56Zx95;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDBC606A689
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDBC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Xf56Zx95
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1116866f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046664; x=1798651464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/iDeD6FS0C4trX3nUmfAwB+96CcHDjjaopFod3n4YY=;
        b=Xf56Zx95ECPbc5Rvu29Lr/uDgOF3BPjR9yLfKSnee2uQ/bxxy6ahcZ9F2PTivZcj/y
         /IXNyBBFFW/HGJoworVuuE4zDJEdRYdLdUAABo9DxdwhQV7BVkRCe0W4ekeUyRBd85yY
         T6CCCklEOFUrwmhj9pINld0uKOW9rxjmaluF8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046664; x=1798651464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/iDeD6FS0C4trX3nUmfAwB+96CcHDjjaopFod3n4YY=;
        b=y3vh6gPZxL2gcvrqlSwrB8AY8Qowdz6b1LCuZD3vjO6N+DIg9fCFxp47Hpgx/TCAt1
         LBRDLj757otPUt87nX0TpHuZHdbhBudWW5Ifc9NEIIWpMXmvK2ut6beFtupbaRV6bUSt
         6b0a8vFDHbPE4LRsDr1sj/WdQKHSvE14lo4bQVAg5cz0kJRqfFr0xXldr74MRNkZwvD8
         CHtQV4lTZjhbLpQCRaVFZlSMdZyrA9ud2px2oxPJ9DH5dyulTB91+M8AYhs6/YnDfrDQ
         KNHsEzLKXb5hZyjeZ6M9SNKhvllzFoySHbgEjGYERawRQu5fZ5ItWC/1E/3fB1Y9CnzL
         ZlLA==
X-Forwarded-Encrypted: i=1; AL+hErFunAforoMpK/H7bDgA1ez5huKwa63gBilMpT6ILXMw9sue/Ycqd1YpXMyutpjuCTZJkYV2QP/qQTpmibE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ6yAEp7GA35mYJCq9FWzgRvDBR4YJRP3MzrPXET/BqDjUaxI1
	mFH9kMyiZF9KZ2nCRjC5P3UgSIi7cVFeZx/ukBlrA8v2pp5IfBu9fgNw0dUhbKGqJho=
X-Gm-Gg: AZFdTZd30BNXoZ5qIfsTN79RwaKDSSXMvihGQjUwTc/6PmOq4Zfm+E0o0ctRWOQKGAp
	90aE/7Bnl/p1kiMJTV8cfx7d8gFq9/7M/NkqhyqBY8XYdljLb3GOaAcCl8q/14ewKNIMPiSL9b1
	vKybsvtpWuDWSAOiZfwXbc26u6t7VuSSpPemG8vecsnObT3hCENtjbmIWYVc/WNovgfYkRJxDLU
	BmLdx4PwIyyh419/wOxj6154JLFtjjjWoS2kvWqwus1C4g/cbcpelB8YneyVjp+mpGLCHj7Ct5x
	2hlbrRyjCtgul0utZ8QIToSP2ICeX7GVXgaD4QMrlhLKVK37ErqOL+3SyN+u0y74OD4iQoJQe9Y
	xl9vRO3WkSFC0PT4AYeOmlCMNQe11H3vQQ0Y/IrlfE37nsVNrc8ZNp3veNV6/dhIJGbMJUSTY2R
	/gg5U1/gHsbkK4hAyEKnw+wXIsC2/4RCnT2x7jNTFu3RF3vHkA6qD9wgEngTKxsbnJqZ8n9wVWA
	hIvwCLnoC9vyXTwlMWMcOE7KgftunIqEG8x/gXLqF820cozzyLIlQsaTApsJCUXFC2oXBKdMySE
	Z4KlXSNAKsUCWKG5cVWhp1OZpzMJodLHT1E+DtPF3iZLZXerfoqTFRQ9K0xRZtEt11TyYQz/ttq
	g7fzty2dhQFocKyYlMLtkDAWIQbeGaBI9bXYGjWWREw8UmWYAdgbDLm6e7mtt+eJHBZ4zDX6Uq9
	1nyVr8r7gOTDWpL0l0WsmpPtDEWmsNohdTSLRWcsC/gDd7nre8kQ==
X-Received: by 2002:a05:6000:260b:b0:4f1:44a9:19b with SMTP id ffacd0b85a97d-4f144a90af0mr4520480f8f.9.1798046664143;
        Wed, 23 Dec 2026 09:24:24 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:23 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org
Subject: [PATCH 3/3] Input: edt-ft5x06 - document report_rate units
Date: Wed, 23 Dec 2026 18:24:00 +0100
Message-ID: <20261223172403.8502-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
References: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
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

The report_rate sysfs attribute takes the raw register value, which is
in units of 10 Hz on M06 and in Hz on M12, while the report-rate-hz
device tree property is always in Hz. Document units and ranges for
each controller.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 Documentation/input/devices/edt-ft5x06.rst | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/input/devices/edt-ft5x06.rst b/Documentation/input/devices/edt-ft5x06.rst
index e410d73d4841..978eb2be613f 100644
--- a/Documentation/input/devices/edt-ft5x06.rst
+++ b/Documentation/input/devices/edt-ft5x06.rst
@@ -25,7 +25,11 @@ The driver allows configuration of the touch screen via a set of sysfs files:
     allows setting the edge compensation in the range from 0 to 31.
 
 /sys/class/input/eventX/device/device/report_rate:
-    allows setting the report rate in the range from 3 to 14.
+    allows setting the report rate. On M06 the value is in units of 10 Hz,
+    in the range from 3 to 14. On M12 the value is in Hz, in the range from
+    1 to 255. Unlike the report-rate-hz device tree property, which is
+    always in Hz, the value is written to the controller as is. The file
+    is only available on controllers supporting it.
 
 
 For debugging purposes the driver provides a few files in the debug
-- 
2.43.0

