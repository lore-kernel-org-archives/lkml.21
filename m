Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161674;
	b=rSOyAypw2DoRj1tCbKV6vHV1Jo+d+XzZlBAdbiQG4BHtbzDt5/l1nrZnb06RDn8ezRE0
	 GLf7lXIMuH0lKPofbLHmZA+gvME9SvHtB8KpQAxKqazy5tJWIk88G6/15L7lR3ivyG5go
	 aphbTSQyrX0BAD2uVoBi/UnI0CpRvGOoQYk/evWZMQ/gdah8St4Oidbs0VBcuRKiTh0rD
	 CndkMYEXA+WuPvzlEb03E1eBwGG+qTobYiTpSvrbAbDJ36WosTX4/1N9ObiQgOLdZoZct
	 uah69GrRxeZ79JHgr20NDjfTIbPDilYXwKp6URIFuC4MqZWQVKVw6fylBymG8WBmPIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
	b=aApMTTaxjTM1Xl/Nb8nZDCCIQuCqEqRJ3kNpMkyUAnCM/lC+5fllumSgUSTyUg4m7IZL
	 iTNp3f6zvx4kpWm0tfhDkfxGdqUBOIg+2I3JRexZf/Q9VHFaJjLhBJsksHL0iBCD2Emyq
	 lZhd4Nssyza62qBAaxkX2tCPE7gnXlImvY29M9aWIBk8XjMSHZ2y2iJGc0/Iv2W173HlH
	 nxrQenkn+WNkeUgMzbqXzhwRgEvnjfjPbbZn2yWffJIc5y1K6FBx+ky8reetj9AsqiNKH
	 O9NLcYL18VACMTpjhDKAej5wOyurFPtm+jaHMhFTZLZsMVqsOj6N4aezr20jSNzYGcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJaN5T38;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2765E60A3801
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2765E60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJaN5T38
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so392206666b.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=qJaN5T3898fhLaxUQNZhONMRazlww699UppHTxCIZtwqeNNILcYIawDy0pPyJ7eVRX
         dSIC/RJkOv+khlY5UxIr4eO5Lwh8V5OW/81uDRbH/SkFfpIw6yL+5PDda1gbRbRntSSC
         poOofZod/zrxvyIqYEgtMetv2uOL57Iluvv3yRcjXinW2Y9jsfUhpuDryl0/s9YnTyho
         UnmBNoNkOUVZ6JdoHuiWHE21UCWvV5hrA3aWAMQCYA0Wp1yQuA1xjLqsOtYOIPYA/8+T
         rIPMyEW30t2NWv+CN9fKBxcB8ZBz2Sk/e9Vfmgo2As90hs/LlFheP+zKbVvWfL3OFjHk
         cAog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=tPhNSqm0SXK4srp/UWw/os8EMvJrM4HEA+SYPTMKDFvFiwr6s3x4izhDnwnX86Yu+p
         ozJ5XgnZEBx587OGevVLhcFWp+4An9ssKS/VS99aVSn2cOY0W7nJYg7Of1DNF464+94e
         utd78xYKIjfS7kdsCV0+d5AWHDqucwuLeWkIomY006jt1DMlfupomgz+ufESZn6KrTTR
         85vngEJ9ZrsJ0k/b1jOeL+bsw9h0j0x10WEhuoZOCcb94tQb3Az8wPciV8Cj/+0Oiojl
         JVvHM5k0HM4VIHls1kdp2pm0oNSbpWpHZW7E9z1+PbFQxFzznWrd7QAtTa1jISRiwfp+
         cP5Q==
X-Forwarded-Encrypted: i=1; AL+hErEHaoxakqFEHqCW8aqsVyEyNGF2Kbw0c0hJ3R2YFi9V/+f8ez0+yeaud4lvaO+401QYJPjXGsvHGii1m4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi2TT7gC1pMYW8z6njst4Rx5fus4sJ4z8Jev44jotjStGPZVWg
	9ur/9Q40WywZmGGSLMevN3eXKCFwH4XXIeGlwEQWalWYRL4umvkQE2JW
X-Gm-Gg: AZFdTZfzVly9D5gmvr4hvhrFRwk5pp8mFwRN43SmKO1tcPHjroUMtMcDx+FHCnIXGk/
	LFjqVzb5cAV6pLMOKM0jjtKr0zHhvl4kvWb2PWBcH8p5Q9wN/NpQUVx5Gth8vTWl7wpxZn1xvU0
	xLWElrU7NXIs6X7rNsJNMcxymW0JiiSyw4pC+CbYgyC+Yd9ZtLqF9o+4ubQ3SfCPSOqViseEejN
	9dMG8xYcQko+PEpXiTK7/MaIUUFcQKMoFVuA/xX5JWCtH5b/rj+ijTCPNtix/5RAkV86B8sW9Fj
	fscAjkDezcd9RiuKf0T60KfF5gWKotvSeLUl0VtyjANE2nl2bfRx2WIzCK2k7Z5BHb0wBHE5SPb
	SehfiD2ZSnPqYxzf/pI/g8uDFRdCDJwwAgglXGr9InTQyJLf1ChWAbiaKMcAD7J70w+IpgJSP7o
	KyPF1LYkEc4Ds3/wHtpXoLSLPGwaH9lOameHevhRox7DXfb9gA0JsWDzJaZqd1OcWjY5OqyNksl
	bAPFKZNwe1Wx5eaZUO7CAwN7kFmaAhIji495bEFYjVf2L47/EVGe1Clpe8Yw3WbMbxF1KL1W4Ds
	j6QVGXgH8KqJf5tQH08SV68lyQ==
X-Received: by 2002:a17:907:944c:b0:c55:8c17:379f with SMTP id a640c23a62f3a-c55ed956a3amr211557766b.2.1797161672482;
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm57297766b.47.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 09/25] bcma: scan: Skip cores with slave port at address 0
Date: Sun, 13 Dec 2026 12:33:44 +0100
Message-ID: <20261213113411.2139181-10-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus core 0x090 (UBUS bridge) has slave port 0 at
address 0 with size 0x84000000. This is the path into the SoC address
space, not a register block, and no bridge descriptor follows. bcma
stopped the whole scan with -EILSEQ there. Skip such a core instead.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index f764e7d1c573..7c4dbac4206d 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -393,10 +393,20 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 	 */
 	tmp = bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
 	if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+		bool zero = tmp == 0;
+
 		/* Try again to see if it is a bridge */
 		tmp = bcma_erom_get_addr_desc(bus, eromptr,
 					      SCAN_ADDR_TYPE_BRIDGE, 0);
 		if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+			/*
+			 * A slave port at address 0 is not a register
+			 * block (e.g. the BCM47622 UBUS bridge), skip it.
+			 */
+			if (zero) {
+				bcma_erom_skip_component(bus, eromptr);
+				return -ENXIO;
+			}
 			return -EILSEQ;
 		} else {
 			bcma_info(bus, "Bridge found\n");
-- 
2.56.1

