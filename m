Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575478;
	b=fbGOqt/2lNFR1zR3jFNILvIESOR0jJGyQ5idWewCYIWQHCSvfYWqZ5m0nu7/PHLmV9A3
	 hNVy3fAp8RRUj8f+tW7tmfU7BapcPrtFY/9NXPAn8Qy9CXSYrnmVLFGJL2IZ1wVSLy6Lg
	 Jr7qOGIj6D9T4WrMeHlaAIyKc85HfxrMneNiJNvqdBqoI6i/BYWkr9Ujpv8Dft40LBspY
	 iiI7HPVCYUUy6SX0DsbG9OKB4pyqq1JEaVEiczUaTfPtFgfbbrewfbQmcU80KVNpRUY1w
	 Iqh9lbEfBFw28t3a/JgjCQgrmL6446ao/u+DUESimWxJm9OUKYt5rpnWbMazI8yGtQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575478;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jsmq98N4nITlfT85XBaGfHSMl2fZDX9GdNIEtkiQJV4=;
	b=2kAlJ+2Lt/mucnhu/3l9kKVN7Q0RCb4r49hOay91nJlJjGUbPRCiI0Qa0YKGNacdPMQ1
	 EMjOdQ8rkSJPHjh7LvvdLlT/I1Rd+dHa+/VyS762ndqjmmykMBivZ6wQSaZtVxcRbHbCh
	 8/WHb/6jpekcOJWaM32fB+ainIcNNyrU2GVKkVgw5hTT4DEaKhAJNBnSFl0mXyJn2kHug
	 VPTAhN2RADE7gLeoNB0R6FPSkggz9wRUo3DKMXiDwBOP8RgUNpECiB3Qm9tvuD+F001PQ
	 K+Op2kn5MqjmlTl3RIt143SCl5P3Ilxs97np1BKZXzTyDFzUc4VQDKbcJzd6QREUAtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5QXVipf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC06460A5BE8;
	Sun,  6 Dec 2026 16:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5QXVipf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575477;
	b=g23PWvJM5TmhrLh9T82zaHilEeveeWQT57oGgAshUKY/dElTOhug3hT6gBITXByhXkn9
	 QgpyyUYNvGnMOquIHD+XRgTvWZ+7xAnzueCAo+OT3C6bLuG+RZSeX9++wfe1Mw+ueZyW4
	 QF8084xHTF7/vcSS8fc9RoJfECoaM0+ZiUOy/nqbOiaOjK11XymCUgFIm5wpRyoYiBpVb
	 31RjMUCXYs3UiVBg2iSHiYNRlcZKC39P/uGANdXTQahtzH3LbqgTOW/IE1IoUHhPJPbC4
	 5EddzwawmlKEbulk3eoyvNuu82c2ml+tWBJ75T7AxRBhsZs6trUOniTtLp5Fyvlz9FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575477;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jsmq98N4nITlfT85XBaGfHSMl2fZDX9GdNIEtkiQJV4=;
	b=KUzJCnqJeG6lowIypyevslsdb15zSCmhFCCzUAMKuzMGg/uo9MvH3pGAG0ieSgH2E/p6
	 I8jTYU3/vE819Ic4g486S/ffDadi61AwcT798zI4ZxQGcrxM/7vOvpmIxSUPmE0mDy0jS
	 a4VfI2JgHsKKhh12C5ZnYarTXWyuRKF6x50MGNhmugu/JHzLDFAbYUO4tlH6SGjyFtSfS
	 TRiDhVN6Zm+ahbgRAtDRkhs6EbVNm9uLN/yj+Gq0HUilOhGvIL7piREvme46mkW72+6eY
	 SoPsJM3b+IiEtq0gXbmqWRt1dvYoQbDYVbPRNUQOOxdUs+PAyhUVqfB5CMkPV/TTriA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C65B21F00A1D;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575477;
	bh=Jsmq98N4nITlfT85XBaGfHSMl2fZDX9GdNIEtkiQJV4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f5QXVipfaCzW+SjJe0EOjE+zTX6W4QuXktibgZZEV/D60d+s+jURmFE+R8SYxrnW7
	 2lLTTcn5yAM6m9ssniyvNoWgaaEFZAYVnlx5BiFjXytfdMgOvHgdGZAnd3H/W5sPaH
	 cm6CKkcEmXNodnpVlDICYWuGNlN19m5/oxjVJzr9wzir/d/0jbXj4uBbiez2l0dDaf
	 5RD4ha0FbuuhBi5sMWJrkPDDqAhKJNSKwGmC787Sq/D9PVJBguFE4SdqAvctQL+e9R
	 ZqZ4FgPssgJ/TZm0IP/va/YatoWZvsiAwlSHa6Zm814EbNTd70plSIv4tNNEZDDZBm
	 q7F1bwg43EGEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DEDC5080B;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 07 Dec 2026 00:44:22 +0800
Subject: [PATCH 3/4] dt-bindings: timer: thead,c900-aclint-mtimer: Add
 T-HEAD TH1520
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
Message-Id: <20261207-th1520-aclint-v1-3-44c738580a61@iscas.ac.cn>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
In-Reply-To: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796575473; l=924;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=udZypikmOCvwGpNdgKatUL4AP4Cd2AkXMBp9ya7XAZU=;
 b=h4rG0NDMcowHyjCxkrtExbagxv4K3MkH5VwJAeDiDmbNDc3NLEdbXAELul4nlEVO4kGfrGOD5
 upGvbHfDBKJCzgkBUOUVPF1CDZf8hWjTZnjkH9QUk7vn/r2dmqERUmW
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The T-HEAD TH1520 CLINT uses the C900 ACLINT layout. Its MTIMER
compares are at offset 0x4000. Add a TH1520 compatible.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
index 082378b04d72..0502273c41ba 100644
--- a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
+++ b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
@@ -17,6 +17,7 @@ properties:
           - enum:
               - sophgo,sg2042-aclint-mtimer
               - sophgo,sg2044-aclint-mtimer
+              - thead,th1520-aclint-mtimer
           - const: thead,c900-aclint-mtimer
       - items:
           - enum:

-- 
2.55.0


