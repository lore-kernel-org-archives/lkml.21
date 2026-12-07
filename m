Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796631162;
	b=Kch5XzN/k8+swRiX/GX3aZgJaKIV33xTEdOHfibVxISdlPhph7BZ4VG3uydv/caW5BU5
	 5JIklQ4MRA7FdhKM0ZBzp3PcTk2u8+PH72urtdYlCdouDa/ugwOJ8jS6yZRJNp7AVPUqw
	 PtI2t/RBCMlr7ZOtchxzhViU3k/9eQBNRU7qTzydGbAhm06r9mz1BOsbwBluhsIBXaTLv
	 Ue2OtbrIo/qyAlsbMd9h4FFFZ4GO1ueGBHhXHqJMrIFg5pEAIMQ1bDWSfTHuAoN+Kcigj
	 NGGGZpOlnUdt2O6JgyGkOaKdQQT3tripJe5S2pqKpuPcBaDeM/bEar+zw0GAxwDXZXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631162;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=u5JHAtyLv13KlHu7fktPew8tautXEvchH5qXlSJCtYqntUyqv28i5EC6HOjSDzycOSKd
	 TgNVwRjk5l3xDADJHUAZEIHszd6Pzz9yXEw1B9DK0kXfLlWDHrluRcJd0BT79VX3FuNle
	 DGySTvOD+0RrskdmD0xoLGkYhBHMsqdPf/mKR2ET5Ahq197dDAQ9I052bTcPhJWvO32rv
	 jymvbrfh9EKk1NUDEil1QRZmYJfIDCOqafJnfgXdBWnm3kdMEyXLo4G7F+x7Cu/gNaecP
	 f1uwOjWVBwPSJvPhFT43Ddo3hFR8bVMaopDrt61i5LZoPlEazOkjo45h2SP46izM5Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgOwN8H4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A3D606A6AD;
	Mon,  7 Dec 2026 08:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgOwN8H4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796631162;
	b=m/k7Rvo3wsRstUCzoHMT+4balSVeWsvquMI0L2+tEIItWY0KfzqmFi5lBJEH7olV2DoC
	 8dmTjlVG9RtdLzWqQl35DK6OjjGL5k/WOEFUMiQbnzzQ1kplQb6SSZozrNpDoXeLt+z1u
	 cnaO0GUgHe1qso18KtC5l/qjvqG3gjZI7DXwsq1w8Klcc+gbJ52Qw+mdQzAMNw1o6oba2
	 9sFD0vSV/x2KFzYj/eJDq8221s6kXTcOSmcMEZn3imjkAWghGDJGyVtVRS/5yr+hBBiLf
	 nUrDCwUCmcJfokzQwLkA5MZHNfiP6sAGrYoVMO3MH60ImYwX9WLM3RYA28CUgJ+rkHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796631162;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=UfwxqAiSDm5H0V0mN+X++BlfkHP3ShCzFW+AfJyP6GCs/B0162SQDUioouPHVS3CGkMB
	 XMUhksKzcYhE9EqARyMMmFGsPEiH3qamXKuYSGBjh+LQNXIVYfAK1iFVEPgFcZnH4XEDB
	 YApj9eQlfpjugbqtmzJR/lGNsdl3IR7uuteViMxXGR+aKsflhD5F9EZ2EvkIvcNmn7dyp
	 WbJiyqjy9s834IIj1IoJ2W8PcW+OtjBO6Y/G5C9V19PSSNlJQQOU60Tk1BT47gqby1Q/1
	 F6YVNcEyaO0OH5Z5g+kB6yy9D/avzZKN17/Kr4KKYWle0BE+Txy04F0iPjotG4sF2vA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB7FC1F00A1E;
	Mon,  7 Dec 2026 08:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631162;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NgOwN8H4kfpx4rZXOt1Dx1NvCm+a4QvjLrL5VbzgQk2A6t9uuGbtsesiTeoqDxZA8
	 WnTBG1zZydWOdqNNc4VI/6qXcyNhEBrTU7YK9ICVBUWV0GqCeF6nDeORsAUgtFTNOw
	 ogJmro/79UiOIAhZRR/NX/2yVeN0BNn2unLS0K/+r8H+l/1sb9VkVZwkXNSuG4wzKJ
	 5BfIcyiC2oftwIm5/GCNM+IxKKW9n/Pp771n2EcUvMdXe6/BvUgaWOJdgwqwimr3O2
	 W2tbOu27ecWmswvm+pnOxL+BRMde+tjQIScRG0jzhDfbXzazhHIErxJ1vjiSuTxVKD
	 tl23/D7VtSa2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7829150BBB;
	Mon,  7 Dec 2026 08:12:40 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:12:42 +0300
Subject: [PATCH v10 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
 entry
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
Message-Id: <20261207-b4-cs7542-nand-v10-4-cf1eeb051708@gmail.com>
References: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
In-Reply-To: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796631158; l=849;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=k0G1zLfM4Qxwcp8LEzFwCNkEfCjNW435EmJBWtSiLT8=;
 b=F9LdI+y5JCBuj1Rk/CO8F14o/58rrgjbCbR1o/ZXILwgcVKWd3YqCO6Oxkqo/OqOZcAV3hQmd
 3xBfrtnLW1LCRY9cEg3r6bK5QOvZjZP3ZKRGIzVwOlw4IqxiiPwQZmW
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

List the binding and driver under the author maintaining the Almond+
platform support, together with the appropriate subsystem mailing list.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb..2524c5d59 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6918,6 +6918,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 NAND CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-mtd@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
+F:	drivers/mtd/nand/raw/cs752x_nand.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0


