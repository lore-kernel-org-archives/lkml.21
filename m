Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370542;
	b=PK0jezSUCbM5p73YG7YuQtY5073t+hiUa+tHpy4oZiDM5ytmoBpEUEEgf9R2Ga0eF9QT
	 8xfxY/BYOrSRX0TWFdXnRgloHjxhxC3uQR7+LywDy1sWqheTzYsBNscoiWRe5hK66sVjG
	 KtWIvxVqy6oQkxDBchqwbPUakZJCELp4p/ZCqZ5E3nxyBDfnOctkcFIAAfZ7Txppk4USI
	 beg7zyKZLn+hOkIf5FHYl9kNVA2yxYKb2ng55B/mlfmp4+AGLZ8w44PgL/yzXEt4VonJC
	 DNNNXCXZclEHHFRY2BwjBmD18+kFnogUW+DhPijkny/0I82ClWaaqZGgZ9ZzXMrFXvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370542;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6kkwrWHV1a9fm2mknJv/WVGgJw9dKuw2A0T8h6A/q1s=;
	b=eqmLMfjIHNmjQ2E2uNwuOjG6BvOnp0jjJM9zagtgLH46DBkCWVnBu2f3vChXx1Lidq8N
	 wMRd196Y+r8e0EEbfDEvHDKKRAzl/dPG8zTD7gDFibq5m5ii1/IUJGyIuO86e/qs0s87a
	 efgubArn0QxR5nuSqoDDKUH3n6iMPV5rZAla8ccSvKGTyjptqbS60gx809Q/zEGqH6Gml
	 Rjcpkcqvvzf75yv38cIduyXPa6MZvqNZCp5+BIZl/dzHxd0/kMjP8aPflFf8KdHouecH5
	 Fkq0mJOeqecI6ngadfsirdnhhMfJEskgCO15xYQ0EGWvZ+Y2NBcxaWgvwyP2ETssXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=oct5uLR+;
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991D8606A322;
	Fri,  4 Dec 2026 07:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=oct5uLR+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796370532; bh=6kkwrWHV1a9fm2mknJv/WVGgJw9dKuw2A0T8h6A/q1s=;
	h=From:To:Cc:Subject:Date;
	b=oct5uLR+o4iWPOtdbp9H4DFQ9ENgRuzIMxQLinObHwXfLe4IWzDRcAWIaYJutegKo
	 NCUozJlA2/u1Uh5tXlQ2hSfZLNcFO+O9w/1iZoZfTKxQ2ixC/LBkkjPdD+/xAwbo2P
	 Usv0Wk52uwYrnE1MqIQvSPAYfPqsaQhXtoj2IsqM=
Received: from 1.0.0.127.in-addr.arpa ([113.70.96.231])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id C3234620; Fri, 04 Dec 2026 15:48:50 +0800
X-QQ-mid: xmsmtpt1796370530tfx5av0hd
Message-ID: <tencent_8009C27B7F9DD74B6CDDE35EB5126CAB410A@qq.com>
X-QQ-XMAILINFO: N0xl8emtHWY1LEONG0j/8H+Xsgye0V+zzaWiHoRtWNpHXzk6mHWnGWTf5UXUFA
	 hQFreztp7stthDsxG2f2Db/vZd14FARkcQP9vRi+fy1bF2CWRnCUuDWNUWTKghljW6PCpY1nPV2E
	 L73/eIhR22HVJxsI149V3tOWieMPGCvIB6/uW8lGNuZa22KS6j/9aE3xIZxzslSzeTe4yfaOZ+UB
	 maHwU8cnAKSVgEDGa9M+4TqqA+EBZEhiT5dtZsf8xOeryDKrPGVArGMYSkkZwIZMbRGh6zJvKili
	 23TDMTYVs90Y75McUDTyJsZ7z/nE4h26Njx97QoQrcUnE53fnQDPOKXMkaH+n4jtCABQmPRPO5BB
	 FyB0PjDDIpgiLrloKJBN+pK88PLgRWLbXbzVdu/EtJEQ5pJPwATv9aNwCgHy2eDhRS4pg53TE26q
	 YXksHJQlCf4iLH4N57f9Jek0r19/5NlIQD3vR8KWZVEogKNIe8shnZMlOrbpXqrfvISu19SxClI9
	 o5x5P+DCSwLSYkU0astKSIJsdbLYlGiIEBQ6I3IDGrEeRaGQykra/+9zA7oSr4OGGRWwCqVoqpp3
	 akqdlyUjK0aPMHWvWYr+WILW1I6MctmQvdUXILmturPPNrW6gRy3UcpLSC3bylQovRjIqek0JfRN
	 ISRhIVa5m/x3FAd4AosXlE5ve7ITWFsL3Rk4BWp1mwovMGzx1JbDsLUhfcu/vwXmnFbHycNED1RS
	 gszxVZQ+fjmlPLTkR2olpfjv4eVvnG06q1U3Nc3qn6tNtY0N6w9w44gbPMMrcMzTR2Wun0Vndxwq
	 zlEfIs/XbnwBBTffHvC1VoJ9ohOMwku1sRiWI9olWKGhANdAosZ3aootnL4eAaB8JKU6ZZK4CCQY
	 hqYEwRXOCprakx9JE2spfRTmlOEQasTT2PfR09sLeS0MtNeCT3HzhTU4KQdW/N7eljWK8BQ119EB
	 lgdULd8PxrVgLWnbmruxIegn9CLMe+VcntAT+3uzedA8KjTr0p/x52y2bBdJzZsgXvYLIoNLjH0F
	 OtXs60WEtOhN4H17CIwLw7n8tEzW5b6NqXJIEj4h17+n5U6xO28+9VIWqLt+SAM2IFWVvjKMRibn
	 1MDT1nVI8ithEiMQbHOQgONWGYZho7Y1Cnnr7CQ1FQmr4VVWzVUFS6k2GOicO+iPPiSkx/
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: sthho law <17236081@qq.com>
To: 17236081@qq.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Richard Acayan <mailingradian@gmail.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Input: add STMicroelectronics FTM5 touchscreen support
Date: Fri, 04 Dec 2026 15:47:20 +0800
X-OQ-MSGID: <1796370440.32551.0@17236081.qq.com>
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
Content-Transfer-Encoding: quoted-printable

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

