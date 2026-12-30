Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595650;
	b=bM/Fj7x3P+cFA+gJMoWg0CCJwTDdDunM0KQO/SxMbkfb5Djskc9IQpli1cpP8E17ecaS
	 ACUBblQW8ImaYBPn55nd9GJm7CXHgGtvCE7IuF08Czf6LYEpXKvKt/ZFTrs7n9kqm2z9W
	 M2TcIjKhOMybnqbHmwED65bxGrDtaUXLSKL3Q6IQTiwsFTPL5GLV6Z7gSeW+ITEc+REXa
	 uDxIEUh+Qp60GsRjusUTQpLwfuZ7lp0K5iPU5Jt98OukoeIpfVndc/81VtFbncZ8wYwuw
	 OE/udW4M8D7+RcLr1JrNx55yUXwrZm2e4R2il5iWsFGJ1UX0lGYFjQW7sM3yCHxzgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595650;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=14QLiqAvyZw4raaLMz/2fWOx9sYFfUQsvwMCWr6tL9g=;
	b=40GJjKk+FshlMhSMzTKq6v3f8gEIRwb7VbCYK4QmQaA7WyPasjPfTD3NaTIcolezEoiu
	 2F+sG/UH1MnPAjr357jKDINxUV0eXJ/ur5uOooEeDCQmMm9bqIoO83pnpOKhowhl/EAxq
	 3hz6iF8FW40DE7vwkiEXQrKP1EPXEu29Q4Bx60HXvxZs9Odt+nHxVZdY5GA28Jqi1Uwst
	 Wkb9xTMmfZTQtM/O7yfH6aKx2zRezaZIU6kDNbz//OCxRCEoBSeWNMTnIM8mX4NVqr2wG
	 p8PeHAZwUa1Y6FoHQ2RBoxudvFfhYlq7yb8IjtrYvDizmgp57/910LCbKxGtXejEKRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=g+cbo+ZX;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E72606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E72606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=g+cbo+ZX
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 878081780A7;
	Wed, 30 Dec 2026 02:54:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798595646; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=14QLiqAvyZw4raaLMz/2fWOx9sYFfUQsvwMCWr6tL9g=;
	b=g+cbo+ZXdgUmZMIBHaTIlEKJ5TGImqZtSuF3EyR/8r3EkN49TfS5Nyf8NXEA2fg5f/FL2E
	B8Lbja/qE13hE06IjBD4SFbMgY/hkmy8LmxQ02pmj8uOx9hCp4IwvaS9ArXyOS2usdRW1s
	DCyBMZMDiB0//FpWlhYjSi1nJW1GP5BLTIdS5sl46F8dskx6m9+rQ0AzDkZ1bSHCjwtmGZ
	8Sod03l/CikuGD04y7uWh83wkrcW3/RBbJNKRzXxpWgXeromA6HXK0MNn6TF1sSFSyLbut
	fmxJO4w4zrBD2KOinqFv6pDLVQRDp9YzCQMK2tPqTYQaw88Q4K/+G+Bj6hAM6g==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] iommu/sun50i: Fix read-only mappings and system suspend
Date: Wed, 30 Dec 2026 02:54:01 +0100
Message-ID: <20261230015403.2105669-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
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
X-Last-TLS-Session-Version: TLSv1.3

Two fixes for the sun50i IOMMU driver. Both bugs came up while looking
into a display that froze after system suspend on the A133.

The first one is independent of suspend: read-only mappings were never
write protected. The second one restores the registers after suspend.

Tested on a TrimUI Smart Pro (A133) with kernel 7.4. The A133 support for
this driver is not upstream yet, and I can't test on an H6 or H616.
- Register 0xb4 was 0x05550000 before and is 0x05550aaa now, also after
  each of 5 suspend cycles.
- With a debug patch that maps the buffers of the video decoder read-only,
  the decoder could still write all frames with the old register value.
  With the new value, the writes are refused and the driver reports page
  faults ("master 2, dir wr").
- H.264 and HEVC decoding through cedrus gives the same frames as the
  software decoder, with no page faults.
- Together with a fix for the display driver, which I will send
  separately, the display no longer freezes after suspend.

The patches and their descriptions were written with Claude Opus 5.6, an
AI coding assistant.

Leonard Widler (2):
  iommu/sun50i: Fix write protection of read-only mappings
  iommu/sun50i: Restore the registers after system suspend

 drivers/iommu/sun50i-iommu.c | 40 +++++++++++++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 3 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

