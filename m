Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424206;
	b=bkgja4Z/Lg/EJ9cvEsFEOaY6yz17XRyQmy/zAL32mblstRrbGOYyVEfhhxa8FPRLoGde
	 jtokS384Vj4ICvISwZ3qmLa8LJj0GKcf8kGm7SCLUSvcBsSq7qmjY+mUBdItC0wxqRTkm
	 dw3b9fNZC3FXGrBSKCVWdkLu6qhR7E0628okomZ6KgZNMn00J5yxMzP4MDqnX1UcOg1Hw
	 EA3162VrI72q76TRlyHHwKuxTStCGuIm5iveNWgVyiJMbba+kj7h1NMqpJDY0cOdw38pn
	 VoVLr0mzA37BKz6Lw0BY70WSGxB/tQ29TQWkXw+Y2BxYYxC46gV6xdpzKHAdMCb/amQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9vlpOU2oUgmcTueue7ZmXNtmXvW+lsf6uocZvn+rSsM=;
	b=oqha0rRFtWOVtxJQrvKfA+elooK+TQlUkU3pGbJvFVtjMQVMd23BmbL5ChsxC7+6YD3N
	 BvA4QInKd5VNbqblOacv9LR/4FHmCL23W16Sx7RYCfM+llbzw9A+4i4D01VTcu1/kEk/D
	 oMiOa2lGrClgjvWjwrmHYpx5vJkm4oUQ54z1FSq54wJGW4o71ywsn9LQ5OzWm/JOaTKTS
	 evtiSTyQdwIWYiurnoxKCL/AUU6RBHTJGdGzDIleBS6EFYAa89X2vHfSjsEuZd14FCA/O
	 n+S2CdKjEfArrYdsvuh/tcnZ7rFJY7MjpxMulbZHtd/J3B1bFYcstLTS2seaYv+1X3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9MpnVdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FCC606A322;
	Fri,  4 Dec 2026 22:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9MpnVdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 375E61F00936;
	Fri,  4 Dec 2026 22:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796424206;
	bh=9vlpOU2oUgmcTueue7ZmXNtmXvW+lsf6uocZvn+rSsM=;
	h=From:To:Cc:Subject:Date;
	b=d9MpnVdThMc+QfNq71QWMS4m4rPdNBPCbyTrI1Y/UHDdcf+wJ/If9D8A9SlONlh+l
	 bLKLbg5XqcAQPOsNTgOi6vGdVp4DvP5imIszfKWLvgLepGccLdk30PcOV2F2yijFUd
	 eF2bn2X+FqToitwG4gABDRokPNL13Yw6ItfM1wyHb7y/za1T4782N6GWxCk6sTRXXV
	 N6m2w6PHFcVPmogp1IgmSYIYFtFxWMrzr/sDtZMlEomt00B8YlimbURFTzRoYL5BVP
	 i0/FC53QztoJQ6O5tN4nqlMNhSIvw4hHEeMXa2o4brlRvgqS6BAirhaCHJoNGqdDZo
	 f/yKlSuoKxRiA==
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: Add Marek Szyprowski as DT reserved-memory reviewer
Date: Fri,  4 Dec 2026 16:43:11 -0600
Message-ID: <20261204224311.1662421-1-robh@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Marek Szyprowski wrote and now re-wrote most of the DT reserved-memory
handling code and agreed to be a reviewer for it.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
I meant to add this when applying the series[1] discussing it.

[1] https://lore.kernel.org/all/e42637d0-c800-48fe-b943-4ec6ac540d82@samsung.com/
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 56844fb31dab..61518183ab35 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20940,6 +20940,7 @@ F:	include/linux/oa_tc6.h
 OPEN FIRMWARE AND FLATTENED DEVICE TREE
 M:	Rob Herring <robh@kernel.org>
 M:	Saravana Kannan <saravanak@kernel.org>
+R:	Marek Szyprowski <m.szyprowski@samsung.com>
 L:	devicetree@vger.kernel.org
 S:	Maintained
 Q:	http://patchwork.kernel.org/project/devicetree/list/
-- 
2.53.0

