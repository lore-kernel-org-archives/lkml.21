Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300437;
	b=J4QVKQXN+eV7HVsvSm/F9GzVydoGw8X24Q3u3jzng4Bz0TlG6Q3FDitWv/Bjc+DV/bn/
	 jS77uzlUV9tGG9+8Unk0h34MSmXMq45gtg5V4thrjf6y++HaYgyR+ZZEozFi6+0Y/IBF9
	 0LO+IhEgJ4HJV+YlVOXBr58HzDxEvnKJyQlwH/D5Wh/R6dmvzMrKzW/jx6mIXwOFEZFvu
	 AFwkKzf/K9k3aVmuPMDtw5M/jgNzL8FHuXJrt9ImpyE+JfyXi6vqWeOIClhLu4T9nwhy5
	 QzziwLdQHC0/bxiKj4u9PODWcotlOaBQSirQzG0eBWe9UwFBE6nKrysEtAfNtYtoxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=TFgcaGBGLnSfXFmSUugst5rt6TJW9z8PXJOxQvHenzY=;
	b=LuxZDppp51jCmHDA53/l3n1rPNpMYI8kxhb7AETgEVwRzGHt9VkpEa/zx6hjTTSwPnsQ
	 ek2GyP6vb2E1dwB4gE0s1sCciKlUjOg0rZNCtH1AyQDPtolOle9N6F/OWpOIGXOeGOGbv
	 16MZffcKn9Wqg1QkRz+CnC2KWw4ZjkVWB4v8pZQloSHLGFPlgFB5hXR6b40N/CE/l+S78
	 xz38t37M9rOc9axLhNmToVwjp5HLmoLqvCzJ3b2vOoEm/3FRDUbwcFshH/OmYgyF18/g+
	 hPj7Po3IyiPBuPGyqaKan44UFu0l6VM0rUNoG/Ik//Uz6C8HGktaVYN+cEor0dqHHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMrk0oPG;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A38606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMrk0oPG
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03eeda984so1765125ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300436; x=1797905236; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TFgcaGBGLnSfXFmSUugst5rt6TJW9z8PXJOxQvHenzY=;
        b=gMrk0oPGikTwHGoOew8ZVK6LDnOqUN+z16SofkHlhZfSprDUn4qLIHyTmTtH4n5Yt/
         EZUFojDghuGr1Ga2NE1f0udddTHiT85BqZd65ZTEZnHiXNRx4Z1xBQF1KP3C/kVjA5da
         ARkmKXb+qiefEWpIge9NqAvWGh8/PBhyvgjweiDC1xYjU8rf7n5B78pqMgeiHgpgIVWu
         icIdYNVYDQ7453qpE/H6Np0p78yfe6pfU6B5k2zVOPagQHNH60sx00JvPF6WZLx4wmCb
         IA7mWQS8SeAkec8YXZpBmCtrNII/W3dftH2vqOGkSyeTIp4WtyPiI44iHCePVHy78OdE
         WV5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300436; x=1797905236;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgcaGBGLnSfXFmSUugst5rt6TJW9z8PXJOxQvHenzY=;
        b=CDc8N0y9i5EfmGasVELkL6h6LnFlwvISezU1aOVSmvarFnjwqtIaTmQuP1pYtJ0YKT
         ypxPfuowUCSdaP5Ahtc9kXVCVB4W1N+PnnRHl8IH/hanTGbtpqjGuLl3Dnjaoxxi1tB0
         l8oommlnHoK/XNDCCXw6Iks1HVYiPNa66CoYQwOzj4ypgjgpybTDCd0d1ZXfAqznOfal
         kVbxkOuAHApQn5BHtOybYX2ul+82AtN8aG1trNyxZPNTOmVe1ZFTAwPk7jY2EIQNm14i
         iDfb/h48o6DFmnxPqH3m18qxdTFWlld+oTeVwI69ZkBM06R4ME/Jj+4Ci25V3N9Jbk50
         eUTg==
X-Forwarded-Encrypted: i=1; AL+hErFgGHZvBKDXHijxHitwAzj5La4/h4+haQRZTWxQK9KJd+IUakqsVOjemPEDaDPpQJuJfezeWSYXaz6+bSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7rNJiXPg5TvAtx4N2JhioxOMmNq89xwccturjj1ns9PwQI3EH
	Nyk8F4xP8htbQJyoX/NWcd1vVnc3OzLbb06ctEogiEq68yFcd7pBy5Tu
X-Gm-Gg: AZFdTZePeSVt5GvlPRvkwZbcwytK/0UuhEW2CAVApTeTtfnAYgO26gyV9W/NdQ1nZHp
	Sp7dR8uME3OgE7u036QHAi9d4s1ZhEKZOr1vaRcn3wPnMIW/p05eF5glIA3IbBFjg6kffdwm9tq
	z73MUABnW6b1oPU8DSdsBVMI+bHcFpjKvI2rXqmL83nw9+Ui43Lr4+ohXqRfKGxceYc+/MW1lY+
	0ld/frx4jvYweMpBKXvRoym4f2hTYg3GPBCdO9j0xrM93gtwWLCz0ZubWLlq/YmzBC9YrfV74YK
	7ffkLENz8yqP4c/vF6n/LR4zCBmnhBQPd/dSSyq9ibnMSUjYGGuAwSqTG/A/7OQom+xM806NqX2
	cPIZhw9ylQOVkzCY8+b1Z9bev9XuIiNc6zYJtRTmX7dYu2m/J+08mCpGkPTHxaVALRiYT2OClaD
	UoZlLwTTDKrf+f76sAQt2uYNjzEqad9cVN4ZWi4O4hNd2ihtURk2ECAU1kdRyxgSoU1HTcbMefL
	A8pPM9Ogq50eQrFgoJC7vv5+uF6nsUDmCRCpaI1JNB3jreldtz4E2GAZJVWbAWBRIJzH3/UBLq+
	lCbZwtBu20z+byVbbfj1BAJi7SqtOr+alwXdEElXwRhquF1/O3quh/vINw8cZYPwk7RWlAIIDQ6
	04N8HrzsQ3tpDbwybKSzrX/cEfza1trqqVPAEqOTF68I5
X-Received: by 2002:a17:903:2ac3:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f4a92d96f0mr68138635ad.37.1797300436235;
        Mon, 14 Dec 2026 18:07:16 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm2169965ad.59.2026.12.14.18.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:07:15 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, wei.fang@nxp.com, frank.li@nxp.com, shenwei.wang@nxp.com, richardcochran@gmail.com, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Tue, 15 Dec 2026 10:07:11 +0800
Message-ID: <179730043134.1585171.2486338666973433880@gmail.com>
In-Reply-To: <179723042794.3136.11401010496797351553@kernel.org>
References: <20261210060936.3482778-3-shunsheng1218@gmail.com> <179723042794.3136.11401010496797351553@kernel.org>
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

On Mon, Dec 14, 2026 at 06:40:27AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Does this add ENET register accesses after the MAC has been put into
> stop mode on the WoL suspend path?

Wei Fang confirmed in
<AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
that stop mode is for WoL and does not prevent ENET register access (the
initial stop-mode commit 70f96bd563cd / mainline de40ed31b3c5 also
accesses ENET registers after stop mode is entered).  v4 will keep
fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false).

> [Severity: Low]
> Could the prerequisite be tagged for stable as well, or the dependency
> be recorded in the commit message itself?

Confirmed.  v4 will tag patch 1/3 for stable and record the dependency in
patch 2/3's commit message above "---".

> [Severity: High]
> The patch notes put PHC teardown synchronization out of scope. I'm
> raising it because the new NULL store turns part of the existing
> use-after-free window into a NULL dereference.

Understood.  Synchronizing PHC/IRQ teardown across fec_drv_remove()
remains a separate pre-existing issue outside this clock-gating series,
and simply dropping fep->ptp_clock = NULL does not solve that broader
lifetime problem, though it avoids changing the existing behavior into a
NULL dereference.  For v4 I am evaluating dropping the NULL store and
using an explicit PTP state flag with defined init/stop transitions so
fec_probe()'s early unwind remains safe without repurposing ptp_clock.

> [Severity: High]
> Can the FEC_TCSR disarm below be skipped on the driver remove path when
> PEROUT is active?

Confirmed: clearing fep->ptp_clock in fec_ptp_stop() caused the later
fec_ptp_clock_off() call during unregister_netdev() to skip disarming
FEC_TCSR when PEROUT was active.  I am testing disarming PEROUT in
fec_ptp_stop() while verifying that normal suspend/resume, fec_restart(),
and PPS state restoration are unaffected.

> [Severity: Medium]
> Is one write plus an unchecked readback enough to be sure the channel is
> disarmed before clk_ptp is gated?

Per Wei Fang's reply and the i.MX TMODE specification, TMODE updates
synchronize to the 1588 clock domain within a few cycles and a timeout
would indicate broken hardware rather than a normal condition.  v4 will
follow the driver's existing TCSR readback conventions and TMODE
synchronization requirements without adding speculative timeout-recovery
code.

> [Severity: High]
> Would moving the hrtimer_cancel() after ptp_clock_unregister() in
> fec_ptp_stop(), or not gating the cancel in fec_ptp_clock_off() on
> ptp_clock, close this window?

This is a pre-existing removal window, and I am currently evaluating
final PEROUT / perout_timer cleanup ordering around
ptp_clock_unregister() and fec_ptp_clock_off() as part of the v4
lifecycle verification before reposting.

(Patchwork is already marked changes-requested for v3.)

Thanks,
Yaohan
