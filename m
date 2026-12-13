Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196764;
	b=fI6ZkFmdVu6YOe2yUwJMiJKvSsJPKtACPBwO4lYruuVYqXw2bxVQkUifmJ56EfSg8W+N
	 uCTj/2ubheHMgYN95otINbiqaTRxwe2n9CM+crYwz53sUOklSkdt2f8xiTunUp9aUpbLj
	 H0rbtKM1pUZT57w7O2HLcMm7LR4hs4gXPoGUDp/Nc3+HHsy5w5S8X7RxPpHBmoVVJzq2G
	 TresNYBl9rGJOGmS31BZtEqd0T/0hDXL2O2C4Gfz3QOBhyyH8bMyQuaaIdOOaEH59ES1G
	 jhuoH9kDxjhUpP3xWllCAzPILzFiF8ESTABsIzw8j9jtxIM0Kgcea9kUHAAK9oSG+Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196764;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=u/v2RpLn/rSBFu7vKSqQ0mjIM7gGrcj2ptXMZc5IIRQ=;
	b=j0XiX5P4gNk/lLYFMnh5w4tcZgAb1pKXIyGLUrL2qtYaTIkbLhqPyxITX8qeiVQy/KAK
	 6IBbO4PMBDqa6ql0j+edD3JEZxqwZnEWQV7WQWqPc5UFOPB2CTrjOdKMoBc5EuCfQB6gn
	 w3WqFMtOG4nzk64NgSY1Gbw1sOBUIqUkIqbj/x9T3Rt2/a0FJF5SLLpNj685Nt/lg3bR6
	 3Fz/xhpaovLLKms9YkbjDvHByBpkMvIPCX9vehNIbneRN3C5feugNKY44G1hhdGjQxQt6
	 uLCAV8SJxxrDDrZcmjSyZYOiRO+/64toNx2JDu7huH/oM9Wdh51fWQ/c1OBUDe/EP6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=unH5g9IL;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDF3606A31D;
	Sun, 13 Dec 2026 21:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=unH5g9IL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797196753; bh=u/v2RpLn/rSBFu7vKSqQ0mjIM7gGrcj2ptXMZc5IIRQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=unH5g9ILCGaxbG+08jyQ/6fgmkKH7lq3U+vyxpUER8xIoG4yljVPbfT+AP4uKyMpP
	 mR/9vrfpMaHniYdx7nXP7Vy0u29Dn+V+FUvbLDddJ34GDGQOhbDGeC3AkbjvRa0y4f
	 UCsIzbPhZxNTOe2uPbvSpMk+L621IidDlpOiS7PkQZNOZnygl7REHbLOOJsADRQUY8
	 wXsMsmMsP8DEml+2hFo+nn5h0z66NrnzDxKn4A7YFLVUAOXccxuUFNjBagXGjK9uan
	 mHSW+0h04SB5Cs2jTDGtIOO/JxWct85u8Z72JilFSvazcKMVyf3nDq3TKYtTdth+2z
	 8fn/dhSXod/Ng==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Sven Eckelmann <sven@narfation.org>
Cc: Benjamin Koerner <bk@simonwunderlich.de>, Felix Fietkau <nbd@nbd.name>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>,
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang
 <sean.wang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jeff
 Johnson <jjohnson@kernel.org>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Johannes Berg
 <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, se@simonwunderlich.de, Benjamin Koerner
 <bk@simonwunderlich.de>, Harshal Gohel <hg@simonwunderlich.de>
Subject: Re: [PATCH RFC mt76-next v2 0/2] wifi: mt76: mt7996: spectrum scan
 / IQ capture support
In-Reply-To: <2085841.yKVeVyVuyW@sven-desktop>
References: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
 <87bj6rsrtp.fsf@toke.dk> <2085841.yKVeVyVuyW@sven-desktop>
Date: Sun, 13 Dec 2026 22:19:13 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <875wwwswtq.fsf@toke.dk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Sven Eckelmann <sven@narfation.org> writes:

> On Friday, 11 December 2026 17:30:26 CET Toke H=C3=B8iland-J=C3=B8rgensen=
 wrote:
>> Benjamin Koerner <bk@simonwunderlich.de> writes:
>>=20
>> > This patch has been tested on a board using the MT7988A SoC and MT7996
>> > Wi-Fi chip with a recent OpenWrt kernel (backporting took place as
>> > necessary). However, the patch should just work fine in the normal
>> > kernel tree.
>>=20
>> How did you test the affected ath drivers?
>
> The ath drivers only seem to have naming changes which don't affect the c=
ode.=20
> Build test should be enough:
[..]

> # no output - no changes in .text, .data, .rodata, modinfo, ...

Yeah, totally fine, but as you say, please include this in the commit
message.

pw-bot: cr

-Toke
