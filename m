Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001204;
	b=j1D4A6C4knWd7q4rzuS2I5+pO2to7OH5Vk1dpGcKNfYrbEL4pqpjoyR1upp+3PIFhUUq
	 z6IQNPChD6UWHhYxLFau9Bb++h4qhnfP321XXR4N6UCnWQEFeQTierektnPEnBkb6gGCA
	 x5CzQGpPUB868btFM8P8UtuCONazVdvBwDj2bFbrRM0auz00pNALiQ7wsL6x64Go9vlpL
	 HpVZJGdoRL26BZ+aUw7IEm0OS298ScooHq6jHif2Ch7pmVf6i10F6BQ7DMEonLZWFGoJ/
	 PguMVZMDTGhFFPVnMfrwQ2vc1j0SrBp1973Ca1aseVhqFqQgmA4x+Idtj94z1NlEQPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001204;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=c/6Gkb1CPXb9GxU4k06w94iouibL4GlJehpZwR9qpKM=;
	b=K2CrRY3TG3gRzgDGa01ZQvF/hocLfgbcy26d2ndN98Nbt7qcnapFH2XRl6iXtRlvwlMA
	 KRGV6iuBdDxU7vLjajeQLZWJNMexx6Ctu1KJ208M6d8U6jo+4zmzksoK/Q+peZ/07NX9x
	 M+MFeG2AOUXosudaTLm+0bWQnnI3TtzvNnRNehLOOaYUT8PMEpZHOnrOjtNjDUvm+Lfv1
	 zOFai+lQzdahgysjzfQvFkX4Sp5zKrYgSEa9PKEOg7Lwkyi/D2HBXpsw3Pukpkwm/s4zi
	 zEbpz6T/iiVAY1w5wqqGJzq773NYuL49RJ3UavcHqcF0erWKR8XpEEwVR67X/K2mQ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=teeSEgnR;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC2C606A31C;
	Mon, 30 Nov 2026 01:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC2C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=teeSEgnR
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU1Ci5W22945794, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796001164; bh=c/6Gkb1CPXb9GxU4k06w94iouibL4GlJehpZwR9qpKM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=teeSEgnRNaOqYeTmcRsv/b/JglaQ6iR8IPNZD1MVrDttbL7IFy3ftra0ALoBPEkn+
	 yAyC+hzDSKO9Xy5H006dGsXB8byRIMzsKlMrpuopKrW3Z0gQLjvsi8eRzVou7GS3ve
	 6nFoDpsikQJhR4j5ASO13Y5v+5J/mJqlxH6KdDvMIj9t0BxtJpIGdU0b6Fyvacmx8W
	 Dy9k5fWgr/TiSPSDbqZQoZtGV1RbxMxyJV3wC2pXOa2AWgk6IbRIuHgC+jZgIcteLv
	 VcBrllHzspolLV1YXh10JNq7Dlsduv9UTTSqQ8z5UoC/ReaGYOcpNxtLfk4+P+Ktyy
	 nWoVvFc+MwuWw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU1Ci5W22945794
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 09:12:44 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 09:12:44 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 09:12:44 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Enver Ikromov <owner@ph4ntom-rev.uz>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Ahmet
 Zeren" <niko3x@proton.me>, Luka Gejak <luka.gejak@linux.dev>, Bitterblue
 Smith <rtl8821cerfe2@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH rtw-next v2 1/2] wifi: rtw89: fix retry limit and NO_ACK
 status for injected frames
Thread-Topic: [PATCH rtw-next v2 1/2] wifi: rtw89: fix retry limit and NO_ACK
 status for injected frames
Thread-Index: AQHdflhUwH5T/84jCkKgB5x+La2UZbdF0wcg
Date: Mon, 30 Nov 2026 01:12:44 +0000
Message-ID: <4b7b36c5b2134798a958b71c35be6cfe@realtek.com>
References: <20261127101307.15-1-owner@ph4ntom-rev.uz>
 <20261127101307.15-2-owner@ph4ntom-rev.uz>
In-Reply-To: <20261127101307.15-2-owner@ph4ntom-rev.uz>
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
> mac80211 clears IEEE80211_TX_CTRL_RATE_INJECT if the injected rate is
> unsupported, but still fills rates[0].count. Check RATE_INJECT before
> applying rates[0].count in rtw89_core_tx_update_injection().
>=20
> Cap hw->max_rate_tries at min(RTW89_TX_DATA_CNT_LMT_MAX,
> IEEE80211_MAX_TX_RETRY) so radiotap retry counts do not overflow the
> 5-bit rates[0].count field.
>=20
> In rtw89_tx_rpt_tx_status(), setting IEEE80211_TX_STAT_NOACK_TRANSMITTED
> on dropped NO_ACK skbs (MACID_DROP or LIFE_TIME) makes mac80211 count
> them as transmitted instead of failed. Only set NOACK_TRANSMITTED on
> RTW89_TX_DONE, or on RTW89_TX_RETRY_LIMIT for AX unicast NO_ACK frames
> sent once with tx_cnt_lmt =3D 1, and do not set IEEE80211_TX_STAT_ACK on
> NO_ACK frames.
>=20
> Fixes: 92608bb5f14f ("wifi: rtw89: honor ASSIGN_SEQ, retries, and NO_ACK =
for injected frames")
> Reported-by: Luka Gejak <luka.gejak@linux.dev>
> Closes: https://lore.kernel.org/linux-wireless/7904907C-A864-4DE9-AE9B-65=
082A38B29B@linux.dev/
> Reported-by: Ahmet Zeren <niko3x@proton.me>
> Closes:
> https://lore.kernel.org/linux-wireless/Qmyu_zaapR7fisQhYB1W9CDM3OG849otNX=
R4xWRbIaRocvy40VyY4N2Jte4
> IHqD33nCI_txHle2bL5F7S0b6Bv_uXvCyk9MJ35CFHWzopyE=3D@proton.me/
> Signed-off-by: Enver Ikromov <owner@ph4ntom-rev.uz>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>


