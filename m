Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604842;
	b=5aGvkUqxmnVcaOG40CZCDc81tLxs+YXWpZM6kireyfEbIFhEYDvEjGotCfdahFCig4rB
	 yeSAW4CNCWs413EYw0xu50qIYuY2UFwLW8HOk1V/mAQCsOiQegpKZBZaTfFb6XuxQIEuP
	 7sl48sDxiz4xzNMuMRecKYqhqtFsBvyr6jTnefujlG1u+XBTdSVlwjbOOsJx7Q3rxWdCX
	 nvVTBZD/TxLkASZZ6YNJ7Hg+71pM5FbrYj+z5pfktq18RLAdE3YWJ819/efwN5Fyewp1r
	 dx0p78HWIpOgeNwQI4b4XBDYLotyO81m+GRI/ceWj5P56g3qnVn1J/SU7a4le55qtEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=RfVT/tA/Qgcycj0OjCd12xuw/rGk8R0ak/MLkDwJ8os=;
	b=xVuShZlyZakCFirTWNhGaDIlJkG+8R/ty1f+CYfuqPq49LIUT1PUivZsNj/GuhAKa85n
	 MqNPaxaiV0NFm/T0M5KesXuIL/UTRjitgIDF3mM0w+0HNz5lzn4cm4Vpo0Q+j24diE1mo
	 CXYsaaof8DT/n0WWEUdhQKDbiG4o6uN0JE2YqRgHgMm3mwMJM6r7uJySLqCApdAvq8C1C
	 T6HuN5o7yWHy4rzbxB74BYbaisVRoCGI5Uk4wWdEW6HIkT7m1AkswpBeuoMaRWKSkWa3I
	 klnmVEVpm2EhtIR90AiE+lavqmARowk9JopHUc+AzNxLd/y0W1jgNdgmx76oPbRxxiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0trOe30T;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F59606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F59606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0trOe30T
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1928814a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604841; x=1798209641; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfVT/tA/Qgcycj0OjCd12xuw/rGk8R0ak/MLkDwJ8os=;
        b=0trOe30TAlqgEq7Df4J3WQiW5enrwOa6qbJ4ysU++udR2XZsPKCiFG0P3NQU8N+2GX
         H95SlBy/vKEwKVBSLNrWUJLsgu1hgxNKYAa6tuu1F8qFvbHL+tLlsKU2jjRHd7Z6nuz+
         YMpPx14EzlHrT0wj2ftjrkVLtjC8g+PyK13e73lqQym4wuTo3ixCfWjA4DSthUEVTXNM
         LlktO3g2u7GK9XO5QO6c7OslB4/Dl3IhPTbSNjQM8JuEx4GwYHi9N/kbCxP3Gd7f+3mz
         htUTodP8OJ0i1wGcerJ9vPfz6ocZsIm8K7SPiO4qOMhsjmGH/z26vHh/HToPRAXNzTU4
         T0Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604841; x=1798209641;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfVT/tA/Qgcycj0OjCd12xuw/rGk8R0ak/MLkDwJ8os=;
        b=ypGPGQnJMisB1X8xhJWmm2NSaLJWc52xzEKTLgabZtxTKSLWq888e0sW9iFuih4QZj
         VSw/Fh7ryLPYk3Ut8I/79cxwws4sD18jNVF+MpHrObYKLCulEb9mgcSGpjY/7pEbJmvI
         EEc83uLQ0RvcPSQ81nKJMU1mr3AaZ4XQPU2GV05lRDGPL+PwX0X6TqOb7rXsLmmrg242
         qbFyVjQevx+nse6hIluvm6i+Vx9PZAwnwN1qypw0RmpHRdHUdJGp1LYHMmlnA9bLVx+i
         J6qQnpXkwluQJ0Tre8cnBmRqP6z73Cz3WbugO2JLRfJIQkV/A/BAkJN7wAOX4ZDQbMai
         61nQ==
X-Forwarded-Encrypted: i=1; AL+hErHRi/v5xBZPpNSSBJ5MGzzhZ1n3Vq4wsiUcYS6FFGYF8BmhXlCJWSWeGRf4k+1T2u1X/IqqvALxQLGcqso=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ0s0Px1b361qEq/ECM+YqSxdNV20gBEe2qoUX0N3DTtgJIPZ7
	nwYSstn3IWLg0YxBBMW+s6Iaizri9OuG4mNxJFuwOZIxSLsiYD0zCELF
X-Gm-Gg: AZFdTZc0w2WnOMTnfP1mzJ1ccXph7xTieV4iknCrbocyF4H9hjR68BEs7W21SyQMANB
	15WSpWTfWsV0R/++njFUDQebJPQBxh7OHkhKxYpRMNkHYAMwMwVqLOqEyYYDuHMOjoI9fHIxL0x
	jsDMGgQGp+e4w0RyL56rPaclsz8iL3NOWrCsDsS7WVKoSsofqdS/NTgDn501PFyUgWeGjUJisO0
	ftqVCUdkiLP+3Cl5Ld9De2W8XPoALKwTHycEfYoH8raUuein0IK/G1ZxPTidky5crLk5y6FxvsU
	xUe8lUGdfIasiGgEwFjwSkJFlXN8UBMgJhp/TYZC8s66Js2ltCRpo2NY95p5otqZfew/CdGYq/m
	jqy9GLx7SZCe1Vkk943Y0jNK3T4vv+C3CYjEhvebxUr117ORcXKhYVm3tSpRA4Oz+QlooaA4dGx
	Mw0PC6oDpOttLC3C4kk2/PIKQMuKu2AzcfvkHylK5UOwLf0U/o8kVsgjP34SYv759qKondJ3icm
	isiDQJN/jryKU6ya3SqaaHwZiFa0h2bd3p4a8SKoViVd7l3QMxPdNlJLObMgp5TuxY04bHSWeEK
	k3LFHxX6PTxirkIdTOmFFEUH3vOS88kpwLpP8yBgFONHc+Mop3wyKeoTNbzVtU1Lmf6AJlBqsdE
	bUAjn97m9sXyY4UKy8NJwv4XyRIIHmtGGN+TG4x/Ph9Vo
X-Received: by 2002:a17:90b:3c0d:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b96ffb838emr4892548a91.48.1797604840741;
        Fri, 18 Dec 2026 06:40:40 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm11414458b3a.28.2026.12.18.06.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:40:40 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>,
 Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
In-Reply-To: =?utf-8?q?=3CAS4PR04MB9338C478CB31467ECF2BA42D885C2=40AS4PR04MB?=
 =?utf-8?q?9338=2Eeurprd04=2Eprod=2Eoutlook=2Ecom=3E?=
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
 <20261215050030.1809001-3-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38C478CB31467ECF2BA42D885C2=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
Date: Fri, 18 Dec 2026 22:40:35 +0800
Message-ID: <179760483511.3690002.1318216410657160393@gmail.com>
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

Hi Wei,

Thanks for the review.

> Only need to check FEC_T_TMODE_MASK to ensure the Timer channel is
> disabled. Writing to the FEC_T_TIE bit should take effect immediately.
> For this reg, only TMODE needs a few cycles to be updated.

Understood. I will poll only FEC_T_TMODE_MASK and correct the commit
message. I will follow your Dec 14 explanation of the register
synchronization and keep the existing polling convention, without
adding speculative timeout recovery. The tmreg_lock scheme will also
remain unchanged, following your reply on the lock-contention question.

> Is this correct? Should it be "fep-> pps_enable "?

The !perout_enable check is intentional. If a PEROUT enable call drops
tmreg_lock before calling fec_ptp_pps_perout(), a concurrent disable can
clear perout_enable without enabling PPS. At that point both flags are
zero. Checking pps_enable alone would let the late PEROUT call program
the channel again; checking !perout_enable rejects it.

This helper services PTP_CLK_REQ_PEROUT despite its name. I will add a
short comment explaining the cancellation check.

> fec_ptp_init() is only called in fec_probe(), at this point, there are
> no concurrency issues. Using spin_lock is pointless here.
>
> In addition, I do not understand why introduce a new flag ptp_present
> here. It seems to be unnecessary.

I will remove the lock around the initial true assignment, which is
before PHC publication. I plan to keep the registration-error reset
synchronized: cdev_device_add(), called by posix_clock_register(),
explicitly permits cdev callbacks even if registration fails, so
"registration returned an error" alone does not prove no concurrency.

The state flag serves two purposes in this design:
- Probe unwind can call fec_ptp_clock_off() after clk_ipg is disabled,
  including before PTP initialization and after fec_ptp_stop(). It
  must skip channel MMIO and must not cancel an uninitialized timer.
- On removal, fec_ptp_stop() precedes unregister_netdev(). Marking PTP
  inactive under tmreg_lock prevents late PEROUT enables and PPS
  re-enablement from fec_ptp_restore_state().

It is local channel/cleanup state, not a reference to the ptp_clock
object. I will clarify that distinction in the comment and commit
message, and retain the existing ptp_clock pointer handling.

> to here, I think this code block could be removed.

Agreed that there should not be two cleanup stages. Rather than keep
both sides of ptp_clock_unregister(), I propose blocking new enables
under tmreg_lock first, then disarming and draining before unregister:

        cancel_delayed_work_sync(&fep->time_keep);

        spin_lock_irqsave(&fep->tmreg_lock, flags);
        fep->ptp_present = false;
        fep->perout_enable = false;
        fep->pps_enable = 0;
        fep->ptp_saved_state.pps_enable = 0;
        if (fep->ptp_clk_on)
                fec_ptp_disarm_tcsr(fep, fep->pps_channel);
        spin_unlock_irqrestore(&fep->tmreg_lock, flags);

        hrtimer_cancel(&fep->perout_timer);
        if (fep->ptp_clock)
                ptp_clock_unregister(fep->ptp_clock);

The PEROUT enable path checks ptp_present and starts perout_timer under
the same lock. Thus an enable either precedes this state transition
and is drained, or observes inactive state and cannot start the timer.
A late direct PEROUT call observes perout_enable == false, and the PPS
restore path is rejected by the enable-time ptp_present check.

This removes the duplicate pre-unregister disable calls and the
post-unregister cleanup block. It also handles active PEROUT, which
ptp_disable_all_events() does not disable for FEC.

This is limited to channel state and PEROUT timer cleanup; the existing
PHC/IRQ object-lifetime synchronization issues noted in v4 remain a
separate topic. I am not claiming that this change resolves them.

I will also add the earlier spinlock conversion/revert history to the
patch 1/3 commit message, as requested in the netdev review.

Please let me know if this cleanup arrangement looks reasonable for v5.

pw-bot: cr

Thanks,
Yaohan

