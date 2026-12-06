Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575476;
	b=ZK10yMKjuM/SuH6TYTnDQHDIPt066rFKmg5AHRTAjwJ4kkZIilw6LtlJT+EU5z/vP0oY
	 qtXYEoXDjXQ99S6r1IiVmsRs2m6HQkCyLuaNWuilHGew7IPbYQ7+HqyFypffN81SyFn/b
	 D4DnKg6tWzrRXK+t3SOq7fA6GAMWg+ytQs3bd/Vkbe62PsebKBWSxp/73UiIW7AIfzVfu
	 gIdimRnCT+K8tclhT7LXwCjYjpv87T3WhsTjT3YCTXcASjSoq7WcTBiJETISc+L+DPav5
	 dt4cs60AMRyQcITNvocJ7bnZ1mcJmK0FE5B6JUqUOOWkB4DyGpu+c+XBHDljNMnf42g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575476;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=BO8v5plrH58BRbYI2detZo0dybne+jpKHsnK7I06LGI=;
	b=rYoDVxGbIY3r2f/VqeEujdDfrwX7VlHSnD9zjBRdlX3BgYEM4y2TRCxY6dAfKHRFYvo/
	 BqaAki2dYiTM0zaWvx1VZtJcTNObqz4Q7Eo2lKJGjBEhY9HJa8cQrvBPKDsvrtgmP2yJS
	 EDEZ51Nmy2nXoTHo5HNlzowf5Jnq5DFxTZgQmKvGnEuJTJUw2udtXx1qdIRTTi0CxXQMZ
	 xsuEcHXWA0/QQZM1JhBc/XlS3GqPI0habgdHkNp94qlEZZ6V8SPYMuC21RXgEr+31WiKi
	 wXiqrfAJc9KxL7LkkPBAOMwZGzjWvsDFfGlG+GjlcIMjYvhHc1R3ZXpy7TuVIsvM0OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGKHSxzH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2AA60A3829;
	Sun,  6 Dec 2026 16:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGKHSxzH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575476;
	b=AuA/n1DChIaD+Uk+iwHJi4FELWv5DIO4UZhHhouuJphb5EoY/M3ZACfYx5r7IGcMPj41
	 ko/3wSUNMBRpmAHaUDCDfv7mPolCFtDFR/oHwQoKxs9S+kkFGFOpFsVneIjNjCxHSjs7L
	 pRQN0bs5QHTlL7XCgY/KrpnhnqHUxnqm8H9qHQIUN/QjHU3Q4WG8kSK50CVl5LJTqbOsY
	 eiWWfvq293GukEVqnwjdD5dx7ffqzS87rt/YPSfS3r1lvFLak/8JFBHomtl2X0azYWARe
	 f9/2Kr5W6hDsPl6LaVftFCC5zdGNFqOZz7sQTHs+YANReP03qwYUKj/W2IZCmfGLb7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575476;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BO8v5plrH58BRbYI2detZo0dybne+jpKHsnK7I06LGI=;
	b=LsIIUQh6E6dZFKACS6O6el/Cj5Qs414LvoyHGgtTmW5KESh95Mw4/p3QsA7rMbgsrm2P
	 OTrXzSz5YkoiIAJzwgJpA4/mNydK3Ys6cNoDS86XwOWmiuBtDttTeIiu6+M6N5rV0fAbu
	 Qp5lZRnqn4I06S0Jaxl2DTohg6SMJV4ewgJqkCVb9/WC1tUT5J+I32KKotb/uWzWMd+Ll
	 FHvPfB830vSkotoxe+wfMA5TUV7dZGsTWNX93g0U5NxxofvxyxWbZddnEDcqaUSv3jTe1
	 RFcHAZzz8Kb5nDqpeggKz+ZebKxJH2XS1xUCyzdpi1vlWM0e4abFgoT+em4GvV8Gbow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 757B21F00A07;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575476;
	bh=BO8v5plrH58BRbYI2detZo0dybne+jpKHsnK7I06LGI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oGKHSxzHsH+P+yfF6Qd8XffpcXWy9jhONEeXYRxNzJjwyzWYbqZXFvV4ib4dHq7wV
	 WcztiFTEcXoAsbifSVuVo8YTSyn/YR/IvxcvNNDnmW/J2T+lxXE/oXRED7Tkztr0Oe
	 6ujCoh+7wHNBPGC21Lrmz2bXl58+qi625wjsbh1TSelryBqN7CYBl1Ee5mgB6grKcf
	 kZZD5jbk2hCrJVej6iB50mC8//V6whrUEMQlGUj11TxsapxmZztyYBs/RKOh85wDln
	 n7uTf8JDcH3j9M6a/3fQu015V5Aj9jx1z/GEw0nHdF+WJP3Fwf9VxwZQL9r3iNRu+S
	 cIV2REy5AEvpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C546F507FE;
	Sun,  6 Dec 2026 16:44:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH 0/4] riscv: dts: thead: th1520: describe the CLINT as
 ACLINT devices
Date: Mon, 07 Dec 2026 00:44:19 +0800
Message-Id: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NSwqEMBAFryK9nkDS/nCuMrjQ2GqLZDSJIoh3N
 36WBfXq7eDIMjn4RjtYWtnx3wRQnwh0X5mOBDeBASVmCmUufK9SlKLSIxsvsqZIUCPJNI8hbCZ
 LLW9371c+7JZ6IO2vyGtYmpdw5F/tOE4cluj7hgAAAA==
X-Change-ID: 20261207-th1520-aclint-6d942c2e0573
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796575473; l=1341;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=mDNDAhBpPB6krtZbqRXOOnxIypauo6FighBhCvJmlNA=;
 b=ZA98LF4b5k87VCwGUWGu7LhUWnOWE1d03s3goI08EMzx1fDC0jQ3UCNBdECu8vJOP7C9ciNJ9
 KdHjMbGor0MCfrEdTuwexmR6d/ceFfvh/I0CV/27BiMOktXT31M0QUg
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

The TH1520 CLINT uses the T-HEAD C900 ACLINT layout. Patches 1 to 3 add
TH1520 compatibles to the MSWI, SSWI and MTIMER bindings. Patch 4
describes the CLINT with these nodes. Linux then sends IPIs through the
SSWI instead of the SBI.

The SSWI needs firmware to set MXSTATUS.CLINTEE. Guo Ren's series drops
the CLINTEE check from the SSWI driver and adds a C900 SSWI compatible:
https://lore.kernel.org/all/20261129-sswi-v1-1-003d9b8b9588@kernel.org/

On a Milk-V Meles, the kernel uses the SSWI for IPIs on all four CPUs.

---
Han Gao (4):
      dt-bindings: interrupt-controller: thead,c900-aclint-mswi: Add T-HEAD TH1520
      dt-bindings: interrupt-controller: thead,c900-aclint-sswi: Add T-HEAD TH1520
      dt-bindings: timer: thead,c900-aclint-mtimer: Add T-HEAD TH1520
      riscv: dts: thead: th1520: describe the CLINT as ACLINT devices

 .../thead,c900-aclint-mswi.yaml                    |  1 +
 .../thead,c900-aclint-sswi.yaml                    |  1 +
 .../bindings/timer/thead,c900-aclint-mtimer.yaml   |  1 +
 arch/riscv/boot/dts/thead/th1520.dtsi              | 29 ++++++++++++++++------
 4 files changed, 25 insertions(+), 7 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-th1520-aclint-6d942c2e0573

Best regards,
--  
Han Gao <gaohan@iscas.ac.cn>


