Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102580;
	b=JFqjaMaCaoHAUaToJN4H0ggLhrTf3AgM7ggjABAPu16EfSwUU0LOm2+qIhK2FrEAlFOW
	 hpJ20fesijumedJY+UHy4cVQnmtcUu7seNdQVskw37weOtm8tmOYcAGNglsXT2HjkOEVM
	 a8e4rMMU/Kz1xNDTnPiENL9hYBqJXpdx0lsRzC+S1opk/xDsSYSfIX14r4Zho0Y6vynSQ
	 TEPjO/BtaNrutWt4GxOgpdLLXvCZrQ/HoA8lyj22Aj3OvYaIzaG9yX7aaVEf/gRyMuQM8
	 nJv2UsVaYavN/pb7wjvZW7bD900TP3iVKmFO9U7vW9rUIhgMDUlH+nin1HudNMlTVHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102580;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=71WYyMDD43kaqCWE0lQoG5Pbl9PeUpAEZfk03JNcRQY=;
	b=AG8x4T/+Ln9r4ioxfrgQd56k8CAHaLqbzwWB4jA9hrWC9Bfn2TXYcSIo9x5/fYss1ao8
	 /d3GDg93n2v2cAkPrb5wFwmtiWtzPil3LXja4LZfQtUcTuTZe9T7gfJ4H3IklWrWXCEfU
	 LeXTpLbTtTMX9LUXI9tLF/8bXGvBzTbVbuRuTf9C1erD2wK9O2161EfIzPoRzifUE+TEm
	 a9fHLXwhDNdzcdmyyMZmCykVpIUvT6hNXKvLbpZezUrUsMeqcFga8D4ZMqlJtvDcHsjQq
	 S082cr7jt0zGjnPbLJXydb56krSOOzP10y4Bs1AYmflArBssaAE8uleRURJT6vJ+98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=NA+r2MIW;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB2C606A31A;
	Thu, 24 Dec 2026 08:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=NA+r2MIW
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BO8u5kS53274411, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798102565; bh=71WYyMDD43kaqCWE0lQoG5Pbl9PeUpAEZfk03JNcRQY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=NA+r2MIWGIaAPnKv3oEt66u0ideCxKIcJP3Kz+Wt/i0/j60Pn1d7tkS/KofGi136b
	 A3UzdqD2nRuHhT9IyF1vdta4NLKbhMt1mh7TC0SZ0iYJLjZagHxyc5YkJh/dqi0MPW
	 cs74EYuhi7Xray9cZkeYqO58BWWyJN4BsL6inx53NeAKqfC770GuFg9wrhfXqd97A3
	 6FnLjEKfxHrcWujJlYV6/SgcobarpJtDkYUa+OfO5wdXk29uoX8/YldK/0RxOrwCyA
	 IVxK2BsKV7RNVZzsXqm1eKhrsRUOwJNbbSl4yXnTIrnimNnBIZA4IyWpsU5IRbcFXc
	 wwHIhJy8u6ZNw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BO8u5kS53274411
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 24 Dec 2026 16:56:05 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 16:56:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 16:56:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 24 Dec 2026 16:56:05 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luyao Bai <bailuyao1997@gmail.com>, Kalle Valo <kvalo@kernel.org>, "Bernie
 Huang" <phhuang@realtek.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: fix skb leak when hw_scan probe
 buffer alloc fails
Thread-Topic: [PATCH rtw-next] wifi: rtw88: fix skb leak when hw_scan probe
 buffer alloc fails
Thread-Index: AQHdkl6qLND9n8Y+EE+38KOdX3/VObdr4zQg
Date: Thu, 24 Dec 2026 08:56:04 +0000
Message-ID: <02d6f86f2f3e424d996ff1867838d352@realtek.com>
References: <20261222215149.2691389-1-bailuyao1997@gmail.com>
In-Reply-To: <20261222215149.2691389-1-bailuyao1997@gmail.com>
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

Luyao Bai <bailuyao1997@gmail.com> wrote:
> Subject: [PATCH rtw-next] wifi: rtw88: fix skb leak when hw_scan probe bu=
ffer alloc fails

skb leak -> probe_req_list leak

> rtw_hw_scan_update_probe_req() builds the probe requests on a local skb
> list and hands the list to _rtw_hw_scan_update_probe_req(), which
> consumes the list: skbs are freed as they are processed, and its out
> label frees the ones still queued. The kzalloc() of the page buffer at
> the top is not covered: if it fails, the function returns -ENOMEM before
> touching the list, and the caller returns the error directly. The list
> lives on the caller's stack, so the probe request skbs (one per SSID and
> supported band) are leaked.
>=20
> Jump to the existing out label instead, which frees the (NULL) buffer
> and the skbs still on the list.
>=20
> This was found with a static analysis script. The hit was then checked
> by an AI code review agent, and I confirmed it by reading the code.

I know you are using AI. Please point out the key point where you
are trying to fix.

For me, commit message can single one sentence like subject says.
No need to explain the code flow.

>=20
> Tested in QEMU with a test module that builds an RTL8822C device by hand
> and calls rtw_hw_scan_offload() while fault injection fails the page
> buffer allocation. Without this patch each such call leaves the four
> probe request skbs allocated. With it none is left.

It is good to point out you test with real hardware.

>=20
> Also build-tested: x86_64 allmodconfig with W=3D1 and sparse (C=3D1), no =
new
> warnings.
>=20
> Fixes: 10d162b2ed39 ("rtw88: 8822c: add ieee80211_ops::hw_scan")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>

Take my acked-by to v2:

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

pw-bot: cr


