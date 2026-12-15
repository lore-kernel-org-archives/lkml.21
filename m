Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368508;
	b=YYGfqnOIuhaHwUt+eNh7qjLP+t7EyLnjK6ObTgaht9mT8zbq1eSIERyYIaf+MGzU3YVg
	 U+qREc0lQh6bxX9vABse3G1HE7o96u1181dQ+MY+6Kpe+tBNRUvps0hWPPVIKJTk+LK/J
	 1gCiZybVUbzUSwIjKwhZKFSL8KMBDQbD+NeVu065yxsQOigCVv/B0vg1OSxclspvkYHwo
	 aciYI7l0EUoBY/IOrmq5c/wqHrrx3CwBOeBJIozGSg7M7XIbQf0rKky134uz3FVqmMoOz
	 CFlXdtdZ+UD2RO0S5tCawfpEjD24tk4Gbc4k5L8xm8jhzbPOzoIlH7dp7mvjyxDvO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368508;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-87b9d050:X-C1DE0DAB:X-C8649E89:X-D57D3AED:
	 X-Mailru-Sender:X-Mras;
	bh=SV1k++qwuaY4i218eDBCI3B8LYwH2DSV5lF52Q5Ze3Q=;
	b=jL3cK+xwe4UA+UOVcoUg8iYlKPVqxTcLdTjasYW8HWJopq8S45PJbVycbO6A0V43mqSg
	 QF5/AijUwi9tKkJGFMJFFfhQGhhrYzEr1SxAgCpTZAiP7VlDjAuYRG/DdkqSZGxvsKz9C
	 ek12YkrP6+DKWP5LG6CJo4uRRr8/chmk1Phs0AdUS7ZNHP2LtdJDvvGcIlvnlSmIgbqDS
	 D28e1jINjx3Lw9whYH3V1jNGFH5c41ic02Rg/Wbl8rrbrHZKdho2KTsozzcQxpvwzmaUB
	 z0AS5y0a769VhDxNn0AMZOa229FaczItziH811Bt/Lc5kwokYfqJSVEVa+7bUj2nW2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=BAhGJoAg;
	arc=none smtp.remote-ip=95.163.59.13
Received: from send174.i.mail.ru (send174.i.mail.ru [95.163.59.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3678F606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3678F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=BAhGJoAg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=SV1k++qwuaY4i218eDBCI3B8LYwH2DSV5lF52Q5Ze3Q=; t=1797368507; x=1797458507; 
	b=BAhGJoAgc/mG79sUZe5IdSfcM2ZrRIii18F3ei8Eh7JoYa+HXjRMxn7hDs87DxUJdZmqV/PHbqC
	BEnxROKg28n+FjGoh6Hd19m3CFl1tp3S3SiOzwiHwtiD1OfW++XJq5lG9rOy8GBgPwnzFQ15mLe01
	2wSitnYPFsMIf4Ri5Uaxi6hmbe+v4uLHOO1QupbfPEGBBtl4iGQwkrDbimuT1fmAPuqHoR/USyTEV
	FMCkc+8ssYxfTaqmqLz8uarpuE+/ox84pKe3CacAj1mEkgL09+4EtI3gfDqVLGTbpeFMvRH/koO38
	svlg6rSTh9TooFX8LilgMWD5f1AwPQ6p3vcg==;
Received: by exim-smtp-canary-30-77778bf56f-4wqk2 with esmtpa (envelope-from <s.mavlenkov@mail.ru>)
	id 1xdZeU-00000000Tbg-3AFW; Wed, 16 Dec 2026 00:01:39 +0300
From: bitey <s.mavlenkov@mail.ru>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Patrik Jakobsson <pjakobsson@suse.de>,
	bitey <s.mavlenkov@mail.ru>
Subject: [PATCH v6 1/2] drm/i915/display: Reset DPCD quirks on re-detection
Date: Wed, 16 Dec 2026 00:01:21 +0300
Message-ID: <20261215210122.12329-2-s.mavlenkov@mail.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215210122.12329-1-s.mavlenkov@mail.ru>
References: <20261031182948.5605-1-s.mavlenkov@mail.ru>
 <20261215210122.12329-1-s.mavlenkov@mail.ru>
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
Authentication-Results: exim-smtp-canary-30-77778bf56f-4wqk2; auth=pass smtp.auth=s.mavlenkov@mail.ru smtp.mailfrom=s.mavlenkov@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9235A4BBBA87F04093FB54AB9561E4312BD100C60E68FCC4C182A05F538085040891564A355D305D53DE06ABAFEAF6705DBB0D918C8AEBB6091E553287458EDC607FBA777B4CE0DF9
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE73C696014E2DCCA1EEA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566E348064C9C6942FCEC7FB39DD6D58C922493C5A6CFC5D8546671D0C42A7822128EEF46B7454FC60B9742502CCDD46D0D457EE4B4996FC546F6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C02EDE52065942B4CB8941B15DA834481F9449624AB7ADAF372E808ACE2090B5E14AD6D5ED66289B5259CC434672EE63711DD303D21008E298D5E8D9A59859A8B6B372FE9A2E580EFC725E5C173C3A84C37952320C71F5F86735872C767BF85DA2F004C90652538430E4A6367B16DE6309
X-87b9d050: 1
X-C1DE0DAB: 0D63561A33F958A5352AF1DCA067EE205002B1117B3ED696C5E1219E37C068101A1B8FE1FED62FE8C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD712AAB6D9D366D8AB2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF503888ADCD1BA5A94A4EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6591C870C02A5215C33781627F50B9F5EFF7B7FA6A1C54E3CCF01DB1EF006CB34E0FDDE1462B51E2A02B8341EE9D5BE9A0A82223D4F921CD515E1095A6E63650F9D9D4051186CBBC2A652EE4E5D9E54FDA4F44A2BDFCEC9DBD838705C4085B645248947CB5EE6AA4F0FCFECA0A3B40025F483DB18EBE73F7D69
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWAazXulLJI3HOphDQ8QPJMA=
X-Mailru-Sender: 689FA8AB762F73937C9FA53A4753B3136948A5CF262DCDC181CAAEE7AB0CE16014E40AA4316623B3F3CDC8BC78C4DE7BDA68109F586B92E9CCFD498835386E8A2DDEA15287B001569AA14EBBF425EE34BC7555A253F5B2000D4ABDE8C577C2ED
X-Mras: Ok

intel_dp_get_dpcd() reads the sink identification and calls
intel_init_dpcd_quirks() on every probe of a non-eDP connector, but
intel_init_dpcd_quirks() only sets bits in intel_dp->quirks.mask and
never clears them. A quirk added for the previously connected sink
therefore remains in effect after a different sink has been plugged
into the same connector.

Reset the mask before matching the quirk table, so that the quirks
always correspond to the currently connected sink.

Signed-off-by: bitey <s.mavlenkov@mail.ru>
---
 drivers/gpu/drm/i915/display/intel_quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
index ec3a79c..4c9ba38 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -358,6 +358,8 @@ void intel_init_dpcd_quirks(struct intel_dp *intel_dp,
 	struct pci_dev *d = to_pci_dev(display->drm->dev);
 	int i;
 
+	intel_dp->quirks.mask = 0;
+
 	for (i = 0; i < ARRAY_SIZE(intel_dpcd_quirks); i++) {
 		const struct intel_dpcd_quirk *q = &intel_dpcd_quirks[i];
 
-- 
2.56.1

