Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960679;
	b=pkCvX5W+4cMYOOMiCeY71JkDDxToBzlJJPxsLRK7TN3nappmWvIS/UGV6Yct3VUowEym
	 TR1sb/ya9GL9JPfrn6X/dAaI8ciEf3GmaFPeBl4q9VXDKfJFfC+dfoCyxL5ObCNM7Z8BE
	 USJSBjRK8bMfoY7LanLSk9Y8vr8Vg2pZZikZb/Ib/4VUkHPZXvpwk6Xmq0KXD98pranE9
	 EE9jamYgKVgtc/W+we0MGFaLYEFQeJ2f2qQv7DyMYbtvjRVyjP80o3iTj6PS+lMWvVHBC
	 gCAbe7mNLlyYs/+uarhKP16qXg+yH8dBpUXG954/Bx4Xh6JMXw/+1kP37ozpON8qLKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7nDVn7QQ8uvutQsgHNuEiUX26YpZBUimElrNs0LDOmk=;
	b=i/MtzDQ+CtcZC9eFObVDMGiEUz5bK7noYV1TW/kLrk3iLCVWimiBvmGo+SbhBia+dM4I
	 mlZeTMxrVjcPDQaD9MR7R9lD6sdcX8xkmkcI/GhPReQ6kqZFz3mMvxSv0PZDj6RHr/WKb
	 J0iee//7zZhb2jdAyDYfv/PsOTY0UuX1pAYTj0pru5BeZb52yNihHY1Ks2FYmHL+CwJXF
	 z3BpColL8wrMUCTGqcniOYk4Ec2ESVpItxdD+Y5Gdl9ti+ROcqZ90JXAiGsEuVGTNaDNl
	 ozlf3gfbCyiDp7MFJWE0dBCZrHtPx7Yf7IT9OZQIUpd6Am5tkprnj+VOuxJv2cT1stA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PEpxObS5;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98126606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98126606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PEpxObS5
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213c7a506fso113144746d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795960678; x=1796565478; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7nDVn7QQ8uvutQsgHNuEiUX26YpZBUimElrNs0LDOmk=;
        b=PEpxObS5O9gxY3fbAQ/hhgjQTHerWJzGmn4bVwQRCAs7QB1QBHkyrJ7CQXaxUMNZJj
         eFG95zPJoXENq9npI0wN472YmVhuPBlnvr2LWuatXzZBNmq7a9Qa3BaXMZJiMlD/u82u
         5ZCeOY1cs7q6I3xsl1veQBOQytnJ0K8Vsx0hg9Ne/RZ+v8ej8aepFxJezxTVZAhvshnl
         j9pN41ElsAqZiYe9vRt1QUP1fA0JDsmmmmB7W0ujWmf01crEUuZQFR+e4ghYIIMFFFbS
         qDsq1CxIydJMkx604UGVb63O1dUqiv014p096ig8ZK5w6Hp+cbIbGYF8r03jbFUbx9yi
         dg7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960678; x=1796565478;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7nDVn7QQ8uvutQsgHNuEiUX26YpZBUimElrNs0LDOmk=;
        b=Vw7KffG+CR7iOXpYPvtO3isteeVi6eqArF45xQDaM54xTNVa1aWDk3XHJkvDktwLD6
         WNcoFwW/p9R8/LYAtlpsLELyyrMsppqctO5AAKT+wuHhc7FiP+Md2cP2r16DFBvwHTAK
         ZJPjSDI4ZkAW9yB7okvHhklvN5oxUegYRm5fFiZGXcMB/t++LtmEA/WNTNV82O0AA5hJ
         12Ls9P64/lo3UCY9QBo10DDeORKA8FDAC6bow0c4SxNdXG8NqA/AIXhVYzRCHa1QBxkw
         1mnweB7G1ii2Hq+uEsMOsZjLcFkVL/pKsoCKHfTrk8BM/YbWnULSg5FaziQgKS1xcMW6
         rTMA==
X-Forwarded-Encrypted: i=1; AL+hErG9IFtlzmWczqqDd2w+FWA+/vqGjNbndFnVz9ETXubNStACMdf6NbJF6bHVFQD9jYHB1RJ2QuwNcCCxPWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9w/RHEGhO9GTik+FsTD1Ozy7irTtdl7RmclISq9lzLGkvNXMYH
	FHewQBuGan4zxpmHKwdtTSoFg+7yr+93ZkQZnA94z7/9Cf80Q4ZwYdmF/MLqeTiPTxFr6I/s5S4
	XEEn5JzWhCw==
X-Received: from qknre6.prod.google.com ([2002:a05:620a:8e06:b0:93f:18ba:bf7a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:838a:b0:949:7497:7c22
 with SMTP id af79cd13be357-949bab72ed0mr5110351985a.80.1795960678155; Sun, 29
 Nov 2026 05:57:58 -0800 (PST)
Date: Sun, 29 Nov 2026 08:57:56 -0500
In-Reply-To: <179549408701.90856.922626687148@iav.lv>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123-b4-phylib-mac-pm-irq-v3-v8-4-e9f706e79614@iav.lv>
 <179548270110.3135.13757603939004535921@kernel.org> <179549408701.90856.922626687148@iav.lv>
Message-ID: <willemb.1480725d820b1@google.com>
Subject: Re: [PATCH net v8 4/5] net: phy: run a postponed PHY interrupt
 handler directly on resume
From: willemb@google.com
To: Igor Velkov <iav@iav.lv>, netdev-bot+sashiko@kernel.org
Cc: iav@iav.lv, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com, 
	lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com, 
	niklas.soderlund@ragnatech.se, paul@pbarker.dev, 
	florian.fainelli@broadcom.com, opendmb@gmail.com, Thangaraj.S@microchip.com, 
	shenwei.wang@nxp.com, Haoning.CHENG@cn.bosch.com, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Igor Velkov wrote:
> > Can phydev->interrupts reliably tell us that the PHY still has its
> > interrupt requested at this point?

> > Is this read of phydev->interrupts really serialized against the write  
> in
> > phy_free_interrupt()?

> Agreed on both: some resume callbacks set the bit again, and it shares
> a bitfield word. I will gate the rerun on a separate bool that only
> phy_request_interrupt() and phy_free_interrupt() write under
> irq_pm_lock, in the next version or in a follow-up, and update both
> irq_pm_lock comments with it.

Please go ahead and post v9 incorporating the phy_free_interrupt() matching  
fix and the separate bool under irq_pm_lock.

--

pw-bot: cr
