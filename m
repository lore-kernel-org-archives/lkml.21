Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144015;
	b=Im5dQwqA5XCApiMZV73UzFxWAI9SHYvMvFKV6fyDl47SWi65wYSssxbl6sqiU9w9polU
	 hBb8XU6MykNlnU7ARDb3i0n4Q0nqfM/kqO5XDz7feKgmuPoJRy+ZBeUE1S/cuqLvtQsIY
	 N9v4HTMblNKCvONjldznlLPdN5TIFvKB/puufBXWEvEqWBQ5A2IcK7kBf1oIpHJB0ww7E
	 nneDDDfsnTTk/lYQtLqynvXLntcFZqqZDrbLfa0sPoPkJXN8YDS1wro1hLDkJEdfQjhj/
	 oHWQK0GfuZJmkBJqxKz+DtHtW1joh6N4QoUa4d2W8BIzmT3azA6tDg/gNlFPvxpE7fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144015;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CPIxIH8gIgH0cLJOqbH1LTtUVhhQLV7Ie6KIEZst3S4=;
	b=PIaRKrrMVCPdoicb5zupvPO3nIOan0mqDjANlX9ehC3q5iF6Jdzy36gdJJttqMrQTl0M
	 N17dx4RiBelaL11sytiJ6P2D5LhYxK+Xw3XRiJc+YiSNaxWePPsXErkGeyRr+ETa8KBrP
	 klyvzlrPRM1/OE9j16ldJPmUsBKLaiKpRraz37wszixA9/sHJcJ46YuKKQGP0U/AVcewc
	 TbT91c3UFryelC5eWOPLbIIWOyvCBgYe4q51mSXUl1rDlwzF8QLnebF/rwoUnOprTnEpr
	 OMBdHxq3vrCbrDyH+kxtiUMWgYrOpjrEEiqD4xn2rmzsBBmdj/XpoMeK+jbx/TuLl3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qCTX5WGN;
	arc=none smtp.remote-ip=95.215.58.121
Received: from mta1.migadu.com (out-121.mta1.migadu.com [95.215.58.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BA1606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34BA1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qCTX5WGN
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yOWkNG/+5XxOHHfAlwQLSTNmsxB24E36XuGhlGUpvIU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796144012; v=1; x=1796748812;
 b=qCTX5WGN4YkoCvtAuw8bM7ydRGUNdYNXcAvqaAdqsau+U2e60td4EF/t4vG7Jdv5p1uMnk+1
 JOmzPpXgLPDMQQL6hPM4YKbZaNjYvshD6afOx0vPuPBqZ//c6CATp+SoEFHkLTtiJDlZS6Ag9Os
 OiaNVFA8F14B9afnqZ9pLlcs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f2bb75d421b9eb01;
	Tue, 01 Dec 2026 16:53:32 +0000
X-Mizu-Trace-ID: f2bb75d421b9eb01
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v16 2/3] wifi: rtw88: support channel switch in AP mode
Date: Tue,  1 Dec 2026 17:53:31 +0100
Message-ID: <179614397914.541347.2058941307456321622@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201080842.1733777-3-mehmet.fide@gmail.com>
References: <20261201080842.1733777-1-mehmet.fide@gmail.com> <20261201080842.1733777-3-mehmet.fide@gmail.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mehmet,

Thanks for the v16. I think the calibration still needs two changes.

On December 1, 2026 9:08:40 AM GMT+01:00, Mehmet Fide
<mehmet.fide@gmail.com> wrote:

> diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c

[ ... ]

> -	if (changed & IEEE80211_CONF_CHANGE_CHANNEL)
> +	if (changed & IEEE80211_CONF_CHANGE_CHANNEL) {
>  		rtw_set_channel(rtwdev);
> +		if (rtw_fw_csa_active(rtwdev) && chip->ops->switch_calibration)
> +			chip->ops->switch_calibration(rtwdev);
> +	}

As far as I can see, a count of 0 or 1 still skips IQK. mac80211
finalizes directly, without the beacon notification that sets csa.vif,
so rtw_fw_csa_active() is false here.

A user can reach this with a normal hostapd_cli chan_switch request
using count 1.

I think we should cover the immediate switch path too.

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c

[ ... ]

>  	hw->wiphy->flags |= WIPHY_FLAG_SUPPORTS_TDLS |
> -			    WIPHY_FLAG_TDLS_EXTERNAL_SETUP;
> +			    WIPHY_FLAG_TDLS_EXTERNAL_SETUP |
> +			    WIPHY_FLAG_HAS_CHANNEL_SWITCH;

I think RTL8812AU still misses its channel specific setup.
rtw8812a_phy_calibration() selects different AGC tables for channels
36 through 64 and for channels 100 and above.

A user can hit this with a normal switch, e.g. from channel 36 to 149,
where both channels are permitted.

That leaves the low channel table in use. rtw88xxa_set_channel() and the
watchdog's IQK path do not load the other table, and this chip has no
switch_calibration callback.

We should cover that chip's channel specific setup too.

Best regards,
Luka Gejak
