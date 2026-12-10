Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907021;
	b=XZOFq3x3Nqei2qjHVyFsezICNb9eZf/0KbrCvfhAaPF4Cyr9GWyjNVGiYMAGIJ6FbGNi
	 W161YIrM6K84yT4s8O9TcCZ2YDrS9FXz+sXNg+kBq1yDVugGa6m77smbkxZ2cvIHTtyya
	 C36MdX+cvGrNV7UeaGpOPEWpzOgz/SZez/M252xe2FQJkyUpYwcmeTEzaytgUjsVaTEQo
	 IJHiqDrkYHKxPgxG+Y67IWV5dEQSGM/ZFTf3Nans1rtfBU8d0tS9khMfbkyc5bnkT4QF3
	 b+i9rUhpuBRZp4pYGQa2jEOJ6u9f9MLAeOVzWZQdlY51Wt8453nG20Z9BKjoD2Vl3Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907021;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=;
	b=nZqs8+4LpmTMQ7Nd2WZXXhB2Ii9REQu08N/i5F2l7XA1S4lnPJMJfUQpxCjPNtJdFU3O
	 XS0qKAT+TJl1/NA9iRyCxVQHydd2O/ytN8Ev0RrZoRJtykLOBz7E1OJ1mhRKuOGKdBYmc
	 S061TLYx6vBpXycZlzA2KmkIucUgcJ61kLZ8QsbfRhoA3Dcp0nPb2klLvWSn0qtOoQjtp
	 LsjkNCr+aRH1bGxj+7QutRaLFanFu3DAt/pAnerPzfUepCxetYUFi1LtUfEd+QdsRb6nS
	 GOF0jJrvQxjNRalh3KI3EsKg9a9yOXAOcA4Bs3s+LqhdcqE3r1oqHs2vLHHAUEj1avw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RO64ltba;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51853606A33C;
	Thu, 10 Dec 2026 12:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51853606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RO64ltba
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=; b=RO64ltbaFmjinR1QWbs+TmhM0h
	YMCA5ZhZqeyoabJSSSj/SRoRRh5VAGgnjk08iyYx1Ug8pR/J7vG4YQ0Fd5J7sR2QFofJywYYbOd7h
	5MvC1haLjIQc0wNz6qGq+A4tyn31QMV1at6jRPuS+jVhiFz6JCkndPbuF7DZsav5H7pf+kfZS0+tW
	AeuQhzKRp5z+riF37MMabekv1Qesdmj6hkahlXNd3KXSRc5L8PYrqcn2MQQ34vuggCX9KWVKkda8z
	ytRYVkJSqKvXQtljHCjI0g3fjeocdnMtEcAswlxIfYpZaKN4/bQS5s1vyIPtvgTgNCWZnzWfCxjDS
	RbVk3zEg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbdbF-000Xcc-07;
	Thu, 10 Dec 2026 12:50:17 +0000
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
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: add FFalcon Technology
Date: Thu, 10 Dec 2026 20:49:57 +0800
Message-ID: <20261210125000.7-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210125000.7-1-emfox@debian.org>
References: <20261210125000.7-1-emfox@debian.org>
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
