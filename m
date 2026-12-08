Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757191;
	b=CoADn0ki3T/5ZpCMz2vFQt7PMZ158cO1AeHndR8mm6k6fvV/rhaF1SxiKfipJ/A5b+FP
	 m1ookKqTK2DDoFGnJ+tVbdrK/ElWiqRqHqDUrrTC1ia6jM4EX83ic6+Z3Fw8VC+QuJG4d
	 9wMakHCMZr3KytkBeUA4rRJCCK5XOuIuNwPkCJKheYRPwXQb52Gm5MTV9u2q8JyeXODEw
	 vYrh/V0lLF0rIMLoRttIJK4XTVRb4rfmvYyNnLcW5D3aQrKAZ7OOS/2wqssw/MSsouOsL
	 P22kj/qTKxtBglE6Sio5wsHFjhQg5o+AWOaV53BLvIGXU2w9i3eE6oxTq+bJx071tFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GpBEKcRxRSPQ4GjUKAh2SVeZQQwFrGnZADmcsMttsG4=;
	b=5hp0c9NhGpbIPw6mOm5rs4tHp2Cca7XcqvGdRbP5AyaZDubljpIjZghwJ7oyiqvvudy3
	 QJ/9jGfR/UQ5YcYPctBqVGAglbO7qLZ5U8Opd130JepfyywQdV4HWvBsvBRcEzV1HNR9s
	 5ocd/x15R+zTt8Z1uJSKoLnUEJkJXMxoQ+sKSTePebrsGesblKCwZg5MZ8vH0MVVJ8+jL
	 YhYVo6liRRRx/J/0rw5SCqvRoXH5iA0BRcrXfVc7Jg0e4aKaK+g5Ra1pNyo8ZtWirm50r
	 WGsHxz8Q9yyWb3/Vz/FPkyxmX1BNnIOmHJBLg3Qv83UWkyglsVdJUj1c6yv9U45nNgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii9yvQQ+;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CD1606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CD1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii9yvQQ+
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db5e13b0cso176036d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757190; x=1797361990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GpBEKcRxRSPQ4GjUKAh2SVeZQQwFrGnZADmcsMttsG4=;
        b=ii9yvQQ+qVSKWJ4EfXXDXIAZmzfeXPZlTLC92/rdwW/8WDWJ+tRr/Dte9E0KHFIS/M
         CzxwBp7ZQRbd+kpoEM0wkSda9jAEiP/IY66r9Zr6u8lhz0GBnrA5orCtMlylQbwJkV9x
         9T6aXWQxvDnXVK0a1Jv0L9vjmbsEdjiu80RYJtkQV0c7BF0hR2QXYRx2t3N2WvqRUlQy
         Q+f3p2Afb4/xwVX0bRaMxV6nATLYwU9EkgsF6b3qDWwS4923aKE/o6uPYcAgJdMSu3xV
         uUg5gOOj9eVxlfHqDqcyVDy6rZSasLAu38ZjyuyjGfHWAzgrd3AeqJDBQttMtj3n7qxp
         aSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757190; x=1797361990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GpBEKcRxRSPQ4GjUKAh2SVeZQQwFrGnZADmcsMttsG4=;
        b=Umo4mw3LnNxhN3KuYNI7y4SdyYdHir1g45xzCGV2w5uaFXG9ZU+FPOEPMprzAwHl0M
         9G3wdZmFKwJFXZ6itu5XWCQMDSjyuDeVPeNKObApqZaXJW2NT6EqPoAlWEmbMHJ2hoRy
         nsl4X1NvAIfd+5U8reDlKZYI3ZvBF+elFUPSu7auhIdW0haCfqrkn8x2go2rzgDJB7vj
         UhOvNjZT9/ruCrM+u+9wtpacEbabWHcnZdXVte6o5Q+2aEv3Y+hyh0bC0Ktn4xTz5GDJ
         5B/7ayHUPAQgQ00IvmQS3i19+i4IgnVj/VPePG0mzPXMgTH0vu90C0S92xMxDxhmneUs
         JD3w==
X-Forwarded-Encrypted: i=1; AL+hErG3cShdLJ/C5/80mTJGYbzbLszBBKgSUYfcifja9glcC9Q+OG3FkjtdnhMssRVQe+KGImZ+SNyHYtAv4UI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRT7PuXCZ7hhbZQ9RZHNd7E1sHa+G9cUoUAruyRJcchDloAcFa
	6bBnofkeer3VbhSF8Z3sKDCHRJUm1Pk8RZqEN6LMHCg52YmKGVrK0X6f
X-Gm-Gg: AZFdTZf6Hn13fT2j3ZpqiXL/c3+GfHMCIFPLEkyoOGom55tsKwsoOsF6dY8+dGuh0mx
	l2vXCtsqDu4xU7o5eF8EVF7gCFDC/Ntck8IgzfvCjq/Y3ikBbdVC0JBwDhIeBMCTBZ1gOMZni7P
	4OjzbzHyYIULm+EVXmQMnKbwR23HdTg65+QwIzEZgKvP9FX8ZgXHvDH/rUyypw79/4fy71EVcTR
	rG3lAkmenpQjNN6jXXoOA/x4jufgzGEajuws3N7LgI8cQix2LT8i3tRWNtlSTMYqM5gYyyPz9c2
	RKYpOrNXemDO9aNly96zokX/FHro4s1uZIUUIv3CTM3zRGIMu45wDYxB8EYkEZi1oMGeOlD+H6V
	LyAWFjA7MYJHyOXNOameKxtF3iD+UYfbrlgQurfmRwOmMuHdm3ztH9wazCxduRmsoko65k3iIyJ
	apwnUeFp8oKLgwCGX9aMvctlI8HFIyxCg6lDjBaijWdeagJE40ySe3Z0DHNZ/x49pxEOZhLYXLo
	zUz3Xc/X1t7DKsZphY12kSGs/NsU4yvfqKFLy0ii2uZrbz0ulmd0xnhUA2SweT9XUHQvDeTxzWX
	OUfjstpI8g9I
X-Received: by 2002:a05:690e:118b:b0:67d:a224:6c0c with SMTP id 956f58d0204a3-6802d94573dmr30529d50.12.1796757189953;
        Tue, 08 Dec 2026 11:13:09 -0800 (PST)
Received: from localhost ([2600:1700:9630:9b0::47])
        by smtp.gmail.com with UTF8SMTPSA id 956f58d0204a3-6802cac6b3asm225742d50.8.2026.12.08.11.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:13:09 -0800 (PST)
From: Amy Yau <ilovecashyau@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-kselftest@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kselftest: devices: probe: Add Raspberry Pi CM4 board file
Date: Tue,  8 Dec 2026 14:12:24 -0500
Message-ID: <20261208191224.1499-1-ilovecashyau@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Add a board topology file for Raspberry Pi Compute Module 4 (BCM2711)
to test PCIe controller and NVMe device discovery in devices/probe.

Signed-off-by: Amy Yau <ilovecashyau@gmail.com>
---
 .../devices/probe/boards/raspberrypi,4-compute-module.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml

diff --git a/tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml b/tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml
new file mode 100644
index 000000000000..5cf01503502e
--- /dev/null
+++ b/tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0
+- type: pci-controller
+  dt-mmio: 7d500000
+  devices:
+    - path: "00.0/00.0"
+      name: nvme
-- 
2.47.3

