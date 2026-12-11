Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985360;
	b=ytKLfQUP8UCRMzTlRW6TOS/gbWdY4Ij3m1yCSpn3z4bgsoFgOXm3bfeqeI3SKcElF0Ba
	 crxd3NApzQHUW1yiOPJanUigmU2EKb0x5GiPqByigN47wi3SSy8I6CJAaQdpQwpK8bHp/
	 VxYAU2P3bXU1Pip3KUHctrXfVql8jZXwv6L7omy5HO+wdXIAX7SU5HoN2mCvywwYWRGjB
	 6V67Fr/+b6qCL0wcOaJTBAdeZ17M88/EJJZH7eH/p01/Fw/eDgRY6KKa5bCorMLkUcEyL
	 JULMeMzzpNKCZ19ANqzeVevo1oTyA9Y/5gfvRhB9HHFbFtlnREOY3u3xzc3qCLdX3Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=WvMPZgdao5SvqueOrLJ9f/kMnzJFVTKdIuhGoMrXbcM=;
	b=PjBdPVdl6mjImS6nnFebvndLqaFQTAg4AW95oAOnQsyiIEURNCbwE8CkR6Gb2kqWQp/g
	 AkkjkkSglFycYrC8XX8FiLj+AaBp2YhVHPZwPfSYwSa6bDvCUnvePDrN63mJ2WwR22xIn
	 i3KwfJEBa0l62vWvlBnWpChmBXuo4f9wMjEApuPqo0lbVdvZbvYaKLxWYYMpEWZwpzirP
	 r1BFthYxzLp7c/jJTLjfZfuLHBgCopKqcHIaaZt/L9gOCESeh/T9ZkvJVL6UrM51ZVJts
	 UQoSyM4vmgdQyK01B13etrv/xDOdnTcm4bjiVVEoX1dYISwktIEzxJ+/jW9r0JqITdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=oKWi1ch7;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16CF606A31A;
	Fri, 11 Dec 2026 10:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=oKWi1ch7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796985368; x=1828521368;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5gv/tzJyMNsCmFi0M2Q/yspf9oSNUPb0Kgr5F9Ov72Y=;
  b=oKWi1ch7/28KldvSJ93QVHy2g2rh14AGqZJcKLSiBjA5v4wVCqt+DHIw
   V0wdtnGf9t1yzq85OutrF+CxWf/0blWoshwU53M1TRUGzAJkvdeXZvInF
   CsyeIV0kyKVIK0lUstbVZOPM96ni//fEOME6M4Mjds3mkvLf+Qa8lCvrH
   YDFjjnm7vgWP6CO7qSRHZZB5jesO91Gn+5raDLeBYzxOQYBWylfCq7Rhn
   iYP9T6fGnnEA41HBFaUQyAwb+VoJgrKFtpeL3x5i6URDdAuAE8IGomXeQ
   pnA1SzMAtuxV+0mQ7W+utV8rKL8BAnQ3yKn5XIV4qPbefS0giUnh65L72
   A==;
X-CSE-ConnectionGUID: bz1MOKctRi2gM062Ry1FFQ==
X-CSE-MsgGUID: 1o9UBUcVRR+uH6GvAeYgog==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="234793393"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:36:07 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 03:35:58 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 11 Dec 2026 03:35:56 -0700
Date: Fri, 11 Dec 2026 11:35:55 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
CC: <andrew@lunn.ch>, <olteanv@gmail.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v2] net: dsa: mv88e6xxx: Fix potential IRQ
 domain leak in polling setup
Message-ID: <20261211103555.kkdcfkr7nto6zdhx@DEN-DL-M70577.microsemi.net>
References: <20261207072536.2457908-1-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261207072536.2457908-1-liguangshuo@mail.sdu.edu.cn>

> Polling setup creates the common IRQ resources before starting its
> worker. If worker creation fails, probe skips the IRQ cleanup path.
> 
> Release the common IRQ resources before returning the worker error.
> 
> This issue was found by our static analysis tool under development.
> 
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>

