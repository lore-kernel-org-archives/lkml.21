Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423289;
	b=yXZ0ke8ilM5H3a8bEAdJcaAD6KuwRjOCYV4nrR2jbLgj0TjdEcHodhNizpRd/6sSWcaZ
	 wDNO7fFpRgljyw7Cjx3d8sgA4DNV9YrAuuAaoyvmjF3rMFDlbKuOcm8EmO83+tj4r8shO
	 Q/lFh3bRvtWvlyETFkXux6LNH8+X4PiJ4XvMoyxYypHGlNWJ+nrZCt7QVmfGD+WPzyURS
	 F/wSJ/7SkpLdCCu1MqaVoan6ZeBP8GVDMj38lWWBX4moTmJBbnd/86e8zN9KiApbgwjTU
	 iwzeSJxIIwy7SheBr3ecGkNbKLcG7pFaePn7KmvwHYw7auGkdxispYZZVeXyyqH0KMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2gjuRXdRg3Ue47V394WvSlgLvU4ndEdoBTZjHHjsEwA=;
	b=QYs3OpCmuhcxrSqLFEP6DB5z7RdCWL8CT8Ugn36I28VHFSd4V3TJB1nxXfAKLJ0OCuek
	 fptJjVEDkX4ifNFytC7MSa+l8t8bdc5XQ5WAXJtbuVqTIeR3DvBVJCFI/Oh/gPdipmTKk
	 HJlwAl4FIDczygOjTWcft/kwWgLVFfiv8dVkh0LR6fUB8Y8WrZLT1TCfc64oorFdpMSKl
	 lJ87MUJSGR+SZYdL0FqlAc3gbRwce0Gvc22i/2EHU4260tUuJmfYCa1HG7fc4gJWsSVQl
	 K6JUzYgArwxE6MmxJ1eOa827F7VL0ieathrqaGy/SIW2RWEJ+Xl168snkbDK/AyDdrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLT2g+hd;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8047606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8047606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLT2g+hd
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-85a5455bd3cso865252a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423288; x=1797028088; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2gjuRXdRg3Ue47V394WvSlgLvU4ndEdoBTZjHHjsEwA=;
        b=nLT2g+hdzips1IXcCKdD1hQWQzMUjZnvkR6VgiziGjHneumjqfH/GT3rUz73J1pZUC
         HCiZcnf/cGxcyCeB1MB7Nzp8fTPdSk/HR4qVQXQty/Tf4qo7uXwQd/LGGYBXajk/IanZ
         aayZGWddMr0FFfuGjgyHKuBNVyqz1+3kAoAGcfLQn8FcO9ZvwdXwsaJ6Naouy2++DbAv
         rIoqffbVT3kILWemhpni8xZWi6uJN6sE0g6BkTY7PPDRRRmWwxPPnnkL6loPg9ofOt1Q
         xN0UJfak9s8hLJl5YRVUdHpsuYOhB1EBIjbreftChwwWiDtX/LRMyS4BCOAZTojOWziw
         dYmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423288; x=1797028088;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2gjuRXdRg3Ue47V394WvSlgLvU4ndEdoBTZjHHjsEwA=;
        b=P7BLSppJDsGMRxZFiSgUz9yHEEDULKmYrGXLWFQgxCTQSGPmqkzxNBRi4tOnfZ0QVy
         VCexT+2cJ06yqF33nBte/Psjms6Si6X2SiD4Xq0YKCLhu2woKBU1exO9O1LUCqztIldg
         zcma3gLmD4tPE7HoHzlhD6TmefcznSrX03kMWkCp4M1JPJMH1Al7rvseqhJSKLxsjN+J
         dD9/zdcwBX2eKUVGVyhOmKrEF6k/uRmZNrq/hF4xz7I8rICBxQq6VWnzRM5isUQ3Th1P
         J5HOQnOhnB1GLIWuNqEJcdwg7GiuubP16uFG3fm47Rd/ibxKO+IbvCPAZUZbg/IGQUr8
         rbhA==
X-Forwarded-Encrypted: i=1; AL+hErGLTb6+RUuxrzcN9bXMLnY8LzqrQyMly9fXNFQe3cYRS504P7hl1lCNri/H8fAyVkfUrTJjOOO+ilL/Q+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JNRviGcF0HnKF3mX1qI/hI8rDhah+if2FaQORSc95zBSiqlE8
	Z8k7Us3DsM8gfz0ZpEmD25rJhfVdWFE8nrMGl4UcZ6u0gKqM4l8jiHVz
X-Gm-Gg: AZFdTZf7RtFzD+J5O4f3tuTClnMNMe1bLhcEK/BuWK5eXjWZTBZdFlvYy3Tl2Ba+kRf
	e7pRg0V75Ej5hh+IYdoMsY+jZayU5uJErnxb1nBT255tYikaJMXc6DnlNl9yK6nLGRafjUKPu6/
	zunweO55+V4T9nSKukNUXB9kkR/eV7iZt66BA/HST/OW6GKSTxcqUVTfern8OzCgQiljKJUTyby
	e50i4JhpQxkxAuKlYAODbxdNjC2dI/jabxf82FOzQ0YmnuJH9GoMGd+0uT/Zbgipliz+t0s5MdU
	aTLgVM7s73C/cCHKwXoTn3O+bK5nTsg/AV59BeNPTtEfKZSzsWnDTHmYmnmpYwFylb4K0GpweTy
	19AT3y05KLTgpWu+ZFL291LqV0N4aSWgpbyqwE9ocFG9OFP685h0CMeU+yKD+X4RudYBCT6HarA
	QX0n4m/1uqGwKtPDedidfFxzP3DIVMYmlfkuKv8Gn4qF4wpA60PvbE6Jn+99l0cI2zqrg/0JX6K
	Tb552CbZKrNerl8uYtA/T4d0lh+Fb5bAWYuqlQ2i6FRDIxre8WAXd+KthYKZzuUoV6LMJnhzz+L
	OGYn3kD9OgcEfolZa0Wq8ltdmascJsn4fuOyzfzv4G09sO+3k1D1FIfudcE9ywBFecbM0lKx+c1
	NOKvMxfEU7L3cYpKBUbXbUUNPBdG6GmHKtShr98wMAiiY95+bseFbsuUfz8qPb8clRdjKUPRMmq
	/2yd7551kZOuXYYP7ben/Ih7FfNN4ZowePYL9XeTxTmvQYt1cjuWL67wrHKGyY5cwhR4uyh0a3s
	g2b
X-Received: by 2002:a05:6830:912:b0:863:f35e:bf85 with SMTP id 46e09a7af769-863f8993cc9mr3831507a34.8.1796423287656;
        Fri, 04 Dec 2026 14:28:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3380060a34.3.2026.12.04.14.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:28:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/2] mtd: rawnand: serialize OTP and BBT recovery
 operations
Date: Fri, 04 Dec 2026 15:28:00 -0700
Message-Id: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRQW7DIBAF0KtErEs1gI1pVr1H1QXGgzNtDCkQt
 1XkuxcnXVhdpRKbLw3vo+HCMibCzPa7C0s4U6YYamgedswdbBiR01AzkyC1EGB4PvcTFZ7sZ7B
 h4PGEyZZ6iR+je6cw8llwYaE3Hjujh4ZV6ZTQ09e15eX1livzhq6s9DpxoFxi+r4+Yxbr3P8a6
 wHe6hYEeNd60z+Pk6Xjo4sTWxtnuTGlvM+U1QQFvTO68+C6v6bamvo+U1XTDap7apSSXqqtudx
 Wk/DjXP+h/O5rWX4AwgHGq6UBAAA=
X-Change-ID: 20261108-submit-rawnand-operation-locking-v1-1a0b8fe786d4
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Macronix OTP reads and writes switch the chip into a special mode.
Another NAND operation can reach the chip before it leaves that mode.
Run OTP callbacks under the same chip and controller locks as normal
I/O, including the wait for a suspended chip to resume.

Bad-block table recovery also issues NAND commands outside the normal
read/write wrappers. Take the same locks when writing a bad-block marker
after a table write or erase fails.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v4:
- Rebase on the accepted Macronix OTP error fix and drop the external
  prerequisite.
- Link to v3: https://patch.msgid.link/20261126-submit-rawnand-operation-locking-v1-v3-0-cd3794332f23@gmail.com

Changes in v3:
- Run raw NAND OTP callbacks under core-managed chip/controller locking
  and resume handling; keep target selection in the device-specific
  callbacks.
- Keep helper visibility changes with the BBT recovery patch that uses
  them.
- Link to v2: https://patch.msgid.link/20261122-submit-rawnand-operation-locking-v1-v2-0-030bc867f0c7@gmail.com

Changes in v2:
- Rebase on nand/next after the BBT logging change.
- Apply the Macronix locking change on top of the posted OTP error
  propagation fix; both touch the OTP cleanup path.
- Link to v1: https://patch.msgid.link/20261108-submit-rawnand-operation-locking-v1-v1-0-565010fc5f8b@gmail.com

---
James Hilliard (2):
      mtd: rawnand: serialize OTP operations in the core
      mtd: rawnand: serialize bad-block marker writes during BBT recovery

 drivers/mtd/nand/raw/internals.h     |   2 +
 drivers/mtd/nand/raw/nand_base.c     | 110 ++++++++++++++++++++++++++++++++++-
 drivers/mtd/nand/raw/nand_bbt.c      |   2 +
 drivers/mtd/nand/raw/nand_macronix.c |  32 +++++-----
 include/linux/mtd/rawnand.h          |  24 ++++++++
 5 files changed, 151 insertions(+), 19 deletions(-)
---
base-commit: dab547f4666f6649360053a95104b8c4480f46a8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261108-submit-rawnand-operation-locking-v1-1a0b8fe786d4

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

