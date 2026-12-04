Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369858;
	b=fp/6qdw+ChyZPEYc9APTRxJ/gsH4MzIBBl5qJDD+MQW+Wo4TH2cN0UtkZMCB+MWxEUtu
	 Zyta/VGPCK0Kqqt9o8uOMgKZzFcwFulNSb8DQwu1sANmfbRhtXAtKxzCDNDFtRTVIqHMP
	 9jjpLmBKAsiDsGk/CwLN3bvljnJBmp35C1PiYlp82clRvZE//mQqBc18dSWEJ6a51tQcM
	 GGVma0X3N7x3m+ErfrqHCf9Q/7OUCEn4H1gkGDLf16efq4p70cvxlClcx/lojK4BkFOZz
	 9/evVbFVfrKR9KfQNIr4MjdPpGQCU9KuI03YRrOviVtQ2Vhrtrg8zeNmYlwTD3fIpvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369858;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6kkwrWHV1a9fm2mknJv/WVGgJw9dKuw2A0T8h6A/q1s=;
	b=vx/Ln4EefLnSc+9zusokEvehoYG8nchgm9W0ZCSL6/oxoGpDHvSssyS0qf08UdCKDrrs
	 t+NgcuBdPBqknnqSIQtafFkooWCV++LETtK2u9Baw2OFPnTXN0TBy3eorNWHOtxKneavo
	 mnZGYlq+ZHvgPu4x/9QVDJUCrogvtF6eGZZ5qpd/SeR1Cam1uY0p6mJ3t2t67A18A//CX
	 3CCjNM8+nqLTAAZ0qi0K1rRxw6DhFVL2z2fFey0m46s9P2Pv2VTyLotYKIhT3Y/JC1x9N
	 DFsqwQOZ0VV45QYnhnwgCWehQv9pc5Qmbhz8IKFsGkgdQJOc0C4LHmi/xapVIgAeW/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zRY3t+Js;
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E31606A322;
	Fri,  4 Dec 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zRY3t+Js
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796369847; bh=6kkwrWHV1a9fm2mknJv/WVGgJw9dKuw2A0T8h6A/q1s=;
	h=From:To:Cc:Subject:Date;
	b=zRY3t+JsRnHz9BB/jDQMiQe3QsyUs7PUDnnFNOXjWskDWlnQw0/2VzKNN2mBQzao3
	 IBLh7wvVz39mwWUI8k9engZO0r90/mCx2AFVxdUMXBY/bNHscnUKFZUllOaDeOOTdd
	 ZgAsFvDtd/vp4oStJ4xJrUxqkeOXosFFdWeIyxjE=
Received: from 1.0.0.127.in-addr.arpa ([113.70.96.231])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 959BD491; Fri, 04 Dec 2026 15:37:25 +0800
X-QQ-mid: xmsmtpt1796369845tidnxlpei
Message-ID: <tencent_FF59822FDEB6E7DB1248F73F57D304626A08@qq.com>
X-QQ-XMAILINFO: MiyqkkalqRRFh7Dhd8mAqrd6qKdpDCeEb6j6b+9RDJDghEMxmEVr6qFrATmSGl
	 CRrWmn9xOhbl1uBtjZJ90ua1x9m0eu7lMJRwguseSiAq/VDk3d58x9bAljKfeg/JEfeOkYC8B/3t
	 rqSlR9hro4Dql1Acf65BdOp/w+wA7G05qWkgIvboLQhkRuXhAuEIsFnbdDB49Q0Aa+RuPpeWHxGe
	 teqUJqIu9EkuO81lSxFsKwnaJzs7aAQzFvb6Bq2s1dyfS4suUIDSWyT88bg0h2rc/llvi1crHdu9
	 0dn37LFXGyChRvZjO21bNY+uMj3OuI91uUA0Ldt1+ZKmqIGQyCbddlWmmWhvPgHYMkc+xyCCwqHB
	 0v2pG+M4b5vozrnxUjJR44k5pa0YKoU14bbe4JJUfihalPnjlMxpK++MEI1ehm1pMwkkhExxp2ug
	 ePivIk9v1agFgRLQqvuYllhQuA1cjto85okZEabsqqckPnoBIVwui0+4rEmqj2vC6zSshe1tPJzh
	 OFruh64CCVfT/iXhimyiBBegaW/lXg9tS/SHKuN7zTmQ3oc3inXILoTAqndJwXenbrgnvEeo6MGY
	 GSftU+mkbHkHBiNNPnEF5C6l+i1fhJ9Gac3+xBJTx0kQFkkqvll7G7R3IAtrArKi7weqYbpc3W9v
	 yOmS9+u6cA6U7TVLyxL4KvE5uFuK1FRrKlLqtqqnx9N4ttjP1F+2TsXV9NFNaIjgncD6hIOKqKEC
	 KVCWq0b9cHl7P9FPp3zLUhuXLaBJ0gUyGyxQt0QByIRgR1Rz2lc5MSBqb+Njxpzy8n1Mp3qFGyTJ
	 vnJsCABK7X1XqqcdX6zQWSYliEzzHF1jRLghvpesU2TFdowEvr/p8QI9BSpjiMVBu+EEOH4mjJGh
	 IRvmjSvYA7ICoUQYhLN/icEWHZfcRE6hfSw+g7oij4lY+Q+Y4Zmn3e1eKOn7g45jGBdMQhByHuZW
	 9ZlzkGMiEqtVntRP0j1sTBLsLdB93sdLWKdhAaVcVAyW2K3TPfaeBRFo0LRQJ8KG4WucEwA9/zmR
	 wdLCHWFs9sWrgTbng0SmeYMS4AOfcRxSAYrGbPBQ==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: sthho law <17236081@qq.com>
To: 17236081@qq.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Richard Acayan <mailingradian@gmail.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Input: add STMicroelectronics FTM5 touchscreen support
Date: Fri, 04 Dec 2026 15:35:55 +0800
X-OQ-MSGID: <1796369755.32249.0@17236081.qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi,

This series adds support for the FTM5 generation of the STMicroelectronics
FingerTip touchscreen controllers, tested on a Meizu 16X (Snapdragon 670).

The existing stmfts driver speaks the FTM4 command set.  FTM5 controllers
answer a different one: the hardware register window is accessed through
command 0xFA, scanning is enabled with 0xA0 <mode> <settings>, and events
are read as 8 byte records with 0x86, the last byte carrying how many
records are still pending in the FIFO.  The chip ID, 0x3936 on this panel,
comes from register 0x20000000 instead of the FTM4 system information
command.  Against an FTM5 controller the FTM4 probe path never observes the
status event it waits for and fails with -ETIMEDOUT, which is what
motivated this driver.

The driver is intentionally small: it checks the chip ID, issues the soft
reset (register 0x20000024, value 0x81), waits for the controller ready
event, enables the active scan mode and drains the event FIFO into the
input subsystem from a threaded interrupt handler.  Suspend and resume
re-run the same initialisation.

It does not download firmware: these controllers boot their own firmware
from flash and announce themselves with a controller ready event, so the
download protocol is out of scope.  Gestures, the touch keys and switching
between AP and SLPI mode are not implemented either.

Patch 1 adds "st,fts" to the st,stmfts binding, so FTM5 panels can be
described without abusing the FTM4 compatible; the wiring, the supplies and
the interrupt are the same.  Patch 2 adds the driver.

I am aware of the in-progress FTM5 work on stmfts.c by David Heidelberg and
Petr Hodina.  If a single driver selecting the protocol by chip ID is
preferred, I am happy to fold this into stmfts.c instead; I kept it apart
first so that the register protocol can be reviewed on its own.

Testing was done on the Meizu 16X: SDM670, controller on an i2c-gpio bus
(the GENI controller of this board returns zeros for register reads),
level-low interrupt on a GPIO, 1080x2160 panel.  Touch reporting, tracking
IDs and s2idle suspend/resume were exercised through evdev with a
framebuffer test overlay.

Signed-off-by: sthho law <17236081@qq.com>

sthho law (2):
  dt-bindings: input: touchscreen: st,stmfts: add st,fts
  Input: add STMicroelectronics FTM5 touchscreen driver

 .../bindings/input/touchscreen/st,stmfts.yaml |   8 +-
 drivers/input/touchscreen/Kconfig             |  10 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/fts5_touch.c        | 478 ++++++++++++++++++
 4 files changed, 496 insertions(+), 1 deletion(-)
 create mode 100644 drivers/input/touchscreen/fts5_touch.c

