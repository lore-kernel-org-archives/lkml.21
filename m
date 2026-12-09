Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830295;
	b=IQ8OgicjO25TxbkdOmqYQeYCXrkXp5/yd5gq0JEsp3W8mOaf6e+JVKbVQPmrgjac7GXw
	 JDPn06PPXtctQqkydwLrCywb7Cl+Kf51A7K9WGUGHSMdSLnPXXpAvjtrO+Vf1Wb8ig9rN
	 cryf5o3v82rI6qkKU+aQjRemwG174cWGcIF9CCcoFXnkj17Kda/8fmWaLpCYzdvDQZIDF
	 vhRAe1rJ+aPujPE5bK/FibPO2PlcOVmJW2Bp3CO3pb7ITX/O0UQLUm/i34d8g3GJfVKj2
	 IF/pcKCzYPv1baWBeDUzByzQNYHNSMRrPum8S5JKpoThRWBzS0IQmSDzFim/QUFoEMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830295;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=itZ0pe/m4HeJn+Y/LgMl9DvQ227/a+RHIuChjNrtghE=;
	b=NYnhP4Jz/I0jLeBdnTD3smjqX7PrFzyKY+1dTk37vnG+YXV5Wn3O1Qc2k71b9Hc2h/Y5
	 vuaQOwzcuOazT8U/UDIPsLE2U+FJpP5W2AkFD0IBjYUKySwLLaxdcTmA3mxg4vbwBfOv5
	 lymb8U+2vvBxtDlmT3rO4CGkhcsKLMis0Dit3lwUq85YBE6leSfWgwAx2CZBJur3O7Exc
	 dOwF7dHlwXqhRL3Fn4MczATWEDubUtM9notg2LRMvWQq/2/yZpzrCm45xfVTDOBxh0R+Z
	 gg4Guuow5U+VYkL+ikaQLP3lHYPsHHvhAFd+c6mSrwuZpwMilkclpqaD4CRxlIJM8zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gUZFqkck;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F3D606A6A2
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F3D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gUZFqkck
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6752D4E4192F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3A450601DE;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9B01F11ED1BB7;
	Wed, 09 Dec 2026 16:31:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796830292; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=itZ0pe/m4HeJn+Y/LgMl9DvQ227/a+RHIuChjNrtghE=;
	b=gUZFqkckLH+ICWMW4MgXoFnYtU8j5xDzGbCR691Cp0xRjV5EO5dU9AycEbPUdK/tKXwSgN
	Ntzp4ui3JXV4ztj+oTsUIE4iTucLdQaJGrtxmbSe0jXnr3Jc8qbTNXH+8spuJBNIKWRE9S
	ONEdEEbTA1WTa0aFOx0NcvP+wYE93PKmUU5u3+6p/71nzuDYr95hAzwxcUcW/oJns/MF7k
	wVXB4HHr4rlO5K80YRJNXzfbW/65zYrQ0eMPN7cPFFh3LvDPAkaQ7O9LyvEYFtdPNGMtOH
	sP3dZVlQqUPjKHEQ3dQMkrZG6UwXOYyObJsHsOt2FBwcVN2Cf4J4FDJ9ypLpQQ==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Subject: [PATCH 0/2] reset: add Metanoia MT2824 reset controller support
Date: Wed, 09 Dec 2026 16:28:49 +0100
Message-Id: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIALFzGWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ0NL3dwSIwsjE92i1OLUEt0kSyNDU4tEY2NjEwMloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loASnRbdnAAAAA=
X-Change-ID: 20261119-mt2824-reset-b92158a33340
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

This series adds support for the RST block found in the Metanoia MT2824
SoC. The block provides two functions: a system reset request, used to
reboot the SoC, and the individual reset lines of the internal
controllers.

A previous version of these patches was posted as part of a larger
series introducing support for the MT2824 as a whole [1]. Following
review, it is now split per subsystem to keep each series focused and to
avoid the large CC list. In that previous version the two reset
functions were described as separate nodes; they are now described as a
single reset controller covering the whole RST block, matching the
hardware, and the separate "metanoia,mt2824-reboot" binding is dropped.

This series uses the "metanoia" vendor prefix and references ARCH_METANOIA,
both added by the upcoming SoC DTS series. A branch with the series is
available at [2].

This series is based on v7.4-rc1.

[1]: https://lore.kernel.org/all/20261106-mt2824-v1-0-86087eaf5af4@bootlin.com/
[2]: https://gitlab.com/metanoia-comm/mosart/public/linux/-/tree/b4/mt2824-reset

Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
Benoît Monin (2):
      dt-bindings: reset: add Metanoia MT2824
      reset: simple: add Metanoia MT2824 support

 .../bindings/reset/metanoia,mt2824-reset.yaml      | 40 ++++++++++++++++++++++
 drivers/reset/Kconfig                              |  2 +-
 drivers/reset/reset-simple.c                       |  7 ++++
 3 files changed, 48 insertions(+), 1 deletion(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261119-mt2824-reset-b92158a33340

Best regards,
--  
Benoît Monin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

