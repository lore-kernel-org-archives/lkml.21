Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922905;
	b=droO3akV58+ubutclcV2a7XHgilvuYg8JecvKWPmAkXmH8oSaAH0ym2xhLDo4K9GLoto
	 sa4fICVEKFsfZTIIqloUj3eeCdRNNynQb455y+vPznz17zyTSTyCLWdj4YOjrqvMm81Dk
	 s0ApmrYZ9hWIj9ErfQpuYastd4tEh0PZ0HTMYhiG28VUvxxPdFAL3ZMRNrVe7yfe4XvoQ
	 xks7zzJLSDrg4A7M2D1bndJUmXg0TXhozQ5FMaaza4q+JaAF3OffF2jU0X9xhYzKDN9Sk
	 uZAXSwI3FeBwovMxbb8XLkZ6pZDWv9ZSa5N9aRywdgVMAMc7lh74G9SBavwKU8cqusQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rGVPf57t3OaTzLHJEcq8GvxICUK1lwfWtUc47C2lXyE=;
	b=fOE5Um2z4/MVEB+Xsh0ug4JINAsQvAXi1Y7/zoeCPkaCEF9nOeKkTpJJ2954ZNDqXySw
	 0MUG8m9m/HOboSAm26nhnM5c/JiKFznExgYoAjRPKFN/btQpoT3J20JzNIFhMC9ly1cr0
	 o0/2T8tbACmli4rUQf5tOVvhz91M5V0X4B7crdbg/4PRAGh5Ra4zZnp6GxXNkALNQrCki
	 Gyz8o5HbSbrtaLqIPsTaqgcNB/NBReeOmbPIkWRvFtQiGj7sCnJbvnPMOEtwsybmmrJ5s
	 PjFVZp2dEKNKew3aV1VNBfttl1FO6O7H8Vj322UlS1QlnD88nb+ds+8nck1+Aj9wq9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pv14fO0y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C665C606A32D;
	Thu, 10 Dec 2026 17:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pv14fO0y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C481F00936;
	Thu, 10 Dec 2026 17:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922905;
	bh=rGVPf57t3OaTzLHJEcq8GvxICUK1lwfWtUc47C2lXyE=;
	h=From:To:Cc:Subject:Date;
	b=Pv14fO0yCTN/DtAqrmPFnnr66r5SIjYLkVFRhjxqOLKVg7NwfpnSPPANcrEYp8MPe
	 5ndFzbMEaaoV7SSh2kIKR7EMHQUv3wh111OaM/hPCJ0Wh/3GgpaHrAnne0YfFJP/FS
	 NI1ckyJQTeh0CFi6PP3uUuXOjLS+glb0Iemio+jfDDNwC7aYbXtXEXuuzuXhtUh/0Q
	 02m8J7fsrpjBZsQhpaxcanyne8ZTyaTIsLJKgRKxWobUFeYp86L+QsMEUUXUbfsMZD
	 alsrI66QFVd+1aJJ+0bq+WGvcvwsFLqZWkkWnLhU1e5EmuvkRRZp7hT9E9qCBjYPKn
	 i8iIkKq/Qzj2g==
From: Jisheng Zhang <jszhang@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/2] reset: add Synaptics SL2610 reset
Date: Fri, 11 Dec 2026 00:54:37 +0800
Message-ID: <20261210165440.7773-1-jszhang@kernel.org>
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

Since the v4 of the above thread:
 - split as Linus Walleij suggested
 - address sashiko reported issues which are related with reset

Jisheng Zhang (2):
  dt-bindings: reset: Add Synaptics SL2610 reset ID
  reset: add Synaptics SL2610 reset controller support

 drivers/reset/Kconfig                         |  12 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-sl2610.c                  | 230 ++++++++++++++++++
 include/dt-bindings/reset/syna,sl2610-reset.h |  80 ++++++
 4 files changed, 323 insertions(+)
 create mode 100644 drivers/reset/reset-sl2610.c
 create mode 100644 include/dt-bindings/reset/syna,sl2610-reset.h

-- 
2.55.0

