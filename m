Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144264;
	b=KI6zNgUAUhgZpnxI1tKRB1EjK5vz5/aEUISa8Lpb4alvZ/MwOiBG5fgaOtvWj6y2yh51
	 PEb0wQ8j/06Pi1Y/nqlToLV3p3GqGlb2+tnnYrdDDOiREpcNmPwcSAiAY2yPo0GPbNI0y
	 Y+q3K9LITnDYchaBYxPDfjyy7Ftp3ueLGT8kCkbFeCUxBzOV/usDBnkTkWTt1MP1HP4UM
	 L7fdCx/F6iL3Bd4G9H2yXZsYajJTgHL5QTt8AXVKcgcmkQwXfowuIzhZ2T7Ie91eJA2a8
	 vn6tItlenCOiwDUTiqZlhteMwooiiLTMRO5wPn0EIyH5Q3dwotDyPiZ9UXNJWHpSR3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144264;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=jy+4BR4Qo9dnhzrgkwBJ0XeqbhOE7E0MjcXrCJ13NxQ=;
	b=k1zgyvtZaB+sICkAge/QsvMlTAu0KytFnqH86oP8IK2CP+/jvpCs1qfCOGkDRie6A7RT
	 3GMNfZdz3wz6TaJxHVJQyYIIOOydK/tS+P3ZRs9qcVNN3NNe7wYFiToTX6/or0yHvntN0
	 L2COnHq/nCivKWWvfEltVsf3CIjjfNjfh8Xy7o/REthYPv231tCFKJRoRZo3yoIz9QdDV
	 ZJpvJlG6txBXU92Z6kDOCFkDiIMja+RfC/X04+UksPHk7WVtWVsclHcKTdjKCDmxtAh00
	 lO3gyIoeJMFoFdrlGP40ZTIc8L5Onyhw6TAxDP20y1YlaNEHi0UuMKpVSGVboJ0yBkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=gyY+sz3I;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C855606A320;
	Tue,  1 Dec 2026 16:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C855606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=gyY+sz3I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=jy+4BR4Qo9dnhzrgkwBJ0XeqbhOE7E0MjcXrCJ13NxQ=; b=gyY+sz
	3Ispz/OmVYeb9T9k8Cub4UBYr8wXRKkGxOeHXPPWula5+VjWXQ09Chxutl9Ms6di0EygF6Bpf8dtv
	v8lNlvuOn48MCULQudxDbPxcdayyX30ZciVRwQHu0H6drhb1wPqemP0t5hr856RYKACAvCUzwDxJQ
	ext3McnLGCc8TDh/UA0rgp9/MUZ6emw+0RzEqOou/PnTWjCblaCtDnLcU1qElNPj6ebIP2VZLTOQC
	lFuV2ulPwaU2y5ymcacs5Zja3ZQ5uPg0bf1T6ItWP9J88aOkh1WML8x7vMEYF6hMHuh6rchPRrCEA
	P1/B0wgZwXKvjMT1JHODt/hxi45w==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xYRAj-0008uj-0S;
	Tue, 01 Dec 2026 17:57:41 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xYRAi-000N3E-2P;
	Tue, 01 Dec 2026 17:57:40 +0100
Date: Tue, 01 Dec 2026 17:57:40 +0100
Message-ID: <20261201175740.Horde.M-qCLc1PRax63XHzY6XFSNU@mail.your-server.de>
From: martin@rfdeck.de
To: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, Luka
 Gejak <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 0/2] wifi: rtw88: honour rate, retries
 and bandwidth of injected frames
References: <20261130221610.Horde.eFHjZseA5_cEXfOmVYWbspd@mail.your-server.de>
 <qXLyqIih9VvrA-qaOl6f4MzV3V83wUjp-0OU3CmFAnCCSlS_xkyQdMikPjVKzTWF6xryglhmlvI3Sw9ifP6XECOMaK8LcQydwyin-OdiRT4=@proton.me>
 <524b527f0ee4499a8819e0f63849eebe@realtek.com>
 <LCJPoCMi1vGtMe6RVZ2q8Yx0LPEeI61iOYGX7ri_t0lvzkjnYcfv6z3vdoTFes8Iio306JO6q-GLGw9SfmjphjDt1Fxfu7TXjyzyxzIdh7Y=@proton.me>
 <20261201165706.Horde.tRjf3Meizqs8tPxFXLayOyl@mail.your-server.de>
In-Reply-To: <20261201165706.Horde.tRjf3Meizqs8tPxFXLayOyl@mail.your-server.de>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.6/28198/Tue Dec  1 07:26:42 2026)

martin@rfdeck.de wrote:
> - RTL8814AU as the injector (firmware 33.6.0, v3 modules): not a single
>   frame reached the MT7921AU or the RTL8812AU, at any rate, including
>   legacy 6 Mbit/s and HT MCS7, with or without retries, although the
>   sender's monitor capture shows each frame with the requested rate.
>   I haven't tried the RTL8814AU with the stock modules yet.

A correction to that. With the stock modules the RTL8814AU does inject
(unicast, 49 tries each, at 6 Mbit/s whatever rate is asked for), but
only the first time its monitor interface is set up after the driver
is loaded. Setting it up again on the same 5 GHz channel (down, type
monitor, up, set freq 5180 80 5210) leaves it silent on 5 GHz, and the
RTL8814AU then doesn't receive anything either. The RTL8812AU stops
sending in the same way but keeps receiving. Moving to a 2.4 GHz
channel brings transmission back without a reload.

In the v3 run the RTL8814AU had already been set up once as a
receiver, so it was in that state. I'll repeat it with v3 from a fresh
load before saying anything about v3 on that chip. The status 0x40
reports were for frames that no receiver saw in that state; whether
they went out on another channel or width, I don't know.

Martin

