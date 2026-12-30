Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620371;
	b=cWC5UvOc1IN2xX1HVSXqAnLfNQyrUKzmb+NoGFhn9O6bGPiaPNfSZfOeiP2nlW58rzYe
	 HjB7m0hW9xvov8p8tE88WI17GwRM9hWcjADjmwF6nJyYHXD0IhkUFT+MkO0gJfNVlx4k9
	 NHyE/wqExUtbnfhkdfNKE4uf0l+kf/18FbvvmUlXzomP8bsXzO1u5zFtVCpjBrj4B8MQ5
	 DRuajx+BeArvMRjkYqzBkZGHF93P6jH07wvb7VMXP9XM7jpgdFXI9GtFM5yDaqhOtQhJH
	 RGsoSm7npH+0PaU9qZehy6N4G1/ltUUFfP8IrzzBbtevO3t2N7AEuUIf6AJtHFJelXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620371;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2HPtlRMhv6VTOrIkHsSerBrkz+uB/12ttrvN1/dDLE=;
	b=RqTVJb4gW4OMJ7LJRA28zqSgR2pa0vf2daSFIfbnpJTPG5gRDZT1YIByb3gjr1SGgoov
	 v1FiJguKlSEZx82KLW6VSAUOErLMu1WzGtQwRaA/P6IFA8bIuWgaAADd6qan29dgKcz3U
	 Z6VWAJVePXxOm2r8AJ2k2YHRnHLkjJ0iueSqoeHMuWhQStxuYhWE7E7Fu3p3BDeeKhXYV
	 0H6bkW0lZinWN5IumsheXIDdzBAhxGgGyPuGcZiwGj9wqe5nEYGFlB3VAwQNzWv3ZB5Oc
	 fleKXJNEH9HJrSbaCh3gwdr13A3TNs2Gb/+PSXomfzvDLiEBQbj84tW2DttnzVfjEyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E27606A696;
	Wed, 30 Dec 2026 08:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E27606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 6E23020076;
	Wed, 30 Dec 2026 08:46:02 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Date: Wed, 30 Dec 2026 10:44:37 +0200
Message-ID: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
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

Dear Maintainers,

Please consider this two-patch series for inclusion in the MFD tree
following Devicetree review.

The Volla Phone and Volla Phone X use the MT6370 to drive the rear
camera flash. Neither board has LEDs connected to the separate
indicator outputs. Omitting the indicator node causes both device
trees to fail validation. At boot, the MFD core also registers an
indicator device without any LED outputs, causing the RGB driver to
fail with -EINVAL.

The first patch makes the indicator node optional. The second limits
registration to boards with an available, compatible child node.
Neither patch changes how the camera flash is registered.

The MT6370 binding passed dt_binding_check. The missing-indicator
diagnostic was resolved on both boards. Three unrelated charger
diagnostics on the Volla Phone remained unchanged. The MFD, RGB and
flash driver objects built without warnings with W=1 in both built-in
and modular configurations using Clang on arm64 and GCC on x86-64.

Testing under User-Mode Linux with a simulated I2C adapter reproduced
the probe failure before the fix. With the patches applied, the RGB
driver bound successfully when the indicator was present. No indicator
device was created when the node was absent or disabled. The flash
driver bound in all three cases.

Earlier testing on the Volla Phone confirmed that the rear flash
remained available with the same driver change in a downstream kernel.
Testing with indicator LEDs was limited to simulation.

Thank you for your time and consideration.

Yours sincerely,
Erik Inkinen

Erik Inkinen (2):
  dt-bindings: mfd: mediatek: Make the MT6370 indicator optional
  mfd: mt6370: Register the indicator only when described

 .../bindings/mfd/mediatek,mt6370.yaml         |  1 -
 drivers/mfd/mt6370.c                          | 25 ++++++++++++++-----
 2 files changed, 19 insertions(+), 7 deletions(-)


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
