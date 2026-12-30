Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631836;
	b=RJ5UNriTlbvdNkIKcpluw4IrpGrUabARBFzDkQIVP2gHN1OU5aI8s4tl3n+DEiunmnYP
	 NtLY9HakjQXFt7gPK7MPAxezXN+7va1f3Ku1Ga4zwy6sqXjHgsFiK5kDkcW4g8Iqngf1q
	 N6OcfMKODHerWBcautTvpj1wXvjjWcvlJo4m449G0SVL78KVqk1wDP8gHF8qz3b7fy0Fo
	 Jzsl4rnjmfe+93gZhX4G8uZhFxQUzcecV70M0em9zFCZogcnZUBCtcavoCBj0Mlb0+vyw
	 fQohi6A203X/f4V9VWNsZneAW9o1tL2NP3Pu6qYQ6cgiiGuT+1lDYYGyGK8ECKxFhkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631836;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=F7UqbCTjGj/VXJ8Vp4rsFtvCHffvDnDsarLsugUeI6Q=;
	b=vRpsK/gAJXKmcESoh28lB9JZRjJmelJQ5Vhqg9zCXSUmDoHNvcz/SBn3GKKI5oYL3UhB
	 wx7r++qTL2pYmdIp6CvwPS3oEZYBo7TI56oD17qMdr5zoMATd8zjLeDOXLKc760ij18vz
	 ZhMHRkznJ3ZddSu3pasbFx9quiEZBbmKZ5nlHwhp3jxEW+39w2cikDy4OHR2EkJ/qA+hN
	 czAZHs4t/Fr0dov+fF3PA5v/yjj7Bazdk2i9T9dCdjNvs4Xm3W5Df/BxnOGehqk2pTYXZ
	 NY4mHd2JCcp6BCU6lEU2P7L9aNWb/o02Z2i5m/WBcsc4oHHteDERh9UpM5hGenXQK8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=INPR9dm+;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C43F606A31F;
	Wed, 30 Dec 2026 11:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C43F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=INPR9dm+
X-UUID: 2004e4fc044811f2b9cf3d4034dccee2-20261230
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=F7UqbCTjGj/VXJ8Vp4rsFtvCHffvDnDsarLsugUeI6Q=;
	b=INPR9dm+e7SuEUYK0k+1nUlt4F+M6KjpSc97EcKhQIzt290Wt53DXQSIMIHRCWwpZY0JmNJ85BwJ5ppfrZKuhwxiNTyd7+6KLKzEKUsQ0HvgiXgn8FfiTT/A4VB1BNKUhp16hbA2QqvFMM5mFgLKk64DnlnGy6ZXh/4dJYs4IV8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:3f282bcc-c760-44ea-b599-1ec4aa815865,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:456827de-c40d-4159-b241-ccb970fac637,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|160|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3,IP:nil,URL:99|1,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2004e4fc044811f2b9cf3d4034dccee2-20261230
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 811889199; Wed, 30 Dec 2026 19:57:02 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 30 Dec 2026 19:57:01 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs11n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 30 Dec 2026 19:57:00 +0800
Message-ID: <e0374d88f10d8a26fd2f70dacbb227dd7d1ecf98.camel@mediatek.com>
Subject: Re: [PATCH] arm64: dts: mediatek: mt8195: Set UFS lane count
From: Peter Wang <peter.wang@mediatek.com>
To: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>, Matthias Brugger
	<matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Rice Lee <ot_riceyj.lee@mediatek.com>,
	Macpaul Lin <macpaul.lin@mediatek.com>, Eric Lin <ht.lin@mediatek.com>,
	"Martin K. Petersen" <mkp@kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mediatek@lists.infradead.org>, Geert Uytterhoeven
	<geert+renesas@glider.be>, Koichiro Den <den@valinux.co.jp>
Date: Wed, 30 Dec 2026 19:57:00 +0800
In-Reply-To: <20261225164938.890426-1-1a2b3c4d5e17@gmail.com>
References: <20261225164938.890426-1-1a2b3c4d5e17@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MTK: N

On Sat, 2026-12-26 at 00:49 +0800, Pin-Chien Chuang wrote:
> Since commit e72323f3b09f ("scsi: ufs: core: Configure only active
> lanes
> during link"), the UFS host controller fails to probe, so an ADLINK
> LEC-MTK-I1200 (MT8195) can no longer mount its root file system:
>=20
> =C2=A0=C2=A0=C2=A0 ufshcd-mtk 11270000.ufshci: Tx lane mismatch [config,r=
eported]
> [2,1]
> =C2=A0=C2=A0=C2=A0 ufshcd-mtk 11270000.ufshci: link startup failed -67
> =C2=A0=C2=A0=C2=A0 ufshcd-mtk 11270000.ufshci: error -ENOLINK: Initializa=
tion failed
> with error -67
> =C2=A0=C2=A0=C2=A0 ufshcd-mtk 11270000.ufshci: probe failed -67
>=20
> The SoC has one UFS lane per direction. MediaTek's factsheet for the
> MT8395 (Genio 1200) lists the storage interface as "UFS 2.1, 1-lane"
> [1].
> Without lanes-per-direction, the UFS platform driver defaults to two
> lanes. That had no effect until the core started to compare the
> configured with the connected lanes.
>=20
> Set lanes-per-direction to 1. R-Car S4 had the same problem [2] and
> got
> the same fix in commit 8dc2615d5702 ("arm64: dts: renesas: r8a779f0:
> Set
> UFS lane count").
>=20
> Fixes: a28f98103890 ("scsi: arm64: dts: mediatek: mt8195: Add UFSHCI
> node")
> Link: https://www.mediatek.com/hubfs/Factsheet-Genio-1200.pdf=C2=A0 [1]
> Link:
> https://lore.kernel.org/20260911073058.253000-1-den@valinux.co.jp=C2=A0
> [2]
> Cc: stable@vger.kernel.org=C2=A0# 7.2+
> Signed-off-by: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>

