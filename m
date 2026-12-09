Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796780263;
	b=Fbns9pVDQSayKCUPab1YUkAgUyUCaT3vFZHYEjuDK1kog5dacfIvQ/qAQfLEd8LvLxQO
	 Cb7G4h7PPsl/F8YNmRjiuUZHeTYQibrt/b4GIfas4uOsoKirBrzkdlqDHaOyLqKLEZpEy
	 nA2OON9iMXm3Oe9mt0cu69sHl92mrhOdoUWfGhG3Ajyw5cWTDS6Ap95NQQUjP4XOvBJdG
	 1hoee3tB3yg55tadzK47vmqbaMAqJGPTYCQomXTr1O/UkjW9n30QGYuTePp+w/D51gu3E
	 3YVtA4X6poNCy/A4Vzxnz6284Qagvh/75ix3aZM7h8QqD5FGBX36ObCXIo+siMB+R1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780263;
	h=DMARC-Filter:Received:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=4E48lA6qkhEHmlLx1y/SaRW73l/E2g5XIhohmTIqPfo=;
	b=R5+eAgKiEVVCGBDj7l0dXDdB3EsV75m7ihdpa/EYA+Ew8VZ5xkF/P5kiDCy7XDEB+7tH
	 o1mbYxT9J9/+WI4NUU2pmLgLGt4IQOgEE/A9CklycsmKAKzcp9dwh+3UEUdgD/k7ConCH
	 lc8vF0D1Kqo+9IVi5xnt9+j4yqdgIvcbeWJsKsB/I4vA7zzbbd5xDY+ayTErQDrBiybxR
	 1AsiiKGMU1165Qvk6/30mtJiVWkqHdOYq2AvLl36O2KJOQs5gt9mCh+YFSfBGv3WNJOcn
	 OBRwGcmpdNEqhnxFY6rg04O1DnYoWr1AsdQdGPqbSTWXxK8J/NkKEt9qJf57lN2q4VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=sakurapi.org;
	spf=pass smtp.mailfrom=sakurapi.org;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.52
Received: from sender6-of-o52.zoho.com (sender6-of-o52.zoho.com [165.173.180.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CB5606A31D;
	Wed,  9 Dec 2026 01:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sakurapi.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakurapi.org
ARC-Seal: i=1; a=rsa-sha256; t=1796780229; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Okq6SuK3XoJxvuqzfIqk2G7bnHsGgTxfx/9wcVgIH9CstYZAABjIYL2XO0LA0xAD5tamCTJ1jwgk8jwtdNGPFGf3oFjQ92cayRMhoBH31Tum5Vs+KMblVF4CDs9JKFR+ELlRT3TalPFECHIllYpI7FOkYlofViSLU37NAhiVYOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796780229; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4E48lA6qkhEHmlLx1y/SaRW73l/E2g5XIhohmTIqPfo=; 
	b=P9r4sSa0XZMBLv9bnO5sNysdxFGCHuHv4VSEExtxNQ47GG3wxmecR+FVCgZSn+8JV3eK3uRvhp1dQX9jAEUHoLCPs3shAf/noG2IwwMVdWkWKtyGekSo11F+mosimV4urTL4aXzVIddpKxLzKpUX3JjjbzRTbH0qfhTlnwqh16U=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	spf=pass  smtp.mailfrom=thesnowfield@sakurapi.org;
	dmarc=pass header.from=<thesnowfield@sakurapi.org>
Received: from mail.zoho.com by mx.zohomail.com
	with SMTP id 1796780227150978.8600681866956; Tue, 8 Dec 2026 17:37:07 -0800 (PST)
Date: Wed, 09 Dec 2026 09:37:07 +0800
From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
To: =?UTF-8?Q?=22Heiko_St=C3=BCbner=22?= <heiko@sntech.de>
Cc: "Chaoyi Chen" <chaoyi.chen@rock-chips.com>,
	"Sandy Huang" <hjc@rock-chips.com>, "Andy Yan" <andyshrk@163.com>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Damon Ding" <damon.ding@rock-chips.com>,
	"Yuanpai Zhang" <ssp97@sakurapi.org>,
	"dri-devel" <dri-devel@lists.freedesktop.org>,
	"devicetree" <devicetree@vger.kernel.org>,
	"linux-rockchip" <linux-rockchip@lists.infradead.org>,
	"linux-arm-kernel" <linux-arm-kernel@lists.infradead.org>,
	"linux-kernel" <linux-kernel@vger.kernel.org>
Message-ID: <1a258727a2c.85e1b2da91020.1038216364344112680@sakurapi.org>
In-Reply-To: <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org> <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org> <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com> <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

Thanks for researching. I've submitted patch v2, update the resolution to 1=
080p. :)


From: Heiko St=C3=BCbner <heiko@sntech.de>
To: "Chiyuki Akatsuki"<thesnowfield@sakurapi.org>, "Chaoyi Chen"<chaoyi.che=
n@rock-chips.com>
Cc: "Sandy Huang"<hjc@rock-chips.com>, "Andy Yan"<andyshrk@163.com>, "Rob H=
erring"<robh@kernel.org>, "Krzysztof Kozlowski"<krzk+dt@kernel.org>, "Conor=
 Dooley"<conor+dt@kernel.org>, "Damon Ding"<damon.ding@rock-chips.com>, "Yu=
anpai Zhang"<ssp97@sakurapi.org>, "dri-devel"<dri-devel@lists.freedesktop.o=
rg>, "devicetree"<devicetree@vger.kernel.org>, "linux-rockchip"<linux-rockc=
hip@lists.infradead.org>, "linux-arm-kernel"<linux-arm-kernel@lists.infrade=
ad.org>, "linux-kernel"<linux-kernel@vger.kernel.org>
Date: Tue, 08 Dec 2026 20:52:44 +0800
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308

 > Am Dienstag, 8. Dezember 2026, 03:40:18 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chaoyi Chen:=20
 > > Hi,=20
 > >=20
 > > On 12/7/2026 8:33 PM, Chiyuki Akatsuki wrote:=20
 > > > Hi Chaoyi,=20
 > > >=20
 > > > Thanks for the review.=20
 > > >=20
 > > > 1280x800 is came from the VOP chapter in the RK3308 TRM-Part2 (Revis=
ion 1.1, Aug. 2018),=20
 > > > although other sections of the datasheet/TRM mention 1080p.=20
 > > >=20
 > > > Since there seems to be an inconsistency in the documentation,=20
 > > > could you confirm whether the RK3308 VOP hardware actually supports =
up to 1920x1080?=20
 > > >=20
 > > > If 1920x1080 is the actual the limit, I will update to 1920x1080 in =
v2.=20
 > > >=20
 > >=20
 > > It seems there are two chip variants: RK3308/RK3308B=20
 > >=20
 > > The two seem to differ in terms of maximum resolution, but=20
 > > unfortunately I can no longer find the records.=20
 > =20
 > Looking through a lot of the RK3308-variant-datasheets the internet=20
 > all of the rk3308-variants - including the RK3308b (and b-s, h1, h1-s,=
=20
 > h2, j, k) list a resolution of 1080p for the VOP.=20
 > =20
 > So it does seem 1080p is the correct value here ;-)=20
 > =20
 > =20
 > Heiko=20
 > =20
 > =20
 >=20


