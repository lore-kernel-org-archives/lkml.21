Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883056;
	b=SUWvXOva+1sVIGhsg+ZZrGM47CqlK9sfbUtVPCQp7wS+9KyKdXDAWszoRMdF3nlVs8C4
	 uSXJuZS+AyKkRiRJ8OQeTj/4rPunGWemi9de3JOsxrXWYQRM480EwvK9Vy0vegT6bsRmg
	 u5wJ1lIlCzMIsNWTIMBHVBzMmLf9PRMbU6W05MkuDfbFNnyKSXUR12LBDAR6X3dCNRm2E
	 icDdC63Ke2fUU7d1uunEQpxcN67tQfeJ9rrQceDTWK5OxHWpWOtWcjHQkd/shHscM8sI0
	 kr6f3v4ONMYzCtdZ3H3Gu9fbDyrgBNi/UL2llD72TMN/VImn3gy3VkLeQnBFbhTz53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3E3mX5P0lxWr2/2OIeOX6qcJb4j2lhzIcbOdHnL3hp4=;
	b=BYTqDbxxy18CGQiTXTVqCXTWlUMPaoK99D7q3ySYJU0SisO5KMeH6kuijqJqrH1sc/a+
	 LdsJEc/nB6i8edVJBDcYheQ/OcLqgUCSSXkdg7EGRpM/Kqi+uDGVp2+UbkT8Kn83cihKB
	 p4teCGTj3FaUM9dqSWFT8/KU4SWpdZ50Q/Kv+U+HF8B8zqBQ/FNk8ntX2VP71alIFkBqU
	 NRVeeGfwt4Wco5CSTLcx/Om+uSoQSaxmgVpIGHUT1sBNYbB7qBlj/0OgQZrK3YtRhHXXY
	 QiYZQ6Lhzc04mTLpxMAHfNv8TnCALXjrrkQCBAZpddVI5OCTqcxi9HW/d9lnUlJ9HQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GU24OFqL;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0549D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0549D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GU24OFqL
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so962654a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883055; x=1797487855; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3E3mX5P0lxWr2/2OIeOX6qcJb4j2lhzIcbOdHnL3hp4=;
        b=GU24OFqLYNKludyWehItvdTBEkEvWIpPfh1t8AuNzaVMrdyIip9I2Z0UcDkYa9bMuf
         Z2hDSjiSHQLhKJgMRsGDaMB2PNQZW359jAn7ZV4llAWzST1AH3DRx9bUvFV/6SdvMhZe
         QL4avND4OhWRSNTpKbcwXD7DJzU8tHhKWlT9UkkXWsAix0rV3s/ZffM892FGwdIKnFVu
         dtWqbPdEoB4N8KQ50jAAsrHcOhHyrSsMxxXstbqlEXLatSYnwMmIks3+zlJhb4rx2bdi
         YODsEBIuSQbsQxX+Rd+Zfx5ZA5BCj8Ad4vAtKEOGbhE4fJ+QsVKJ7sw75+A+H9do8GJr
         CQww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883055; x=1797487855;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E3mX5P0lxWr2/2OIeOX6qcJb4j2lhzIcbOdHnL3hp4=;
        b=gxBO+4w4fJUUXbPIpq4JIFbhw1NRjdnrlus03eYnWj+VTGzxTGotlQwBLO+Hit3EP8
         rbYepcjOVH1UoB+OazwxE18R61+kGTEsXEWIinYbqnExg0MRWwoBrHIFLww6nIPk/mp0
         uefd0p2XGeEpdX7eRjT+OOvuknn3GzwP3+4ioeM4bobZOqp7gNBX3cf4tWXBpAhzHngx
         5yTSBCgd5eZTVZi8oBp8bbiKSNP+e2hJaIAin99uB0Oqd9voSVPsJkmAtZyl2IurO6Bn
         dxq9JoRQe5F1EI3+hMn/EVWA715PQzz3QlyFBOoBM5BU35X/LcEeXtBYNE35Bh/bnBM6
         DPNQ==
X-Forwarded-Encrypted: i=1; AL+hErHK6hreC6MEymh2wUFIQnk/6VwjX55Bho0sA5iP7eTVAwznPtljataZ4vzWG8BSwJbXZw8YHdW3vMFaYMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPQ1mM1hrn7jCh08jy5FHRzfn3SCowkpB//AKq2G2LUeXfeIbs
	7gaA84pXddKoVNJHcT0FtNkF9qdJyzVzXhF2U6WzUiz2e9a61atXMGvf
X-Gm-Gg: AZFdTZeyjJJw4rE+jUWq87NL5w9wJ+yrNR0uFrklQ7Z1xR59hfm1lWl0ix74tIZJ3W9
	P9NgqcZ0Xdo8eS1/ukqOBLJmUEl5JcI3Y3hDxZmO4VrtnCo1snaLRPA85++IYtMTSRuOC0gEvi6
	BThzvTRC3sKs7TyAa3wfyGWzU8vXuahW9BZBnyeDhmpoP9Z8Nr1Y62kyYazkgl4E+xI2oKrebkw
	hsB+XRTxt/z5LWB/tIFR3joWyT2nTJ9Q8Rmgm6+xoYZ8LazFq8fFHMk84Y0ZJb2fwjGFv3nMWqU
	0dIv4kgIE+Qm/VJq+EQ1tQIOWwzGkiN/rCynUWM2Re0Axm4Ex7R9jInFeNL/LdxjPRuwzEoQq4f
	1mCKWNJg/3BIjuL7lmukhOPVl2LWJYQ8A7u7xb6SAFkRlbRuxUlIj35VzGKKG3t2/+u8EHNwpRK
	gMjbfK1aOshrMPRLIeDrIaqALrtGZFMsFF4SzPZUyfjXxi9P+SsVNu2K6gdLPsC/2pX4QAo9ndr
	nBgAiqZswxok5tbeAtyYAT+gSefZ+pUKv8++ACJNrZzv8nmzOgQJVvDswr6oUy2HBZDn4/BpQq0
	WeU7N55mU6VMQjZz2UaMepdgJPzNqAZTSYvQLmrLVvNzdgI7TFoxV2kCttQhAEyd5oR+ik8SUfl
	h3vtDJyZBgrbKwvaJHpw4k113
X-Received: by 2002:a17:90b:3c02:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3b86f7335f4mr3864912a91.63.1796883055231;
        Wed, 09 Dec 2026 22:10:55 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d399203sm2316308a91.7.2026.12.09.22.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:10:54 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled
Date: Thu, 10 Dec 2026 14:10:48 +0800
Message-ID: <179688304897.3484646.1135672304776450911@gmail.com>
In-Reply-To: <179684288104.3148.2757972105626924328@kernel.org>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com> <20261207070110.2593457-2-shunsheng1218@gmail.com> <179684288104.3148.2757972105626924328@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for the review.  This v1 series has been superseded and all
three points are addressed in v3:

  https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/

Specifically, v3:
- Guards fec_ptp_pps_disable() under fep->tmreg_lock and disarms FEC_TCSR
  before gating clk_ptp.
- Starts fep->perout_timer under fep->tmreg_lock in fec_ptp_enable(),
  cancels it in fec_ptp_clock_off(), and checks both fep->ptp_clk_on and
  fep->perout_enable in fec_ptp_pps_perout().
- Allows PPS disable (on == 0) while the PTP clock is gated by clearing
  fep->pps_enable and fep->ptp_saved_state.pps_enable without touching
  MMIO.

pw-bot: cr
