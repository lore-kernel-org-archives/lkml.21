Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365357;
	b=XHCj+yIJ9HsZqqQE2/vuOJDp0umlIE2LdkDJ13r6ZcUPkQk5rfKoeLvcW8w858FBX04o
	 6xDZgVG44ApqOOpcRMLsKiTKp0mFCZfrYnEFtDov+VtSj5acUl3WzCFWK2MkoPnlX1+V0
	 3xX1aAua+3PYst8A3cFQ7IHhQLGjI8WM/9iQPTJCXdzuyTah0FojBju4yGjL0pUr2tA75
	 ZLpxJmCIDI/o3x1jsLwBez6UHlgpocr2wARDvRUDBKnZWQW7+3g823ggWGk2+QYTa2iRv
	 pKQF5YnbDdRwqLN+2cPSCO7TtftqEfrqO97xwamkyzSEkjFapfs9KiQeZBa8odPAN8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365357;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=q0hEIlJV2/2rg95SSUdp4JGJD/CPYw0Wd6hCDf0G018=;
	b=pRDMoZUlFmXl4cbh7/PRyT4CMXVJ2K5OWCoWfxQLZSTZVFxqvVSjdMsZ56WUtK9Hktw7
	 82GKpegd4pWO2st7JuFnz9jU5GDZkw4urleq97uxQ1bdygJR/KXL4Q6T8wB504BtQRJqR
	 cwMkbFdoL4LHXBFOCm505rxdskqNpYyh4qNspI4t8OFxLdtOX3h2d5QLhXfIpwolnwz9p
	 Yy6QGeVlyjY43jGuJrlaghGGkyCNlGXP4AKiGM4XLo5BEn7cStqwa/X2QxReX6i7vuQDA
	 sJJDP2aURNiahxID7t8fjJRnSmgaGUoj5vpqSnCIgW2kb9/MofjhRrc0hBaDASwoJdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=OTQwCq4L;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AB0606A339;
	Fri,  4 Dec 2026 06:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AB0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=OTQwCq4L
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B46M73g82581472, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796365327; bh=q0hEIlJV2/2rg95SSUdp4JGJD/CPYw0Wd6hCDf0G018=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=OTQwCq4LbX3KsMB+tEaK5Uv6oTYk6VHihytFArJqoQxuMyuChsvNNX093CeubRYGG
	 gtaUzyUlH5rzNkE8LaSV6wCEKyv8gfKzpqZuqz+AEZIgQPFKcSLq2lVfnH9/NluuEk
	 eo/Bwhth2/QJakbMAV6RtugDiePtm5DGGo29b9+Vjzql9swsP47JBLmXPrZAHAlpqV
	 z2MXe8eCYRL8AeJFpEzNGW0/4SGyBVay5cnehsY24DzZtgwh/yFF8wgofaN3X2IfkT
	 cZKZwwWvsYt1fc0R2mCZwo+zDzPpl0r0ESnWtmEG9f3cZTwNuxXXSsUwjrt7XYQj8Y
	 1xGmpzwvMA/7w==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B46M73g82581472
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 14:22:07 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 14:22:08 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 14:22:03 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Martin <martin@rfdeck.de>, Ping-Ke Shih <pkshih@realtek.com>
CC: <linux-wireless@vger.kernel.org>, Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, <linux-kernel@vger.kernel.org>,
	Martin <martin@rfdeck.de>
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: restore channel when leaving idle in monitor mode
In-Reply-To: <20261203084644.39269-1-martin@rfdeck.de>
References: <20261203084644.39269-1-martin@rfdeck.de>
Message-ID: <58248dca-714a-4350-ba50-cb8d5fa3d341@RTKEXHMBS05.realtek.com.tw>
Date: Fri, 4 Dec 2026 14:22:03 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Martin <martin@rfdeck.de> wrote:

> After a monitor interface is set up a second time on the same channel
> (down, monitor, up, same frequency), the chip no longer works on that
> channel. On 5 GHz the RTL8814AU neither receives nor transmits, and
> the RTL8812AU does not transmit. Setting up the interface on a
> different channel works.
> 
> Tested with RTL8814AU and RTL8812AU (USB).
> 
> Closes: https://lore.kernel.org/linux-wireless/20261201205032.Horde.Z7ChCCtVnG0Kme7KFHo6v7B@mail.your-server.de/
> Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
> Signed-off-by: Martin <martin@rfdeck.de>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Martin Roessler <martin@rfdeck.de>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

a8429ce158ef wifi: rtw88: restore channel when leaving idle in monitor mode

---
https://github.com/pkshih/rtw.git

