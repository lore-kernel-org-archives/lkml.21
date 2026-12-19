Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698022;
	b=jifroTWMHbAoJ+Kf+4Hov0jSWBRDH6usZz4LQhNzvRvcwytECXnFkH4AHbZ3oDF8UlFm
	 ZmU7jmwobkya4T1H+LMB90JqKuBUBwRrNWrlYYLsAO2JDXS+e47Odpx4vq3nuJQWSqvnY
	 DIUutuY4jLQkzYZn9dh9ePf+NfXDjOBurfOOjaVChydbW/4FOWqPnQT5urAS3C5Mnevlx
	 2/x5oJiLr60rye1C7TWPs5w1YXl4lA4tbTYJfMqvU0He9I/BZo5Xv2WGnnr0L8WpyIZQN
	 Gdn/cJK2O1P5/QNmLN/3aJL4njJmWCTh+Tjy/keL+5BwVJFPNVLSDjwAt1dipJNfdfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698022;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0RuOYNTRWrFmE8NL3Jx9rnOvnk83FZM3fVcUApQOyy8=;
	b=NQZFO4M5wa+MFk5HXNeGXawpG1kPKfUrGKZd1nOnHVXjOZbyq3YH+S22esbnjMGtefmS
	 CjpBZnFgSDXARvRKMSne3oxu+We40dze82e+lnf703zLdn3TmtX8B5CfBytmMX6lvt8xG
	 KSpVEgQ6h3Ou25vfG0KfDgn9o7FGxcLCUCg6uJpFdtw3X5dYwA9fPqQ9OItIsBjDJi1mv
	 DnpaWbfEnPCRZy7GcNuQyDROiAC1TtMCYqa5lkzTOtqW0IFDcP6Yd9k/5IXTeuBRq9Oi1
	 aFPOWf3apLot38nSZfdWi1dQi2tOaHBpFaOTyX12QFJPyy0qpU9ghocWad9QBdKMT8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b="OBEBe/GM";
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2368E606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2368E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=OBEBe/GM
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 70785240103
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:33:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1797698020;
	bh=0RuOYNTRWrFmE8NL3Jx9rnOvnk83FZM3fVcUApQOyy8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=OBEBe/GMaZ3JssDoE02mlurWqZsX6unEW8JLW9CSRSlLUJSW9vua/qA38tgOt/mR2
	 fcB3UUZtYErPWzFpf+npdMilNq49wKq1oN5xpiUm5ypvhUyAcXeEGab3jDGE7sHHQ5
	 QOjwd//ZdiAuQxAZU+xGfGBckmVsJhBBEy+DZs/ozm30CP5883dcvo3Ukk5S7myXmV
	 QnWTSaS/5J8pYTWZYkAJqt+XyiJWtCu2kRkx6k/GGQR1GIQR3mBtfc17KwfOtBl47e
	 njfmC1KrrSYnwq2RlKU1WYAhoKSjj7F41IIvFud7UJAatLqfPL+l0JCGKQAmZYbxP1
	 s+ngdhl8dKsuQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4js97l48Vjz6tsb;
	Sat, 19 Dec 2026 17:33:39 +0100 (CET)
From: Benjamin Blume <benjaminblume@posteo.de>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Benjamin Blume <benjaminblume@posteo.de>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Veltos-Core <veltoscore@proton.me>
Subject: [PATCH] MAINTAINERS: drop HID HYPERX DRIVER entry
Date: Sat, 19 Dec 2026 16:33:40 +0000
Message-ID: <20261219163304.55529-1-benjaminblume@posteo.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entry was added together with the HyperX QuadCast 2 mute button
driver. I contributed that driver as a one-off fix for my own hardware
and am not in a position to review patches or maintain it going
forward, so remove myself.

drivers/hid/hid-hyperx.c stays covered by the HID CORE LAYER entry
(drivers/hid/) and linux-input.

Signed-off-by: Benjamin Blume <benjaminblume@posteo.de>
---
 MAINTAINERS | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index a5b2219..3343b27 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11878,12 +11878,6 @@ L:	linux-input@vger.kernel.org
 S:	Maintained
 F:	drivers/hid/hid-hp.c
 
-HID HYPERX DRIVER
-M:	Benjamin Blume <benjaminblume@posteo.de>
-L:	linux-input@vger.kernel.org
-S:	Maintained
-F:	drivers/hid/hid-hyperx.c
-
 HID LOGITECH DRIVERS
 R:	Filipe Laíns <lains@riseup.net>
 L:	linux-input@vger.kernel.org
-- 
2.56.1

