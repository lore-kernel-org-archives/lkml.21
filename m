Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044519;
	b=BWmpfC4ldanBuUfh4Wv61N37cYB/xK6ABIbZw0oHWNTkj4MasGj+vUODQZzI8f5vQlTi
	 1sURUYLVlttuU8ktK5O7GB+zg3cnsv4XYu9QbH3T6muyvAD7zv7jcb4m52+omnsVNDaI7
	 0WQk+n/7bnZ0DeflQe1ydSI1qigfiimS18QK1JfS3cZVQM+cCjP7BqWWCeg8jZT6latl8
	 oxv38QLdkeWR2fcvfHPE2pbx/U6OsPUXPs9aPpKx/gcKScxa89BaR7SqRnAs+X7kj5JE3
	 OnhydrxXy2m6JX4TIRDbkBJ7xUCuoAu547iet3V2h35lLoizkRzRSNrnvS0WlVZRuPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044519;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vvz4ai/vWqTzWRR7OW4nlwoT8H7aTsj9aXCoMAKQGYo=;
	b=ZHcoznTJfSU4M0fEQvvMRySbhA1/M1c4NAJSBR26QCT2gTcNX94fZ1tjq4qa/vlMx8rj
	 xJqmH0ozCqTQVpRHWaiA2tWovGx9qSANjGNqjg52ksXSHCkCsxXxTW6vwfolu+92wejaW
	 v1mxWYm/HXWIiPtB15jMKmlzSfM0RsvmhlM+m5XrYgaE0BACcEWIbUIJsL2cE3v1bjQrp
	 IMNA66T7oW1ludmw1dAB1PmVnaA0KT13H1zbPfcX8uxKr/2fwg/ieuh+zOx4GlrYYA2s0
	 D2ZxUZ24Mx2TLWoyn2CzJgS+Qb2YwlrzTQNAWjj/sLZjHzP8T469tEdlQJzzot56GgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fsE8cZfY;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0EA606A325;
	Mon, 30 Nov 2026 13:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0EA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fsE8cZfY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vv
	z4ai/vWqTzWRR7OW4nlwoT8H7aTsj9aXCoMAKQGYo=; b=fsE8cZfYpJhjoqmlqp
	SK/RpF5tiZndGEFJdQOHeupH80jbLVs7VYyE4fbDOwUHNsaXA98oHruATgIM29LL
	WYrmvjAnPoG+cxNXyALymsfVKYSy/o9UP0Sy9huw3ygaa1e/iiF3L+UVed0JTaR1
	+33Qzs868I/l9JEPdthYRqcZI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDXP5Dgdg1rT1J7IA--.58531S2;
	Mon, 30 Nov 2026 21:15:13 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: jassisinghbrar@gmail.com
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] mailbox: qcom-apcs-ipc: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:15:10 +0800
Message-ID: <20261130131510.81257-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PCgvCgDXP5Dgdg1rT1J7IA--.58531S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrurykXw1xCw4fKrW7ur15Jwb_yoW8JF1DpF
	42g348Arn7tayfArsFy397uFyUJ3sagFW5Cwn3tw4q9r98AFya9w4qqayjg34kJr4kGry2
	qa4kKw1DJa1DAwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUjii-UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QHzvGsNduHabgAA3m

qcom-apcs-ipc-mailbox.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but QCOM_APCS_IPC does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: c6a8b171ca8e ("mailbox: qcom: Convert APCS IPC driver to use regmap")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/mailbox/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index ab86976..259575f 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -224,6 +224,7 @@ config MCHP_SBI_IPC_MBOX
 config QCOM_APCS_IPC
 	tristate "Qualcomm APCS IPC driver"
 	depends on ARCH_QCOM || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  Say y here to enable support for the APCS IPC mailbox driver,
 	  providing an interface for invoking the inter-process communication

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

