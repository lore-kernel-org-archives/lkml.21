Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575476;
	b=ekyVk8iUYG8wYIyitdwNnQ3PwI+h8uzmorLpnMGZACnxJgIZhM6DCea25I7mtCXTrR8j
	 wDaFshusrT9rRtjSQIMzLeuBFkbUZO0GrVdLMCf7ejXKcjgz9JlG3BZ+akPHE0M3b6kSV
	 vazJOczdRbRtxwtsx9GWVwNXiCQEz46mnrTxZIzS/Nz9f4GtJbEeH0t8ErYuhXcMVJZKe
	 xtPvrRLA12hmXx6Xb1hKcpMp5u2zwt+5YsagT5WbwwbN+XWaWr7LadF5zoSmeGpMH8qmz
	 U2fufbUdfR3rvyLQ1qsTM+PHyCY/1MQRUcwKpvQTYPWXIWCe8U3zWUPgpoSk6oZOFNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575476;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R3R51vj3PnvR9x3DZNbg0wPIFoM4tkhNmWTgSiL8GTE=;
	b=HF9nCOEr80dKq89RmCPL8B9Cfupco0X1rMyfbnQ5xHRNYgZlo7aL5B3Rioo8nIJzcuQN
	 PAzSQKK416kL9YEDVo63jdRiF6AcTEiAOjdcvyqg8syai9aWmi+6KE55fbxEHqfHrkoh1
	 VQLsPwgMBEJ4BrjC6VoXnZVpRZQ1BZ0gwRZqQ7BNNa9XgtJ2ISbdRQfPtzbLda6S0HIMe
	 5UaFelVKhxkyEsZie5AwG3YeURjlkeQZ8pEl3USs0I0M3L1gZ/XZIpu/VBaMQOFt9puN/
	 pSSO6Awyh8dASWrrD/3yohqwXkh6XDX1m0bAiUjW327CWTvA4lo/1FLpfE3BwrVDCNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ9YVTak;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C75D60A3832;
	Sun,  6 Dec 2026 16:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ9YVTak
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575476;
	b=oJPrT5+7POsEGCy1BcYD2uj7MxSmq8bo8U4ZI5XVRHj3O8Q3M1Rn4eT1irl7fGGYIykc
	 ILIG7dGzLDw00daSyjhCAL+6iJYOnHgASRZ9IvxXKPyORjJaTAsTitBEQWD30eirCvslf
	 QuxTPFWMgFiBKK0F4DhcDqiHZoXWjqvqELi8RiJSXtWmnR0QslDMJf/m15VosY2TFgux6
	 JrlIMJ+jbBuhhwV6jP0VI7dtusKtYS2KVDQYXU6l2b+Wq4DEcs/R21eEmoqcxsf+2efwd
	 tXjhKhOb30q35II8Y6Va6IlkCvWLrtKR448jRH0ydbdrqp1RtwTe67TtnvocgVKUYJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575476;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R3R51vj3PnvR9x3DZNbg0wPIFoM4tkhNmWTgSiL8GTE=;
	b=11RGi4QmoV/LzRnVr0i+QVktnyMnv9ThzAMNOTLjDbrf3X5nj1zx6+S58rDh7hN8vqLA
	 1kt0eosPu50h5PDQtBH37v86lMc/3XOrzpuh5wa1Uyx7lXxpvdFwh2WXkZiiqtFEM8CQV
	 2EOo3zsPxQ2rQQ32OlJRitG2ODAEwh2E9OGD33cfpeojRq9DYuyo89XSmMtKtHKFSn5ZL
	 RdlO1LbMDZ3c0GCIRz8bN3QrC+AOIhDnVz8E2CRYuyIbzIOrZyRjKSDA3hZDuT/oddKaZ
	 Wtxdp53595pjBMvUMPD6JmkKE0zByNVOprLESg8UEMCy8uf8tm9p20lJuEVNEzR69iA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76A581F00A10;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575476;
	bh=R3R51vj3PnvR9x3DZNbg0wPIFoM4tkhNmWTgSiL8GTE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FZ9YVTakrPD/NPjkU5bVsmZXsX81+WG7hubN+uIShryGFXZVtkVryGdldLjTao/1y
	 mFoeySej9U8vQWQeR6T7xTCbfUCHd9FynXoDGy2DuuGrUium3MrVDPD2B3WHbtC2en
	 gAum961DlZsmxhjv+WPvQX4BFtN5jcJmTkyR1cq1kPohX8Br3H6hoUIEKOFLdT3q97
	 XSg4qhlr6BXw6po1f3HPsF1G/M8rJLwMbm7wOjqAmXFeEKusTL2RyMwDINVTFQx5UI
	 o8X7Y7shOg6mWDtfdLBML/9wcHoHw5nJu/XU0QubcVCBiGpkmS2x1Yo3gAZDza73CX
	 vBwZzUuszVoyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F310050803;
	Sun,  6 Dec 2026 16:44:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 07 Dec 2026 00:44:20 +0800
Subject: [PATCH 1/4] dt-bindings: interrupt-controller:
 thead,c900-aclint-mswi: Add T-HEAD TH1520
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
Message-Id: <20261207-th1520-aclint-v1-1-44c738580a61@iscas.ac.cn>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
In-Reply-To: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796575473; l=954;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=F0Y3UJZ1mMw9LBbdheICvpK+2iWnCbDyHH9QFnBNW5g=;
 b=l5SVHi1a/LcJSwB90YbADwIDGUt1IZfMHY+6CaVA4F4cZzGhI1I9gFdeRKxYNirVmBPe76cZz
 sFhB7pAXNfBBcncLd7p2eGdzF26huWmcJCeCnRoMb8XzSkloahKa62K
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The T-HEAD TH1520 CLINT uses the C900 ACLINT layout. Its MSWI is at
offset 0. Add a TH1520 compatible.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
index d17f5613612c..c4c9f26b69b5 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
@@ -17,6 +17,7 @@ properties:
           - enum:
               - sophgo,sg2042-aclint-mswi
               - sophgo,sg2044-aclint-mswi
+              - thead,th1520-aclint-mswi
           - const: thead,c900-aclint-mswi
       - items:
           - enum:

-- 
2.55.0


