Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086550;
	b=FSWpWhVjZLEL03j2lXH9K67x5DMeELJ7CdTD5804o1Mea/C0v+M0PhELbUwuz5nYkEiN
	 n/zkbtmn31CHm61HkSG6y0eY1RhL/3BZSQDjMNf4NdDwezBPDqJJVroBkUpwI3d1NGETR
	 hq5vzmf38t+QpvzKEgX4nEolgsps85gtuyviz+FVnXzY+MizJz9FpyLpZjQPhIZZTKh2a
	 9zaTb6JkuSYzed3TVR1zyumUDueOeg4xbl2JwGA8HKvitbOvMHFEVB7dAJSyIZVtZkgZQ
	 BnKsnGEKdYMimYXlmUQVu1452jrgvNF5bDA0xPpwxkCn3O9cGuMk7nNSG894s9hFYPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086550;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=kUEBP2d95oA+SsPKrm6W4dsvw2lTF5+KVVwXfO4FJjo=;
	b=QeJiYq8PyitUnkrPO6sraFJGkGXWo1BmNjMbwSJmsOwx7QpVgEjChxWXIp0Q1mu/jIY9
	 ZlmxeoTgr8x9rJNtPkhazKUMVhdbEUNBwMJ1BT4xXteyy+lsJV9LYFics/gbChHFAP88K
	 GaCAAyOoi6+p/+79cW4L78cAl+cf+Xk0YlCIi2/ak/AxdkARRWfKiwQTZQKJrZxCgon1r
	 A/HudAIBGA+VQ5rd9o7C9vEnEMsIZyP64+nEGJVLQXfqAhX1gavM1+DbeiYXYtkdymVO+
	 1vzkZ9RwcnkhYNmUWpyQUuE77haeQclI7L4L4nO9NJB1TlOVWPUlQqScQyviOVwLg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=PQI9dpSV;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=GLx+nPjj;
	arc=none smtp.remote-ip=54.240.11.136
Received: from a11-136.smtp-out.amazonses.com (a11-136.smtp-out.amazonses.com [54.240.11.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5207D606A31A;
	Thu, 24 Dec 2026 04:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5207D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=PQI9dpSV;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=GLx+nPjj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1798086549;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=yY2WOLRFqz5ff3ZeioWS2VK2gjftTNb8w1nbPDowRlc=;
	b=PQI9dpSV3U9mDYKrZ8XB9430eTRmotLhAW7ja9k5FCOCFxj9S4DTGyAyAJdL0OfU
	MzYR2M8VmzV1B0xbnI3stoNOFiJenCsjOxnCE8z3WXm+QZN/vnpyMSDWvZ8jhJz8+ar
	pgx8FAbm4qIQzwiz/iugeaJ1TRu4aA5JhfN7GysA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798086549;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=yY2WOLRFqz5ff3ZeioWS2VK2gjftTNb8w1nbPDowRlc=;
	b=GLx+nPjj/DLDa4M8ZV8hp//pQ/c78QBcF4PYyTLA2w6SA0x+Zr0Y5vK09Eb2q9jo
	jS7Mu+QVoqO+2YVVSLnE3SKHMEQoLykPf013MvfsOAXhH7To/DBTtyTfmilzkk6TVOo
	QC5HXDYVaClQENvic2XuYVquEb5VKggZcHG89z48=
In-Reply-To:
 <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
References:
 <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, andrew@lunn.ch, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2a64f5e48-bb5cc635-f63d-4f02-805d-a47402fd5e82-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 04:29:09 +0000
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
X-SES-Outgoing: 2026.12.24-54.240.11.136

Document the compatible for the NLnet XiGuaPi V3, a board based on
the Rockchip RK3568.

Signed-off-by: Arthur Saylor <me@asailor.org>
---
diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml =
b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b..623c821 100644
--- a/Documentation/devicetree/bindings/arm/r=
ockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -879,6 +879,11 @@ properties:
           - const: netxeon,r89
           - const: rockchip,rk3288
=20
+      - description: NLnet XiGuaPi=
 V3
+        items:
+          - const: nlnet,xiguapi-v3
+          - const: rockchip,rk3568
+
       - description: Onion Omega4 =
Evaluation board
         items:
           - const: onion,omega4-evb
