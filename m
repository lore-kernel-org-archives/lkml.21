Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756900;
	b=jI5SVqpCZ6AvCgBExD4L9iUYlPILGptnqoz5jWcJz2hdl+tVbhRV1O+F9f0bSAannnal
	 uda5Yau4Wf1Whh24p7tJFisDEwURTAhORekid+jnpKhamT2thgIbE7nmKSOO7DowcJlRW
	 RUFyJgY2MrlgjKeTXB3v2+eyrHu5rKdr7wucscYCIYEBXR2d/N90aAeSIPWOyKTHRTftu
	 UUecyVCPZeMzv5Bs1bmrS3yp/dda6BxdJKBAZA7dpzUvBSKN/5GhDNIMYaZELvu27eaOg
	 /sOuvroISNyvzfQSkioyZwXj2A/UdCFhYXCI+/lFLrkAox510RJb8o1AAIi/W/uhYHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756900;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=v14ZkBgNDGFewEYvx3g3zQ38ei3y1s8Fh8ITms6ucuE=;
	b=q2Xv9x9HBlXyZRMV1XepIdRJzm+1yhLBUiIBOvYJXEs0wWV71MabEUDSxVkk/C1FumWp
	 L2BMKv+FE0T7X4aT+rhrwBBzqf7sim4KF16y7JIJ8LCFOUs1advl0E80hFrLfmvCVwLA/
	 tp8zdvM+D6BS3SP8o0b8lIAQR1kzBQqeVDqAdq658117W3rpDJxXkj2icPjYZtaS0nlBn
	 2bIB2+qEUFKuNSc2ik/Erwl8gOMlWOZSCTpNxewDZhBRf0/L4da4JzDTiRrzEPEgl/mwI
	 8VODoobO2q8WW/DW1dq4h6/pLPmN5w9bvdhWgwAVJDhEs1vaPsnVOzrrx4LotESxbFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jeD0DHvH;
	arc=none smtp.remote-ip=95.215.58.14
Received: from mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41995606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41995606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jeD0DHvH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=61uwnEQPnJRGAq82hfCNEljE6MZ8Jw821znGxaRmEM0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756897; v=1; x=1797361697;
 b=jeD0DHvHWuwrXb7lLDtymck+glIkb8Ahop87yzgE9TbkW7ZYRvAFX5V/1eJdfhIJJbAf8kZ3
 t4DSS1P+nGwasN4iBH4Ex+QjP5VaA/0LrEo1RSpti0OjB8+LL7gI7yKxx15JWHG41+HYTzUEnsN
 CLJSGZel9X5lgGbskn/Drt/s=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa630ddbdb04dff6;
	Tue, 08 Dec 2026 19:08:17 +0000
X-Mizu-Trace-ID: aa630ddbdb04dff6
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Subject: [PATCH 0/3] riscv: canaan: add GPIO support for the K230
Date: Wed, 09 Dec 2026 03:07:37 +0800
Message-Id: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAHlVGGsC/y2NwQ6CMBBEf6XZs2ugkEr4FcOhlC2sBgptIUbCv
 1vF45vMvNkhkGcKUIsdPG0c2E0J8osAM+ipJ+QuMchMqlxmFb5pWFOOT1lk2JbYz+xQdVZVpS6
 skhbSdPZk+fXT3puTw9o+yMSv69/wtKzpL541aHUgNG4cOdZiu11L9EZCcxwfek9ddKQAAAA=
X-Change-ID: 20261208-zehuang-k230-b4-gpio-6df684a3f62f
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756879; l=1042;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=61uwnEQPnJRGAq82hfCNEljE6MZ8Jw821znGxaRmEM0=;
 b=wQ3G5noY8YMADHdVyrLlBR65jydr2yUSkbdvjqFuWxFMYVASf3LS2YbV7KN857UXc2jh5pIpj
 3kC5CBpV7FzCsXsYcUpm+Jt8L+RVVD6fuTp9NwX7B81LYmn1MdY3cBT
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 has two Synopsys DesignWare APB GPIO controllers with 32 lines
each and a dedicated PLIC interrupt per line. Describe both controllers
in the SoC device tree and use gpio-ranges to map the GPIO lines to
their pads. Switch each pad to GPIO mode when a consumer requests the
line. Enable both controllers in the CanMV-K230 board device tree.

Tested on a CanMV-K230 with libgpiod.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
Ze Huang (3):
      pinctrl: k230: Select GPIO mode when a line is requested
      riscv: dts: canaan: add GPIO controllers for K230
      riscv: dts: canaan: Enable gpio for CanMV-K230 board

 arch/riscv/boot/dts/canaan/k230-canmv.dts |   8 +++
 arch/riscv/boot/dts/canaan/k230.dtsi      | 110 ++++++++++++++++++++++++++++++
 drivers/pinctrl/pinctrl-k230.c            |  15 ++++
 3 files changed, 133 insertions(+)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261208-zehuang-k230-b4-gpio-6df684a3f62f

Best regards,
--  
Ze Huang <huang.ze@linux.dev>

