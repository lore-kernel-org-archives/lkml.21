Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967586;
	b=Gv0HM2y7ZhusDusqLHR7UDa2zdGpUwnsBt2peoYqx9yKPJ6EZ0eU93bN6phJlySOhWY4
	 pIQK44vctc5eGdnbh8cX7347EIYlWUO2KX1muL3Xp8yYWSSFd6iyN1DvFwQmrti867Ejw
	 yREwiexrMxkfoDVWimLy+nSU1a0HdYzbFEbqVPT/LtIQgbOA+2+8iOKgiHSaDylJ0NPqo
	 0FMQWhIcMIll4mM506NpdWVN2wOizas4HgfSTd/KrggAFruEl6W4ABgqtt18g65CvU4kQ
	 zpjMd319x6z0+3ss756xlTpu+HzM7RzQK0rYVsBKx4wUtNFA0zdsbYLfUNPPrQJVbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967586;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=/87nX3aPdhqnAZYbUanByRX6a7+5OsPV2eYuRWwYc5I=;
	b=aF4/ocAM5HAAU8T0AXYTNWjfEw+peyIGgW2+ZGaBksRrU7BfoBxLuHCcM1ZyiDfmrfWo
	 PoMUuM1y/s+eKGdX5dRdQZZsWQZwOAhyjWUnJhQbV/28INRwlM6sFmyUOm+NnNXpm1Bg5
	 +vxUvZ6CMr/S88yFaLfAleYzhGOpIOMmAtSNaYPhiuqtIxsLLbcNd1csuPd0u1xMzRX8B
	 eU0aFpycaKCEDnrtaKJEtmdwIHRZSa5V9vv1EjLw/uCTwSmDwWTWpX37qKwPnPHfb4u+S
	 qCdstx767NAAPiZKPM216LXdNu64wmcBZXvnZhM4RfYKrT5FGJkW2o4PSvOyH1o3e5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=Qh7BJzY2;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=iTnQMLsL;
	arc=none smtp.remote-ip=54.240.48.48
Received: from a48-48.smtp-out.amazonses.com (a48-48.smtp-out.amazonses.com [54.240.48.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C66606A31D;
	Fri, 11 Dec 2026 05:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=Qh7BJzY2;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=iTnQMLsL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796967585;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=C3onEou5sUv+c+aytwhvGc9w09IPECKqXdS47dvPMgg=;
	b=Qh7BJzY2KfqYp1tYC43t6szbws7NU9j9bOWak2VA/wNhtiq5uYNu5JI6K9wtDcha
	ayyfFj4WKe2V/UIVjhpEp7O3xZKEQI0a8AHbLC/fz+zAB2cT6Rle/mGW4Np2v7sWp6D
	bf5E59QhNBEYgvQD1Nxa7/WXnN1DLPn7yDAVnumc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796967585;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=C3onEou5sUv+c+aytwhvGc9w09IPECKqXdS47dvPMgg=;
	b=iTnQMLsLjkept1yQ93hShe8xlMX1sZi2sBGBmFSow21ouTgek9pg4klixcM8J/y6
	xx+vafaY5LvA6N6EUOTyROh1osDgM4Urg/77DzcqQX8ShUs+nrg1uZjeFBSToE9pVZc
	emOIpNRIjNfPTzxXt14xcTzhHL7mj1dSWDG93Ays=
In-Reply-To:
 <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
References:
 <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2639d55da-beafecde-d3f5-43d7-a125-5fc4778cf7a1-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 05:39:45 +0000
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
X-SES-Outgoing: 2026.12.11-54.240.48.48

Document the compatible for the NLnet XiGuaPi V3, a board based on
the Rockchip RK3568.

Signed-off-by: Aethersailor <me@asailor.org>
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
