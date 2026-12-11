Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963695;
	b=g0J59vFmKOts0xpkgyQNM2+C4tM5TyzN1xGgibES6bHbvSZ7Qm9lVtd/+azsd78NeY0y
	 JgbXnpEKyfsFHYuHvvHxIvICVhxKOHbAcWQAw9RS8piB1MStx6Dj3UasKwCIPmezwAxfz
	 k9WwuVNywZqAx9YT+i5aihhc569npFxKvPTYyifyUGq7kPswgQ/vLyiuD0+/V6QyuQNoL
	 +to0qXVibdp3y48or90CLeHWqXkTRc2QT9khRjmaeLNhaxcSEum+Qc0AxPTWOAayoFEzO
	 2+Kp9O0m64qn5GR1GqaSUZS4iP6jdc6d/MgGr7kmjL11bLpp6xsf0aMceReKOBKFctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963695;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=/87nX3aPdhqnAZYbUanByRX6a7+5OsPV2eYuRWwYc5I=;
	b=MeCceArHWLyaXs2dx828wbRj/60ETGeRkTAwjJbVu3YEp4XWxXeHKL/v1ThJI0wm343b
	 eoq5AkZjAFUFjJqrwaOOhxSlaL8pTTS8WIYC4Rn+1Bn5JrW5t+I6Lw2+sEDOwfdJJaUJw
	 u4V187zCSCF/tA6/DoZqclw7TLfM58/8nUT9Ct7Dts2crDwXJ0vnxGUoG4KIV4s8MKQWb
	 7hA0KUSQo0ZOZ0qhTMUu8oaAdn0dKsvYr0Z7IJA9AEHRzWKQhZaLg7YERI4mLrHAEB1Xs
	 2JntnMORUFLmou9/M25yc+fhy+2o/xH/9opUCc6vDYdeEc9WfruDs1SzNLJHABgps3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=qBfQ2Nsv;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nk2XCcms;
	arc=none smtp.remote-ip=54.240.11.151
Received: from a11-151.smtp-out.amazonses.com (a11-151.smtp-out.amazonses.com [54.240.11.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F2B606A329;
	Fri, 11 Dec 2026 04:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F2B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=qBfQ2Nsv;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nk2XCcms
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796963693;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=C3onEou5sUv+c+aytwhvGc9w09IPECKqXdS47dvPMgg=;
	b=qBfQ2Nsvf9ewgFCEQ4a/ggiPS8yMPhoc3yUXh7PqGzYhoy+12TdXRY9qIepMyfQL
	2H7XytNvWnHRNVpGMmu/dy2yVII+49VqkikKhF2tciN5KGZ8lgfOaC/rLNG774MzIIu
	k2B0qIqfXpqDx/slq9/d9RDvpnZbguuWZVVtpR7E=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796963693;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=C3onEou5sUv+c+aytwhvGc9w09IPECKqXdS47dvPMgg=;
	b=nk2XCcmsfWtt7NHWi7Ie97sFC7Bt5yv1cm+IPjTU+HacHZVSzQ638vvlkPW/W1h8
	u2j8rDhqrWL5BKieaVgsYdsd0pJJFhSCekK5qTDJB7hG4JnoAh/Jqta0Srp0e1h7M4C
	+SgcZUJCMAdkaJ6DrETItEccIoxo/IPdRj9g53yI=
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
Subject: [PATCH 2/3] dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a26361f43d-02afcab7-75d3-4d22-82b2-1481a3639c66-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 04:34:53 +0000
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
X-SES-Outgoing: 2026.12.11-54.240.11.151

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
