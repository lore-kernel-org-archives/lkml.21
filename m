Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224924;
	b=NMeRTIY88CJiwC2zzrRfDb471CoaPYhQ2tWASmSOY5HKamlN12GvW0eUEgsEWKjjc7d5
	 gZMSm387iOYrY3/hLjhDFF9fraSepGzrijTo8wnEdqO2FpAhPGHuI9XFOHpKKarGty92W
	 6EUz/tQPlAI3KticXnvgofKWcWfCQgF9PTCZm9FEYnNOt/m5i24WeiqaPRAJYC+SvwFz+
	 CVoNiXAILK2cAbjr4gpnW8j649nTgjFSoegtUvDd7ZVjlihzt+EzL+7pPmqKDI7t3x2SV
	 wi3BEvs9OxC2us4tw4utLUufdWTi4SeUoFsZEEiaJjmmEre1w+95SboynS6OBrGo+Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224924;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nSKsB4jxpm4xyyNflDDqZwB6al7srQ4yYCsAAvWGnvI=;
	b=MQmCsIegGdcbJK2tD1FMJp3kk0b35BUPaWhpZX3vjzmq+Sp2Z6JYOAl8HfYu1BDe//am
	 eXni2gmkzBKnbujLtAikzxcieJfhXxOi+W5UzIR+OC8J68PAJdt7SA6NkG6THS7r1uVPY
	 3drBsw/xD+Al8raH7PQHrEFZxduhymDL9rdY3Cv9jk3y453lBMXl2jIMs9EJURR7OkyjE
	 zTaMYDROCbe1yCyB7W5IWUNud8MGmmQHnqemFY8NjSEgG9rjeg1OuDndaQQ/DbxlFlz1g
	 gl+xBUWIJ/OU8g0quphzu1MU6IEsrOFm7OPaljQfRVqp1OBl9o63p2Vn1Uw9FhG8Nbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/WwvepP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CA0606A329;
	Wed,  2 Dec 2026 15:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/WwvepP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224924;
	b=f3V0PysDkXmo5Djt1nimh//KnPbiIqWw1xEcJJSaF9OuSKmfurIl3BYpUWDiE9zsRxCy
	 j4/x1RY2PXFaWb+RuDuRpc4I9S8Q0yza5YY8aTosQO5GaskT2ZTcEUPurYR+2WrfHTMVg
	 Vy6fj10PqJgmNg4Z99WFdyVY+2C3ymIzEYcZCYe6TUHa7WayiovdH3C8Dm6bu6v9Vk5bn
	 pTQHOvGDP/C27jixfvFQISWwf3kAN3Luf800RpJK7LFzbB/wcnzMlHguNvfb2rqS7lT39
	 Xeoe/Z6GL8crhZEzqaesf0rcn2BR8C3TY1k4HPz4uyU38sH5GpwwUHbdr6OxonW0l+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224924;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nSKsB4jxpm4xyyNflDDqZwB6al7srQ4yYCsAAvWGnvI=;
	b=RcrBDK1vn59tiiPnVP+Z6qaNE0uF9be2mjqrQZX0YQz68rIVDp8aEXc17BSNSdlA+Q16
	 9qko7UxZmn18mm1NH8maYOqFDw58rhdgB5903k/DQjx7wMtP/a0ioJ5ErI94PSadMLhGD
	 QJIRi8Exeb9UKGj4xITY5ktXdP6Kzudd91b3d+FUiFpbwjy/LJh0Ojit4WE0vV84VZIKG
	 5ANf+BZh1x+JrL9+AzBX5uXKEOlExG8MX9syKApJgz6K5DwpOlhOuu35fFPcnIZuRN3My
	 5QlnmfBCdRNePrWj5I/6+Qn0qzzX04mIjKnnjkzpOE8QdlrwpxiZEIYxKGDjfMpZsqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B95161F00919;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224924;
	bh=nSKsB4jxpm4xyyNflDDqZwB6al7srQ4yYCsAAvWGnvI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K/WwvepPRpnQgmwK9zFr78vbCW+QKjWXxXtg7gskzPLfDyIt33AKLPTHdzIflT8GK
	 QjWscBzzrAjj811f6xHUIXqPr3X8RemMH6iUvoMXUz18skR7gL9ZkKab2bErfpbRWd
	 Oi8OF4F7RMYb447yLM44c7dtOrSV6iUsuE8SfWK5AtVB6s9Zvbm2RptGZyH9nN85QQ
	 bAy3OMXM9hFXgvhJnih+MMKtcwthrVybJALi0qS4Rzk3b6oPaRtTgLf6/gEn2Cwy7M
	 zygCec/T2Et3BMYWfOM0NrRKmVOtOm/Wntzu2DYeqUXd/xwuovxqlYK3wOycGB3Lfs
	 t6COI0kYfGdBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1225C4F4C9;
	Wed,  2 Dec 2026 15:21:33 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:27 +0100
Subject: [PATCH v5 7/8] MAINTAINERS: Add entry for MIPS RISC-V SoC support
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
Message-Id: <20261202-p8700-dts-v5-7-9d8829ef4841@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
 Anup Patel <anup@brainfault.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, 
 Chao-Ying Fu <chao-ying.fu@globalfoundries.com>, 
 Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=913;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=ZJvf49si5KqHQv1isXMeLQqxt/Hhb8/bQsfjW00EDHE=;
 b=hasXP+9L9x2bNWS1UGjWlgHeBGOz8J91jZ7lqK+r4NUJGg1JbU4NxPBd21bpNXCXHZrDr8/tZ
 yXIVuwyfy+sAJf650JyRYkIQKgOpZ7zOzGvk2c75L/OfazeHqyXmmKG
X-Developer-Key: i=aleksa.paunovic@htecgroup.com; a=ed25519;
 pk=Dn4KMnDdgyhlXJNspQQrlHJ04i7/irG29p2H27Avd+8=
X-Endpoint-Received: by B4 Relay for aleksa.paunovic@htecgroup.com/20250806
 with auth_id=476
X-Original-From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
Reply-To: aleksa.paunovic@htecgroup.com
Content-Transfer-Encoding: 7bit

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Add a MAINTAINERS entry covering the MIPS RISC-V devicetree sources
and the board binding.

Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c2414447892c24d58595059ca27b18775919ac12..7b6cd49a4fe2626a946a9153f1ca545d6ad28960 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23542,6 +23542,14 @@ F:	drivers/spi/spi-mpfs.c
 F:	drivers/usb/musb/mpfs.c
 F:	include/soc/microchip/mpfs.h
 
+RISC-V MIPS SoC SUPPORT
+M:	Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
+L:	linux-riscv@lists.infradead.org
+S:	Supported
+T:	git https://github.com/aleksapaunovic-htec/linux.git
+F:	Documentation/devicetree/bindings/riscv/mips.yaml
+F:	arch/riscv/boot/dts/mips/
+
 RISC-V MISC SOC SUPPORT
 M:	Conor Dooley <conor@kernel.org>
 L:	linux-riscv@lists.infradead.org

-- 
2.43.0


