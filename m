Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184318;
	b=BlyJyTwoE8rz7t7fFziK1zGW4Nttq18VaQjPHHnvj48+c1Y8lE51xeRep1zYHxu5vsq2
	 Mga/Iq32zeS0xR6420YP2AG3q0BiZr/hOfR/Zpvl/V/41pFq0ZypQkpDOra6aivsgOkVH
	 kJqD98KIiSJXJYXbUexfAU9sqM5qUN+2Ib2pVJavMDtOQ6Qmma1QELxRwZPL4BzoQBnP7
	 VSgjKabYd/x0oUpiR/9MMv0ADU/HQ5ZNb5AoEjVJ761Is7luY+QMIcD1BjsBnQKtGWw6j
	 CfO9gWfp+J0nSzaJPADLmm0GVG0D6ARH37Z8m5+wO2urv98baJcd3EC8JqOhOlVbFgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184318;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TEWw/x8qZUns4KcnKoBKI0N/CiEXDLC/JH80sO6SAeo=;
	b=QDt9svy5PskBcMVUBewKU3v5dxKcdlfJQXjIe48xHDHxKRLy4bLXj3mRdCTY033AERy4
	 OvZIIHR9gVlu5mvh22cppftERkLvO3DLRSfmZuP8/fOl5Ko8bQWr7O6UbsxCsuAp31KuV
	 GVl/daBmx2rLq04wNEoz7JEhPWbp4Yz7vUfFIUlgj1Av0z6nEK9Rhz8yEermqx1x0Dw9V
	 h477CWEtpNqmjwQGCtX36dRAEu+66oSuFOQj3Rk5XJu/4DAUEoUh9Mu9k45Vy1c0zeSFP
	 da+y1UwVpBWl7uo5RYvoijvURkybJtnvsQ7oaUQw2NvL4PptnAYSH7v9l1nw97GvZOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPR3bm5L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E3E606A680;
	Sun, 13 Dec 2026 17:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPR3bm5L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184318;
	b=PETf2gapoj1uFagwg0MjdXREJ3tnvuldaUDTOK4ZK8ho0/b8SDW/MRBX+5Y/89OXc2ns
	 VCQPgXDCBS8/w0NyCQiirwS7W5P5EY3dcK3xa12B71e3vaxMOKlZCI3j5eAczf4V2wvFO
	 +WoLzEx65JGI/tYRsez5ESTxliB4AvCYuEQ0HhKGJIjk/GO3wxcA+gA8gqIxlQeib5YWD
	 t21ATm5sRHv68IaPK2HH0XCOwJLjiEpO/fCaTy21uCjqQmo0lfoAHHnu8UEEDdnUe2JC4
	 JfVGGErfWlxr+H18htWEsUJLuR9SrtmBOX4M8AjWFeOPAtrfJByiMswwA61LFgKLpLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184318;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TEWw/x8qZUns4KcnKoBKI0N/CiEXDLC/JH80sO6SAeo=;
	b=IT9ERL6w7bpfDl21cTzWSVUKFWC61l+TACzbaIw5Ojn5ZU21WwfluE+AJ9H9V+8VZOAY
	 ozI7JDpbXdL9qRRFLkLMcxU75626ieuVx5CzsVUvWwnaUgt3CVi6Ji1WwwxgcG9Qh5Nw+
	 0GUbMPLGRgMYDZsO+6yddob2q4DUG9yablUncNm/qFYwu7CbcRCoEx2iahMgq2FNJUGd5
	 mpxrtJI2/wOBjYX4W15+dwsC3jLYQpeH2zy6srv1AUCZuNHusqUWj2zEoZN46+GQvIqz/
	 1n+PGCA7wq2Cp5H+jcvLYkIItoezefiI54vOqsBr6HnotRTAKg1EMqelPIJ938fbAAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 438801F01566;
	Sun, 13 Dec 2026 17:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184317;
	bh=TEWw/x8qZUns4KcnKoBKI0N/CiEXDLC/JH80sO6SAeo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NPR3bm5Lj0y8ab92Bq54BtaQrULl1zLfpZENZl6F5/qCcqg7mvZTNC6hJv45Rwi/Z
	 r7dRoLWwTHFZ8ZXSxG+QMs1g3jW2TNjhy4ur2rrSEdox88AgqVgLoGNnwfAvUu9KHg
	 MPrYFQonkiPU00Hf2i9N2rg2+6TfEPbh872J/Mvk+b0zA+SO27gb2woLIoJsS02LOJ
	 6QpZHoA6SOut/Lx3t/8+NbzqeYVSg+A1Rob9asre0NOXh8ElSWRYPbVnmNhswudL/I
	 saHRGnpV21oulnJE8BEuLGcLpGamCcPMqmVdlpyCNo6gIx6j067/ehGKS6AIsTpobM
	 rrLjO2ZxsMaHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1DEE53623;
	Sun, 13 Dec 2026 17:51:56 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 20:51:57 +0300
Subject: [PATCH net-next v11 3/3] MAINTAINERS: Add Cortina CS7542 MDIO
 controller entry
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
Message-Id: <20261213-b4-cs7542-mdio-v11-3-bf2c61c09dd7@gmail.com>
References: <20261213-b4-cs7542-mdio-v11-0-bf2c61c09dd7@gmail.com>
In-Reply-To: <20261213-b4-cs7542-mdio-v11-0-bf2c61c09dd7@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Markus Elfring <Markus.Elfring@web.de>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797184314; l=887;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=IMPryZ8SpL55mudhZ5E9SfdqKlrRLe0VrYBw2EGDtq8=;
 b=/+L5B0TPWJuglfxaYUgD2NovnbjxtL/ASEqeWtzHUTGOHN2ImN/EjSRLsfu1FkI53sb5L1cEU
 dd1F15b0s7qCB8XTbSm1unoNN3W8Ghgz1CROJvjI3nhqDlvPmN89vlB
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
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..c252d7f6207f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6935,6 +6935,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 MDIO CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
+F:	drivers/net/mdio/mdio-cs75xx.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0


