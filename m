Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057898;
	b=N9GmS9aGfQ1leVdYsi9PdZmMUlWFJXDeVkiVlVXDtr5U260XWhlrBGRc7R/V8s/7jZcL
	 l1XRoqKShOuss+n91iLmciNeAaR/jYjjDXkuwbBZ8p/5FnoMthv96fYOT9pYexRcoayal
	 z1L6chkSVt49hd6tgUBiITI5qeuyUL3vvcoU3eXyGEYIndhdbvKen7pVRUGS6S30kKt4p
	 iiRcMwxmsSzpQ8mci2hudjGc+B5lZ8fgg1k7UH0KCNBTp2jdp8Ir/033ls0ZI2CjUmg0t
	 KnRkvrRSx59OAyadthMzdPyhXh8m8odSjZo7iBPW8QR0wXGoRraFP7zBee7rcTbJ0TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
	b=wrdksqKq8O+790+66+Jrp/elveY4Rtt3c5M6yxOTOMEhbZVZglVFEDw0gdw8UzZpkAl9
	 07w4rH6hDFNAX+nw7j8PBIX8zXb/Q4gG8tnoYSi4mxxSGShGFEsS69mvrufXy7EiGSdfh
	 O4GT2AlQubn7fx7CmeJhfQkQZiOJHBF9WWE3rZo4SQYIsLPcSmb48OStl+MJ8Pzs3iR1c
	 7xSPQiiLLrCwNHuzdQLHF5UvvTPhC89tIFRjXy45CAqdL7G8W4Vm+x7yZsdavuobm11MQ
	 P1QuzztKcCXipXqYEXAavRcyo45JkNENWgx1Lv31z+zwwMp0jo2SjlHwMtrAC6oDgTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feQa3cg2;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B5A60A2631
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B5A60A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feQa3cg2
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so18024725e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057897; x=1798662697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=feQa3cg24nt56oZCGtC8s3Snw1mT5PrUuA9QZvpnGbyEdiQw4HrR/o/UB/cEJuIkqS
         C40BUX+gmMuV10nB+PzFqvyAZKuj8vGOMI2b4aWqaq2htdY10qA4+aqfelj3JxZxM+/b
         oB5nBZBsAf802D2bdejEe11chrO89sQXJVYtbRHfjv3WG+4XJR0ppn4vyLtumy0ChwFs
         pQLd1zshITPv7CPedI8COexvT2RbaYXWRXEdbYDHLkXYP9W/6tYwtHIutw9xWPq/mY4B
         2y+6A5q1nbHRBt3YvzGfCOF4cAAgsJdwgM4dc90jy0pKOVS+BfevJQqSHncOxNr2aLNv
         U2MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057897; x=1798662697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=cwXzDhcrows7L2MG7kleID+B3Quj02+LGTloM16yMqI9USa41YpMhD8aqA48sYJHG6
         dQUCNsEsRZW1XwI0WcOeN0JB0MqfDB3zMa9JcPG4YQ8N0ea8Fy7Efvj2jeXQK/1h8/V5
         jA6P+DS6n/oq1XFnJ7VKLWTyciIQ5A8ZkWHG4oF3AMF+nrrezI9HKVs0VodYQFAB23fz
         izdIS+9+OvLiNjQyI8oAdrbZyP1kL6hVCr9DrlMODG9ZI2RAPaxW/IZMjtxQr4NcOJ2a
         qMgeCR0NLNaDvI/qxpc2e/qqzvFxW1SK3S+g2T4I5+qdnMJYs0mt/8DVJ0KNrfyTefFL
         w+xA==
X-Forwarded-Encrypted: i=1; AL+hErEsMd9vO6OS90qUg9gnQMX+7lNlIdYSUPacv4GXA8D3VLjEkwXQxwhRTbf4MA2o0YHS7T1w14aSWtKkCQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyMMIsIOxiPsw4pXPoRmmfYSxPKStcDmODZaKb0Taqj8jE8SEJ
	Zuk2iFURwBU8Zh2jT8vYojgsOj2fNJwET0f+0mczRe/wy8aQ7K92y770
X-Gm-Gg: AZFdTZfWZa7NUxVRaFuDWoDgbFVuarg/HiMhA0Ss4KI30WgiUaYnJcSzyZ0agCAXTnm
	6S3zz4OdH30wHp2ZFIhhiwAlyPTs5bhoDvBdCLsQxdgChBTb5LqCZfLlM3+GHDvu+IL028+sTV/
	mYk3/2eGv8pgROSsCRf2C0oud8ldEMzts8S9qPvY/dFj7h7xEEYGeurIJgZumVcSKmqEXaSoq0W
	Im2Ap3PwhT/bkDDyrjg9QmV8zd9Klsx/6+Sf6YuvLilV+VNl24VxMy8VfZf0It2HHES2TpBu3u5
	7blHF3kQSnblndsm4XSW9ymeCam5YZKiZLm2YLggsFi91iFBcw/ne5m8CYxyyGfczZQ7zzNxGwY
	SAzOqsUhznopwRZDFEI+I4TsP7iJXC4dVUeUwnFTokNDj1QjpNpgfE6elvNXiErfIn5NqA83wMm
	3TyUdeXsC7+hTcgMfMR8A55tjGaLARm8++r3E/HAQX4UDWPJ6ZEU1umdQ26DjYvhBqt/8gF08Xm
	EzSggN4FWUkknXWyY3EYS71koxODbF+3VIkxaKIPaMOyJXXIkSWtmFBfTJRLzQGIeDDcrqU4l7X
	XIQerbfnzDVB7shFFwOlDBYJn798FsSgesSJsjigXHGKtAe3e/H0oD/fEhzd+hh9sK4QDFVZR+q
	VjwNpS9BpylYkRd5mrD4PV+oCVWBZh5MZgBKmlWpsfDYSwxYy8GqqEosfOlmkl+imJT+yyOEclv
	s4qggipRBqji+M2ZhhZyvHSGGTBry4Fc8mrTfHgJHBIQiT+1Of51JKNiZrRdwH0MLjuGbJkt7eA
	4Ia
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr114342355e9.15.1798057896831;
        Wed, 23 Dec 2026 12:31:36 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:35 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 6/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Wed, 23 Dec 2026 21:29:57 +0100
Message-ID: <20261223203117.1652562-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..2d8d773216b0 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

