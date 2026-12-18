Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626188;
	b=UZWeKnbkn9HgENceX6/ng2xX7lzHNJbifV0hYvgSQHguYyzhWTNcj0JDnYNQlXrctF40
	 HcEPMX+QjvgyehqRcTKlw2UedlgGH5pvbLGOAPP0rlKGw8GY1+tvHwvWs8OWRktoZzk5S
	 ecO+EpXPZz1coIAEhxD9KiVAeCNtp4HfqoJGOi9IHOobtT1HNMHRSZ0LpdGyBhmH02+b7
	 drIDAc+GaqSTFTZADAGy/opAD0bRusJFHI9n4AeYzv5F4viamiaaIzAwj95ICxa0ZeASf
	 O6PnEQ/khXvDCkQPFJRdeh9K5cmSEVyafliJVpE7hGA5+DV407BahPqrcIM9lcKLaDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kFtIoAgXoW92tn1BpnZmmzr/jYeAtzDPM/H50O2zXYI=;
	b=4wgmmRlSrNeZu6ulggQD8EhIEMgQaGMn3LRAMMRUI+yET8OtNRcMV7zkt222dhvm2Jfe
	 HsKscVhCTPiv9VAaMGecO0OfyP6Fynni31DHv2AU3wry8y3vj6abpXoWf4lLY232nhK4p
	 FK0piWR01qN2Nu10iBvqKsLvz+Mc8xNB15IQnxerTOUmAwixU0Gvjt2CYH2UWJDZ8Y01E
	 wPO45q5ptOYdI8oGdo20bWkAqJdFZRd/DFtTowWsvWAvo2pLmagWe5yoC/dp/8nm354wi
	 87wBeBJ4GL1CkfTb9NgdfrUITJMiAVNWNT5Pm3YDPdLMH02Eq9dGZDiGe16d2jppgVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jVBXIZYE;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA748606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA748606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jVBXIZYE
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1451617a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797626187; x=1798230987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFtIoAgXoW92tn1BpnZmmzr/jYeAtzDPM/H50O2zXYI=;
        b=jVBXIZYEWyGO3iqWokL3Rsyh0s7Cn0s6j0S6e/F3gl3u0p90sThO2fS/J6Yb9u6iKr
         Jhhj1j4VOiDeF5cY3pqXzo7+piFBQcEI//78juxyR7UEaIFiM7NfK9spowGFEYJOwRnP
         wW2aql7YE01V1HvK8Gc4dHsd6PV2sLrLC71+kWi2AkceWJhV6Ue7dsjU4ueL2c11jR3m
         LDNYlMF4Rs6f7lVOTv1AfsApz8syWJJzguF6TMutKvcRcGjPiYnfyTKheEBhafffaBQC
         HqJ5oBIkpEnZmyvxEXlrQEkujC4bdlfnwqJnP5QHtO91WycnPhi8m2lYueUx/3uLc7AN
         lf2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626187; x=1798230987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFtIoAgXoW92tn1BpnZmmzr/jYeAtzDPM/H50O2zXYI=;
        b=KnRK8KfbTvUAIIGy2uzLTR5J/bacOoNs9UXuuBbKQWHEQbrdCVfIKC49vKe/tmRrsF
         1ugsOMf/k0J4dKB+THWbef8VXxpwb9of7eR6OSuABJX6uAYO3qV0IeOEM2q40Vzv2C30
         GSNNI4ZnPLsx2Fa6XqyD02+G28ru/MAuHndc3kgugL+7xUTIFmcyuA+D5FGOxVViYBxs
         ++5G5qsZJhMt+FhSPgfyVSxdCZh1JzxOX0U/HNgYDvJn4eWok9lX8MDD6mEMRtNvyoBl
         XgpYUU1JxFv/jvBi5vg2IEu1itEeebu2ewfGH6MjE5moH5UX98JuDMpYVqICjWDYRGQD
         jm4g==
X-Forwarded-Encrypted: i=1; AL+hErF2EyUVrcGtfXQ/5cxsNcFVONRM+YbJKQtRtOB3S711zjkiX01Zplp/8B2Xdh9DZFZ7b3sXhvSlTJBRVkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgPT58dI5XUbDNKxZeoXQSnMRiydIk8/DcXK/upY1rvjMYsZ5B
	r0sH7DAG4JI7UG+uq0UqDNp78twa6CQkUC/ZmSQDC65nUvuLRb5nR7OdVp2Fdor3mwlfZfVzzwo
	wwhK2BSc=
X-Gm-Gg: AZFdTZeheCIKKPGAnh76oHcb5jdssX6pKoGEtXszgWyO3bTJdV3H3gIaf4GV82/MahR
	/cZ5e9za9F70woJ7NYTv7XR19j5OHg0UN/Unm2WF/kNDvzH5KO/hwgMykobOm4vljc2PyiAXvbD
	T7jlwZQfQrLX7Pzdve0bBk7MRqxPkLj/LhwBuy1pY321/PjTLfRSWWqFCxqvuv5ZtfgaxH52Z+W
	E8DsCOcWa0nVUPKCqqrjU+J9olwskZDrxDp/+gB7g9RtMctdNar2ltF89mxLxCg/AYkE5XXKtDG
	1E4MB7DzP6pqf7vFVm8grf8WqRafCmzzWTV/GqsMOE5lf7F8jQhLzNglQET1Bjo4RLNSwYHzhqD
	05QoCrJWZiFuF3rRzxbKDgJtv4ANBV2GW2Frsbg+Tp5SXQ2FGyWqUzNo2vyPG03KN7Zq2jidhVv
	Q8LlKVSruB78rnzakebpZvCno0FmY5AfsD13E8PTS3VnoToLzfrRWsUM9VSB0bsjNzhyvhZC+tX
	TCL42Wyr/9YL9HrNIEM7e3vD/HcUvaPBiCmrBIdWnDOJQACLPuMahiQY3zXKaNOPdAXkApZqbgU
	IY5oqpLINz4p/ZDNAmajVehmTMEc2VlDH4gtUqIFWoNFZptl2VTTAcrEz+DC91LGUq2fqxmYu4L
	Usipxr1xQNfpwtDAPVoTKFPN5Byqmt5bqYiE=
X-Received: by 2002:a17:90b:388d:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b96ffa96c4mr5513896a91.47.1797626187137;
        Fri, 18 Dec 2026 12:36:27 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b229c3sm911383a91.7.2026.12.18.12.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:36:26 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mtd: spi-nor: release read lock and yield between read chunks
Date: Fri, 18 Dec 2026 20:36:25 +0000
Message-ID: <20261218203625.3992029-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <87fqvuc2we.fsf@bootlin.com>
References: <20261218095406.4156626-1-william@wkennington.com> <87fqvuc2we.fsf@bootlin.com>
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

Hi Miquel,

On Fri, 18 Dec 2026 11:13:37 +0100, Miquel Raynal wrote:
> Fine, the idea and the implementation is okay. It might invalidate my
> recent change in the Nuvoton driver since there would be no longer the
> need for individual controllers to call cond_resched() in those cases.

Thank you. We carry a similar downstream workaround in spi-npcm-fiu that
calls cond_resched() after every 16-byte UMA chunk in npcm_fiu_read().
That runs much too often and yields while still holding nor->lock,
ctlr->bus_lock_mutex, and ctlr->io_mutex.

In an isolated A/B test on an ARMv7 NPCM7xx board running Linux 5.15
(HZ=250, addressed UMA reads capped at 4 KiB, ~2.3 MiB/s or ~1.65 ms per
4 KiB chunk), comparing without vs with the 16-byte cond_resched():

- Uncontended raw reads (nice -15) stayed flat (2.22-2.34 vs
  2.28-2.37 MiB/s), and same-CPU wakeup latency against a 64 KiB reader
  dropped from p50 862-956 us to 72-73 us.
- Even for 512-byte reads (which already drop nor->lock per read) with
  two CPU spinners on the reader's core, a concurrent 64-byte read on
  another CPU rose from p50 58 us (p95 242 us) to 1.89 ms (p95 2.21 ms)
  because the reader could be scheduled out mid-transfer while holding
  the locks.
- For 64 KiB reads, our downstream test also paired this with an earlier
  need_resched()-gated spi_nor_read() unlock; the 16-byte cond_resched()
  cleared TIF_NEED_RESCHED inside the transfer and prevented the outer
  unlock, pushing concurrent 64-byte reads from p50 0.59 ms to 16.46 ms
  with no spinners (0.41 ms to 72.60 ms with two). Boot read_ticks on
  the rootfs mtdblock device also rose from 24.3-29.7 s to 40.6-48.8 s
  across two reboots each (~77k-79k sectors read).

Unconditionally unlocking around cond_resched() in spi_nor_read() avoids
holding those locks across a yield, and we sent the companion
spi-npcm-fiu RFC to speed up UMA reads and cap addressed reads to 4 KiB
via adjust_op_size():

  https://lore.kernel.org/r/20261218095403.4156599-1-william@wkennington.com

Specifically patch 2/2 adds the 4 KiB cap:

  https://lore.kernel.org/r/20261218095403.4156599-3-william@wkennington.com

Thanks,
William
