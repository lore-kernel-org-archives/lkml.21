Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644180;
	b=u2b6B8q1n6pn7HI9raRdoS/yi4r5eUgYd0ZA0h9apwf3mHXMwmbm0bXAc95IBcpJAZWt
	 XHy3QcAi9lUUinKxyBJ/Jf1nLJ3iDZHImMOW9U+Z18L6jnoSrqbA3djFZPVcBl3yVtOBI
	 hswN04+W/FcZFSCE707z9MI/9irkV2vTaGpiU8sYJy87hMrTTaFKesx/BrLj0k06KSSOH
	 fWz//MIYFfxQw4AlqWC22DG3hSzGhFJIIR8W+SWBfslOZiW9fc4iRlhUzjcWa/lcYsD66
	 OLZOITU4pcQ3SznYhe1PatCvEnMkqknQSn7/03M/FDS6vfK550fjmCz9UjoyAk1zJAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=RU3sUy5Ouz1oYVCFjSMPK7gp816zJEJfMrYG0DVRf+A=;
	b=Yn2ufKVOJfYZBMs0N1/V4qO2mApRScGGCrAUKq7mAyxrwjLJqEnO38CrXExo855UNRJe
	 s4IGaDFAXsrOjUO54mRCPUZX9d6zsWbvD5obhnWvqEGfVcy67hidhl1P2KDdDE+8n5Wmh
	 31CxDQKYxK3FNQhRX17eCLy7C9TiEB8zhS5cp3ta1INLLMZpbXgqk4VnOHuEq8LnBhSQ3
	 cMDDlIRCT76tLB+ZyiXpLNJKmtCLq9a6zU1D4WmNAoTZDyerWj6yKEPrC+lD0PhBLfrZy
	 6UVFQCL08wOhOZCnlUfkzibNZnv+PTKvNpjxGal+EBiCJHX2gq5ScuzuGbEj+usefog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t6/VzEqi";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FF7606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11FF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6/VzEqi
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2e9ae391a05so20804935ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644179; x=1797248979; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RU3sUy5Ouz1oYVCFjSMPK7gp816zJEJfMrYG0DVRf+A=;
        b=t6/VzEqi1dsWdMI2+cjUq38iIJs67zoTW/VxNpyIKp0+asPIIAq/+sITDZiOUDCZ0/
         l7kwjcoT9MdmFFUmaiEBgLozWp0g3jp4FYZJvp6VU7xHye4/URT14faKJmXSmKbRPs6S
         RHAFAo166D39CM2AfWJNH8e8KcEvN+Klqt7KJzXhpuX6QpjTqBw3iVAuv/rHRR0ZT/sf
         wITgy+lEe7GKWQdDnpd4OVSX/hyS5Rraj3L8SKmNkFIK2wcRoWQU3OxKl6hNIGG10ORQ
         1oRlyjGgqFBN8jcJvvSRyniwivR+hZcLuREri4ZzlwfVCvh3BfKlMD5r9as2AP8dyf9c
         15Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644179; x=1797248979;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RU3sUy5Ouz1oYVCFjSMPK7gp816zJEJfMrYG0DVRf+A=;
        b=iY23UD+7Yfmm0lltojsY1RBR9Bcvqow2ggbE+6w6PAhOn6dmhwGPncLYESk505HwWh
         wLpA2PsgBAisYC9lZgN9B6kB4Z3lFAAkvngNlYsW0ognlpxf7PjOanb+WkME2DDbI3ej
         ryFlfl3QpvYXUEU0e8b2UISvMypaXmmsQL+ThwsDQaGt8zbE9kqavvr5wlqv6inzd2PN
         0ygnXWioL4ZLyLD9AQTo7qt33JjjZwe/tqGzosDYkVWfs/drqrwcrprARg7TH0Fyaamh
         pCLopoOP+YI2fl91EyEyzZ5CHvW0ayTICAiYqRqc/PA5EXp+I9piefUdCzCgC4LLELo4
         bJtg==
X-Forwarded-Encrypted: i=1; AL+hErGalDFrhEQmbbMwtEo21eGNlYgIOVC9CLP+8IPu+OXq9pjLEZopEPEitjqZcQIE4ZodpZVq/hM9/XDEcDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvs5+JVxaUYBXe5DM0HsE/J8mk4GfkOQyyhrznRkXsRh0O+UK9
	sQOk+DtrjRRBXBKH8IngzfQGbB45Jx7Cpjm6sEfc8Ff2EgLd3chjFVfj
X-Gm-Gg: AZFdTZd0aYewiewH4STdVzJjYg44vEoZ5pi3srUO5DaZyOE05UcYhEdvZ4J+aDAZKPg
	udjL16mnuA6r5hBCPteIYkh3ULKRn8eWbO1ao3zxCDwrODCQSEV6QmEtygl6lLyIyW9Pbv9QDSh
	RlIPPGOAmktlEKx6vgY+AepUuMzJdnmGtLFXZRve+ONVGKW2aoLGCgyvMrAfnR4G2zel1B6SOvZ
	GN733+JOy6Jhg6Y7Lq2QfrGWOkM8jbMsTmrvzvIrZAs9IWYy+1n4d/c55YPbDjF9TghC83CVlJp
	U/UM4q0SYbxnsv8D1wY/ZBt+YmEhUPAN1sIUnK2onU24yj0nCJIY0i4GUdrG5W/1VjJZQFrSh71
	okK06DfTz9a7hcjex3RtuLzmLOTuSn/E0XzLY0PajZBozOy5uaRDPh2ZrIaK10yR2grWtkYSVTm
	ZaY7ki7eKfsTtyNLlDGtRVHfKFS7HkNCD3sW+8FzFRAsZR5iqz/t0pqE+j1XKjHEOYB7VhcjRm0
	5CFtyY5L/vf+dfyUXVgfXu38fwnfb8Y5o6hSE7O+7Ou47w6UNR2rC8EI0UfWkK101XVnlSApc+4
	CHt8kbRoClUnQXJRVDxRIxG8OXZD/IcjNXHCTkH2Bc/RdJyEfrcUOGWdCtxJw+vphm2Ifq/Oxl8
	Zx2uvBMdPmr8Xw3LokNg30F5uFA==
X-Received: by 2002:a17:903:1246:b0:2ef:f2e0:db0 with SMTP id d9443c01a7336-2f1ba24f2a4mr73292045ad.10.1796644179281;
        Mon, 07 Dec 2026 03:49:39 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f92b3sm49880335ad.21.2026.12.07.03.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:38 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when
 PTP clock is disabled
Date: Mon, 07 Dec 2026 19:49:32 +0800
Message-ID: <179664417251.2893787.1132038851093112975@gmail.com>
In-Reply-To: =?utf-8?q?=3CAS4PR04MB9338FA575C86EB22B071D85588572=40AS4PR04MB?=
 =?utf-8?q?9338=2Eeurprd04=2Eprod=2Eoutlook=2Ecom=3E?=
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
 <20261207070110.2593457-2-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38FA575C86EB22B071D85588572=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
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

Thank you for the review and for pointing out the additional clock-gated
accesses in fec_pps_interrupt() and fec_ptp_pps_perout().

I've sent v2 using tmreg_lock to synchronize the PTP clock state, while
keeping the sleeping clock operations outside the spinlock. It also
guards the PEROUT disable path and prevents it from clearing the shared
channel while PPS is active.

The revised series is available here:

https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/

Thanks,
Yaohan

