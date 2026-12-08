Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715123;
	b=MamRKPYFfevbYYFGHPa4UM4CCxcUJEkXOWgPLwlpoBg2Z30jb1z5L2iV71Vb1gxKYraA
	 lK5o8WXPfavADP1M+3joZ8N7ZiNfJRJANDo6Rk7B0pmLpSHljTFDwsVPRfqRtMCm5cX8R
	 E9NG8W79wgyzuwmGydeXQuU51de1gHy+jRxbeKmPRd73Qxd6yxN3YuXb1jgV5C1vCWJG0
	 i31bJuFTEm7b3v8ScMOPpSWleQpr10BqzRecGlpFBLnSDUn155t+ntV059Ao91I/NbkIg
	 MlD6+ySzCarNNCeQw3q+sCPZeuZlDywb0DcB13yFWQIU402Io9xde1quJ1IgdQIQjdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715123;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=a8mx/TxkmZEJ0Kb3rVUA0irk3SwyAc74SKODeJsAfoA=;
	b=tyWCdBeepqtJKVAlLkrsb7GE1wDoh8xvXsmDZCyv9YHcXj1tlF0N6h+dNCfPNBT7/COa
	 ahP3zh6vjwY+pD++F/MDeL8hzlj0r5EQ/AAOtgcvpCPLfou0VVT4ubSg/PypNoTdSLaZb
	 KCjuXB/9BE/Il64+jQTqjWYJEMqjHWyBagmZCggu3iMWZaNI6irLzwGUY0+/sKlD61r2F
	 1EkOR3XykM5EvuNuIcxGBNVgTQAFaQq5KBLOgRQQqxIE4zlaKw/Sm5bvJK1NLKD9Uo6ys
	 Oza11hhBvl0kAqhSemJXFFNHtRgOc1voi9p2FqznHQWnRu2OStUH75EKIY2Uex+Bb/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=jTdErArZ;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D8D606A334;
	Tue,  8 Dec 2026 07:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D8D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=jTdErArZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=a8mx/TxkmZEJ0Kb3rVUA0irk3SwyAc74SKODeJsAfoA=; b=jTdErArZ+sSNfUZmPch2Av4WQV
	XTFPke2UJ6AvBe7jeteJJ5QJGzjRLbOifff3pN2IhuF/z6Tbki2Su+sGS1bO/OFrHVkHNZ2gYvS++
	A0TJczyPyfF5uIiLFgsbZNlfD+OzDJAOsBNXIVi6Kv7Unpk4Oh6g2q/J6YjPkZolthMEFP+Z5SBhz
	NbRtkGf3dVwLb0iwzCjYjdGhQU4WZmejaZnvJOhHpemKnlIFBeAKkOzudHJUmhQZEt/8kSd2saxhB
	uYmTu6ipukbHMz+qZkHpgqjeTTexRU2+8VsmEu5isnhqC167z57verGSM/n5K4Sex/X+7GtbshNsa
	PNHZxMQw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xapg7-0061rC-38;
	Tue, 08 Dec 2026 07:32:00 +0000
From: Emfox Zhou <emfox@debian.org>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	arnd@arndb.de,
	daniel@thingy.jp,
	romain.perier@gmail.com
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: add FFalcon Technology
Date: Tue,  8 Dec 2026 15:31:41 +0800
Message-ID: <20261208073144.2257688-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208073144.2257688-1-emfox@debian.org>
References: <20261208073144.2257688-1-emfox@debian.org>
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

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f9..aad42b2e9 100644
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
