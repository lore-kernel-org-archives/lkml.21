Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578703;
	b=e671+bvv9h2SQbuqSJS4/im7iQ/UY2rcFOrcmIW1QwuhAMVnDityPhnyj4Kmc8bjDA3d
	 cnSMeLn7h8JyRQWsx273VkUD9L4qaq/ZYP22IqQOZWXtoIuXIIGJlHGlAHS9l9T+jE30J
	 LW1E/h/ov7XMoZJlI2pUGUnBNrMfCpmPV4SDrwAUjI0v/efZM1Z3WHHaxiXF3PSLYX1tL
	 6Hw6exJyWkCbcTQglstU0pBZJxL4hA6gIlfSW5NI9RnWyP6J5mcnR6815yw2W/5/BgLtN
	 XnvTEeHBpl1GgmkJVIEGgfx7DECcgfY1RX4sOGOdrI/GlOn7NVphorV0XeIYdQk4Bjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bN9fQWHz9S7vtvGen/HL66fFYgOZv2ACYfTR9y8W3CU=;
	b=V7J4z1LSW4U2HUo5zZeObjMrgAVvu/1MBms6f4gyMaJa31zJTpLzyhdd6rUvVJMYDRmu
	 9PCgSUiJdiT4xxdSEC7UHStxc7CPsg6Yd7QVw+yV+ZiVJ2JGV+Dvt7U756eqvjSvxVrjt
	 y0Wu++i62lld8Gc8zrI/g4tDtXILAr/AcO1K9CtMKQk4Omh5Cp/yBhEHWpMhPKEqqz/VQ
	 WvWNOiw4K92C3r2v6JEABuJxJc0ajPc+bZ5B6g5oDTETSP7ZKc3N1jjN5iyaHyqKtwug7
	 MFcPlJq7PiOQESD6Re7UP2veE6irvFSo+LKPmw+CNwMkBHeaCZviSDAZzEdmG4jPmXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecNIy88j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8946D606A31F;
	Sun,  6 Dec 2026 17:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecNIy88j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796578703;
	b=dZdHREta+LGJS8K6iK61s/NRRazuoG2bxhpnvMXTyim1j1oU9OHwMF66Xi0fw1EoqBtG
	 BA6QowhtxbLk9Wm+rXl1yALUKiBGH12rquQAPRKk+Miw3IM/UK2ErFuCZkoY9S91V7zGV
	 jh1B6gdlyHnf7qLFcQv/tU1ZcYzG3sWQ8lcum8NpfFm6qjb5jzcwL9yqfjYQjKLe2gJR8
	 u2F2bUFE8f4myUwRdy+9kjZE52Kh49CLokK/eIk2DKBTZgl1jFKvdxwqTONFpVPCmQcmF
	 7hVcj4FydmB11B1+X1jY0hBsqK4E9DJojv+yMVTQgaVRUCz4Q8sP73L3CTA22Sg64gQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796578703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bN9fQWHz9S7vtvGen/HL66fFYgOZv2ACYfTR9y8W3CU=;
	b=e/Z29azp43haxodYVum95auoHhS6+hQA1QO/BqAGZo38JjCI6Rg+gpxjGLpJEW8WrSX/
	 ANRhJKdr/K33qfaInsuY8jASoOIQbQo5RDLdxHsox+xFVoe56x0XnxJApHPmk/re9I5aE
	 SMPv/DcEQ0eHFlFCjkXxNMOwUc74u5rgYlI5BSQ952+qzOWfnPvhF7QChozhEpkVodOV1
	 jXYJy6JCifaz4tt1HmrTLLhRLPaoqsuCcyUkJcEpb89UsO8eDOwOyKlWBhOop4KyLBJyi
	 kE1dEXRQVMIvWTa4yxa9cHJWw/UD8v75ekStgY0R/GAzrd3Zdh6k8CeaW0q08xEZ67w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFF0B1F0093B;
	Sun,  6 Dec 2026 17:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578703;
	bh=bN9fQWHz9S7vtvGen/HL66fFYgOZv2ACYfTR9y8W3CU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ecNIy88jZ4SVdmlv41l/GujAzkv0mjW7/fKJReisparTmhK3x6+PjpVnuxPWfMx9m
	 GpAI+SnSgcqM2ug92a2g687d9mkjsdHWQqr9oFj8krf1et3gnZHoFGcEmKzWdbBt+L
	 +SYgMkQPELAaWBd199bYvhyAnWYWdleBb93r8ZcqLVrsj6NaSVNATTfxHGlKpJ1Dn3
	 4bJLMdjkrG3Qar+HJ+AYbJxM3jcTNGA3Iv5Q9SCsy1IWvGejojVTdj+QrdGHgi/7Ft
	 hGbhchHiUEBN3BlF3H9VcVjn1Wpb8v4AR05r//nGP7eQPGF7G9c7Z8JAKcuRVq1mYL
	 Ji1hc4qTXeDng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49FCE50817;
	Sun,  6 Dec 2026 17:38:22 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sun, 06 Dec 2026 18:38:03 +0100
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: Add Mixtile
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
Message-Id: <20261206-rk3588-mixtile-blade3-v1-1-49e5e73f3968@pardini.net>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=842; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=VWXAAacp1uJTYJEgr+79xSK0bA4tg3313vw/aMHmd5g=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFZ2LE/nHlR/PlBBGwx6uj7DpmwrtLNER/+ZBy
 /3uBDIqAgCJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxWdiwAKCRA7Xj/jnsft
 6XtmB/0VsKfmOPpExO184rTHNNCwWmv5oGW24KwBkmv1y6HFfTXNFvnjR4dCejdFp4PaXwMbljs
 C8kpqH4F1x4uecAINDZSR8HX0gJnRlHPq8XicLMEEFJv/PkYFFXrrxK/ZxwLlvvAPAbH2LT11sf
 OJvqMp5r3hDmaQXIQz0ibIHTMYr/xyYfFr66oYiuKKXmIJcYlv2xF/TayMjPVV+j9y6CKgA4AoU
 bT6XniSVtElhWAAwxIb+6ouOMSwlmCz/uC28LRAetskWPwK4Pm4ZfsLtlLfKpwIHEMkkcQ1k7Tq
 pi8kiOVwFd48IYDu3aM5TAZLn96UIYXtda28flqZi8xADq6V
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Reply-To: ricardo@pardini.net
Content-Transfer-Encoding: 7bit

From: Ricardo Pardini <ricardo@pardini.net>

Mixtile is a manufacturer of single board computers and edge devices
based on Rockchip SoCs.

Link: https://www.mixtile.com
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..e272342c0151 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1126,6 +1126,8 @@ patternProperties:
     description: Mitsumi Electric Co., Ltd.
   "^mixel,.*":
     description: Mixel, Inc.
+  "^mixtile,.*":
+    description: Mixtile Limited
   "^miyoo,.*":
     description: Miyoo
   "^mntre,.*":

-- 
2.47.3


