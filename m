Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958735;
	b=gsyw8xDX1DL3ppVoPaIX6s95abOGvwhM+f3L6SJAi0BKoZo/t9op+lM2buTDsGDEWFKi
	 kI6iWLZWObC7ncsIzGOrb1CQ48L3Ro9cab4Tvu+nAs/+G2hz6gUms9mIdVsBu7CAFP0wm
	 LXr94gIVt8WyCj30BZeiFUnzqA0CbmwrA8nh9OqhAiPm6TitSHz9OaQjONh9wJn33SNPi
	 9L1bU/qe5ulN72cmyA02lrjfbEOWybaHTW7x9fO+rBaKKGpot3OBEY4HOUHIs6BKrdGZA
	 2dDkHPnUXqmPNfL040XXypl/E/ez1IlibRcAocClFo/y9XaANn3uimT7oOiWpts+Zwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
	b=Tt0oS9WY2upY3jr+LqUacmFttuoC+o+mSzKrtLFG7zT0rMLT0uf99Zw/s11AqXj9l74m
	 tHOWxnyumrAKRnj00ph39Ue70VRY7C1leuaT8DYcy1h5ERYD5S6uzwin5rmplKmgd6jbS
	 lGl4GwbjpMjHg/3NHdPji8OgdM9Wxaig9H3yn7tPel7cHi/8XGdo3rV77pTKOPeuaEi85
	 lmv83q2+NEZxovwxuWhnfTlflFOzk3M9YrJhqf6c/h93NI6fYm0YcADC7aevm+aDrmOO4
	 GPDEuQw8DmbAqYvbkzCdpoYL+L/zeNtoKlqmTffHG0HMd94b4Rxjsd8EoAmsL2oNw8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qWEzI/9J";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D954E606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D954E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWEzI/9J
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so1305037c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958734; x=1798563534; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
        b=qWEzI/9JeaJf3OORVjYY2brrxSTA9IHzG5K9HxmkEW7zIOx7j73FEFVL+9Zt6oWqVf
         RnUsSOGDMMg5O1sLYxWFS+S6IBgAOIY3PvPO1NIFdWbjNb8Ow2GqGZXgqe2SLIY8WuMw
         lWk4UbNUQ1TAinklukWVD93JIYh7UNkeNDTy/gJsvzBTnnD+pkjTc6E7ZkQb6rGKnemP
         SJA0Di6XyskieljkhVGsVGEbLrDIjD79DNvY9uqs7vsdsbFRiNH8Bpa3QlxEMMB4YOoa
         q3hwO5aYT4lhMRfXXG/hhdbZ68ka+ubuc9MaWAbXcp5O9/Tb6B8PtjKuUkOhWHXazMQv
         gIgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958734; x=1798563534;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
        b=RzBzbojNn83czRt5FdRatQMrr+1eJe902pyaKlF1J90x+ChaMhmkCsd1UyrofOvLPS
         tt4Plp0TQyPLU7fLNF0hwVhzpwEIn5MW8Qmp+n5AAyji/eufCSysSQSjZVZ/pXisBO83
         zJwq6qvDEEejF2D3naBe7JJtncpndoAMOXy8JVhm98/l8rIb4W5PzfphKTEN1yCOn2xn
         v9GnbGdLBx01AFwCmH7gO0IGazyiAKHc67V7fIeS/fQBKzHKIKCyRDsduIXRqMszzVZa
         I7Lk7pE/dK+e2og8Ti844+o+D2rBmpv0ea9JzjH8rMI8XZDOrp++3q0dDGVh0eO1Q6FG
         leVw==
X-Gm-Message-State: AB4q+uFiCWH2RFQfjPxfDgOLL+fFHjR8e7mZic9cSsu0csZdGZ2Tj2LY
	qF5oSbExEZDR/kwFlNstG+M8HsaXsTWULOMeFQ6O0n/8Ljgt9nfHJTQ+YZulBntZp04=
X-Gm-Gg: AZFdTZe/NPGEepFmmaAyCh/ayozGdWmClgGX2YTy92UZbRLPlPNyc0yD7ox3lByenDJ
	jRfX4JLM8fhtNXt7r9Sq0uVkDiLkEzNnjsnQdeGoF+1YEdrCwprp2+rBbgFHj7s+EejuOt0p+Yn
	b51fALIBnsYfQK81wXE+9US058dET76SRlVUvIXQC5hFgcmtmRj0F+z05GnzRSreUBeKaQhvchL
	JxPjk3DhRLPRa3skx4/6BOVnptEGj4VyJtudPAmwWts3+b7rwxtvpV5a/LvEuVv6L4npWuEmYNf
	ipv+79uu3EAyA2eAZIZOt6akVSM9HdIEXAsvkyia6J1vIbiUzhmny/eY0+wTChjNzJBc2jX2YaC
	2gPyUiWv7aV2dAtwUqAUFwzda6CZpOskJRmB5W2x21NO+lQ2Rit+JZGYLQ0jD9orJ97VXWcWFlw
	e9Y+/03c/UZBqYWHe5dWxBaYL1Xxl9bTnRJ182CwF+KNInFzs8pYaRUGd69vaPiWhjWaWUUAZPl
	RJjPiMtVRtMzEVnNbQbBkElPDTVDC2e/R5l6NDzZKMRNZKzGVCKi6X1RXAcWexrgAxegeI+5mA9
	FD9KxzjYb+9K+xkVFxBC3GAO8g7SW3Geb+Q2Y2eAPi7o8X1ToCYjjQ33elDg0fXQSLm7dhxrtAF
	M3+cW32q/FwJ9F79ajPLzoZqkhOVodTJaUCg/x5Ah
X-Received: by 2002:a05:701b:4519:10b0:1c6:f29b:c3c with SMTP id a92af1059eb24-1c9b731bc18mr2302601c88.14.1797958733828;
        Tue, 22 Dec 2026 08:58:53 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm23811269c88.4.2026.12.22.08.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:58:53 -0800 (PST)
Date: Tue, 22 Dec 2026 23:58:47 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Lee Jones <lee@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Julius Bairaktaris <julius@bairaktaris.de>
Subject: Re: [PATCH v3 2/5] thermal/drivers/qcom/tsens: Drop __init from
 ops init callbacks
Message-ID: <20261222165847.ahngT%mhudan21@gmail.com>
In-Reply-To: <20261217162622.3203486-3-lee@kernel.org>
References: <20261217162622.3203486-1-lee@kernel.org>
 <20261217162622.3203486-3-lee@kernel.org>
User-Agent: mail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Your commit message names deferred probe alongside rebind. Here is a field
reproduction of that first case, with the trace, in case it is useful for
the stable argument.

On an IPQ5018 CPE, driver built in: the first probe defers (the calibration
nvmem cells come up late on this board) and the retry runs at about 9.4 s,
after "Freeing unused kernel memory" at 8.68 s:

  Unable to handle kernel paging request ... IABT, level 3 translation fault
  pc : init_tsens_v1_no_rpm+0x0/0x118
  lr : tsens_probe+0x12c
  Workqueue: events_unbound deferred_probe_work_func

No module and no rebind: an ops table pointing into init text plus a probe
deferred past free_initmem() is the whole recipe, and it reproduced on every
boot until the node was disabled. The board resets each
time, and disabling the tsens node in DT was the only way to get a bootable
system - which leaves the SoC with no thermal sensing at all.

One caveat I would rather state than have someone discover: on this
particular unit tsens calibration fails even under the vendor firmware
("tsens calibration failed" in its own log), so the change does not give
this board working thermal sensing. It turns a crash into a clean probe
failure. I still think that argues for stable: a stock kernel should not
fetch instructions from freed memory while booting, whatever the sensor
goes on to report.

A Tested-by will take longer and I would rather not offer one I have not
earned: confirming the fixed path here means re-enabling the node in DT and
booting an image carrying the change. What is above is the failure, not a
test of the fix. I am glad to do that run and send the tag separately if it
helps.

One piece of housekeeping. I sent the same change on 2026-11-21, before
your series:

  thermal/drivers/tsens: Drop __init from functions reachable from probe
  <20261121113605.jDNtw%mhudan21@gmail.com>

It covers the same nine callbacks in the same four files and is still in
patchwork as "new". Please take yours and mark mine superseded - yours has
the Fixes:, the Closes: and the Cc: stable, and a tested tag on IPQ8074
already. I mention it only so the two do not get applied on top of each
other.

Thanks,
Muhammad Huda Nugroho
