Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444562;
	b=Zdsec2gDKQBMKOAEITV4ds57rU99YtEysoRT9N9IiSIDQAahb3ZRpV4jgxLNziFsiGY7
	 0919qu/6MqUlAW8Wh1KBHvuRzlehM6Vm9j7G+dnymoNm4cVdz7yyF3nQ/zXvltKpCNCM3
	 KkuUNKLuqBjhMlr/kQsDHM7v18kf2x/MJ1VPEJkFGeRtJr7kBSB4G7XKEmfgRJxaYDoWa
	 sK1Quws1jG65cqKMS5bjQC/9bz/xoK+gIUK1T2zuLGC+Kxv1YoGE6jBGOTfDNq3v4yc07
	 b/zKTPYUmtkwY7OO3JBoqXfCmM0nWTEckOGB/7eDBGP/OBqSSPsAdty/JaSUyHbhqeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444562;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=aau2RrW/Buk9MBO1PpAcc7gURZISUpZsdlUKm/GOa78=;
	b=2tY2cgshYQXrsY9upMmSNB2l7K7jCZJT+nuFwEVQsrS66WT/A0aeYUhHfqG+6Cme+6me
	 6Y8wzMtklVGovmaNtgs/D6zxXo/X+3DV38TGU8TXbwpUjYG+VuGLPOWBo+G4HXPb1nJQK
	 tVDdeKsJ8LxRWS+dGyTRXCVMfV9odW5jyHOAVSqbU3r3+V2Xlukf4zBltsJHLzDJpSv05
	 Fhkc2mO0O2S1eFGhKVxIKTH0U0cdjzQoxjkVDgCI15F9bo/IlhEMDknJS7LMuaBhNHiXD
	 U9Y9YZFrm9NCneOWVCq5Ll6TNXKfhB26IqmZ4sgwwRIQ179zqrHYynHNqI4Zs6xdaVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SDWBZG39;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5300B606A31F;
	Mon, 28 Dec 2026 07:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5300B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SDWBZG39
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS7tqfnF2273145, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798444553; bh=aau2RrW/Buk9MBO1PpAcc7gURZISUpZsdlUKm/GOa78=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=SDWBZG39gA5aoQZ9l9CuxD9HBEbKWikPaUVMv7sv+SEDB23bz4cNpFmwuIz71iGwv
	 nMPuBUyEziLLjxDo1Ac2iwovh23OZW9mFvCzatFTSJ9zkkg3ePHyF+g1Qd2S0gPuEV
	 zuzbyeaOri0QEeq9ocYZ2hOcohjWABL617oBvjsqUkXF8ayBKJzO2Ykx5CQ2IvA0ZV
	 ogVvYd4x1uqVLc0m1joNs/4S1QsCA8TvaS6w3XR4Lh6Zpcjzn4fzKxUk34xccvUHl7
	 7EqeSbObKdcE8X4VmVt5OQjWFfoCqSGrl0dlJ08ZMC7JYxLY0EuHiqu/ptQi8TZXvJ
	 DszmGF2beBgbg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS7tqfnF2273145
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 15:55:52 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:55:53 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:55:52 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 15:55:52 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alan Almeida <alan241093@gmail.com>, Jes Sorensen <Jes.Sorensen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?iso-8859-2?Q?Krzysztof_Soko=B3owski?= <krzysiek.sokolowski@gmail.com>,
	Mehmet Fide <mehmet.fide@gmail.com>
Subject: RE: [RFC PATCH rtw-next] wifi: rtl8xxxu: advance the DTIM count and
 buffer group frames on 8188e
Thread-Topic: [RFC PATCH rtw-next] wifi: rtl8xxxu: advance the DTIM count and
 buffer group frames on 8188e
Thread-Index: AQHdlkOwo9NMVhUhw0G67axe6XUGE7dyEzgg
Date: Mon, 28 Dec 2026 07:55:52 +0000
Message-ID: <a6361399f7944b01a0ece674cdebd612@realtek.com>
References: <20261227204822.831800-1-alan241093@gmail.com>
In-Reply-To: <20261227204822.831800-1-alan241093@gmail.com>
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
> In AP mode the driver uploads a beacon once and the chip repeats it. The
> DTIM count in it never changes, the multicast bit of the TIM is never set=
,
> and group addressed frames are sent right away. Stations in power save
> sleep through most of them, ARP requests included.
>=20
> rtw88 lets the hardware count (REG_DTIM_COUNTER_ROOT, 0x5a8), but the
> 8188e does not have that counter: 0x5a8 always reads back 0. What it does
> have is a high queue that holds frames until the next beacon, whatever th=
e
> DTIM count of that beacon is.
>=20
> So do it like mt76x02u: get a new beacon from mac80211 for every beacon
> interval, halfway between two beacons according to the TSF, and let
> mac80211 buffer the group addressed frames
> (IEEE80211_HW_HOST_BROADCAST_PS_BUFFERING). Once a DTIM beacon has been
> uploaded, put the buffered frames in the high queue, and the chip sends
> them right after it.
>=20
> Limit how much is queued per DTIM to what fits in the 12 ms ATIM window.
> The frames go out at 1 Mbps, and about 10 frames with 60 bytes of payload
> or a single one with 1400 bytes were seen per beacon. The rest waits in
> mac80211, so it cannot fill the TX buffer of the chip.
>=20
> This is only enabled for the 8188e, the other chips are not tested.
>=20
> Tested on RTL8188EUS (TL-WN722N v2/v3) with a DTIM period of 2:
>=20
> - On air, the DTIM count is right in 419 of 419 beacons and all held fram=
es
>   follow a DTIM beacon that has the multicast bit set.
> - A phone with the screen locked answers 45 and 48 of 50 broadcast ARP
>   requests in two runs, and 5 of 50 without this change.
> - With a station asleep and 50 broadcast frames per second offered,
>   mac80211 fills its buffer of 128 frames, no beacon update fails, and
>   after that a station still joins in 0.4 s and answers 25 of 25 pings.

question: How many stations did you connect to AP mode simultaneously?=20

>=20
> Assisted-by: Claude:claude-opus-5-6

No need this tag now.

> Signed-off-by: Alan Almeida <alan241093@gmail.com>

Only a small question. You can send format patch by next version.=20

[...]

> @@ -5843,6 +5852,67 @@ static void rtl8xxxu_send_beacon_frame(struct ieee=
80211_hw *hw,
>                 dev_err(dev, "%s: Failed to read beacon valid bit\n", __f=
unc__);
>  }
>=20
> +/*
> + * The chip sends the frames in the high queue right after the next beac=
on,
> + * whatever its DTIM count is, so hand them over only once the DTIM beac=
on is
> + * in place. What does not fit in the ATIM window stays in mac80211 unti=
l the
> + * next DTIM, otherwise the high queue fills up the TX buffer of the chi=
p.
> + */
> +static void rtl8xxxu_send_buffered_bc(struct ieee80211_hw *hw,
> +                                     struct ieee80211_vif *vif)
> +{
> +       struct sk_buff *skb, *next;
> +       struct ieee80211_hdr *hdr;
> +       u32 bytes =3D 0;
> +
> +       skb =3D ieee80211_get_buffered_bc(hw, vif);
> +
> +       while (skb) {
> +               bytes +=3D skb->len + RTL8XXXU_BC_OVERHEAD;
> +               next =3D bytes < RTL8XXXU_BC_BYTES_PER_DTIM ?
> +                      ieee80211_get_buffered_bc(hw, vif) : NULL;
> +
> +               if (!next) {
> +                       hdr =3D (struct ieee80211_hdr *)skb->data;
> +                       hdr->frame_control &=3D ~cpu_to_le16(IEEE80211_FC=
TL_MOREDATA);
> +               }
> +
> +               IEEE80211_SKB_CB(skb)->control.vif =3D vif;

Is this necessary? mac80211 missed to set vif for buffered BC?

> +               rtl8xxxu_tx(hw, NULL, skb);
> +               skb =3D next;
> +       }
> +}


