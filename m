Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997531;
	b=pJbcR3q+SDssHuj/8VWxWsygNsSjKJVHD7aIUI0n0ObsAC46AC826X03kABbGMmw2dIe
	 IaOtDX0W47OGtVaPbIGRPaX9me2sZy3X/8q2MnK/BkSzfBBYI8+ea48WWw4c5bWMULBr9
	 2dfhKtrEJMpHle7cKicrOOiLbTIFYdH+pVl1kO3u/aVSHuht6XkaN8vIJsIgYwQ/cueV7
	 l1YCeLKw6dpVdr1gQTw7jWBBusgp7Brt4pZm/+mfkzoqqxx1Uj00IC/5E1YMtrxEd/7bf
	 zqa8xR+OPpHyFAsEDMjd0x7lFNg/p5Ghe0hUCB3L553Vq8poAkz41qWJuBQNzAyT1qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
	b=ZB/O+fhsrPYge3UQGoGbPT+6+Q9HS8pvBGAhgZDvN4elCSo2joxUf0xOe7OpinUo/Qzo
	 8brdjWYBD39Ha1+NLRmx+U62E+mp6HDziJnUlRxy8wZ6gmiGIGCuHm+L8GX/bgweZ2FLO
	 3tC4IZHjZVKKOAznppA44CL8EUXmfHxADwxXqiph6h377kcR9knCo22OuyXZvyQdU9Bm4
	 vjfIZbF0p/PzTJ9Y87EPrdC9HDYvh+l0mreiFCVxDMaNulXJWNoDt/GEYqaZXvNSeqt2h
	 h55thxH6GuYdr3Xrir33lg9CRKanjwgimD7442yzdCjiuOymQqXBVD+sWbA/xqYA/SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrG4dRY2;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08999606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08999606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrG4dRY2
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so506075f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997529; x=1797602329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
        b=KrG4dRY2zB1StlMtSgjq8VXLPGOGWo6pyH+Pe2cvHure3GfLU1hVEMS0/fyMwpOn0u
         Jbu0DIoYSO/mIVIt9thE/OsSJt/IUdlqQXJnL2SlvmdkpNo/3uV/ZiP+PU16H4Sqf/DW
         yiCbH2jXgHVbcW6xUAW0R7r80Yh6qx+vNiN+te7CbhnZUQeKclOmv6hrKs0poeJQ/qau
         8YNObYF/R9jQFY8lwB3z3YnCjH5oAshFaRmavvXZX2F3FYfDZiVI34TTv1LYEVXcSHYf
         WixE1hV3QrXtOhhN+eglwIzQz1rrDbT1sCdWFu6WjxWFPMGTSbG7IkZ5btg3piztmTXv
         BEpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997529; x=1797602329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
        b=w5gvHyBJTsQX6fHe+TajfKNQW2WLYk61pFH01gHHGZgNoHxOJ1U4cLNY1P9nLHFCmj
         r2reNgW8h1ME37sGqIoZaQhRODjpueRKcxzoeniQ63p/IMMODjEOCvjFEHhZbk+Xw7UP
         zCq6vYpg25pUyWaoIVa8EetUNHMgMYfpvEO7WimRqvjC6nXUvIjzNaWse1fG9m9WQwTq
         WAXsW6jXD9/ddlnfXleQqMWK/4YS5RD08Mc5UdZ4bAIHkXZ4odqnu99GWiHo3VukZAdI
         fixJFFXS4YF03AHFADcVx1RM0eiW/D6ycSI+I7z/r7eO1wcGRplmhO+79XOLtQXgQCew
         XYCA==
X-Forwarded-Encrypted: i=1; AL+hErF9hnjiTFq+3HlxilaEhDwfjAqEKPrzogdP7QGAzgUCbMXW8JI1Coj2SJWAYiS9MDJdMin4EmhKwWWYKpE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iw3ExCBf7ej4aMVH/RApaIHWhz62ZUPtzWIkrb7LKrABQGsHt
	tJ8ItWLdLGC83XoLOOAKmPxDdo4eAnW40C8LDjaJWiQdsnbZ+0iO8CTZ
X-Gm-Gg: AZFdTZex7SaHio60+XSlsFav+n4UdofMxZsnZObIl7EF5B5a38dPJn3/RmTxSv2iRbR
	qBTpXkVuppB8OFlOUs8kXhvJCsI7kyw5M1TCdx+wwq1EdMNnrGcYI/2rot088/8u+wBNaKeeA7X
	0izDxPb4cN1xNAEhOMpCOR+5+TRWmFVL2nvlBAUOI4ex9KYzcipD9ZaW/XDqDb+mcoLej7JmRht
	PHI9IHQN5jiKrVR46qyGQQcvJgCObsTjP7jq4q8pV1YZK0w+aZVDvMFnPDV6bUQ3cpoAk4RTlCp
	WTjXLzEtnIwkkqlN69CxAaa16lQQQUwoHuhUrI3YgdRb0r3aSm2lpFhCuFVjcJnLAXGLspjccvX
	5GtpawQ9+vCZPOdRYwxS3qAw/KCRGBK0W3WlsHrBuiJnNJdn2GbxDeuaoYEzwKKIP+ug7/WVthk
	bi8WM4qE/uD2+avshj1Kor/7842aZ7rVzJ3UuCbtZ0A+VA2MSAz1vWysPQTFQtUxaS4v2WQ/y5k
	AQK9IxkjzT5NaGD1saGgY2y9GZND1cmwlPrfYEukDEhLKn6IhKD9bGRZauSGCdFY7rUYH1pyyBh
	kup7PGcnEIwa3OE8U7N1UbZZ3F3QRicqlasZE4+d2Bs6EaYXi7E=
X-Received: by 2002:a05:600c:c4a4:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc27bdc454mr50167445e9.28.1796997529473;
        Fri, 11 Dec 2026 05:58:49 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:49 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 5/9] ARM: dts: sigmastar: infinity: Correct opp table name
Date: Fri, 11 Dec 2026 14:58:33 +0100
Message-ID: <20261211135837.1216279-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The dt validation stuff expects the name of the opp table
to match a regexp and it currently doesn't.

Update the name to match the regexp.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
index 441a917b88baf..40e38d9955421 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
@@ -9,7 +9,7 @@
 #include <dt-bindings/gpio/msc313-gpio.h>
 
 / {
-	cpu0_opp_table: opp_table0 {
+	cpu0_opp_table: opp-table {
 		compatible = "operating-points-v2";
 		opp-shared;
 
-- 
2.53.0

