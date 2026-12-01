Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113608;
	b=aZbAE3aQfCv4yDZPhw32dQ46rfa6s0d48C1o1V4jYqFolM9ED85oDzid2XMyZDW9IWkD
	 bDhqpsoCkpkARVLdHBn6UQv5JyIVUyJFe3E7gCn1hblb+7l5tUvKa7HXPMkoPKyVhdm4G
	 WlUQiMAdbr3ETICayFkYB361BOsDvguxKRKMMRpeo4pL+uG0V95N6CDlqMZrnNcLYL/32
	 74lDjaaOqPzEDWLpZAi2KSqZvgrrP5/wL8BsO8MRWainZvAc9iU6NH3whmtuS99HII57O
	 +70tUncOPDY/uXFN/XWgXMZ7UrreC8m3JaWM8ChaQuZfMI2EDLE8/HkPZhKcCGuEVzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113608;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=JE1lo+qYfZMfciLdBHbDnpCbromtZukBw6sLF/A+4Qw=;
	b=IrlTQ2H4VP1XRatMY1xYr2OOu6vRr3HGPmIQ4R6f5SEcsF+0/+lSCZflo+WGu8gn1nd2
	 0PNKBQvp1aQmzxpxwyYWZypnMp0vB5j3nyO3leocPlQvBlh4WK4eM53amXfj6U9r8I86V
	 7MQlbAOqVS+M56Mhv7bA7GVA1X1mkGMsDqWPR0ki/6GTjtoCyC0SenjRO2I4KBmm18jk8
	 JKsydPewTq1ojiPz0mAgSpIVd6rOERp6KIkb6Uxk8sj+2tcY5wHz9Kfimw5AHqwxaxmrr
	 /NSjb1LX+r8xiSjmF2fbHHcOTvZIrmaz147172Imly5S090uz8NG812hT0LVaERo1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mDTANHlw;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D94606A320;
	Tue,  1 Dec 2026 08:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D94606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mDTANHlw
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B18QDVL04093872, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796113574; bh=JE1lo+qYfZMfciLdBHbDnpCbromtZukBw6sLF/A+4Qw=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=mDTANHlwRnsRQz5QQ70ER6zSrKbW1DGMBO0AKcGzIWue6RIM6c2URSAHE8D7+isfb
	 GUcusolyM3TNDYARXBoZ4PvPPxnWz49/yErlzsgnSiImw/V4dg68UdyrmxnrI+cqpn
	 O/+wrrp0bYbeddoD+uOglSgxxKAqtAHUt3YTFPZgwfv2XabEhwwc0svfHCPG02MI74
	 HtRYCFlmvOrev6Y9OtkhkGr6nP4cHaxVYKlK9HwU6byiSF6sJfYBVGd0aX2i4/zSbZ
	 jIuqIwP1pJKrCV+nGQAnnEECfZznl3EL6pDRNWTXds3DwHCR0Ii/FX5zkIhTBT9G1Y
	 RK5XMbN28wm7Q==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B18QDVL04093872
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 16:26:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:26:14 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:26:13 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 16:26:08 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Enver Ikromov <owner@ph4ntom-rev.uz>, Ping-Ke Shih <pkshih@realtek.com>
CC: <linux-wireless@vger.kernel.org>, Ahmet Zeren <niko3x@proton.me>, "Luka
 Gejak" <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	<linux-kernel@vger.kernel.org>, Enver Ikromov <owner@ph4ntom-rev.uz>
Subject: Re: [PATCH rtw-next v2 1/2] wifi: rtw89: fix retry limit and NO_ACK status for injected frames
In-Reply-To: <20261127101307.15-2-owner@ph4ntom-rev.uz>
References: <20261127101307.15-1-owner@ph4ntom-rev.uz> <20261127101307.15-2-owner@ph4ntom-rev.uz>
Message-ID: <f6c6b25d-be35-4ef9-a5b8-f51eb74ecdff@RTKEXHMBS06.realtek.com.tw>
Date: Tue, 1 Dec 2026 16:26:08 +0800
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

Enver Ikromov <owner@ph4ntom-rev.uz> wrote:

> mac80211 clears IEEE80211_TX_CTRL_RATE_INJECT if the injected rate is
> unsupported, but still fills rates[0].count. Check RATE_INJECT before
> applying rates[0].count in rtw89_core_tx_update_injection().
> 
> Cap hw->max_rate_tries at min(RTW89_TX_DATA_CNT_LMT_MAX,
> IEEE80211_MAX_TX_RETRY) so radiotap retry counts do not overflow the
> 5-bit rates[0].count field.
> 
> In rtw89_tx_rpt_tx_status(), setting IEEE80211_TX_STAT_NOACK_TRANSMITTED
> on dropped NO_ACK skbs (MACID_DROP or LIFE_TIME) makes mac80211 count
> them as transmitted instead of failed. Only set NOACK_TRANSMITTED on
> RTW89_TX_DONE, or on RTW89_TX_RETRY_LIMIT for AX unicast NO_ACK frames
> sent once with tx_cnt_lmt = 1, and do not set IEEE80211_TX_STAT_ACK on
> NO_ACK frames.
> 
> Fixes: 92608bb5f14f ("wifi: rtw89: honor ASSIGN_SEQ, retries, and NO_ACK for injected frames")
> Reported-by: Luka Gejak <luka.gejak@linux.dev>
> Closes: https://lore.kernel.org/linux-wireless/7904907C-A864-4DE9-AE9B-65082A38B29B@linux.dev/
> Reported-by: Ahmet Zeren <niko3x@proton.me>
> Closes: https://lore.kernel.org/linux-wireless/Qmyu_zaapR7fisQhYB1W9CDM3OG849otNXR4xWRbIaRocvy40VyY4N2Jte4IHqD33nCI_txHle2bL5F7S0b6Bv_uXvCyk9MJ35CFHWzopyE=@proton.me/
> Signed-off-by: Enver Ikromov <owner@ph4ntom-rev.uz>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

2 patch(es) applied to rtw-next branch of rtw.git, thanks.

f754e82fe7ba wifi: rtw89: fix retry limit and NO_ACK status for injected frames
3726cfb25e29 wifi: rtw89: pci: fix NO_ACK TX status reporting

---
https://github.com/pkshih/rtw.git

