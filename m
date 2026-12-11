Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963689;
	b=a/rLmEhdCHaU0+fQll7DUn08fjNNPIo09uPs/BAKDVuGwOB6IGZ5TU9p8zajn1p0IpaL
	 uWnG10NhreWxOavw98hZUb2S71y9EzxfxXGkKFFxF/KIm7O7DEzFiued7RTjjs67xrJC1
	 tXQPnDgEnE1eZkfCCJFNSU4M+TiZZefMXCSXhP0JjnmCECAMEGJHibfHX/CYENu2qMHWx
	 XwP4aRH+wy8GJlcN+3rjgmRp+qAfCoBHPm9zysdrbvU7akUdHggTqnOZmXaZld0kW9KLp
	 jVvobk0YOCRRCZiMAZmA4jxukKWERwBOCEg/WESo684vgBI/7w+A467jkSi+qc13ReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963689;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=L7JBtvUUVN+RqJl0+RUNSjC1+4wATxANPQfqAMkRUmc=;
	b=5mjalsjkacv+46emVuSxZbxnME48XML3gR8N6OlGjVCmYVdv/DHSAoTQRiciMxjuJqkx
	 QNiBHqkHx0fAb0x+IvSOV0tTeotz1F/hWxqToVvtk4NaFZddnTK1ULBwqyk/01KakOPLi
	 u36bbnAXIOizWTt1kXQ2rEuD6MVJhCC1HZWe8YeQhCEfnZTgWM0+kHcaTrgqhUmq3d/OX
	 yyKbYfpyavZxA6sjb+xePSwn8rCL/aNmhvL+hwe7nZSITb2WuJH98pplLO9/GKyIIdOL5
	 GSip32ZYntTrPLyXylFjTK9XGmA49f7/zU+eWBx5ZZw7N2UzqJQAuu/nkXHEPQ8qFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=QbZ8LjFE;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=RtzYePqF;
	arc=none smtp.remote-ip=54.240.11.149
Received: from a11-149.smtp-out.amazonses.com (a11-149.smtp-out.amazonses.com [54.240.11.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F60B606A31A;
	Fri, 11 Dec 2026 04:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F60B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=QbZ8LjFE;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=RtzYePqF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796963688;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=xvAi4ArKVRJLBIOJ1P5FLUQnY3t0RbNEdhqZj8xPzXQ=;
	b=QbZ8LjFETsogAokoBxoGPSII+Tsd7exQSfm7gRXEYp950owwN2BWUPRRzUTjBgr2
	V3VhraSwgZoEC2C3BFL8zsSWJeu2jc/FQTpt9nPJn9+qxIFU0doYG6ZKVpw/YiYAUdP
	vAh8KBg9CAvG7DJ5MvBBEq37ouD77jlVpt1aXBJo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796963688;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=xvAi4ArKVRJLBIOJ1P5FLUQnY3t0RbNEdhqZj8xPzXQ=;
	b=RtzYePqFR03+QQLSNuSqmSBWVRbCCqF1Q5LI0xjb5NI+6l0C3Ds7Te2Bn0GoJXzo
	PswVZXB98MCkvvTADhUOLNKQ5P1HbZLnWT99obwx8LhYfIndIP7HkVtajaScLvrvcb9
	FlyQFWatyFyhM8FyWJ0MgtNCsBM9PtZV7oM8nVDg=
In-Reply-To:
 <010001a2635f1257-8c41961d-106e-416b-ad92-44090471db29-000000@email.amazonses.com>
References:
 <010001a2635f1257-8c41961d-106e-416b-ad92-44090471db29-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a26361de36-a2430c5c-dec6-45a2-ac26-bfd34ba2a652-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 04:34:48 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.11.149

Register the vendor prefix used by the NLnet XiGuaPi V3 board.

Signed-off-by: Aethersailor <me@asailor.org>
---
diff --git =
a/Documentation/devicetree/bindings/vendor-prefixes.yaml =
b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06..de58f84 100644
--- a/Documentation/devicetree/bindings/vendo=
r-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.=
yaml
@@ -1214,6 +1214,8 @@ patternProperties:
     description: Nippon =
Ceramic Co., Ltd.
   "^nintendo,.*":
     description: Nintendo
+  "^nlnet,.*":
+    description: NLnet
   "^nlt,.*":
     description: NLT Technologies, Ltd.
   "^nokia,.*":
