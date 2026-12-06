Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545532;
	b=QXWKkm9RQRZP8XTkI6ilgV7cPz7x+qpNAOdesOUgudrRDESWJR+dY/3J/cyikeOpipe6
	 loys2VEATk3N+1TGZHrs1NNNkudVWRRwyV8uU8bnn4E+eYfEmndlA7A6ks17HorOWBm8a
	 t3A/VdSVH6VP31gxWEK8WCFwBcuf1gB7TEQLCDVMAIMQMyMBHkC9zY/TzYLtHEYrilUrK
	 fKQtZsV31iQXR2HTdNFiBecldnZ2WwcQryoDIldvECjup6hUS2viWTmXrakmRnweUFGjC
	 unBJgZGwtstQFmNey7eQJR8b4B5/8mUW6PztDrhwIBBVrgW03LWW7+TIhY6jfO3I7zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ONgejYE6Sz2kqlnnj5n1fplIOBdbR6QTmIoAH0ZF0p4=;
	b=zhHwdNCKMoK3w1isKQwUZHxFbSwv58A/UmaI7VTXvIJcGu+EloGOwhVnVAu/HiqrP43s
	 cGP3rggos8AjxEQ7crtYr4b0D7Z27e/aAXlHTqj3H8gqNdW/4/PbaEpa0asneG1KrFhEE
	 7mDVU7dizb2ETT2B0ozWyRExs6tYGVnUsPHtdxovXUYUEFwPebZjt0CmU4yJlr6M7cb+g
	 XalRP8hb2r2dEmtykkchNtLKL66lN/LnoYAx6Ne0hX0s4oEAAZH4TaCWvajQ/z6h98a8J
	 xJdN0UAojDzcYVQBXufOOiQ8VhooGd5zGkbaoW/3b1B0UVE6iZuOqwVmCIA5pG23OGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxFcLPDN;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EFF606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28EFF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxFcLPDN
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso3424837eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545531; x=1797150331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ONgejYE6Sz2kqlnnj5n1fplIOBdbR6QTmIoAH0ZF0p4=;
        b=ZxFcLPDN1Cf+zZYPxShKwuG0dyHGPsYGqBAAZHwZdmEqdVYWsdB/TcFKpOHApXFqIz
         LyonIjTk8NW9G6x+h0In+9M+WiwUooQoQjAnxGk7cyq01hyqpBlvgIYh3IDGd1d3oaiP
         lKRDpUUwDngeG1UVGUMIrAz96Yr7fkfNhoXgpi9nJBdnn0/CEtz7WzEa44UdqUnFVSPz
         FrJKrLiH2gBsgsWqRXH2j+s2aOLr6/tH3NTLzTWbr+Ly4EMeqGEMjDtK4IvCi9lkH0aO
         TGSbESUoG43SXHKNoQlLfXUGhX3Fr3rxr9R7f5VABbIP9SdYqGFaB3E+6lVTZjTj1LmE
         dzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545531; x=1797150331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ONgejYE6Sz2kqlnnj5n1fplIOBdbR6QTmIoAH0ZF0p4=;
        b=tZ4XZf86qv7p7ueEmsoJpARAEc2LdtgKBmKof+yNJG+0F9FZp2Cjqh4H46P8bT/YQr
         sfyvdmRZBcnmT/6+i8rVGfOodokr91bb5/OM6A677QuFCGNWuZwA+763oFEHASjkWwj4
         6tGBhA0Vxsx1SPDFDmmHj3KrriKbwxhnRxt36vtp9x1MH22u+bMvveF1VK96GkkJ+h6/
         +/x67mAUdheZJZH8hdmEVdsT8qI7ycZnsJXtbrvJppK2BaWjzDAJIGJX9BjOg7SE4nOZ
         AAxhRgCGjgAOaZd35p4WkqXuFqNbnlEp2bYflC7rLB33m2cZ1FleLdRXdcJLS95sOoBi
         jLuA==
X-Forwarded-Encrypted: i=1; AL+hErH17Uz7XUeGvxsdnzVmRcGRXKhaocRs9ZXgLyfaPfkHHXhJH+0zrQyygETxdqXXYIAbcAzQI9r/PUyPM0w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lrMXtSm//flqjF+jXSxzl7At/O9nvT83VRjqqFS/RGDKoYXzV
	wBB9CWUelsxyIuP7M9J88pR25kHERCvmNC8DcaUwlEUlK9lCG1NOIR3OKpCgr3t0
X-Gm-Gg: AZFdTZcjkfe2jAkghPtVefJOpz2TCYaxZi17qm5/2HmI8bEToxuOlOcXr37UYfFaCcV
	W3UKITZwBk8corv0msjYxvmc8BHuJNmOaFQtFX4KlYI2FwImM5mK0AfAH15aCQEaW1bjARfRHQY
	PuqwmyLHgTT7tbKvv41UAnwXK7eOEKQl9IRzSAFze8P40mMZvhhIWDBl6AHq9+2g24CFjpQ+svW
	TuHbfl/+Luf6k7tuWKmABBVNEy7OJ+w0El/uR+kWxlCyv3s9hJIcSRqy4s8ZG1DrIZbqkluV564
	n+OfO6xS2DJvlAIYyc+gHZRtzDXGgdNhXo6EGvtz1fTL9hozv+SjzMspkOLRPEMrcKtHJ48R1D4
	YFyPUa2Uw5eH/CH5IvktGGAaKdfQpcPmT8bCPxdbxhAnKVduz1rQQjHtoLPAqNeQce7QQMSIPxj
	jKRs5b1bibY4MGNPK/dtEUoDhKbm5huoRWXeS6gGdSYKj9eTNdmRRXfve5wZS/1OvjOAMIw2l2D
	CzpdfZojzMLTGBHwY36vzAm7bw0i0Eku868iRlk1wxZfAJAb57XTn/qo8Ljqy+v6IQzVcm8vTD+
	4TaTQZc7+aXDchv9NHFSFs3Wxyqq2yBIrtET0NPzg90u6TGelFacDyeNpQ==
X-Received: by 2002:a05:701a:c9d0:10b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b5d7114b22mr6319890c88.36.1796545531135;
        Sun, 06 Dec 2026 00:25:31 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.240.170.43])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm23353219c88.7.2026.12.06.00.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:25:30 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: sre@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pali@kernel.org,
	afd@ti.com
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prachoday Sutar <prachodaysutar7@gmail.com>
Subject: [PATCH v3 2/2] dt-bindings: power: supply: bq27xxx: Add BQ27Z558
Date: Sun,  6 Dec 2026 13:55:01 +0530
Message-Id: <20261206082501.10506-3-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261206082501.10506-1-prachodaysutar7@gmail.com>
References: <20261206082501.10506-1-prachodaysutar7@gmail.com>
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

The TI BQ27Z558 is a single-cell fuel gauge documented in the same
Technical Reference Manual as the BQ27Z561-R2 (SLUUC54). It uses the
same standard command set and register layout as the BQ27Z561.

Add a compatible for the BQ27Z558 with "ti,bq27z561" as the fallback.

Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
---
 .../bindings/power/supply/bq27xxx.yaml        | 72 ++++++++++---------
 1 file changed, 38 insertions(+), 34 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
index be0f1f7292c..28b04732e08 100644
--- a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
+++ b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
@@ -18,40 +18,44 @@ description: |
 
 properties:
   compatible:
-    enum:
-      - ti,bq27200
-      - ti,bq27210
-      - ti,bq27500 # deprecated, use revision specific property below
-      - ti,bq27510 # deprecated, use revision specific property below
-      - ti,bq27520 # deprecated, use revision specific property below
-      - ti,bq27500-1
-      - ti,bq27510g1
-      - ti,bq27510g2
-      - ti,bq27510g3
-      - ti,bq27520g1
-      - ti,bq27520g2
-      - ti,bq27520g3
-      - ti,bq27520g4
-      - ti,bq27521
-      - ti,bq27530
-      - ti,bq27531
-      - ti,bq27541
-      - ti,bq27542
-      - ti,bq27546
-      - ti,bq27742
-      - ti,bq27545
-      - ti,bq27411
-      - ti,bq27421
-      - ti,bq27425
-      - ti,bq27426
-      - ti,bq27441
-      - ti,bq27621
-      - ti,bq27z561
-      - ti,bq27z746
-      - ti,bq28z610
-      - ti,bq28z620
-      - ti,bq34z100
-      - ti,bq78z100
+    oneOf:
+      - enum:
+          - ti,bq27200
+          - ti,bq27210
+          - ti,bq27500 # deprecated, use revision specific property below
+          - ti,bq27510 # deprecated, use revision specific property below
+          - ti,bq27520 # deprecated, use revision specific property below
+          - ti,bq27500-1
+          - ti,bq27510g1
+          - ti,bq27510g2
+          - ti,bq27510g3
+          - ti,bq27520g1
+          - ti,bq27520g2
+          - ti,bq27520g3
+          - ti,bq27520g4
+          - ti,bq27521
+          - ti,bq27530
+          - ti,bq27531
+          - ti,bq27541
+          - ti,bq27542
+          - ti,bq27546
+          - ti,bq27742
+          - ti,bq27545
+          - ti,bq27411
+          - ti,bq27421
+          - ti,bq27425
+          - ti,bq27426
+          - ti,bq27441
+          - ti,bq27621
+          - ti,bq27z561
+          - ti,bq27z746
+          - ti,bq28z610
+          - ti,bq28z620
+          - ti,bq34z100
+          - ti,bq78z100
+      - items:
+          - const: ti,bq27z558
+          - const: ti,bq27z561
 
   reg:
     maxItems: 1
-- 
2.25.1

