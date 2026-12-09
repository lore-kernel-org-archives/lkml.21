Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851004;
	b=b71bedNlI23ZwKGS/VuvdqvkRVx6qciOh6rZkD0i7UKZbUFs35e9GQrWJOqTZvnU739q
	 36KhdsZCm7nQLgdbj13ejzqQL3RKVJB+94mEKsuQPxrGQSwfCxOPoZ8GLe6lOdNki3NDd
	 VHaWNzmeEA3D2I4e2UgfZ3D/CKnM16TWfVijZD91cBspRor8I+VPmQr0HRpCCf6iHM5Km
	 +oWCeqLiOmhGdAzdHF5XuKYJFoIUSag/3zU/9eC/2Ce3m1ABnbHe0oifS7nu1i9atsAw0
	 A7ogJhIYz+4ElPaxD2jn/ingq0ctSpZCZA1vhwgAwIzLb0XJlrht6zYqdcY4HkYua7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9ll0AW8qmwsp9OMUJHNiT//ahA6shUqOj/1fYY6p39Q=;
	b=o3T95Yi2oZGuSPfyRfuvn4a8OhrAj0xIxslU+Oa4MyL8i549pRguWPdc7VaeAuODeTaV
	 W5v7F2Ct/WZHvYE3BmxCzt0klA7BlLd7VGdZHT25WAQh9BTQi2fRfdn2CUxqjakm9WmXO
	 wdKAUVz1HTe/egFJ5DuDaizus09WQFpLzfzwlM9utwiASeDuWnaGW0kpzFEPzDi4brl5S
	 cMtV+tYKbSKcMVu2gNsTWeWkx/n1bkRn5qXkSysutTynipf7d3KRJ5QmMGIRGskUs+kin
	 BTULZSEuaCZIRRKH9NX7Lp/nYwmav0zjgC9wnCiy7Z+FtKCFOHaCV+oqGHfha9lM7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weNtinOc;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB56A606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB56A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weNtinOc
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874e580e2cso284253eec.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851003; x=1797455803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ll0AW8qmwsp9OMUJHNiT//ahA6shUqOj/1fYY6p39Q=;
        b=weNtinOcMDkOABX2bUP4dxRO2ZWlCm9MKp6/gHD6qqXFH0wPewnty7tVA0pPQmG1E9
         GrKqTcyMi1iB03HTFlE51leodiZ/xm4pbGkxtXi7kX2sSalR0ftP7gbEI2r/mvZco2vL
         c3ju2pm+1Jiskt0ZjWdyIGL8hus63mqIpDGsi5+s6PjBKx6LL7uXuEj4xU3rhZTSMe+G
         KGHucF0CuNC8zchORDIgcvp9+l2W+S6pzhXD+xUCnu0WtoEu2z2kHn8a5rleHxl7LtLw
         wRXJLwtZoynwMWp0dF9HOc8mxykVog1XyJLc0kFB7jdLVWuwMezjaxHbnrKiPMuF6BVD
         Z4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851003; x=1797455803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ll0AW8qmwsp9OMUJHNiT//ahA6shUqOj/1fYY6p39Q=;
        b=gVx4DtbcS2HSzmth7k8bcFKTRNm7iIH6WKNXNpWywQ7V2HX5qazzLfD84y+JaJKFgb
         UX8VWbDVmB0Jb6QfEpN7rzRCk5oOkw76clS9nBvfgYnHd90MNmblMb0J79CAOu8WS+6G
         2cN1IzYTOeHbkcnb5Zd/j0KGDCtJSa6a8wr4JHbamrZ6uOAQ7/+sUwSpYC7c4rCJCZiT
         Doy6Wi+H2U7YZZPzIU9403fc6uCxuLek9/Ub+AtgeJ8vPzXCzdX8S6KsopwdmNdMECse
         D7dI0fq4dWVUlcBwREympEP4uBSDqnF1aEiFBMyzNEtyFkdTwvmV1YKFKARNYOYc9H+F
         CBGQ==
X-Forwarded-Encrypted: i=1; AL+hErFveFODKQkYRkL9LoUMwf8tTC1EquyBweCDPK9v8R7eheLDPa+y5XCKQIl8X9BUlUV/wnKXCse9TW4ZS+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yKeQDM3sFSwQnqQoihy+ryQcYNvjEhvqAOu/O/7af5MGAxtYS
	AlhIyBh5mE24PdbvsR7l18CmQuArXupDAFS4wgBQQPPEAI9kRWO5Ex/w
X-Gm-Gg: AZFdTZf/2koTJPep6rMs8IupQqxmKUvxghBSgM7RN6smK/RB68H92CHMgO5lbBrddJt
	Nl01rjwNjPkSdyPYp93CoEffYVWyAlZwnvooPATMlfkZIgrl6w3QblBZnWEioHW2tGJjrY7mWJ+
	D9ATDxYzBSDyIAe2DVj9iqnZo0jqUgzV6S5nfTfuBxjE3BTGrVrwKagz1xCXnNL9LMF86zsNvDf
	cm+EHWAfysAtVsbaSNC4QpYSD8Fb+TnFQUaxFFU1WkI02mCjMPuY+za+5oG5cyOxwvMm9PcEfRo
	zfnVxAq7ZF2XMPWVn3ThmSnBg8BRlcF3XJwT1FFid+V5OTYtnoq3uzXCe57odCK9HY8K7Q3oGAH
	dzDG1JW4Yxn2FQMcK+pUvnmfoSxB45goNS0XJC6LLaYlPavHwpNDBygTu8sf6GTgLsDtFRu8hGT
	Ow0bGOozn3Z+uaGA2Y2IVS8dzP8WjqxqW8HkyaggL0dS7RkhMd5Mvjf9NhHCJlaYx1viiFdJ7V2
	oUHVoBq9+8xpEiDL49h8KiqvKzHJ0DUGC7D1WGeZSoJhf1IWcWrHFPwGkEKq5xQ0AjY5/uAsdOb
	tx4V+qZRBylk3OJzBEOnx7VOCzDbs6BfSGfq1zTulA==
X-Received: by 2002:a05:7022:b1dc:20b0:1b5:b37f:4934 with SMTP id a92af1059eb24-1b5fe6581f7mr4729137c88.0.1796851002262;
        Wed, 09 Dec 2026 13:16:42 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:41 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:10 +0530
Subject: [PATCH v2 3/8] dt-bindings: arm: omap: document missing AM33xx
 boards and SoMs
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
Message-Id: <20261210-ti-omap-dts-fix-v2-3-4b0904c4688b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=2195;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=3ruLWFkSkCILflg+fD02Mr3r+n03eUUGiZ/z5I3kmG0=;
 b=OVp5BWcoklklxzjIzGZ8NQSgvWA3xHEB05KBERTQW4+NvjFXnVWTQw+w3tDtMU2SaRQDvxXOm
 wEaSoYMYtS7Dk0DHM1sYVhwN8tKq7A2brXqwTNoPaTeGvVT0tC7KrST
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several AM33xx devicetrees trigger dtbs_check warnings because their
compatibles are missing from omap.yaml.

Document the missing AM33xx compatibles (Bosch Guardian, Gumstix Pepper,
Moxa UC-2101, TCL SL50, BeagleBone Blue, AM335x EVM-SK, and VScom
OnRISC), and for boards based on the MYiR MYC-AM335X and Grinn ChiliSOM
modules.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index 80fb9c3a95df5..c97eb4953ed25 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -104,15 +104,22 @@ properties:
       - description: TI AM33 based platform
         items:
           - enum:
+              - bosch,am335x-guardian
               - compulab,cm-t335
               - eets,pdu001
+              - gumstix,am335x-pepper
+              - moxa,uc-2101
               - moxa,uc-8100-me-t
               - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
+              - tcl,am335x-sl50
               - ti,am335x-bone
+              - ti,am335x-bone-blue
               - ti,am335x-evm
+              - ti,am335x-evmsk
               - ti,am3359-icev2
+              - vscom,onrisc
           - const: ti,am33xx
 
       - description: Compulab board variants based on TI AM33
@@ -138,6 +145,20 @@ properties:
           - const: tq,tqma3359
           - const: ti,am33xx
 
+      - description: MYiR MYC-AM335X SoM based boards
+        items:
+          - enum:
+              - myir,myd-am335x
+          - const: myir,myc-am335x
+          - const: ti,am33xx
+
+      - description: Grinn ChiliSOM based boards
+        items:
+          - enum:
+              - grinn,am335x-chiliboard
+          - const: grinn,am335x-chilisom
+          - const: ti,am33xx
+
       - description: TI OMAP4430 SoC based platforms
         items:
           - enum:

-- 
2.56.1

