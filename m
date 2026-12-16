Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411250;
	b=QV6VeKWm9LWVJLXRBAJzPjgq+mLU8JsmvEWP7P/TLmZqLXwYVoNDHSJWJEFwBvt1H7uX
	 Yaz7T+ES2J7qTR9g31ZfDgX+Cmg4mBToBmwM5o+7XYBcqZGMBPZNvBgQ5ARAqP0C+42fO
	 hV9fOBRnPwe467dd4PEYTtxWP4ULV/yyCb7SIXLENrMTNLsi4XRLnvImnbPUlpkSsAxMV
	 jeXoxTgj2ra0OYRe8/0iYjOIOsuTjj1rLAbaoypPC034OSgi60v/qD+r9U8r3BpHxcmqL
	 J1ioEMq30KXTLeVHL4WOP+f9fwZrB7HI1RfVtJHhUnQx5Q7I1Q5reiLoite+VNsxH6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411250;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=kUEBP2d95oA+SsPKrm6W4dsvw2lTF5+KVVwXfO4FJjo=;
	b=qgh9ceMgi0d59Wplz4QUf9y2RZC+bKtByPtu1fXvLpjGUbmh3qXZDd9n2Ske4WChzkN3
	 iTauYso07XjHko9fD2lnc3so4OGkfM1JzI5IoPvC+YF3kpVlxke9w4DYUa659qwAYznyU
	 4OmX8ZBKAOsIvbo5qfFsyvW1zVx1cgDoFHZZ5qdDT4sud95nMDik7PFQzRm4+z1v7YNpx
	 eHfEky1OtbWegPNuYA+CVZ/jD8GhD059g8sGM1/I2bBoAScvQWt4bLkBH2WTIur25dbK7
	 GLStxd2fkIjHWU/qfd6EzHLSm5hQTYOgtmQods57IjO8oiWlGcrryyavZq2iEdcMuoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=i0oDiOLd;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rlLf5Hj6;
	arc=none smtp.remote-ip=54.240.11.142
Received: from a11-142.smtp-out.amazonses.com (a11-142.smtp-out.amazonses.com [54.240.11.142])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03833606A331;
	Wed, 16 Dec 2026 08:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03833606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=i0oDiOLd;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rlLf5Hj6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797411249;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=yY2WOLRFqz5ff3ZeioWS2VK2gjftTNb8w1nbPDowRlc=;
	b=i0oDiOLdNlJVrpJ03qmtVa4LBer3wuXr0D84qJ0pE9l+B9N2APiXPK7LmkKee6/G
	XjX+zgIt0EsqGd8AREwuCuq2T8XkL8SKbCC7T54qdVwkeUxoDBfXWDGnSHbMBusU2Bu
	N5t0m9CNPV3s90DCxrA14w2sfpc6zeT5lloZrwcQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797411249;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=yY2WOLRFqz5ff3ZeioWS2VK2gjftTNb8w1nbPDowRlc=;
	b=rlLf5Hj6SmrWftXgirW9FOzqEI1+H4nr6P1YmkXdvfyK7zvTSi0rUDaj2Btiykto
	QJdvwip9Pfg/0XmuUaD4FwugXR3DUgKDU18RsXa4L0VjU0LQsO/iRaAfSVBUCUHFMb5
	Yy+k3q6fB8gR42yFwy+ZaKV7ZGl+p98ODfrO3Lyk=
In-Reply-To:
 <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
References:
 <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a27e0f1abb-f429778c-b8f3-45f1-8fe3-a1b662245559-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 08:54:08 +0000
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
X-SES-Outgoing: 2026.12.16-54.240.11.142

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
