Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364190;
	b=ENNB0Zkg3J85V9TbF+crQGX9RMqx4WJsV+6aj8kbQDu8o1A2bveqYiS+PUNEjxoABs6V
	 qoXIjBrPLwpTV/chksUk55LTFuIQrlp6sTz83+OywpShLINWlbYp/dh68QkkghL1S82nH
	 zWP329A2Qw3mYWUOuH8LtUaeSP775C0HYnR/PaU4h4rTrfbXC07thHEW8B+DV8uR5EDA7
	 z+ANqb0NnzOo+AGVfPBKm/U7cL9OH3taXkaKHf4VbdWK81iXdU2GJO9REp/C18by9FbWg
	 kZqzcJPlRy06S4SuYMTEWS7rqPzRnyHmn+K2jVhrJEG2i7mUDzuyU3h78G5+P/l6lTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364190;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=WX/rGPcAgudMwxFn96We2ERFqu6dTG3OI0+0qZDt+Tg=;
	b=4LLko5CmRANieH+b26qS/FNeGVXmfdp/Ah8deHCxoOEVxlYozmrSeeQ0B8Ussgf1Rw31
	 KD3oQjY2BDEywVCJ89FPbe2X+z3DgyV6fktPHlOACZOjDEmFS1SHxOJhYTuS/IosGSavv
	 r7ocjOs+hfy3ejUe16EoQ85I2Wvv/XJ9W6sDZMAe/JijyW0yi+rmoG4PF2kXx9seUafKR
	 YwvkTkHdOHe5PekBJ6E/+nK0fbAveqS6FZNDO3HcNFIlXcZDkZpSE/l4FKkfmy0Cef+0O
	 3AbsFbfnoRojzTXW2kUfGXL/t6UfmNiB0DWmD3/0lWNO3XzEIRCq/MAZyqDG9gdEPvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=wJWb3iNC;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7029D606A32F;
	Fri,  4 Dec 2026 06:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7029D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=wJWb3iNC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796364123;
	bh=WX/rGPcAgudMwxFn96We2ERFqu6dTG3OI0+0qZDt+Tg=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=wJWb3iNCViPVI3sHLR/7da1bQ7AaGMZDdxcoIOaK/UYIZjj2US1Z+adh/56jlgmoa
	 6lYXRNtz44uAuhczQISHIXkPUSunS9yVy+Rie33rnfx05Zdd4uK9u0xbIsrMpoJ8tD
	 S+FkhnzROJRXWJxrGliCMlqydNN3WtN3LIJwMxsQ=
X-QQ-mid: esmtpgz13t1796364122t3982262e
X-QQ-Originating-IP: ZdXTIupR8NHKSMIZgnDJz8BsevDgeLeh59MFzZlhkQU=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:01:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5743493020452660379
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Fri, 04 Dec 2026 06:01:35 +0000
Subject: [PATCH v5 5/5] MAINTAINERS: Add entry for SpacemiT timer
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
Message-Id: <20261204-spacemit-soc-timer-v5-5-c863b6ffc645@linux.spacemit.com>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
In-Reply-To: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=896;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=JFB+ADNoy1EOzitKWB71dWZr9eVlaWb5pgrLhSxP8c0=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNlC4bY3y7LCrIWUSx/2SOyt3L6/6MtBcxf3B9N4u93Zc
 m3eMCV2lLIwiHExyIopsnQ/4NlW4BNlWyBQ6Aszh5UJZAgDF6cATEStlpHhXmm6yYVNSp7vVr8u
 32NRnPo7kvPmy73P7Ry3L5lzstf+BiPDjq+GXz91BG1akK1+KDngX8MfB6kZ7gs7IlLyNm2+lsT
 ICgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NyTsQ4JOu2J2Ac6lHAqFDOgMxFwf8Kg5bed7F5M7Vq+oBsZHDXZ3pbgw
	41hGEYebPcMcta7ovDItckVEAq23YqUGQP6wczRipdZ530Qni/BiN36zMXororqGLtZakY3
	Tr8fMBpxwJN819df52rsaoI2v92gasjX+oCj8eFT8YX4zsaxtp3REOuweMKJ95zQFV/V1/6
	NOqK2b82wCpmZ/VuM1blZ5XhmcZ2P2/vFjvEd4fnEmksI2ivXWzAKxfwliyhWwQoP6gzEXG
	khGrpTH1kfHJDL9RAgkhzQIPmtA9ZX4CssJf8UGWV9xK2LzPvHR36Dz0SW4rq8W4nNVtK7K
	EheCqBFiWR5jp4/2a0fSsWjFEkZhNW0zuN19ppipbnpOO9SGFOvZKxvswubwBsiWj4JMEy2
	fuQjiWKvZ5HTXoybeTfxbk2MWYRBHeRn6BSSJBePxPWvW6p/rzbR0/cGdXjWjKZUY2Bb4O9
	rz+NAAUEK2UGMrf32+BsPJx3HL6OJv2P2KD+VpK5x6suHgVR4blchY/jP77yQ7Pvk8qfvpF
	3AGMXrddPjdDnMqAlxohAxMkJ1Tfgf0/Bv0GLm7NDJFfhxDYTaMpcJvoqAlHgOPyKzC/0iw
	X/XvluntFL3gl5pfxGANlBIlzw7GmN1YdI+oLumxOFKiCBeIfXb1kx4mr4ehll7AdorbDtL
	rwyUrFXKPIEjuYvXV9C/T10dErN6otRsPMIiJ860K3ZOEqh+jJlPHmlDGplxGdIq+mRCRQ0
	KagR86Xpwkrr+/3h99VWymn8CsQPD3j/4NwD3GEFlmGdSNbSbdmdt4VP8FqAM22kPt3YPip
	vfsYWxRFcRTad6Zv2YRZ/mXJeJmq96isIun7ha7t2x31CMXg2FoCgUJSqbvaGURir2TN/P6
	+1o8C1TMtH6/WZ7Ttkg8djHI9jteZymwjSgortDotjxyt5daZQn4PiTS39iqvHzuKPuH7WZ
	yOsRat9WC9vTQUg2X4Ayjxb7YBPXMVBnbxMua8fpa8wQGf2fKl9mCuhlp2b9uZh8P39XMa+
	kNCWtdJPl1EGDMTZDZge6xwzoZ9IBAhN/n8N1YmvIRUBqFq044B0/kOOQ7VCJahiLStFkKI
	eB6I6+B9xcrUpCNBAd57WYpffUBklx+yOqLBpX72urC2WgXtrB6wdU=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Add a maintainer entry for the SpacemiT K1/K3 timer binding and
clocksource driver.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..e607e9cb07a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26372,6 +26372,12 @@ S:	Maintained
 F:	drivers/reset/spacemit/
 F:	include/dt-bindings/reset/spacemit,k3-resets.h
 
+SPACEMIT TIMER DRIVER
+M:	Troy Mitchell <troy.mitchell@linux.spacemit.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
+F:	drivers/clocksource/timer-spacemit.c
+
 SPANISH DOCUMENTATION
 M:	Carlos Bilbao <carlos.bilbao@kernel.org>
 R:	Avadhut Naik <avadhut.naik@amd.com>

-- 
2.56.0

