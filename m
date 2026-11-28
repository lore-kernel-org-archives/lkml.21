Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909463;
	b=47PkDK/2SI/IlULFRRqacF7G+vXUt0KRqTGfY1WSYWRarRHYUgQyuCI6t/fXPxjk2A2L
	 Q1inZ89DTrUjaaEzJYnf7OxnQPJ89stoCpM8Fc66lRl8FW7DJnNDpkUxkfuYwSMiXHwIs
	 LUxyCV3ss00dK4KWd4TYzaEkzqmkQXQPhHmII8tY4HD7Wj+mQjlORe8VjI9d7UVpppk1F
	 AQWb/9xgct6a58rnzob3lUA9CiZPMiL7OrqF5eykQo92SofqvmgfEk9kTcdgix8juGeoE
	 MQD7k8uIfxD0Zidfnfx6dr3K1tBx1YKVeI3eiCa2Zh/tBx5HJ+1VmTLuM7RwqzpFTvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/NZAlay34PD2s+CwXlezHbF04JcyIvm9kS0o/iBV5jI=;
	b=qylA5/cPbDDiFaOZ2/1ExQFSUjGq50NlPOZ18eJETFAEX7+74e+f9RAATcTkMNqGuYE/
	 I4MX/VfmAQpIbq+eXGgWb08EANgxDCjfC5vIkFeRuxApoGvxVgLA9/D+Qik2S5wSwrqyn
	 m5yudwMfNCprJxLw7D+Xgw73bv5gHz2y8dnh6Cw/21I9M6v0FcCsj/YDMeNzgpdpeA1Un
	 8CnaNHmOO++rB7aOyhTfV+AizA4bSaq8gOZaBjye7Nqn9PBJtuO+ur/LrMh7uZp9lc84m
	 ly7ROPgps17ypVIdp3io/00yozlE4vsMnn1UPNwkfEn3zarEKWPmAN+hs2Zf2pgle4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="KAiLC/Q6";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13658606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13658606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KAiLC/Q6
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1367679066b.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909461; x=1796514261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/NZAlay34PD2s+CwXlezHbF04JcyIvm9kS0o/iBV5jI=;
        b=KAiLC/Q6cN53+2/v+WSgMyPg6FiQNNYC5a20JthzvoPIHJFT63fjrCn7oyh0LPUt+T
         ksncAz42nmCouoLM8iPNFl3dlcgmhutddrJE1QrvV7atHz4yj2Sgyz+N/Gu6T8JuSYDr
         98/o+MQl+sKePhcXBfrDmMP6jp5MKODPU6x3t9FWv6zTzwYmf2mPjlkipNnhuT3AH8lI
         bLSnNQMUWo+5l9F7rf0KApoNLgqpfgpBr+sLoCKP38k9U0Xo7yU4NAh/6zysE39qbwwi
         OpHTVCcsOKELM2Grtf0nHYzuk1/BV8/Spk2pOv/k5YTZMlqgAJTwaviE0LL4SWCJOYx5
         wMKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909461; x=1796514261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/NZAlay34PD2s+CwXlezHbF04JcyIvm9kS0o/iBV5jI=;
        b=uNFWU2IbHt+tqY428VZBRvD5EOvW9G0UAuw7+sAv4zJAcaIRKWyDWlzMJqzUGqVmfg
         LlgUPrKKWjYA34pHexXDniRkrrHwftCBFKpe1rlmn3/HtvzR3kWg8od1nOHg7D+T/1rN
         UrwR+AsLVAgY/zryaYCpgNgfSPpz7RUrTAEcV2htGjhuE6MUeZuqFNlwGy/GcgjG5xpM
         /aGPhAzYhRxcttGEGMw4BWSz6x9lczreWqxEZq670JnEQXuQFDuByfytjqyc7htPiuWV
         yblBDVCZ8sbMoMYt1+tyVLIB6BgKwuN4aE+dK2E/OaqzX8NMk2Ggqosz+Bp7uilb1ZEa
         CgvQ==
X-Forwarded-Encrypted: i=1; AL+hErF8A/hRaZ2/Zrlxc25/GeX6g6EFF//flEbq7AGicp9IDFg3Misc8ZYG17UA9WUD7YDxHIjA/0wvdvLEXKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jRr52PHheX3RucF6CLvNECCiVvEDwCtRj+yoMo62udM01ab27
	mSrIDo5fqbB8acfTXjvHD/hSGiOqWCS+K8Z3ZqUvwrdG0ZKQrP8K6biCk9V1jtwwrw==
X-Gm-Gg: AZFdTZezG1S+8m+ZFfc0nOuVh+0+h3NWHslc0YaLawukhUCPSnZJAQKSvNRR2mAd8jl
	hcEbLYUTojqyf9NiVDnEBd8/inUoB+VWCI2h+3F5Cvb0aHfV9QHw2fvX3c9aShU7zMlwYnZeo3G
	p0grkspNttk/gsE3JWTiPXKG+cnE4y2pvX53MVGr4COKwvuckofR7WxEXBWM5MHxHk7ppCUbdk6
	c/TXTsUwmF6CoqKqStQZRN5K+IN3uYVC2/2oirHcDKPn9nn36HBy4DoZJEJqFtJb11Almh2g5+2
	ChsEdHv3sx1qu7WPIyA2QM7OgLErxCTSuq98S8OVinjQuG3HJm+VDHIVvLZkLNnxLMo9S1wBHcP
	7e/U83PV6MTR1T7INjLOa+9dUzxz2xvnTw2fPK+TvVQOX4wcNgPLpfkpk18R+FvHbn151qPflQg
	L+uLlsWqpTsc4NodVsT34DfonI9C8nvIDnj1QP4CIJU98tSguRyFUCno9FWM0PX0LXyB8EvxtY3
	+9lBWzS61JiYMNCqLeRENtRmQX/YTqn8wIpc4BkGxiZfu/SiRfxBxrO3NEetnXuDeiMjT40ZdN2
	tz5qka4vBOACs2vkmBM9pamb8qF9+EotRImAKfnyOUQev22LCiyCluYhj8R0GBzsjBkt3gtpYtP
	z/H9CnztcB0ybLG4ngTOpHtjb4YEw7V1slpNjPUKne/RK31n2SvvvJlw/IJ0Dv4Ko/KASca7frZ
	c0UQWPDVAdjAXeGzIvwZfmSJiBj4fyTPgXcgSjehc4Zc/q65fv9XBHlgZeh55ZLLciEIsAXQOyw
	R0GmQm9LUZAHNixSik5dMUM2IxH11LVHgxgjR71B8XNCTJ4C54q+lGfyrgc0UuuJap/sisgBkhW
	7zIAlcXi4Q6WMA==
X-Received: by 2002:a17:907:6091:b0:c51:51f7:c9e3 with SMTP id a640c23a62f3a-c5151f7fd77mr1920510066b.34.1795909461571;
        Sat, 28 Nov 2026 15:44:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef93c3sm370309966b.18.2026.11.28.15.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:44:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: nbd@nbd.name
Cc: johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	john@phrozen.org,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	vthiagar@qti.qualcomm.com,
	toke@toke.dk
Subject: Re: [PATCH wireless-next] wifi: mac80211: find the station of a freed 802.3 frame for AQL
Date: Sun, 29 Nov 2026 00:44:23 +0100
Message-ID: <20261128234423.2258206-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name>
References: <20261122150541.3117507-1-julius@bairaktaris.de> <8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name>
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

On 11/23/2026, Felix Fietkau wrote:
> I think this is the wrong approach. The driver reporting tx status for
> 802.3 frames without a station pointer cannot possibly work in 4 address
> mode (since the Ethernet addresses do not identify the sta). Please fix
> the driver instead to keep track of the sta and pass it to mac80211 on
> tx status.

Please drop this patch. ath11k now keeps the address of each frame's
station and hands a dropped encap frame back with
ieee80211_tx_status_ext(), with status.sta set and no status info:
https://lore.kernel.org/all/20261128234039.2255455-3-julius@bairaktaris.de/

Julius
