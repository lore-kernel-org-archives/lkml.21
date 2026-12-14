Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262777;
	b=2jcv36L5WEgIlAcHSAdxdDU5vqrDWNQBhGjfFuduweM67zfJQQQH2OwqvqWdFJYgxhcr
	 o/pdsXYlW6ifJ6gKNGiWeeUX6DzIpyOuQs9uhrjFKyveU4iAEWsBdy1OO/+FYjVy2K21T
	 0oAyp7F7YXB2TKvmUdyl1e/Q7KKzSaaVxH/7EtMQyZWWzXD12+6y7KlEutePkXAH37E9R
	 jCE3mb902wKBVgg5gFGXPhBmDIxnON6dtci6LJ0DxVynGmz7VStlrJxxumi14/ge+BERh
	 ngMAzXVXaScz5lQbefZgEU3eMUAa78Xdzv3dh1V0j+fC/nPOJUIoyoGEuBEAgTO335g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7WfkO3MLX3bHMiDcrLnVINNEju+Ud7bh6/BCxrQ54no=;
	b=FuVQletEoHJA2Bi73SN2hsAExpF6Sv+LU1SQoM/SgNqejfcAm2MonEgEGUW5/5vgT9aX
	 lRK5BlEIBGZstIPQdjbwdi/W2PmYL2IswMQCQ26CewAi6Ke0XL/r76o6adJCXDW6KzauC
	 jIyfVYaJ9UNBGf5EpmszgZn94Z0335LNQvcV97D+Rl6YeCIpBbFhuOiFv32iCGibhj9gY
	 d3rbWMb3ap9FnNxPmomm57uNioM7SM8Jy++I+/C+P1gccRvK/Ur21FljP4TdMueYjxYZF
	 5xep44+nGFWo/djuRtr6/NKKSPOO6RMikQrVVbZupW1UMs7uoeQCKswRkXJG3ERu0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBeKRS4r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EF1606A31D;
	Mon, 14 Dec 2026 15:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBeKRS4r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6D21F01568;
	Mon, 14 Dec 2026 15:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262777;
	bh=7WfkO3MLX3bHMiDcrLnVINNEju+Ud7bh6/BCxrQ54no=;
	h=From:To:Cc:Subject:Date;
	b=JBeKRS4r8eW9C3W6c/4y8MPQRienjdb1sTN6kiiWvtSV63UKB31RRc8dGNcWJqDax
	 I34KfUs7bq/P4BCRYGjBQL6IaaWFMzS6ooyJSYLIdZ63+U8UO7DFBoMHtefQFyip8M
	 //V7xUPIMKrbTuu4is96Jnt0PtBTMBFCpnV98I8T/Z9ZZSFDdKotHF0OoSSYgg2Ghh
	 +a2rrj+8BIqbYatryKz4OwHSRqTmYg+ZfzbPA34MM52ArlswMRamZ0zK0taKeVhhsF
	 +YnFq4a4jONVPi9tZtG4QNz6q3wA5S1zQtY1xtTOuAOQwxCBaK/3rxYvW4bx2N19NC
	 MVZjSNN2n1ovQ==
From: Jisheng Zhang <jszhang@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v3 0/2] reset: add Synaptics SL2610 reset
Date: Mon, 14 Dec 2026 23:19:08 +0800
Message-ID: <20261214151910.16693-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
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

This series adds Synaptics SL2610 reset support. It is a subset of
the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".

Since v2:
 - select MFD_SYSCON for RESET_SL2610

Since v1:
 - remove duplicated patch for dt-binding reset IDs

Since the v4 of the above thread:
 - split as Linus Walleij suggested
 - address sashiko reported issues which are related with reset


Jisheng Zhang (2):
  dt-bindings: reset: Add Synaptics SL2610 reset IDs
  reset: add Synaptics SL2610 reset controller support

 drivers/reset/Kconfig                         |  13 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-sl2610.c                  | 230 ++++++++++++++++++
 include/dt-bindings/reset/syna,sl2610-reset.h |  80 ++++++
 4 files changed, 324 insertions(+)
 create mode 100644 drivers/reset/reset-sl2610.c
 create mode 100644 include/dt-bindings/reset/syna,sl2610-reset.h

-- 
2.55.0

