Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850983;
	b=JrchyzA6JAF9Zn3OZO7xAaa+YUoNaBsqwNifUpY4M2XXhf1FOUikmcOWnO3fqRlctPPg
	 ytEXTrhS65PZeDBc72GZP5zwu9Gvj25kI+yJyllt+y9JiEkfmjQJrhb+GqvZuTlC/2Efs
	 qkjOPaMwb9qyImuD8F1MdjspWRLbIuYQ0hfn8C1/kOnUgeU/ahIbi/Qb8LEDQorwu6maU
	 HlKpHRsYA2l+gkdv1Ssvjf8Khluqc8ikpSwJwbTVhucPcQWqNrNiAyoKF/cS18q0raxOh
	 Dq6ei0RIs7Aq+thl8QLAk8xokbreLkZWamPOi26hCWP1j4pslwzCPqz6pxFakfj4EYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6yS1NQOPKP0ir4n9nkBwvgOtROgiTcgcltcGvVOC+1o=;
	b=lqsrqOObirL84HZHoBaidX2fe7V2pbdqFHPNE+ohhd0tkUUHGT2PhTEYOPIyrUrj6C+5
	 mYrwzszvlSGcSVReg3st/xGirylZNFti/MrTGWvAATpy7RxOaHPNihIoL65OLsgFdKqId
	 DB7pJ5AdqnPw6QYk7ReTdJo6wO7QZuKnsok1F/hhflYML9qY2xkwLWnJ4xOvLEdXoR25Y
	 i/lJpduTJlbT8OARbSwm07Pa6t8+nkha4xbLTfqJMSKxC27L0ONJqYeEtUDa/fLg9ildh
	 0VRrAPHoIXI9FTl/1Xo4L2SOik9aRXNBwjBUd7FX+N52gFYT+YwW9SLp5AnNyWBAd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shf42uWW;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B5D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shf42uWW
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386b3524415so208817eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850982; x=1797455782; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6yS1NQOPKP0ir4n9nkBwvgOtROgiTcgcltcGvVOC+1o=;
        b=shf42uWWK5ytUpnyOKn+RWroQFRgO+s5/tqkLCx7K+tzwY8KO41kqtzc4gCV+RKiaP
         HiGRzS/a19sz1ilzWWLqBxLUSJBCYnWVVufN2QtSMHSxy1ElGCJbPW2Sar71VlqAga0z
         UrFYFn8VVc3qP/Q4CnzuBKOuwN3u1e8OwWDUMoGT283P0TpYtwfZRV0mpeXl0w7m/uTO
         qzWPHXeWx79Q9++cxHqtIttReG8GNo8KGBXbjjAGvW9egjbiDWPLDWocWYSWaE8DHcfq
         rcwFAVXDuzVJxoRy3XTl4R20CIbYhV2ZO6zAQXFCJW53NzqinpZvtxirLdlCAZ3CT3Jv
         CODQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850982; x=1797455782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yS1NQOPKP0ir4n9nkBwvgOtROgiTcgcltcGvVOC+1o=;
        b=CUScawWdPJkVbRKMjxKcELOzJ4U8BNiySn11xn52tCqDV0GMob9ARcxtbC6qiCZ6cG
         GKAGQ/Ig9BnFDLHBgt84O6xqMmk/DgJul+h4f7ADvJYoMp7ngEpwcT5wE8MPHHNv1+Sz
         GdvilkxirQEnQzdOJV6QZia98F0fvGh5xJg4gd7s14TcPqYyz3PwzXXnKaA/snfsi10U
         HpKmESCtXtJXNhDujgVHVZ7wbJIbE1J/dDPf7XIckPUNmKNKs8OtFrXMm8xBVMVJ1YSM
         RtMe/K1K44j/zKR4/mfpvbSndvR073/DK5k5LnJdPkEn6uLZqeW5PGNxZf583Q3gkVYB
         xcwg==
X-Forwarded-Encrypted: i=1; AL+hErGKWPAP4rRs/0qMHxUCoeQ9WrKJup8iZaduV5EE336mhLmgBH4q/cphw9SbO3H8BVgU+AsUCLl7RB5nYY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEVhLTGwLVeozLLmd8IlBLSRowSZu4ruWV7KdzEP08HhKA8W8a
	V/+XmxvJRas4CoRH76J4FwyTUs4XLie8M5+5fjan7lMW2xAXRQ6iSHJ3
X-Gm-Gg: AZFdTZeid96a5eP9JSktdF+jTn+9e6w/5uX7qftpvYOlWDoafKxTVjZprJoyx9CcQPt
	ALr6W0G71N6url8s2diVyAdtO/y7sMPnnFEOXrB2i/hyRJHd6D4ILYvkDQPrBmO7KpTtL1OTDCg
	Kt6tgEhyyKaP6912wlq740N8uXYu35FLQ3YpXQe9jmvvKVzCj8sNL07XWdLIYXgOqY9TKUnijve
	VOwpPLJvciu1Cb9SBidUJ/5WuEBnelEAVWJQBrqEVjs4yRBegAdOjyhehVvXfHXiUTc/u/fJsva
	MALLjbklJr79ViWw12xe+52bxiwKs8cTue4bO+XkQF0HUCSopUXQb2jEVwBxrwelr51jBQawe11
	i5WJCTnZ8uQZ0p3Yg6HPAPua35GSTIVc1vYhjZz9s0bi8UnsE3ClO8j2VeWR3UOQ1nL6+HH7hUV
	dUqpSzv1w/qUpIQ8QPWzOC9Y9fPnLO/YGS58dY4ZnwXQ31J/SyLJTiToNNPm+rv3Qk8MEBq5KHx
	cZBxTyOKaf17h8M9bycolONypd65wxscNateh+sm/bYU5l01M5ffQqYm2LiRYDm6nDs1DtDVguK
	euRTO+LPagadX1VXg1EFzL3igv5JyjKdFV4KvL8n4D4=
X-Received: by 2002:a05:7301:10c2:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389bcc0bee8mr7216369eec.1.1796850981833;
        Wed, 09 Dec 2026 13:16:21 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:21 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:08 +0530
Subject: [PATCH v2 1/8] dt-bindings: vendor-prefixes: add eets and newflow
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ti-omap-dts-fix-v2-1-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=1338;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=otuYLJp67kBClJmtJL+uMclcYRU2ubXRlw4CaEDiyOo=;
 b=D2z3ZzwdiWRCom6jDxYf8qc+0G7gNR+++URJmRuDHC/xC7W+0YsY1m4EPKxTwci1r0cG6sO5g
 AcnS7ulN69KA4o5XDdIbmeF4L06FZEi/dL/YubPB8vlifhm/IwFhuJz
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Add vendor prefixes for EETS GmbH ("eets") and Newflow Ltd ("newflow").
Both vendors have boards in tree but neither has a board specific
compatible only a SoC fallback. These prefixes are needed to document
the compatibles for the in-tree AM335x PDU001 and AM335x NanoBone
boards.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..447f1424bf9c8 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -505,6 +505,8 @@ patternProperties:
     description: Emtop Embedded Solutions
   "^eeti,.*":
     description: eGalax_eMPIA Technology Inc
+  "^eets,.*":
+    description: EETS GmbH
   "^efinix,.*":
     description: Efinix, Inc.
   "^egnite,.*":
@@ -1198,6 +1200,8 @@ patternProperties:
     description: Shenzhen Netxeon Technology CO., LTD
   "^neweast,.*":
     description: Guangdong Neweast Optoelectronics CO., LTD
+  "^newflow,.*":
+    description: Newflow Ltd
   "^newhaven,.*":
     description: Newhaven Display International
   "^newvision,.*":

-- 
2.56.1

