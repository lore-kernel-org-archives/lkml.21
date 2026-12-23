Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045122;
	b=Ib+owrZXsAdbxBXGM3foOl4dbXVz4jxBmSKuidF6c8Zq2UIkv7EaRmtjin+mXclXEj5h
	 SkuNNTKl7ePmPsT8qLVUdzz85moQRaUVb8KrD+ZM8f3XTRuGDVDN59MT/gqH+5RUswP2A
	 6wTICACH+h7qkt31LyjG47ZEmN+5TlVOSd8tGgrmSfClPXx781ghGO1M0yIQnv/pzpyEG
	 ParqP1wtmtolSmeXzPzvPmw6dRhsyDc6rjupOUAGAHa+fcD1pOUf1qsTSgdoXSLxp86p8
	 cEG0V56fX5gzDz94abi78V67uh5Aa8eKytrEGYWmHvMqJGm5jFvGZO48kFvtZvGdlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045122;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=unmaHTUQ9AFm8lTUt/XwlNZ/Szi2T83ry9TZvSH2/0I=;
	b=iAttLQ3BpZM99trud89V+CaondvP3YTQhxYd0LgQWW1uFAtSptErtvIj4DcoTWUwede3
	 hR9u0nMXW02GfviRnA/tmmI7qwrMf06TMged1lq1NNLfsSVQxD2t+hXSuRq8wlpcGryxH
	 IDa4+gQd1JRLMN0EEoCR5vhi9cMvbcjjONHisQHIXpMWDKrFM5qojG4zrjxHlqqtdtMfN
	 sWfWpInPRhKUP+TiTMD9C+Wsaii9rE3EPsfxX2SC+HyftWR/vukBkga1b9ZXQZgdnRInt
	 QBWlTzkK19/HbgDQgZHw1COBn5E4URBj9DR3A3JzMI+tsIti5QS2lfXxc22CdLrG0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xOU1ZlwI;
	arc=none smtp.remote-ip=95.215.58.53
Received: from out-53.mta1.migadu.com (out-53.mta1.migadu.com [95.215.58.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A84D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A84D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xOU1ZlwI
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SGv8iKdS3j2O9uw6qOyRRyDSLFJnugs3EHLtPKulJ/o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798045119; v=1; x=1798649919;
 b=xOU1ZlwI6TaC1v8EwbcwGP4FVX+Q5++KpgFHzsK3JOW7EGkJXuFRi3jAGWU/QObiA7+cDiCH
 wqMlRBApFwLPgx+NAlKoDEIJw40S5RUlRSfksrs6Ac9pvIaXiWwCkssN6XL0cwXwmRSw/0jb3l1
 TfVSz8CqGQ/Q9N99aud/UPHw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1e1a5eefe50256fc;
	Wed, 23 Dec 2026 16:58:39 +0000
X-Mizu-Trace-ID: 1e1a5eefe50256fc
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Guillaume Mucwicki <guillaume.mucwicki@gmail.com>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtw88: 88xxa: take the RX channel from IEs during scan
Date: Wed, 23 Dec 2026 17:58:34 +0100
Message-ID: <20261223165834.182712-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223112456.174315-1-guillaume.mucwicki@gmail.com>
References: <20261223112456.174315-1-guillaume.mucwicki@gmail.com>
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

Hi Guillaume,

Thanks for looking into this. Four comments below.

On December 23, 2026 12:24:56 PM GMT+01:00, Guillaume Mucwicki
<guillaume.mucwicki@gmail.com> wrote:

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
> index 69582929f886..638e0c0edc35 100644
> --- a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
> +++ b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
> @@ -1607,6 +1607,14 @@ void rtw88xxa_query_phy_status(struct rtw_dev *rtwdev, u8 *phy_status,
>
>  	rpt = (struct rtw_jaguar_phy_status_rpt *)phy_status;
>
> +	/* The Jaguar PHY status has no channel. During a scan the hw channel may
> +	 * already have changed, so take it from the beacon/probe response IEs.
> +	 * Not outside of a scan: the fallback is the center channel, which is
> +	 * wrong for beacons on 40/80 MHz.
> +	 */

Use this comment style:

	/*
	 * Comment text
	 */

During a scan mac80211 can return to the operating channel and resume
traffic in ieee80211_scan_state_suspend(). RTW_FLAG_SCANNING is still
set, so rtw_update_rx_freq_from_ie() will use hal.current_channel for
data frames too.

On an 80 MHz connection with primary channel 36 we would give
mac80211 5210 MHz instead of 5180 MHz. ieee80211_rx_valid_freq() would
fail, so mac80211 could not match the frame to the station and would
drop it.

I think for 88xxa we should leave the frequency alone if there is no
channel IE.

> +	if (test_bit(RTW_FLAG_SCANNING, rtwdev->flags))
> +		pkt_stat->channel_invalid = true;

So if I read it right, rtw_rx_fill_rx_status() has already calculated
rate_idx by the time we correct the band. A 6 Mbps beacon received on
2.4 GHz but processed after switching to 5 GHz would be reported as
1 Mbps.

The other way around, a 24 Mbps probe response from 5 GHz processed
after switching to 2.4 GHz would have rate_idx 8 and hit this in
ieee80211_rx_list():

	if (WARN_ON(status->rate_idx >= sband->n_bitrates))
		goto drop;

Could we correct the band before calculating the rate index?

As far as I can see, cfg80211 already handles this within the same
band. If we hear a beacon from channel 6 while tuned to channel 7,
cfg80211_update_known_bss() keeps the previous signal.

With this patch we would report channel 6, so the signal measured on
channel 7 could overwrite the old one. Maybe for 88xxa we should only
do this when the band differs and let cfg80211 handle the rest.

[ ... ]

Best regards,
Luka Gejak
