Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663706;
	b=tq0FxN/VxGF7o/xYrPe9+srIk2XN/e/QoHLvncMVgQpWscyA2uLrM7bPbiddzC7Qrn5l
	 +I+kO4NQy4sFGjYhlICHhxg/vPZGzXhwOHZx2GoMep0Nl+/V/+yYlmv04E54X+6R7eNYe
	 Nptgj/VkEalxesqevrUUJjosKhH8EwrxRujiSvdo/Fw++8F6XiwxrvNuOWbGHK1pQNA8R
	 N9o4HTlFXAA1H52tQSXhXoS/RHkWJOHACVzjRTJJFGrlbszlPljPc5BUuymOGoQc7uzxu
	 CJeqVfnvlMfAzmap9Eo0JEFKgMMkbaWpXU3nR2md1j35P6/ofAoH2T9kO1RERe8bKqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dIjLSxT2emYjMprY6PdSA6PT6btN3X4rUx3SQsCcRdM=;
	b=5cC9KIqqgFNgqFnvSYgJxiRE2nxAacBeK42wjpMhpcdI8RRDA49nqfEblc9Z/3bGgOqq
	 WzlTRdvTquXYgQERVpl0uVSGXItqWv5oNdf/EEvRVPM881YoXMICewSNGR1ZOjCKUccPn
	 hEWLstgX20nshR4fnOWf4bYqWyiOg2xNMEee1Id5wfQhuaBtCBju4P1JFXPx3xHT0pNHs
	 EjEELe7D7JZGxODryK6/kyyscKc2RhOn+ieddUNH1jD4R9QJdUAqi1+iNQ3zZx/Qjlo58
	 kJuaaCO58SBjBaUkbJez7Jf9vtWMnpUBYPpJdrgcd8JxXLwH8hwcajol+2Afv4/Qibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="Vt/1sn+F";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BD6606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BD6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Vt/1sn+F
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1ded16011so1559342a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663706; x=1798268506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIjLSxT2emYjMprY6PdSA6PT6btN3X4rUx3SQsCcRdM=;
        b=Vt/1sn+F4unumci1B93YMbTvVveZryVpv4Nn8CxzYqg5bw4uRspmzpPO9WNkTN2Z+X
         1nDIoC+GaSPjoNdzq3M/3E5woNtwSeYHeZo/mBuHnBPE4r1/NA74GvSu8P84mVL1U/Ix
         h0/TRlvCU61FYFvA1MUsX/cJJ337ZeY53238AvaKmiE88aosP2NcuYTAVlEx74fSe32H
         OORkCCxP/vxEDjGYVLyN7B8UynzJB/TVRJdSx9qfNjKX2wEqaF1t5XGp4PMy4hM2XDB2
         z7yiKJFi2D44j48XakfhodB5zyGhQ+PqVR2DWFooVkDWV3lz6Znm/Bk0ijDOI1Ujct3S
         UgMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663706; x=1798268506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dIjLSxT2emYjMprY6PdSA6PT6btN3X4rUx3SQsCcRdM=;
        b=m14Z6juyNPMjwR6Eii1M287NGr1Y2w8wJg35qMT9q+RPj9ilz/v77nzn8PF8Y+ZgVP
         x03vA1VZrxVl++QGNa+4NvtKTSNFRz5tTWsdZ+u18hhYutmFRFuzM+m0lO6B3DLfgkki
         4Tb4wZvEDqmLETn8Sg+zceQenwSz1+RSE/DyzUDe048kBoXoqtDq708FZU4x9N5iMeuF
         k2Glm5Mv/vM7w+6Egc7lkDmo3ekzQ7qjlFn31yywAiXXCzmY2EC0eb4j3N73HtMYt5F/
         qEQU2bTj4qZa2IISwV5S2ivTQckRi9huCDEaDyZTeBAiqf86aVHk7UQfSJdpK9YTumjv
         9jaQ==
X-Forwarded-Encrypted: i=1; AL+hErH+p6oktPM5LRBSXVSMLhvfh3fSEOCGEOCc+qSuKsiKJBV3odvMfdgrhCuTY8y4As7tYCjzbWXkyJogQnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsZ43NDjeVGLiSM1Ba3cPUv+70w+1deVpunlxkwMg3tZYkyXVQ
	60Jw+hpJzvscLvpCpvpJ02/qCjOCnKfFFa9xy2+nHnMPmaleffP+L/XFEfeU402gLtu5fFAukM/
	1Y5xSDdE=
X-Gm-Gg: AZFdTZcPF+znwRTmHxG6jJT74dl0UMB9AEgi+kVfQ32xHlPpsL0cX/uEnjt8bA9ec2T
	wb7562jc3yREoma8pl/zWZCST9lE4m0KGeemjziSGFvMErQrjL1I/ZKIUfQfvDLpdCUPngVn2lP
	smdU3Zh2SN+LtIO4D2PZ54hroDFnU54Ad8iIVKv/s55uRWEdG+CpeHQtmn0SivbynCbgkWZetqT
	ndAbEHrWhm3cj4f2THIhQVGT++iXWeqpFG2AWi4XcdAR5Sb1TMb8ZN4igO+DO8WMN90h3yOdAx4
	mFak1gdn+26o639I6rox86WOivhkquuOOBGlaYD/Ar1mJf8cHldOUv9/zMvDKW2xmoRnQI5kXbn
	aDSyLUCVQ6RHf8AFVATnb/Savxu5tzb6JhnoSQ2aplsZ41pEOtxxB4YQdDt23HNq3DQ6pnwaN5U
	LJp/aBeFlju5pGrLbe2HyZ2o7dXUQ/V4Issi7PX7GIwzteGYG6jsU4KB45oUuOpWVhYX9+xoUK+
	+eyjNvCCOf1jDqSZ6A0mDk6/O+TqLvAbGM9Am+Z3+geczlwJKG4AjDQuWZAyWIvp2loC5dTWXqI
	4woFzsz2cYYbODpMVoHnOtdwHg22RauyN9HIVwNds5eKBBqML+zbfCzNtMUQVHB9kEsa1aTfjv7
	4U/LeDRRMpPRWGlAA+q6WV6YZUpIt8jrD+OE=
X-Received: by 2002:a17:90b:5107:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3b9b68fffeemr573369a91.10.1797663705537;
        Fri, 18 Dec 2026 23:01:45 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm2577178a91.16.2026.12.18.23.01.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:44 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and serialize reset paths
Date: Sat, 19 Dec 2026 07:01:42 +0000
Message-ID: <20261219070142.2228413-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-11-william@wkennington.com> <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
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

On Fri, Dec 18, 2026 at 02:00:59PM +0100, Andrew Lunn wrote:
> I don't know this driver too well.
>
> Why are we in this mess in the first place? Is the driver structured
> wrongly? Rather than adding more locks, would it be better to fix the
> structure of the driver?

Yeah... this definitely is a mess and adding more locks is not helping.
Let me do a bigger fixup of this and send it in v2.

For context, the driver was built around an old "lock the world" pattern
from commit 855944ce1cc4 where ftgmac100_reset() took both rtnl_lock()
and phydev->lock even though reset never touches phydev.

On Aspeed RMII, link-up requires pulsing the SoC SCU reset line (10-20 ms
sleep), which wipes MAC registers and forces a full quiesce and ring
reinit. Keeping rtnl_lock() inside ftgmac100_reset() created three broken
flows:

1. Recursive rtnl_lock() self-deadlock on interface down:

  dev_close()                          /* holds rtnl_lock() */
    ftgmac100_stop()
      phy_stop()
        mutex_lock(&phydev->lock)
        _phy_state_machine()           /* PHY_HALTED */
          phy_link_down()
            ftgmac100_adjust_link()
              mutex_unlock(&phydev->lock) /* BAD: drops caller's lock */
              ftgmac100_reset()
                rtnl_lock()            /* DEADLOCK: already held */

2. Deadlock between dev_close() and phy_state_machine() workqueue:

  CPU 0 (dev_close)                    CPU 1 (phy_state_machine)
  -----------------                    -------------------------
  rtnl_lock()                          mutex_lock(&phydev->lock)
    ftgmac100_stop()                     _phy_state_machine()
      phy_stop()                           phy_link_up()
        mutex_lock(&phydev->lock)            ftgmac100_adjust_link()
          _phy_state_machine()                 mutex_unlock(&phydev->lock)
        mutex_unlock(&phydev->lock)            /* BAD: breaks phylib */
        phy_stop_machine()                     ftgmac100_reset()
          cancel_delayed_work_sync()             rtnl_lock()
          /* DEADLOCK: waits on CPU 1 */         /* DEADLOCK: CPU 0 */

3. Uncancellable reset_task and async ethtool ring changes:

  dev_close()                          /* holds rtnl_lock() */
    ftgmac100_stop()                   /* BAD: cannot cancel_work_sync() */
                                       /* since reset_task takes rtnl_lock */

  ftgmac100_set_ringparam()            /* holds rtnl_lock() */
    schedule_work(&priv->reset_task)   /* BAD: punts async only because */
                                       /* reset() takes rtnl_lock() */

In v2, I am cleaning up the locking and reset architecture directly:
- Drop both rtnl_lock() and all phydev->lock manipulation from the
  driver (the driver never locks or unlocks phydev->lock anymore).
- Make ftgmac100_set_ringparam() and ftgmac100_set_features() run
  __ftgmac100_reset() synchronously under rtnl_lock() instead of
  bouncing ring changes through reset_task, leaving reset_task solely
  for asynchronous tx_timeout and AHB_ERR recovery.
- Stop the PHY before teardown and call cancel_work_sync() in
  ftgmac100_stop().
- Replace the v1 driver spinlock by reusing netif_addr_lock_bh()
  (already held by ndo_set_rx_mode()) to serialize the resetting flag,
  MAHT0/MAHT1, rx_vlan, and MAC restart.

That leaves a single driver mutex (priv->reset_lock) strictly nested
below rtnl_lock() and phydev->lock (we cannot take rtnl_lock() in
adjust_link because phy_stop() in ndo_stop() holds rtnl_lock() while
waiting on the PHY state machine).

Thanks,
William
