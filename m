Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795979878;
	b=Nf9tYw7wfVjVRmjZT905UxsEd3i8ympzYNtpLzeP87CD50ORc29c+M5/ClZlsHl4AKkC
	 LPgwpthrFRel9bvVVGTDX7JVMVIHQyrOJrPn9uzwYwnIx7wihnhyaJkIurPaRx3EYFP0T
	 kNbdPyarGhuYmX1r3H2ugotT3/W97YBS7qpi4DvkSrM+/Cym89f2I8PdIw6t2E0SQFFh2
	 XRPQfcV7AIkzkNO8Tatf29Txb7dGL5dMxZM7V+PD9AkAIMUi9PkKp0L3A45Zb5eqS3cSZ
	 AXjnbQfZzgQRq5e72aGj9afq2u4wlLgqmbOQ5d4TA4pvvQSlCOc9R8fi/3NrA6lQZDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EKJlfAXr88g1KonR5HZO9YZfKtX0GtsFSt0qsmJF9lI=;
	b=0FtOfwERRrpymw9MiEtv/V1rqnMo2dYtdY8Y6SjcWOXuC8ztix8TbONws+lND6KoGj7x
	 EExDFfDd44V9OEWP0nkgM2cKG4aBdA5wj/0PEZxlNZbki95Ho6TO0o0IuZ2R9LoqSmIbY
	 I1uevQU/VQjjFzJP0WKeLov5oswNfWGO3YIBNv48Zprph0ZCfASV7Ld6jDa0FylALxsef
	 q9G2YqtwH27EtZzuuvjWrgpZF1M5Q2iTgOeZA7T5ZnO+mNDbHaBPa0j9FIobZnNvghaZP
	 AWZwNCVZHnunvpakJK4VUimigS2vFjg/HXQmaDMw9J5Xawh7bj++11utwpHiQBNJRCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=El4FOj4p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8813D606A31C;
	Sun, 29 Nov 2026 19:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=El4FOj4p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795979877;
	b=PvgytFD1swlOfkXhxQXju2H/B27wNpuj/4CamrAA+jPvt/VzbF5/Gn0cBNt0Ieyc/Pml
	 PTV8JtxKgxU1gr4rsicpzMKDANrnRELRpQ1+f4dW6jGUXMpqxjoT362qgBIzQC4ZYngnY
	 wFJQ4UnyVgf4aLtGxWVzlfFFcfUVts7D5csu1pw+WeocANQoVy7nduNk+6walLyFTC5Cn
	 F8EzZ7EakyrtW6rIyv1DP8BorZp2J7kKManYpjx45+cxNKuniiEWu5XzEGaHpypCc6QUs
	 6Yinn+W/NS1bLG+odyY17pGD1PF1rWAZfB0dHnl0gM6Ab+LmWPySY6j5sp+DPPz612Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795979877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EKJlfAXr88g1KonR5HZO9YZfKtX0GtsFSt0qsmJF9lI=;
	b=z4na8iT39vLFVhAbje18MbeMxiavH3H708EprI57+u/gLETlMfi35vpFmQPTXD2J1djF
	 Eo0jdCwoTkKf0OK/meAAcvY0mEoRW08cgIxpVwkrzdst5ijVEVM/EuAFsV//L9JsKm1vv
	 PoZ/Yxu9IiNscf6+kpC3ESqYqLc1Tc8uiEF08PbrbdRN+x1/aWAYz1VDiAxmavSR31dnQ
	 cRECcm6PlYR20Boqjm7eVxTCIQzPsSVbEUs2/To6+EuIS6W2MnLvsHYUCs1Gg4PPlmJge
	 YhpyCdqncJWkl1pWMP4hWXd06u3CQmQju2BSzNwdKcjkxZVdrd/crlNulRX1RvJcRIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 399081F00898;
	Sun, 29 Nov 2026 19:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979877;
	bh=EKJlfAXr88g1KonR5HZO9YZfKtX0GtsFSt0qsmJF9lI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=El4FOj4pikyGBcQjQ7arlyrsVCHBDvK/cXlN/z1gk1G1VifLFQ52LGYEsEY4Hsz+j
	 mZKj1TjHmFlyNWZdxV7D+vljz2z8GKMrCr/FLEvTSfQONxGj5FVt9XuMKpRDFkdG2w
	 huhzRQxDK4obBR4o8StbAADotvOwxEmJGT+LpLFnn8G8D2EaejyoT+9hZ/3zh0rqPT
	 L7K1mlkDeGH7sYu/+86mWS5O8+2NbKqAk3HRrB27BZGHRzXRQZ2kWiYvUD5oMZRdUq
	 kboADVPEiOqBsaYhJETYVmY4EfZpxcca3QubaTuhPGWFHQKE2wbRNrqcQp8Tmw9ku1
	 P8sVWzsqAERSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B5F1F4E570;
	Sun, 29 Nov 2026 19:17:46 +0000 (UTC)
From: =?utf-8?q?Alexandru_Andrie=C8=99_via_B4_Relay?= <devnull+alex.andries.aa.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 20:17:29 +0100
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Document Xiaomi MIX 4 (odin)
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
Message-Id: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-1-4711c4fec4bd@gmail.com>
References: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-0-4711c4fec4bd@gmail.com>
In-Reply-To: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-0-4711c4fec4bd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexandru_Andrie=C8=99?= <alex.andries.aa@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795979865; l=788;
 i=alex.andries.aa@gmail.com; s=20261118; h=from:subject:message-id;
 bh=8V+z6jFk9b5JhFioWUT1w+NPQp9ksOoO5dfmu+ucuCg=;
 b=5FIM2LvoB4xGBLNQxwjERHHQArZYj+LQLOrghckQQ19/0ssrQc6tIXPd8mh9DwUJezBtMyRye
 6dm/5c5ctwZCIfFmHt+PMLrTdZJKkPDj/g0dvk5ITor1VkD64f5AESX
X-Developer-Key: i=alex.andries.aa@gmail.com; a=ed25519;
 pk=kNAqgavfB7uUd1mA8o8TszhGxzyqBwY71PGO/oK4v84=
X-Endpoint-Received: by B4 Relay for alex.andries.aa@gmail.com/20261118
 with auth_id=1564
X-Original-From: =?utf-8?q?Alexandru_Andrie=C8=99?= <alex.andries.aa@gmail.com>
Reply-To: alex.andries.aa@gmail.com
Content-Transfer-Encoding: 8bit

From: Alexandru Andrieș <alex.andries.aa@gmail.com>

Add the board compatible string for the Xiaomi MIX 4 smartphone,
powered by the Qualcomm Snapdragon 888+ (SM8350) SoC.

Signed-off-by: Alexandru Andrieș <alex.andries.aa@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1e..74c90a40f7c3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1157,6 +1157,7 @@ properties:
               - qcom,sm8350-mtp
               - sony,pdx214-generic
               - sony,pdx215-generic
+              - xiaomi,odin
           - const: qcom,sm8350
 
       - items:

-- 
2.56.1


