Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726996;
	b=fBUPqE6nPlsKH7vHun3GCXl6jwPuIPvq5xtTm62+gIgwhvwO8y7srNJprtXV2/ggx3wb
	 eD46gRzn7nVNGzOoudS5b7zAgm600fr3SZZsIFbNptp9hlOmDpVZ+DAEug904EoncgwLF
	 DhAK4xAxR9QfNs4U2i0a+701+TFGBu2EnyN4wAuJxM781IKXIji8oGCSyUVHnV2kAU0DK
	 UocXpac77L2QhvI7EPPg76+drnTnMwlBYA6JtyBT9q7LTkkhCl5zkrqZeeN6odClPzD7U
	 Ykfm94YwX1nnkTe4Gd6/fZ1bA2jYJkwiLNlM5UQ+UV2JPaxkbZKpoa4TckAmC8JtqZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726996;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B47kJZtCrvRdgjp/eE/SUl8yUuP68s1V24B006tG1DE=;
	b=gqCBj20RxMKnbawH/F+zYYDTkuYkWHlpm7fT2mEbfT8m/tCTVhQNS1Kp1QHY4AHzuQ4X
	 m0sDNvTMnXWIDW7HhPA5DMOkzPoUybLDVGWoMvKjbdLvfX6D0Q9RWlEulakI772x2f/Ua
	 kzbif0Xt3HCS3QLAy99XpYz3IGhrxjCiwfiHiVAYwiPA3JyTx3JcZi2w5MrUWIHRY1ZOZ
	 N2D2X1ZGGrT7C9p55yWjdANgv53DIvIga/4yFEoYDlsak9cYrhaTA0LB+PrHRpvGtzfL2
	 lG68tT4nvsPUti71nCqL0zCbX90zY2yOBU/Y8RjlE0++CvFth+RsH0jK3wKrSDwYxSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XTv5M3tU;
	arc=none smtp.remote-ip=95.215.58.193
Received: from out-193.mta1.migadu.com (out-193.mta1.migadu.com [95.215.58.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF25606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XTv5M3tU
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jxz/5y9x8vZu4ywrsxAQgmW8lRaUbdRpF3SdS9tOc8g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798726993; v=1; x=1799331793;
 b=XTv5M3tUdiwgBXhPzzkATqepJ5JELQL/lqe7TXGPLnKhbVm/uYY5DN2sgAg2ZjiOzJJdc+FD
 PoE9IN3UesyL2EAUdXurntWIGyMdG8hVckOiFRt8iI8Zs5Ep9F1AOx/ig+ij7VYjKYInTaHFOQV
 u6CXd7myAb/jlO8hoC/v9VFg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e37af7f5ff47502;
	Thu, 31 Dec 2026 14:23:12 +0000
X-Mizu-Trace-ID: 9e37af7f5ff47502
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v3 1/2] wifi: rtw88: raise the TBTT hold time while beaconing
Date: Thu, 31 Dec 2026 15:23:07 +0100
Message-ID: <20261231142308.94115-1-luka.gejak@linux.dev>
In-Reply-To: <20261230144342.3746453-2-mehmet.fide@gmail.com>
References: <20261230144342.3746453-1-mehmet.fide@gmail.com> <20261230144342.3746453-2-mehmet.fide@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Mehmet,

Thanks for running the extra tests. One comment below.

On December 30, 2026 3:43:40 PM GMT+01:00, Mehmet Fide
<mehmet.fide@gmail.com> wrote:

[ ... ]

>  			rtw_write16(rtwdev, REG_MBSSID_BCN_SPACE,
>  				    conf->beacon_int);
> +			if (conf->enable_beacon)
> +				rtw_core_set_tbtt_hold(rtwdev, true);

[ ... ]

> +		rtw_core_set_tbtt_hold(rtwdev, conf->enable_beacon);

I think we end up setting the hold twice here when starting an AP.
ieee80211_start_ap() passes both BSS_CHANGED_BEACON_INT and
BSS_CHANGED_BEACON_ENABLED in the same notification with enable_beacon
set. Each call reads the interval back and then reads and writes
REG_TBTT_PROHIBIT.

Maybe skip this second call if we already set the hold above? That
would save three USB control transfers and still set the hold before
the first beacon download.

Best regards,
Luka Gejak
