Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957983;
	b=sF7TBr0+AMO3mDR0g5AwG/yg7lxO/fakhZkYPlqRi/qPIsq8c2KzMsqJhPWIjHurUgd4
	 Ii2M7QC9k4ZpfX93Svh3AvgC8Gs5XtJ0Sxw3NbQfIUrsJMSCXB7cTg59gezX2JUPirDEj
	 Ovn+l+CvPikIqUKkJTxaDGE841tjtvpgf6LWJE3k+NTIN14M524W0tZ+ttU4ISVYregEW
	 q1Fc8J6UScv9DtN4T6knfZI0OWHWe/Nt+yOWAZZ9B7verCHsVijSujfv2U9X/mnBiT7qu
	 Wze7R6+JUrQjn3cXTMwu/W3l0QAy6E3kYZ9JqFNdk+F8ZEkjQ/9UotpvZ6h/MPKGCew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6afGzz/r5ShncZ27ZZncvlHRNZ2odCo6ZeGVGWNtKn8=;
	b=hQef9tjPygE2gD6Rc56CDlapPADjX09bX+P8bDU3qdu1m+ydVUgvVIjtVDg+RgMnDcqK
	 GItmDh2sRdILkSGbZwsB4WoCC7Scoac0WqReG5HjAMvz7r7qz056i5+h9iXK35I6N6OEg
	 w+tDxY6LlTu1CIjtzctZwgQXWeHEqsnzK4kW/sLNDcPmFoSeJeZOmord+HFHsX4ewutrl
	 7xzrHbS5Nh9jAGRMMe6lpYe0hXq6LmEzXjRQlkxebZurNVk2FYFJwYaI8qpKWMZz1kFEi
	 G9UUjyeCPpMntLYcTvXL9YVG9s1uIGEIzMELAQYz2KkhclnUzaiaLKZR+3c0N+3xoNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ppPcma/b";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E9360A260F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E9360A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppPcma/b
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c558d76a3fcso4254166b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957982; x=1797562782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6afGzz/r5ShncZ27ZZncvlHRNZ2odCo6ZeGVGWNtKn8=;
        b=ppPcma/bO1BvnFOMDm2Lxbnr6Ql3PMNwKEtNaEo2OJ016t/D2PVgxZCVOmZOOf1ZLB
         2g+0tJvor0fDpdsabb+BvMB9737zpTjzN44Ahw3etm8sRi7waaGHwiY3Ejt7MwkTl01d
         SEvF/IQ0aQkmyv6YEmB5TgZMUAG7ywDXuRz5aLa39Q6FDyxCzv2PVv5RZSZVpFkOtham
         2QxPzbWY9FcO0mFz/r6CyJOY9HTIG55YP/BwALNtLr+ezpv0DIzXVRWNaRyfgTJd6llk
         0GQcraqtjuh1FDJI5xtMJK84/CRo+29sCn0++RsOiin7Sg91gdKFiU4Kft/rQj5do9jR
         GQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957982; x=1797562782;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6afGzz/r5ShncZ27ZZncvlHRNZ2odCo6ZeGVGWNtKn8=;
        b=VGrX+oQHUCEh1Bv3udh3jxXslx6N2vMtAJeKzgTM2SbkO8YQZhq/HNNVJpj87pPjtD
         rIcKwLUeWXOLaeuTTl7WslAQQqzcIf4NEhaO2vwd3umZMYGFYqzBTcVv9CBSj5Lgsubv
         AulZyW3sooyaNfk3zp3uZ1of3APVErKyvCmv8NdX2TQ4z5B453HGTUI0RAjIVB7HKjq5
         IvAID++aw+TJ2hE4QraVC9Rx1rMLjhwObK7oXbUix/UVaxJwZ1awy1BzMKBacc4muK6B
         lq4vV/ssCRT8TnzaOQzRPwOeanZmdQnfV1llvjVSrd1lh3qYH0xpPClJhYII4wocu7As
         tahw==
X-Forwarded-Encrypted: i=1; AL+hErG/6na2hn8V+rXRJnLi/VFwXKFLCoprabpw1aZt4+Pz9ypW8Z4jExA9o+pUr7gVNDfWo5lR1KvV5W5Cw/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLYAC0bsHTGGej1hZIAe6X3nii6d1dQt4/XGSrk+cgjjPy2hZ/
	nthgMq8JBfoesVmFGevava5ajX7Y+lsoaAByw8ETTCsi0aW4x/YGWL6j
X-Gm-Gg: AZFdTZeEwTyNwl3e4jTFSpchY00tBuGRiG4IzYjYydoqJAI6vCIFPKEfsNktmvZveS5
	5atqknPmqwe78svaR0MxX1WjQaH11Ez67rJYOS5BK5GJCcclHAl7iOwxWZMpLC0SfkJTcwuOZmo
	v8y1KrSyL2wznLQcbs52y7f+fJrsDJNRTu1x6wTpojhINOgxhxZX1ZuwOrKZ6BT9vHIUT5zjkva
	3B15MpQcTySMxVGedRgU/6OpZRlnMVfTkRhWkqLAYMGAfmgTm+jQPQXGOP0jkFiRgi2s2VPYgFY
	3BT9vbn1i69WryvYi0vD8y4iTFBK1NSbaHDmgDTbAwSdv8WiqVF/78keJG3TFxfqYMbMuYqYd5c
	RQP7kwqrkG6ziM/k8ERr7CVL+pjMaeAb+r5HpFLBLauFpkAPqkalVmtPSp3O9MxNLbItTecIaKJ
	ZuzptpHsyWk7wrx/KgCanj3y7n2Z0qgGSUvT91t+z7KETicdHjPBXZi39Xgo0M1+SxBYy7bp4Vo
	mp1CrWGGNENIlgIZyTBCU5prSudP6PjN5j6rTYv0/uo2vAxAxs3d/5EM6CO12KTWWiAQmp6+zh4
	sOVTXFT8vtXF8H9eqMT8c+/l1GoToyJEhzjvY+F5da85VmH4SzsP50Biied+lC4FsIeh1amw1jH
	sY0xVGDM=
X-Received: by 2002:a17:907:7852:b0:c55:9192:ebc9 with SMTP id a640c23a62f3a-c55d1075981mr68805566b.3.1796957981888;
        Thu, 10 Dec 2026 18:59:41 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:41 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 14/44] HID: pidff: Clean up special_field searching logic
Date: Fri, 11 Dec 2026 03:58:47 +0100
Message-ID: <20261211025917.2662277-15-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were a lot of operations in the same place, making it hard to know
what's actually happening, and what's important in a given step.

Move usage_page and usage merge outside the loop. We only have to do
this once to compare the values + it's now easier to understand, that
we're always checking for this one, exact value.

Reverse the logic for enforce_min. Deciding based on reversed value was
very hard to follow, and required keeping in mind more context, than
necessary.

Keys are int in find_special_keys, make sure that the received value is
an actual HID index.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index abb46488ad90..a642744cc3e6 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1215,16 +1215,23 @@ static struct hid_field *pidff_find_special_field(struct hid_report *report,
 		return NULL;
 	}
 
-	for (int i = 0; i < report->maxfield; i++) {
-		if (report->field[i]->logical == (HID_UP_PID | usage) &&
-		    report->field[i]->report_count > 0) {
-			if (!enforce_min ||
-			    report->field[i]->logical_minimum == 1)
-				return report->field[i];
+	uint sought = HID_UP_PID | usage;
 
+	for (int i = 0; i < report->maxfield; i++) {
+		struct hid_field *field = report->field[i];
+
+		if (field->logical != sought)
+			continue;
+
+		if (field->report_count < 1)
+			continue;
+
+		if (enforce_min && field->logical_minimum != 1) {
 			pr_err("logical_minimum is not 1 as it should be\n");
 			return NULL;
 		}
+
+		return field;
 	}
 	return NULL;
 }
@@ -1234,7 +1241,7 @@ static struct hid_field *pidff_find_special_field(struct hid_report *report,
  */
 static int pidff_find_special_keys(int *keys, struct hid_field *fld,
 				   const u8 *usagetable, int count,
-				   unsigned int usage_page)
+				   uint usage_page)
 {
 	int found = 0;
 
@@ -1243,7 +1250,7 @@ static int pidff_find_special_keys(int *keys, struct hid_field *fld,
 
 	for (int i = 0; i < count; i++) {
 		keys[i] = pidff_find_usage(fld, usage_page | usagetable[i]) + 1;
-		if (keys[i])
+		if (keys[i] > 0)
 			found++;
 	}
 	return found;
-- 
2.56.1

