Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443083;
	b=NMHc8dkdGyXA/7uNa3OQPuTUFaub24AH0P7WjbBU90+y0Sj9TVN1vY5SZDU3MjgbKMBW
	 BavCunBM5howAFXIN33kxzw7OsBp/CyKFDvarH/4WBhKYb6Rq2FBtfgScYzsGc+XM81jC
	 ZIwaOF+RxQsnAh/8xj6rjbEDNFQsuit4qbfeskJMFcl7lq9jSn85cCiRi4tgaJFrw4q/r
	 qyCt40Lz9vFg+zYLqW5Ms0a0zVXs4mIHOYbjIl5Y90GZvAPXO4QmVurvwmJzF8ujGZIIn
	 90nIpvB6zydlKA4PsvfOk9vdjbBnTfPoK8dagC54uNYkMbKCCmRVTrn2M8CyFFrB6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443083;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=axLmYqgQxDqvkdOssUBBDLYKa6e3s/hvNoNkB9Y8ZYI=;
	b=g9uk6oAnlwonG04cAkYGwEFcmfa2ywkbdv9WSpp9oxSC9O97Cphgq0AJ0Ak0Vw8+lHRZ
	 nenSmidAmqBDBf4t52jpLytfz0+l3oGRLQ02vzrTedsVydjQtqTAS/n2feTQSNeaoEBSv
	 zHWvT1JKpf1Z1P5mRYghDL8xKtTbMK+J8a+r0+ANKfqPx6qUENfTbYv/ZiSGX81CcTVEG
	 amkMH+HnKGMBm0AHJkHO8SHMp9z6pahfJs+6jycmcy7p4e3fH3nLvBdWUxKRILMutXmt7
	 /nCATj35u5CkeRl5mHJV0ZsLtDeHP5EVLxYrEinElGFrNwL4jjrBjjHPUTUGjG6aW0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Bn8wGPju;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B92B606A31F;
	Mon, 28 Dec 2026 07:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B92B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Bn8wGPju
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS7Uwq062246341, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798443059; bh=axLmYqgQxDqvkdOssUBBDLYKa6e3s/hvNoNkB9Y8ZYI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Bn8wGPjuN6HNVRw3a+bhC0ATME/0lWNlbw4MWutDAUSAy21aKGwzI/cfbapT1aBeg
	 b5AJnv3HuTAVUAsKvzk7Yu66DrlvRVI0RCTytQpVzme1oXNRq4k+CVITkd3l9dRSDk
	 OmsD/aAoG+JfjMFM/J7PPffLbfCOeCD8PGRKNn1dcbzwofOfKdur+J8hbaJGsmHpTh
	 Ibps3vY7uI8asXX6oKTGklPxs4T6FvBKqL6bMdaDzH/rhunmCfbBqBJGTPBw4tGWEY
	 L9zjdp/ScE8kjVPyOxBykLsdN9xBiYyMzhg114gZm6VfUnvnEXe72T+FJxUjL1QNhW
	 a5Lwesevs9mdw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS7Uwq062246341
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 15:30:59 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:30:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:30:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 15:30:57 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alan Almeida <alan241093@gmail.com>, Jes Sorensen <Jes.Sorensen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Martin Kaistra
	<martin.kaistra@linutronix.de>, =?iso-8859-2?Q?Krzysztof_Soko=B3owski?=
	<krzysiek.sokolowski@gmail.com>, Mehmet Fide <mehmet.fide@gmail.com>
Subject: RE: [PATCH rtw-next] wifi: rtl8xxxu: keep the group key slot when
 another key is removed
Thread-Topic: [PATCH rtw-next] wifi: rtl8xxxu: keep the group key slot when
 another key is removed
Thread-Index: AQHdlkKThWS80bw7rUmFevaVRcV7fbdyC9EQ
Date: Mon, 28 Dec 2026 07:30:57 +0000
Message-ID: <1d88a02a00a64f9aa3204a92aaa0612b@realtek.com>
References: <20261227204019.830523-1-alan241093@gmail.com>
In-Reply-To: <20261227204019.830523-1-alan241093@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="iso-8859-2"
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

Alan Almeida <alan241093@gmail.com> wrote:
> In AP mode, broadcast and multicast frames are sent with the security CAM
> entry in rtlvif->hw_key_idx, which is set when mac80211 installs the
> group key. DISABLE_KEY resets it for every key, so removing the pairwise
> key of a station that leaves also drops the group key entry. From then on
> group addressed frames are sent without a valid entry, and the remaining
> stations receive none of them until a new group key is installed.
>=20
> Only reset hw_key_idx when the key being removed is the one it refers to.
>=20
> Tested on RTL8188EUS (TL-WN722N v2/v3) with the pending AP mode series
> [1] and group key fix [2] applied. A station joins, leaves and joins
> again, then the AP sends 40 broadcast frames: 0 of 40 are received before
> this change, 40 of 40 after it.
>=20
> [1] https://patchwork.kernel.org/project/linux-wireless/list/?series=3D12=
44196
> [2] https://patchwork.kernel.org/project/linux-wireless/patch/15113361/

Put these as notes after your s-o-b with --- delimiter.

The [2] doesn't present. What is wrong?
Also, prefer lore.kernel.org links.

>=20
> Fixes: b837f78fbffa ("wifi: rtl8xxxu: add hw crypto support for AP mode")
> Assisted-by: Claude:claude-opus-5-6

No need this tag.

To disclose LLM, add to commit message, or just add them to notes (I prefer=
 this).

> Signed-off-by: Alan Almeida <alan241093@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

pw-bot: cr

