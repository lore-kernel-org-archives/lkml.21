Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233252;
	b=NuL6bIzYnePhWEvDbq7ASyk5TIfOSqBJbOFPLCJ+hGGOfDtCPD2htncXods89T0qe2Am
	 g/dNej0DVn4runB81PULiX5CsPoYrZWCTqCw0J9z5ox3p4IOLp+HJATzR6FXlBGLpDdTp
	 p9KPfn3q4haqEXnc0ITy61PtvRuvlSm87y1H8bcXEWNrcAB9eD6YhzUBsLrARQVb932lz
	 ljropB5yRXno9iwBeNeOQenhFm6OqILjgLc7VPOWZ6WWricSoE0ZcJiTudwGckB0uQVMX
	 WVB1qE8xbsAuNaayCpXBDXiIH9HJKwAJ2w2SG77haj/6vzD82vihdTpZloZrCkUDg+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
	b=sUOjiutgPJcCRMajtKM1AGQtjvSvBx80FFVSa/qupa9Li/KAfyXCq0TdDtjFx2kHcjme
	 tD1COakFyI7f82NbJqQURq+ycHZ7r7pAHSxZOCtdY9c5YoapiDbK894n3MoV+kB5pg5Hk
	 YjJxtF04OfJDZ6G5VSFr06VeeGX07jMepy389m7UxxoAXYeecU73GEuX69jJZ85jTwWA1
	 V4Am8SwpsBAxYj63QhYkLvYVUvKHsHOxJCifZ4gRAEoCNzXA6EeMS2lqhCJl5IgjiRQNd
	 zSOl4q6HQKPSoZEnVkekQM6rsyGN3cPU6qBxCJdRiCcoYRWSY3w8BGMdiWf51/WSH0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQXsbT+M;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA410606A6A1
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA410606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQXsbT+M
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55d67e5a29so439168366b.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233250; x=1797838050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=aQXsbT+Md6UoZEjxjIrJyZQrvAww9b5nfEYC7aSz5UQWEI2dcTWYWFU7X3wNenZh4M
         E/6Wd0ADWG70nSGbfs+0uTWLkWKRhQ5lwV2BmwwuwSNSdpsAV+vM8EXQZsWVAQjlLpaP
         UWtBHr+6P/fzzgFWsv1n6faYHjmjRkyO6nBAuAqH8RKePdJeUVHwQgzqPnfJz0VM9QBD
         b3WVhGoFSK49bSvaRZZ4XUeeis2Nbf3G6n2L0OD9sK/IsV/IQfLKTEoG1cbBq0OBj0HJ
         lxygNXLxi5vAWKTbm0gnPSyo6Ll82cnDhQ4tk6JDm/dOei8a25Ea4Tq/82EBaFQKJaXY
         vjaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233250; x=1797838050;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=wib1GSvIMB1Po2qaOK7KHd+Wutt+2Ypw/3k5LXCnmb3Gt1PVrvYPCfjIcC8uhBqYEs
         0CAGWwHImUqIrSfWSWvdpJICrFu2LhyavQ7wde8S2RFRVVnxY25nmcTudbvq9SBIQIhf
         pqCYjoR/PZAs+yZUVNwACdWrdzBaWFy9SKLQTPO26+aZPHbtXqDThJrVvBESSQ+mnBhS
         lfpN+pM8ca/uHyOxmk1N2t1rskBqzPwxCF9xC4LZKJstEeqTF5l2KqB8LnX0jXhxFYFE
         gVn0N3lgJcYlBiVRlnm7GsO3lKacieplOkgVID5ML6lDudpFoEA8B58i9InMyz0HXMLJ
         G+Aw==
X-Forwarded-Encrypted: i=1; AL+hErGTogQq0n/vUwft4s2bUoUZzCKEVj57W8/C5g0VxtVoPB1onq/Wue9l6XtXIO8vNv1MCyW4dffnrHCP5F4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcFX+0oIevM9SGsjIJeG43Woq/trn6ucPojnrTidugkM0BozR6
	4K2JfJh/wAgzBX3uknu1M59iz6oNFCG9LzK7kPma9KE8OKmcqV3LpLqG
X-Gm-Gg: AZFdTZfcGSn69YNQkgtWd6dSzJDPtpU3tfEY4h6YJaTwO/SRrxE6/o9si7fH0IbfBpP
	XjaoF6NPxdbSmpicH2TFysUvydJTbpLbQmPmvPOEPS8dYOQ7jFncWDp2toLq0nVK3rH0wywGsZY
	PN+2NvzwVpzqEWZzGr5rNfA0DyLv0cTenmTIY8GpsWDJm9q2FGNgV3iXJaNFGVz1xbSJuDMEkXr
	Ht7+Aru5AKVU7x/mnsVm0E+WdcaMmUv2tk5KQ9LTk8ERnhwgaTskL7odcQBzqhzhp2/pqWXdtF7
	HAijhcj5kXfQEisJsCrwsbvsoartw4D929OT/DZSwpD8r/+W9yV0qcHPgoocX/YXaleyt+K+W8Q
	7FYTQArcy7GEJmRgEFaimQtac8dpnHPDM+U25450eUYLvsSv5+EPVGGCgqfUrPTUjmSJ2zYpz2h
	wHjA95JOQX29CAHvuwp+BPlHP7E0Zs6wlE8bE0ciyD3/t4JT/YR12ZX8trS32ezo4oBiknuj1DA
	dJnAzaLuEPrbrw1uZqHix16dKMC9ECrbifaZ9x8qB0KwYbnmeT/Md6WhDxds/mQAFrrYDp524QH
	2jZhWjz9Ie01tUJgYjj7eFsRlw==
X-Received: by 2002:a17:907:9408:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c55eddb114dmr365688666b.48.1797233249609;
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe359sm145637666b.75.2026.12.13.23.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: anand.gore@broadcom.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com,
	johannes@sipsolutions.net,
	krzk+dt@kernel.org,
	kursad.oney@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	robh@kernel.org,
	ulfh@kernel.org,
	william.zhang@broadcom.com,
	zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 08:27:21 +0100
Message-ID: <20261214072724.2754410-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213165920.492db17b@fedora>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alessio,

On Sun, 13 Dec 2026 16:59:20 +0100, Alessio Ferri wrote:
> if you share a mmio trace (or a mmio-like trace) from the proprietary
> wl with me plus your nvram, I can try to generate the proper
> calibration code, so it will actually works on other devices.

Thanks, this sounds very useful. Before I collect data, some questions:

- What exactly do you need in the trace? Every register write in order
  (addr, value, read or write) from wl load up to "radio up", and again
  for one channel change? Or also the PHY table and radio accesses
  (they go through indirect address/data registers)?
- How did you trace on bcm4352/4360? I guess mmiotrace on x86 with
  PCIe. Here the d11 cores are inside an ARM SoC and wl.ko is a closed
  module for a 4.1 kernel, so there is no mmiotrace. I would need to
  hook the vendor register accessors myself. If you have a tool for
  this, please tell me.
- Today I have register, PHY table and radio dumps of the running
  vendor driver after init and per channel, not a write trace. Is this
  already enough for a first step?
- Which NVRAM values do you use? I can send the WLAN related part
  (pa*, rxgains, tssi, etc.) off-list, without secrets.

And where is your code for bcm4352/4360, so I can see how you turn
the trace into calibration code?

Thanks,
Wadim
