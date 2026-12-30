Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619969;
	b=WLpsbw2vOXz5TJ5jhiMaaX5JAAKgU/gbnoR9yfyk1zqxPTw2LMIZCcARxystr1eF6VNl
	 AeaKN1Ji9eIGfgj33P5GKvpJ+X9THjqDL8URHy1rXcRaiQJtZ5xkICeItZmYlGjMT6hzV
	 PkKbhmDu/zA4riAv9/Km4sihSFJ8OKveLrx0NDulz8zMvOoYhCcZ9Kr+1lQtITGR6K2Sb
	 G7Ig2WjAwlVDJj85TSrCtCgWVU8xeoigPHFxhiDP029L8yLGa070APsBvrxS2pbYKYaH3
	 rxFwfJew1TZwV99wdJM6thNBwMOhPsD+lC6yi1N9AWi7qh+4MHnhq7LdVBfa+7InHbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JXfAxBzEjyTn/EYVTpRTI2L/Dp/H3kZ0plL9rcCLq8U=;
	b=os5R1FEQDtGXdufoe8o6X+uNyv6jiONZX+4GYKxJ3WLxL3y9rhMOh1jyL9ry4ypXu4ui
	 N3GivtqZisPgjULEyjpxvwzNwMKbkqKmplvNfbYXDVWI2MvcUBN86qSpmSpdaELqp592W
	 UNQaiRgnL3qiE+Qqe49iut25/JPaKhEb9SkXpQckI9vGFPsBSnLZBXB6EZ8az2EXIrn1w
	 wv93hTe28eWC3tQ8gdxgHhWMtfk2D2TO3uwAnwZ0pBXTFgklGyyNxpYliRxOuxglaGvWp
	 BMOM1Si2OsRO0TejvgtIRWoN1fqiMJw9tKBi/miZJAaYFtGqscht+flkVI7kX0DwTkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CK5QFKQ3;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B502C606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B502C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CK5QFKQ3
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so13125311eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619968; x=1799224768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JXfAxBzEjyTn/EYVTpRTI2L/Dp/H3kZ0plL9rcCLq8U=;
        b=CK5QFKQ3EslHiQPJrAcfBUhGfPXeWwVhAMxgPdRA7nbz4W+JQP0qxB7LaG1v3vAGoM
         4Dbxisf5ZaHmhwDbf7pw8QvKGFRJqJJ99RzmKD/Bux97HiQPQ3OqHO3c3yQqwujuvd7w
         H1nbiJsJ99N9PrWL0agxoPQ2cXstJxhyqUCweqXO67fwZ0LKYY2Ts8tYVQ7QYkixMMNR
         oigQBXH9LQxyPHYkfQp/cXsEvW/CVsFNWo76KugTIylaAmid1yHMRnYzpVbJObTg1igU
         l+JsJy9gbpv1fifSB0mb2NFdAfc23Mwrrn/YCP4kP4SEJ5wTqNHpzayVjowLSn5xxo4R
         BI9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619968; x=1799224768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXfAxBzEjyTn/EYVTpRTI2L/Dp/H3kZ0plL9rcCLq8U=;
        b=FQXbIrGWD0dCZQvkXerMl3l+QqoZwjiEX51gp57tpMNFBapCDpilP0SDf++B+g/Imm
         d+KcNQBc0BCcwhbP9TOpv7ycTyeUNZEE/nYPeThwPwSMXGDDGRYHRD8/0UGCRR9YySyq
         reJ++BMRIRxH5fxSGEEwkGJ5pm9NqlBUZnQ4jhFyd1VE4dyeVAB45ybGcyx8wyXGJ9jT
         hfZa3FV9JnJUqR95Cf12B5RV2F8QOxBPta1Yf9TXnGgEeeUjYJVDnH6xctc20XCXvkBk
         zxxlbSJzcNC/68nIA3kWzsZyUJAGr8CsNQs3/nG0Y7LqY6654VK9Vegyrn/AVen6OM5F
         DPgg==
X-Forwarded-Encrypted: i=1; AL+hErGti8RnexEEyo8ewYL5ki4OkZnL/sU4aaK7BavNN1caTV/yZ/m+SqeE+3TuHTKLg+3F8/d/wt6WEp12XT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOG1DXForzFXLuAE45Jrb7McU3K2v5eHnYPC3WLtQfLH93CpHv
	Ylr+dDJ1sk33WZhiqgGwGX49WoFldhA6tU1OKyMa32nSx+gfFGYRf3TK
X-Gm-Gg: AZFdTZe6xfMorvtxUbnTAajOi5oN1NB0NRLtYad20/zTFkV0LgAAgqdipbK3vZZiwTQ
	5r7vXL2I3k6sOQoSYGSBz15TSr9oFQCbxGBzK+D5LV79opaY1zYvbkWH6SLsdLB3DfI0OIt9n91
	mIXhx8EEUlauaIC1D8qWsXrtgjzvrXDvdP5CFfJOF60M1b0tb/t53LJnRphvpCVlkOQbGKUo8pm
	Lf6mZwu4/UlptT5JmsEFKefunX5u/fJAY5tPKJmkcJhKsUDnfHh420jbbt7+kFLSToL1cZZh8jb
	m/viKuhCftD0uP++2eD1HxbsWjuuqIe6S7uEUcsfrlFH1IKvXFH8M/kPu1lgdBpYREL6J8UHxDd
	hdWtU6nu3WU60wgTkzVkuftnCrfG4/acj0jLjEbM/M3PrmGMghnT6J9UVHdVrCfYGnUw7w5Zz/2
	z6joBu9QJltDKqZFwk5qG2WeIydQMVCnpQHW3U+zi+NGagsjc0irjMIDYGjLzlX4pbIYRNBwK1y
	4cjGimhrR/04sKH2+7PtTfr/04Vv6NzFSpqJM+H0LPjF9b5Z8qN8QhGZhTTN3mTMDI9Zkaw6PPE
	PABTtC4VwECWb70QwP24GW+eOgd//RBvuvIgicOK+AQxngIHXTEDqiKgH1Uc+8Xa9Q0EQ2G71yj
	7Ma2aQPx3TdIC
X-Received: by 2002:a05:701a:699f:20b0:1b2:4e79:bfb0 with SMTP id a92af1059eb24-1c9b8c28015mr23948822c88.23.1798619967569;
        Wed, 30 Dec 2026 00:39:27 -0800 (PST)
Received: from localhost.localdomain ([2804:1254:20a2:ce00:bd5a:6c4c:6f66:e616])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm95870786c88.13.2026.12.30.00.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:39:27 -0800 (PST)
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Gama <operatingsystemsdepression@gmail.com>
Subject: [PATCH] PCI: Limit Intel SCH EHCI config space accesses
Date: Wed, 30 Dec 2026 05:38:59 -0300
Message-ID: <20261230083900.32306-1-operatingsystemsdepression@gmail.com>
X-Mailer: git-send-email 2.47.3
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

It's 2026 and this damn erratum is still causing system hangs.

Intel SCH erratum 19 states that accessing PCI config space at
0xc0-0xcf, 0xdc-0xdf or 0xf0-0xf3 while EHCI is processing its
schedule may hang the controller or the entire system.

Both D1 and D2 are affected. Intel's resolution: No Fix......

Limit cfg_size to 0xc0 for 8086:8117 so userspace cannot access
these registers through sysfs or /proc/bus/pci.

The PCI PM, debug and EHCI legacy support capabilities are below
0xc0, as documented in 319537-003US, table 35.

Raw PCI config accesses are not covered by this workaround.

Link: https://dtsheet.com/doc/871924/intel-82us15w
Signed-off-by: Gabriel Gama <operatingsystemsdepression@gmail.com>
---

Sending this patch will make my nightmares stop.

--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -560,6 +560,17 @@
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_IBM,	PCI_DEVICE_ID_IBM_CITRINE,	quirk_citrine);
 
 /*
+ * Intel SCH erratum 19: accessing config space at 0xc0-0xcf, 0xdc-0xdf
+ * or 0xf0-0xf3 while the EHCI schedule is active may hang the controller.
+ * Limit config space accesses from userspace to below these registers.
+ */
+static void quirk_intel_sch_ehci(struct pci_dev *dev)
+{
+	dev->cfg_size = 0xc0;
+}
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x8117, quirk_intel_sch_ehci);
+
+/*
  * This chip can cause bus lockups if config addresses above 0x600
  * are read or written.
  */
