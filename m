Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718997;
	b=Ek99ko/miTfBc6L5+Jdfs1NNyUt3ltKN6dwQtG74CDRbFlap5wCzoJn1lkYQMAaOmW6s
	 Agp5Ae/0CM/9PlhB1arvpjOeaEBUWo2j7byRETiaZvXEKhVwv4r+3bZ1RZDv546w5Odac
	 HMxIESWUu++zh5ZyUk05NrsXaLhMxGjct7ZJDEjqTNKD8JaVvRNXCHYZQPPAFOot5n/zg
	 zGJTuxIIxx94PxaVS5pasYrEmyCbtTn45P4qqXD5CQwzcTbj6V/VjMGVfFAT6OHMoB3fF
	 tYhNrA7eJqxD+OKRxMsepWm0fBEX9O1vTP35Jf518+C88Wy5cS3aSS+oBkZHlyvqERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718997;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IXS+K9tyCAAXX74yhFDzsIu4HJCJviywNK1mJOtilGU=;
	b=jyU/e33dDg7RuuM/X9MlMXVgIy/V8gsL9LkzK+RpXlCY1dSeVzFDiDInKKl9bNdxnWgc
	 N6rPlYnR+tePFJO3yG0mfkay/udGIHG+IlwUatqARj989lqZeLj4Z/a4B5UUg/cn32voa
	 h4Hj9A0BlXI+b0MJsXkF4E5mSJtM8I8dW6t4WM09rUyxaps54PoH5w0XWmPAkcEJ6Y5vp
	 PaxBZk++x92jzgxPD77GyFriqa9cb9ny8PEMJRuh1hIKkPZZ92Ai19oR+ekyxOm18zhNc
	 kdC9BEmeWZLKsiCMXKgZB+ONxjnnPeatGiVBc1U2hMrqpIbDepOBO8uoSkhJ5UJu9ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=POoZ4pkA;
	arc=none smtp.remote-ip=91.218.175.135
Received: from out-135.mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABFE606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABFE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=POoZ4pkA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BUSGsktgUEeN8+zpaPiAVXOmEnri34asNKKBDahwIH4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798718994; v=1; x=1799323794;
 b=POoZ4pkAix4StA+LpwWmfyFyJH6U4qvstgi7L+aXEvXf/BOM4YPKAwZ2Om3rSlFBNBxV4GFs
 6GUvOW4L1p7ghQecP+c+qkEMgAQBvVhQbfi4GEtyqq1CQc3YXMgpQSCmOyMSeIb3IkvSfsTJ/5E
 7sefOGdZb7r/xg8NA+vwAXg8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e1763583943c035e;
	Thu, 31 Dec 2026 12:09:53 +0000
X-Mizu-Trace-ID: e1763583943c035e
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Collins <david.collins@oss.qualcomm.com>,
	Trijal Saha <trijalsaha2012@gmail.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 0/4] spmi: Add a GPIO bus controller
Date: Thu, 31 Dec 2026 13:09:27 +0100
Message-ID: <20261231120937.36072-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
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

On the Google Pixel 8 and Pixel 9, the host can only reach the clock
buffer of the modem over an SPMI bus wired to GPIOs. This series adds
a controller for that bus.

The modem uses the same bus once it starts running. Since the controller
cannot detect other masters, the caller has to keep the modem in reset
during a transfer.

Trijal sent v1 and I am picking up v2.

Changes in v2:
- Allow SPMI controllers without registers in a separate patch and use
  the common binding for the GPIO controller.
- Sample data on the falling clock edge, as we already do for the ACK.
- Hold SDATA low before releasing it during arbitration and before the
  sequence start condition.
- Stop clocking the bus on the first GPIO error and still try to
  release both lines.

Link to v1:
https://lore.kernel.org/all/20261231021325.365078-1-trijalsaha2012@gmail.com/

Luka Gejak (1):
  dt-bindings: spmi: Allow controllers without registers

Trijal Saha (3):
  dt-bindings: spmi: Describe an SPMI bus on GPIOs
  spmi: Add a GPIO bus controller
  MAINTAINERS: Add an entry for the SPMI GPIO bus driver

 .../spmi/qcom,glymur-spmi-pmic-arb.yaml       |   3 +
 .../bindings/spmi/qcom,spmi-pmic-arb.yaml     |   1 +
 .../spmi/qcom,x1e80100-spmi-pmic-arb.yaml     |   3 +
 .../devicetree/bindings/spmi/spmi-gpio.yaml   |  61 +++
 .../devicetree/bindings/spmi/spmi.yaml        |   5 +-
 MAINTAINERS                                   |   8 +
 drivers/spmi/Kconfig                          |  16 +
 drivers/spmi/Makefile                         |   1 +
 drivers/spmi/spmi-gpio.c                      | 364 ++++++++++++++++++
 9 files changed, 459 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
 create mode 100644 drivers/spmi/spmi-gpio.c


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.56.1

