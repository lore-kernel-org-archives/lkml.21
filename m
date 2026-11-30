Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001771;
	b=nVYQHii/AKEungm5wdSR+g/AlZM5bGShZ4ApuOr/imO9z8SEnf5Tul78EYIe6QdWqhfo
	 V3DEHumuRHLZ6qzAnek5auzq9CVFSIKR2V/kJqHxFnYHNnQ5J1p9lE/yV6aj+9bZAsJLM
	 v3KmgPiDg1TVTyjunTND3I+srtSIUCiFngaRjhONeZrfNfNJdSdaASlVVQdB8KjRsRbt/
	 jWMwx1+L1eb3PTZn+if8I8YDnYyByxm5DzMLORMxXUlojT7PxDG+iNk8cQc3CXUpEUh9j
	 8LLHUFOdqBih0F3sYmO1rqa4lezNvDCSxJJe7CqW/2a/OfxA0VG7shC3oWC48drBTuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001771;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OJQKA2xNTagujruauejRO7ad8++m7lr/ivnCyQ/KxVU=;
	b=xROs2Jrd8IDhOzuM4PXCC6ANimo3bttWT8zpUj+AxlpngjZdA7/NTGHvJ+KA7cOffEq2
	 z/U6RXCYSNd4fxxnb71AGiLYT06ZOfzyLIXI+xlEhKnrEyDf9EshqL1Dl6XewK8rwzwGE
	 oJDTnDea+9hGD2xIaUXfkXX6hFeGBceIp43PcusfturSu15u9s55sG/jz9eDpxyX5h2Vf
	 uC5QF1qsXlBxHnBusXXlHMPHNAkr0D7wqwrR0593s54qCqwx+c48L5ALc5lL9wtJmraP2
	 c13CEIUIlFuebhxAOYafWmCTWnf+XM2+KsCkZAT/meabTmorpqbtADD7N94KQBp9QEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=KYtkjEj0;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C66A606A31C;
	Mon, 30 Nov 2026 01:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C66A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=KYtkjEj0
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU1MRiZ42949335, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796001747; bh=OJQKA2xNTagujruauejRO7ad8++m7lr/ivnCyQ/KxVU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=KYtkjEj0MqZGRwCEBxLU63LWHCWysymdsqarJuojgVEXOKs6ZOR75niM7e0TXdZQv
	 xVUPscP/nfBq/6aiVS/eZq9wGSCXD1n0IRnoBdgRmHncGdXU/iaWDfktPpLyuH5It8
	 1avWOFP8xELBhV5rJ1cLcB3+iqBYfgZndPWoxlvGQl17iXfs9ts9szjIc46w/43Ia7
	 S/i3prIjPmivLWCn/rtzJ6zgZ8gQ5X/tpkSy0kB7PZhN6DCAQAe2o3C8TENA8BKShP
	 3kMnolper4FfaQiPcpACXAFRS9Inc8CO6gUJn77Bmgm6uZpfMU1cReGLWgsvxIn7Xy
	 E+5ZuS1Pq7d7w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU1MRiZ42949335
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 09:22:27 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 09:22:27 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 09:22:27 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Enver Ikromov <owner@ph4ntom-rev.uz>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Ahmet
 Zeren" <niko3x@proton.me>, Luka Gejak <luka.gejak@linux.dev>, Bitterblue
 Smith <rtl8821cerfe2@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH rtw-next v2 2/2] wifi: rtw89: pci: fix NO_ACK TX status
 reporting
Thread-Topic: [PATCH rtw-next v2 2/2] wifi: rtw89: pci: fix NO_ACK TX status
 reporting
Thread-Index: AQHdflhzmaPTPGnPp0CE05vWB7G3+7dF1b9g
Date: Mon, 30 Nov 2026 01:22:27 +0000
Message-ID: <ddc9988f8f594b758c46013eb6b0a712@realtek.com>
References: <20261127101307.15-1-owner@ph4ntom-rev.uz>
 <20261127101307.15-3-owner@ph4ntom-rev.uz>
In-Reply-To: <20261127101307.15-3-owner@ph4ntom-rev.uz>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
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

Enver Ikromov <owner@ph4ntom-rev.uz> wrote:
> PCIe devices report TX status via rtw89_pci_tx_status() rather than
> rtw89_tx_rpt_tx_status(). Currently it sets
> IEEE80211_TX_STAT_NOACK_TRANSMITTED even when a NO_ACK skb was dropped
> (MACID_DROP or LIFE_TIME), so mac80211 counts dropped frames as sent,
> and it also sets IEEE80211_TX_STAT_ACK on RTW89_TX_DONE.
>=20
> Only set NOACK_TRANSMITTED on RTW89_TX_DONE or RTW89_TX_RETRY_LIMIT,
> skip the TX failure debug log in that case, and do not set
> IEEE80211_TX_STAT_ACK for NO_ACK frames.
>=20
> Signed-off-by: Enver Ikromov <owner@ph4ntom-rev.uz>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

