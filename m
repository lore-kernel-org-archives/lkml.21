Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094420;
	b=gS6RQbRo5WGxbhL6PlZnYX5cdjKXDe5KktlxrFhedS7NoH1uhmkD4I0Mt9vatuuNslOd
	 HNlK9G2xJ29j06opyZYasekrb9athTmlkBKxynT+E0AbHs6MoS/z8gOKxdbdBZLrSDaW+
	 mMkoLkhjDzfWZjYMdfly/qGtAEY+VACduXygMRLkuhNAXBBVG7ro7N4Nq8wsSHP7LxiCe
	 2W7bz4zDKQVvATazRznnwoMnnYXbxkF8DqSWp4BIMQbJ+GbHnHCDQ++BmVhyJV+54fxfb
	 +bpS4S+Si8cVh91IXjiZ32ee3f8iLgUMX0a1WgG6pH3nk38aOr+Rb4jD8LKDhyMGSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094420;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:X-UUID:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-as-product-ver:x-tm-as-result:
	 x-tmase-matchedrid:x-tm-as-user-approved-sender:
	 x-tm-as-user-blocked-sender:x-tmase-result:x-tmase-version:
	 x-tm-snts-smtp:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=arcIQaXUJfyuJrnv0bCMi9KEnOMJH9irg9hvCGvigxs=;
	b=lXDct5ean5ACGUGml3k9cfM+BtX4uirEYy6rEGyl5xFc2jCgTGCwRDkIaRNC4bUy2QeS
	 qJzNkFUGHp4vm9LW8EBnycmFBIy7WFQnZQmZbbxYwzx1LfbyDaQRULWHlqss6yQhxF/Ki
	 iX6BDvoeT31qmOnreIFdxppCoywfwliV/9roeCR2RVUw/Fv1aK3IE8kNR5MEo+aq6M9B8
	 DEbrA1OXQG7DPW29lRsgGJhk6vGEa4VPwfxnKvbsuvkcfcGbBRuSA3I8d3XNTFuDImg1v
	 +By+9EAdN6/SX2OfG2CWv0pd+u0ogkzNYsIk9I83pYoIJHQ82ge0q1fXArfhW8bmG8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef21.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DD7606A32F;
	Tue,  1 Dec 2026 03:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DD7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 422fffa6ed3411f1b2470fb4f881575f-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:55877162-442e-48f6-b418-a21e40d40348,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:291e20b,CLOUDID:e2995762-129d-4e3d-b0cf-ba60bc7c323f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 422fffa6ed3411f1b2470fb4f881575f-20261201
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1109687596; Tue, 01 Dec 2026 11:06:52 +0800
X-UUID: 3f8a7bc8ed3411f1ac5ad32317dbfffb-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:0012b2d0-7fa6-4f3b-b068-9624ee8df945,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:e276073,CLOUDID:2c019331-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|836|865|888|
	898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3f8a7bc8ed3411f1ac5ad32317dbfffb-20261201
Received: from sdbmbx12.tpe.compalcomm.com [(10.113.2.136)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES256-SHA 256/256)
	with ESMTP id 203202462; Tue, 01 Dec 2026 11:06:48 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX12.tpe.compalcomm.com (10.113.2.136) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA) id 15.2.2562.43;
 Tue, 1 Dec 2026 11:06:47 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 11:06:47 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
CC: Sergey Ryazanov <ryazanov.s.a@gmail.com>, Johannes Berg
	<johannes@sipsolutions.net>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Wen-Zhi Huang <wen-zhi.huang@mediatek.com>, Shi-Wei Yeh
	<shi-wei.yeh@mediatek.com>, Minano Tseng <Minano.tseng@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	"Yu. Robert (GSM)" <robert_yu@compal.com>, "Chang. Jeff (GSM)"
	<Jeff_Chang@compal.com>, Eric Dumazet <edumazet@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: Re: [PATCH net-next v13 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Topic: [PATCH net-next v13 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Index: AQHdgUEA/rIdbP6yrEmv5wFs+0kV6Q==
Date: Tue, 1 Dec 2026 03:06:46 +0000
Message-ID: <2f4312fe48c147b088be88da7c0b0e4d@compal.com>
References: <20261125-t9xx_driver_v1-v13-0-92d9be5fb51e@compal.com>
 <20261125-t9xx_driver_v1-v13-3-92d9be5fb51e@compal.com>,<CAFEp6-3grkJ2t=h2TaxvFMgN0OBs0fXUckiH_Yo95G+nAM2XvA@mail.gmail.com>
In-Reply-To: <CAFEp6-3grkJ2t=h2TaxvFMgN0OBs0fXUckiH_Yo95G+nAM2XvA@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30354.004
x-tm-as-result: No-10--10.715700-8.000000
x-tmase-matchedrid: y9IfzGOMTk8uv++HU7VXryRFbfQbCufdN0X64jGy2dZJTOxleK2tZuZd
	NI5cmL7EjKwI1G5RpVvvFUN+/8IPd9+JF1WYq48KlSaCdwgsOnDSg2Pk7znFqV3WG5Zj0johoEZ
	DpkkfnHHvojL6DRb5eqJKocXY/5Yw0NWOsICMlp870BtMXRaQwgT5cJzFpV6ACw80CQ95LdD99w
	lHCt9e+QLoL4NpmWggSWwMBzoWTZ/wKwep2yrWF9D6xLvX4M4Ixh1DwFpXoyS/2tJ3foSBQtCgc
	FayVUiIB73xunbyKrpX3c1VEV2BJ+aOLqeqLSisbH3XqaINLj94auEaUyptbAHJ8dNVAFXDKQDx
	FiS+hVWt5zyOWIcSXw==
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--10.715700-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30354.004
x-tm-snts-smtp: C23870F733B25F3BE6A2239A5C318414B2A6797B4237AF7B417C4CA1DAB5FBA32000:8
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Loic,

Thanks for taking the time to review this patch.

On Mon, Nov 30, 2026 at 6:51 PM Loic Poulain <loic.poulain@oss.qualcomm.com=
> wrote:
> > +=A0 =A0 =A0 =A0atomic_t req_budget;
> > +=A0 =A0 =A0 =A0/* ring_lock: serializes the producer (TRB service thre=
ad) against the
> > +=A0 =A0 =A0 =A0 * consumer (tx_done_work) over req_budget, wr_idx, fre=
e_idx and the
> > +=A0 =A0 =A0 =A0 * tx_req/GPD slots they index.
> > +=A0 =A0 =A0 =A0 */
> > +=A0 =A0 =A0 =A0spinlock_t ring_lock;
>
> So, If serialized via this lock, is there a reason for having
> req_budget as an atomic_t rather than a regular integer?

No, there is none.=A0 Will fix in v14: req_budget becomes a u32, and
mtk_cldma_get_tx_budget(), its only reader outside the lock, reads it
under ring_lock.

Thanks,
Jack

