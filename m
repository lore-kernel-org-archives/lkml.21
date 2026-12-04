Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392534;
	b=ST3nmQYGNGY0e8Y830zGwvJwA4fWdP6XLWX8EeHMIpGdDc1H8simiv+PO3U+8NX/8xJS
	 GW+F9mwl9rHO0WFzrMM7s2CxS1KTyWnOsSiIPTHqstinBGIX80togFEG0vJ8l/gibpUOq
	 Z+2HckvWg8Q56m8BlB7rzGKarp8NfcvBipaA5NBvFevTxIAejaRKBMTJpTShYILOAZYwL
	 uoyYOL0gmYQ75WNma+HqyTzTymJSm+BETpae7R/OnhCEfiNvwxrpzL2egOLPbyd4XwyX+
	 G2i/sf4aUs2p2DrY84Q7xjvdetxdGszQ+OUFRmZU0tGK3a6T9QsAiiUrdU8iQGWT28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J4wZFrCgWfsGyXN1EVdtejCNNxcWZ2ruBAaiBShaGyo=;
	b=tU5jY35IoEjzPCNFX87LmpaLGEEbSShFy0yw1CvFagjNOK8p+RmMzboAzp+vfl0O8Pae
	 vNEFZxJHgbi36IhMcOAjlSZ3IDllWlDynEeeGW5azRc5gIrMDb9n00cPSJCKbBfTF4eEB
	 JDAg4QQu4hH44GNUaO3cI1CmwPDxghGfXSH/Z8yFbI5zRiKT96O1eDzMzMGnnLn8H+Hy8
	 NuEG6YDPtmp4nAFF/Vy19RmyuDbBI33AuVO3RPnzldftwoPldc8fgZUd1TCrXSzDj4Hgj
	 ap6O9aM69FEmZ3yq50Qs6RJ9/hV/Enac4/L6Z1S6JRThLkxA9NmqNK5eQ5Oyt1mhhgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvjpcUl1;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8808606A33E
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8808606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvjpcUl1
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so1402816c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392529; x=1796997329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4wZFrCgWfsGyXN1EVdtejCNNxcWZ2ruBAaiBShaGyo=;
        b=XvjpcUl1K9jNISaEFK+Qqsuz/JqjJGjEO1byg8hXOorSgfwP+EPhKTef52CdwF7mL5
         EdIAtkOPDJ7Mxy68A1yu4N/CMrGEb1/euKEV9pNdo/XrrysPd8rp26YYiHZGVD6gHATz
         hkNAggxaNGcUE7qP3xAXh7/+2Kf7tsuxIc06APg3WtoKkh8yPKMkYj3UEWz07lSoPpdh
         oozsdkO17pcumAsLrUWgCyX4pR9GmEWXv48elMd756JoHf9WtRXeZUbEOQKvFl5rIPtr
         1HXENViF9Nbat45D2Iu9RQ2073qS7KCIUIAnr2eXM6I5DQsBzMiX6015D63HTwLXyF5K
         gIlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392529; x=1796997329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4wZFrCgWfsGyXN1EVdtejCNNxcWZ2ruBAaiBShaGyo=;
        b=rjUF3eR71qKhqff5Sbodp6+k5NuRxGgTnejiFIzgWOtMwVvuOwRi3Ci2rM4FuryEsx
         WXM1U642nmgdlKz7ac/+TJtwjbDeCQ+pIeuoDqkTtGyYajg9dBgtnUQoqbXmPtBbE5gL
         hqkrkw22HHPkgpqpVumZlQzol0lWswXkx4d5Mms0A2MPyZOS7S7AS36MwMHMUz/hglcn
         Tne0zEOesus1Z7dA42JwWcKvSP76D2jJ4RzIh0w7eDod4o4XfBf9aXARhUH3DefCR/CN
         e/FVaDdbPHfBGyhKNk3DZZ/ejKg7vTKxIyNqF9I1Qt1u6lsglRJ7bvBSo+ns/MJfFR1E
         WNhw==
X-Forwarded-Encrypted: i=1; AL+hErH3zd65gCR9tfoa3cLltmUB057CRwfTClaD5CAfm7rIogpZ6AcQk0s4RKCTBsXkJtRrZO7XcF34ru4PlRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tXb4KXww4EJCRyxfaPcMsFRvFS5RPi44bCJ7zAu3sSJb/aS23
	pd4IagiJ7M48lwMaSgnPpAgWBo4QBGewmOD32BoL4u7LffYkZTN5qSyx
X-Gm-Gg: AZFdTZdIPc7DFCbbuH9isuRvLw3v6l8wPj0T/Iq6dmuRLXySGGEiQY0Q1kJD7GSx6BI
	+Rzkk5hBrzdoRGqmypyeEaZpnGTz/obMz3CYjgUmmIf1vbiikHhSvZ4encDJnC7LprFlOBeU6bi
	TLcF5r2Cabyvo/pMJ5Zb5isK9bZVBALqF2hWWsoB1ClcUK5iY0ked488/fRn7JelCkIYfXmkRsp
	bdXlLLYUB/XktsNGvjt/ZkoTRaQhPRB4vpxP1PfRINzvfcihmJvCPnAC70wvC8OnTodg4NAOfia
	/ronE5ufCea/TCtY+vg2N3rVDJ3lSNPrRnlEGvZJl6wloKN5CK/bqB6c38UsZZkca49ZPi/yZje
	bLlGCePfh29xw/WpAuuB7qX3NMzsmfW4lAACvLRpxKuz8SQK/juwzs3T9D0Kxe3AS73vNhTrN3U
	Bd2ToiBuoBE+DRnx0Iv1mK1FgICmHIr7LS8+b+NXTaSnRHLQat7KYqaWpd1HjWvx1w86Yfz9ee+
	IYuykXAoTZYj5KPE1dgFCu0j1TOMCmDINE1I/uYXSVmbVchCSwCA1UceD2FvhNqsAqKpdyTPacK
	xjxOib/KqzKe0+mxAHOFv/Fe+1rLNvX0nxqVeyooi5Ku0cqACJmMnZZXIqBfyreDN1qHWya84ip
	jW5ui
X-Received: by 2002:a05:7022:110:b0:1ae:59d6:91d7 with SMTP id a92af1059eb24-1b5d7270c8cmr2607138c88.40.1796392528763;
        Fri, 04 Dec 2026 05:55:28 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:904c:6010:5c68:d210])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm7464534c88.13.2026.12.04.05.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:55:28 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Ian Abbott <abbotti@mev.co.uk>,
	H Hartley Sweeten <hsweeten@visionengravers.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	syzbot+516526e174b85b412d92@syzkaller.appspotmail.com,
	Thanh Nguyen <thanhnguyentuan2007@gmail.com>
Subject: [PATCH] comedi: comedi_parport: reject per-CPU devid IRQs in parport_attach()
Date: Fri,  4 Dec 2026 08:55:19 -0500
Message-ID: <20261204135519.1759-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

parport_attach() accepts a user-supplied IRQ number in the legacy ISA
range 1..15 from COMEDI_DEVCONFIG (it->options[1]) and passes it
directly to request_irq().

Because CONFIG_COMEDI_PARPORT only depends on HAS_IOPORT, it can be
enabled on non-ISA architectures such as RISC-V where virtual IRQ
numbers 1..15 may be mapped to per-CPU interrupts (IRQ_PER_CPU_DEVID).
Calling request_irq() on such an IRQ triggers
WARN_ON(irq_settings_is_per_cpu_devid(desc)) in request_threaded_irq()
and returns -EINVAL.

Skip requesting the interrupt when irq_is_percpu_devid() is true, so
the device still attaches without interrupt support as it does when
request_irq() fails.

Reported-by: syzbot+516526e174b85b412d92@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=516526e174b85b412d92
Fixes: 241ab6ad7108 ("Staging: comedi: add comedi_parport driver")
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
 drivers/comedi/drivers/comedi_parport.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/comedi/drivers/comedi_parport.c b/drivers/comedi/drivers/comedi_parport.c
index 94284ff15..fe444cb6f 100644
--- a/drivers/comedi/drivers/comedi_parport.c
+++ b/drivers/comedi/drivers/comedi_parport.c
@@ -57,6 +57,7 @@
 
 #include <linux/module.h>
 #include <linux/interrupt.h>
+#include <linux/irq.h>
 #include <linux/comedi/comedidev.h>
 
 /*
@@ -244,7 +245,8 @@ static int parport_attach(struct comedi_device *dev,
 	outb(0, dev->iobase + PARPORT_CTRL_REG);
 
 	/* only ISA interrupts are valid on a parallel port */
-	if (it->options[1] >= 1 && it->options[1] <= 15) {
+	if (it->options[1] >= 1 && it->options[1] <= 15 &&
+	    !irq_is_percpu_devid(it->options[1])) {
 		ret = request_irq(it->options[1], parport_interrupt, 0,
 				  dev->board_name, dev);
 		if (ret == 0)
-- 
2.56.1

