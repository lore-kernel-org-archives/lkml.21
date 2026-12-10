Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902312;
	b=27V+bsTr8DnkYfgGzvYmNOYkUa+tqziJAksK4DSEYKT50RRJzEgDSgh864s8fP3yPNze
	 phU3CZrqcMhc7KYqheZ7yrV1g4QcNQs+/WuUhuTqj/qz3jSUQYdp3K9rj/IJyaW/mPnEC
	 PqnN/M6raGPjRDc0oq6UJkJjpXGre8DWCqR7pXdiQam0BP5f9ripitr10EA1wmDZZFNJs
	 z5cB4IEQESw3a34Zdsx9S6sjLQKTnGB+bwYo/whhZNXibSmBD6n0YjBXQmN38A0ztGBTM
	 l2JpowvpWWtB6axOcUizKMskOluSJoJcM7GzmWas0JuXP5oTZ3b1elnzAKIx9Xhm+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902312;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1tyo3PeEn0gwJSSkGYeKOrFtZ7hVWl5Fd8mRndpG9Kk=;
	b=IN/Lnr0EZ3+oPTCh24lqq8vlHkfoE1Z/jpJ9yQNQPfyd+a2J0KEMpJp5O4bqvWL0GIbg
	 3ZlQg0PZa/6tjFIl4K8YH/llSLv7p0irHxxp801acZUwbsb7hYPeu4kq/ViYB8Mp6DZn3
	 ppj7JYt+tGPYJUSyzI58MEjbMHvfMCqwIpf2cHrhPx0NLWIYcpdnE44U769rKbI3mkK0j
	 3X933RxF6cclJvLNA66k/i9TI+HBUzF68c8hmGKtDIQ9WG7DWSC4csjU8zf6ecgVAQD8V
	 jCAu5mnNO7eltCo4Z/GHmoLvDj75mjEnO5DyQGEJXqmBh9K1tRziKhtrLRRN1UU74pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=zIN+rc3N;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2FE606A31D;
	Thu, 10 Dec 2026 11:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=zIN+rc3N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796902312; x=1828438312;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UHn0eHszWoSGgVRLqr4dT0uYEzbv/Z//TS2Aflp1fJA=;
  b=zIN+rc3NNM94ql+5Ny1YODSDB7vrQPj7xg+/prNaHDFMNn5FvA60325L
   4fD+Qhi80XGKifqjXgJc7pzqxJK8o45Q5pxm4CLW0x3MmfhXJ5qOtR57h
   9jmxcJpMP1M9vl5ndKSXm8XA0lnYOjm5BfyLkWROicJL2TMUh1fLa7P0U
   m8D1NRtDsMPamkEqeEKtGtotaB+f3fobdGCK5O9v/Pnj3ZxkOeKrhlfm/
   mqKuj+Qa7qckNQ72m4FBOzeoCaeRqVbqwFazYpoRZ1cU5KSiYIbWfKZKz
   b10Cj5XpEVssWROePTnsCB3uz1tGDqYiNse50G6lQUzgOQWDxccU2ysul
   g==;
X-CSE-ConnectionGUID: GmuxehKrTBSVv3SMarStxA==
X-CSE-MsgGUID: ZJzb4a1lR7SkiyBIrmfZzw==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="67925017"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:31:51 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 04:31:50 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 04:31:48 -0700
Date: Thu, 10 Dec 2026 12:31:48 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
CC: Steve Glendinning <steve.glendinning@shawell.net>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] net: smsc9420: init spinlocks before
 register_netdev()
Message-ID: <20261210113148.tbdpce4wkjndan3i@DEN-DL-M70577>
References: <3E0DE29C-0BDD-4170-8860-6D993EA99AAD@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <3E0DE29C-0BDD-4170-8860-6D993EA99AAD@stu.pku.edu.cn>

> smsc9420_probe() calls register_netdev() before it initializes
> pd->int_lock and pd->phy_lock.  register_netdev() releases RTNL
> before it returns, so at that point the interface is visible to user
> space and smsc9420_open() can run on another CPU while probe() has not
> reached the two spin_lock_init() calls yet.  smsc9420_open() takes
> pd->int_lock right away, so it then takes a lock that is still all
> zeroes.
> 
> With CONFIG_PROVE_LOCKING this is reported, and lockdep disables
> itself:
> 
> INFO: trying to register non-static key.
> The code is fine but needs lockdep annotation, or maybe
> you didn't initialize this object before use?
> turning off the locking correctness validator.
> Call Trace:
>  <TASK>
>  register_lock_class+0x6ae/0x7a0
>  __lock_acquire+0xa1/0x1c40
>  lock_acquire+0x187/0x2f0
>  _raw_spin_lock_irqsave+0x40/0x60
>  smsc9420_open+0xc8/0xe60 [smsc9420]
>  __dev_open+0x231/0x460
>  __dev_change_flags+0x2e9/0x390
>  netif_change_flags+0x5e/0xc0
>  dev_change_flags+0x64/0x110
>  devinet_ioctl+0x959/0xbe0
>  __x64_sys_ioctl+0xc6/0x110
>  do_syscall_64+0x116/0x5f0
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>  </TASK>
> 
> Without the lock debugging options a zeroed spinlock acts as unlocked;
> that configuration was not tested.
> 
> Found by a static analysis of probe() ordering in network drivers.
> The report was reproduced in a QEMU guest on v7.3 with lockdep: the
> driver was bound to a spare PCI device whose BAR and register page
> were faked by a test module, the probing CPU was held for 1 s after
> register_netdev() returned with a kretprobe, and SIOCSIFFLAGS was
> issued for the new interface from a second CPU as root.  Without the
> hold the window is just pci_set_drvdata() and the two spin_lock_init()
> calls; a tight SIOCSIFFLAGS loop on a second CPU hit it 3 times in
> 2620 rebinds (counted on this debug kernel; the initial bind of each
> run is not included).  It was not observed on real hardware.
> Reproducer available on request.
> 
> Move both spin_lock_init() calls ahead of register_netdev().
> 
> Fixes: 2cb377283f34 ("smsc9420: SMSC LAN9420 10/100 PCI ethernet adapter")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
