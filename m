Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876047;
	b=IKOoCh0//jbpyK7yIYhoT1a7Zz+W1h/SqlLLb+3f19xWc29ve5j6RM3vyK5Kmbw32p4W
	 yFogWP2CuIiPoLcopkN/shMJKyem5Oz0EpiTQLpT9/EHwPkIsePWloo+uRVIg5Jxx4shl
	 VMt14Vj28YNE0t9ypsrlsuvtE6Z21XIUW6kHSrz+w/RXQxtfw/CJFz61H/SXLm3wmkAU3
	 vljIKay/buKR1TO0ytGKUVG5vHnflHbZE7vrSU3RbAKRtN9kALHi43Js7e+nZfYjvHbWQ
	 ICpevYtLnpitd0YzmKqgoc9TdzcZd7gp2jieBszCrgWhy3BRlGXwyqdgTSgJBqpBNkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876047;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=;
	b=IHN53m1W4cp8E2kBFAU/UcUtRBe662ARhLcuaYZByBgdS0rzqXRIXvcS8KphzfaB1Rww
	 K67idwEih6E1i1AZZZ9LGElCBRZ8C67Hq0GmK+Yv2VBTJt2OcMz6odkqtIvphLmov3dZ8
	 KRGXjc+y+8j4JNbS48yz9SZ/sEpoVYFhmf+VzCcDFjvP05gKQjTNSJFpbgGnoltvaBmM6
	 BiAEQg7XnsAS37X1Nc4Dh1oBrkilnbpPNWYwmErJWvjwha2baC5XZpCaVD0EKCH22WTrc
	 oWFYTzwCLy2jO++evMa3OvjLEDdIfDY3v/qBQOf0heT2D1OjfFGWTXLFSHVygosx13g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WiwOr1dA;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E226079582;
	Mon, 21 Dec 2026 18:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E226079582
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WiwOr1dA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=; b=WiwOr1dAuwDwgm/fBUNsQ1f90B
	mfFnIgtsel33T9OuYxxwHsL3vStA2EQ9y8mn7eZtjOTE7zbSAAUVk3c/TSOuyD5zfuRjXSV7Yxk7I
	mzGggvdYBFdfrzMT36ezRyaRy2mPTNzlddBuCAVr3KaT1sOBzjyuEEAzb9YzXhlxL77bALrAlVQuB
	cp8HMmBhlNi2VIv/kzDwmtlzFpzi4O3Afq/XDgDuM04j97THID/gjp+D98aug1SVX/ABzdecBxwxj
	4P1KcmKbkOaFkRiFTBFiGtYOpJgsnttTnfeY2NSFwc+yxwgnPqpCzzxTFCjRDLQx6LGvNsaMcOrF1
	AqyQED9A==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfhgh-000uWL-1V;
	Mon, 21 Dec 2026 18:00:43 +0000
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v3 1/4] dt-bindings: vendor-prefixes: add FFalcon Technology
Date: Tue, 22 Dec 2026 01:59:39 +0800
Message-ID: <20261221175942.4-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221175942.4-1-emfox@debian.org>
References: <20261221175942.4-1-emfox@debian.org>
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
X-Debian-User: emfox

FFalcon Technology is the company behind the FFALCON televisions, which
are sold as TCL FFALCON. TCL is its largest shareholder but it is a
separate company, and the "tcl" prefix is already taken by Toby
Churchill Ltd.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..aad42b2e93f3 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -610,6 +610,8 @@ patternProperties:
     description: Shenzhen Feixin Photoelectic Co., Ltd
   "^feiyang,.*":
     description: Shenzhen Fly Young Technology Co.,LTD.
+  "^ffalcon,.*":
+    description: FFalcon Technology
   "^fii,.*":
     description: Foxconn Industrial Internet
   "^firefly,.*":
