Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791107;
	b=XCeTV5ueh34RSHcpdpBikGsu4o4lysnX6+4SZ+CYOlr6ye6ukE7BtHMRR9waQGhrdTJm
	 UHGjMiuHLB3t6nlGpLLa38KZb7vBJnb78jqSA4WAYTelbo4Qhqm0XAQ+7vlmiszVTLHGW
	 7D3PKFybTKQbrcs5xSnj0+glrNpRj3/T1YvQXuycZqHeAjw5KQHcsTCVsv2MvY+yvqJTf
	 azl1iMpP3loNl+/rSjbOZSEF9Kvv3JZsINOgVotgAP2kHVtHJCbzSrSNEk8dOYPtJ7sim
	 pf6Buu9Uukl/clmC+KiksSh4NMZc+0siKPH3uhMb6obZjYAmb9784CO2HkcBJ15dWag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sVyxviTm1toNua23RtCYpXRa2dJIRBD4mIYMiIVo9hc=;
	b=wIkLowF1upQ4g/zM0CDdpiOVxwWitCnycU98zWa+xdADeIElISFmZ8PFm5IvGMPLXW/4
	 tZ//dcJVbcgfQuFZN3igmHarbJevrLZ+zjSTBlo1exZUGKhk6hHebnn2YtJf9nwANjW8n
	 NtOBVJIIXp+YdQew4vs0feybjQHj22bxHk3PxMAL5D1UQnPSrSPddWLWzUmezgnselpLM
	 H51f4JO/RhUwEcmDrKKqu+CfXcLxJkztBHZXaiI/6oQLZGlDBBU71cFARp44iK3Le5uxv
	 BDJT31Fjnooit+y+GiDe7RPlhgwH5aHqWjxctlMmcpqW/5GwBySL04nlLiK2fXkNnUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bK5hTmRd;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED41A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED41A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bK5hTmRd
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so192491eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791106; x=1797395906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sVyxviTm1toNua23RtCYpXRa2dJIRBD4mIYMiIVo9hc=;
        b=bK5hTmRdDfTJohsTGi542xFLRJBOyb1tX622Hy2/pG3xndo/C8pvUD0024k7KsV6D+
         NneUGEDF+NVtB4ypHoNh43MrYuSoudmiY1ZiCLx3Dq+SUuBDX6wdAWqYACgnYTkay3Ci
         86JiEwh9fDqLo35Z4hqamLfSYTywboFjtAAScT5hAZBL9c6pWkwdJwjIp+ejzIUpFBOe
         xDOIDeq1VXFrwcvuUSz1ciyc2iHJY69wxv3xnYnxeoCJBApj/RDIGq5Uq4d234s3Cu8f
         5b6L8EHJSotyDP0gNq8TnuKzL2bykAAdXxtHDD+5CWO81vn7baNDD+UIVl1JnHnPVHyc
         UE6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791106; x=1797395906;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVyxviTm1toNua23RtCYpXRa2dJIRBD4mIYMiIVo9hc=;
        b=qyHHN8R82HuBtfwPdiAHqFUKaGa7e3WHNdzEmdrjSSVEXqsjBtBQn5tADkqeoevabg
         yEhr0KWy0xMauHifCVQ3lZ435dyX8OKniDqnXva4sROVEZgZHlBCUXnm4fYlzgamr9ke
         LDT8Do/GEWFUA7yvWz0fBal03ewSWmatYJmX9VrlL6soaOXfXMFW1VbV12WaHj0sTZMR
         FaBSo0eNAGeGGMJH8OSPaUk5Td+2v/7dRWiN5DuNbDX300u4xgpBi6r/q/pIriDRzP1g
         bvrpeYtxRscvLDjBF6QNAOFeQ6ZaWBdVbNMqWDJ3Jl8sGMfl70BuS+SXq13tor6+wTfC
         Euaw==
X-Forwarded-Encrypted: i=1; AL+hErFLYsN42BZmqYC5i+yuucmt+fjV2v8JCQ5FkdF0F4CnlWa6teDqv36/7AEkEQ1yYAudEKR7f0A7/StAnHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTAzzPXyMeabTFUtdE0WQyREuvo5ttCgu7F0C75rznwyoYY2Sz
	OWHcql+8ETAlVinHegKLmUiYSnkKLCAwZYfJz2g6LYXzBa9x+yBn1KJg
X-Gm-Gg: AZFdTZe2W4LROhHQQmdJbxGS0LfoKL9T5x0ipB401WidIOYTQyhNe/ZnwGJ3GLapFm5
	/pglM4Ra6T1uuek05gn2soB8NZIhmFmGv73CCEMkZ7oC3CgbgzPavRxnJM2+QnevzjxxY2112ip
	Prbhu7HB7hrs3sGd8VzgeSL9mF15GNC1bfQBDl2yNnp+Lu+EcpTSk+Uz7QWsMLRAHMklQ0MA0Fh
	1uQE7lEgh8L0NTU4i1wZvFPTD7rt2EElgG61R9dFmAWuw4OZGrjxK+/xRF9HJoBHatbSc/8A1tc
	EnAKSSODr2JY6ASWluKD9UaesWsj3XEKtKB06wNYmPmBWU9oMSysp1LTpEmmITrF96SUPcX5ZoB
	2dQG65xpwoBtbf2qauilGC0yf/inLkyQ7XM8OPhaRQeZoqdycH1fde+98Hr/Mo0pU7HezOKJgLB
	G3zBDCjJcoANl1mp4JRSMjzpd+IWP50OYedhdBCPVdwKO/vmy9jf99O7BVexQ/egE+MEtJKpMUZ
	mNvHJjkfEXYqIwOLDjrzChqiPCfdP3E/fYOOM25C5qkXgP4TPmY21bqZfJnNPXk+dRRX0vBTqk/
	w+1xl3BaC/WS1WH1ydJ4YtgIB/xjsJ73BG2tbifyrzbIJeqnHlzInlzBdDCCyB1z9lxo4ueLjIu
	TSWkhz/efADzwD+EOS6TMrevjOoJswJPSV79N0R0Zgqaj3kxmL+bR1A0v6+u6nZQ00RFTaSxZz3
	9OKZXV7GQ59mA=
X-Received: by 2002:a05:7300:8803:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-389bc61cfd3mr1618535eec.28.1796791106071;
        Tue, 08 Dec 2026 20:38:26 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm3526121eec.13.2026.12.08.20.38.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:38:25 -0800 (PST)
Message-ID: <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>
Date: Tue, 8 Dec 2026 20:38:25 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix
 ioaddr sign-extension causing ioremap() failure
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Simon Horman <horms@kernel.org>, Ivy Lopez <skunkolee@gmail.com>
Cc: ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20260908124119.GW40544@horms.kernel.org>
 <20260909002829.224639-1-skunkolee@gmail.com>
 <20260910094328.GR40544@horms.kernel.org>
 <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
Content-Language: en-US
In-Reply-To: <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/8/26 20:36, Ethan Nelson-Moore wrote:
> On 9/10/26 02:43, Simon Horman wrote:
>> On Tue, Sep 08, 2026 at 06:28:29PM -0600, Ivy Lopez wrote:
>>> ioaddr is declared as a signed long, but is assigned the result of
>>> pci_resource_start(), which returns an unsigned resource_size_t.
>>> On configurations where the BAR address has its high bit set, the
>>> value sign-extends when passed to ioremap(), producing a bogus
>>> 64-bit address and causing device probe to fail:
>>>
>>>    ioremap: invalid physical address fffffffffe480000
>>>    starfire 0000:08:04.0: cannot Remap 0x80000 @ 0xfe480000, aborting
>>>
>>> Change ioaddr to resource_size_t, matching both the return type of
>>> pci_resource_start() and the type ioremap() expects for its physical
>>> address argument, rather than unsigned long, which is not guaranteed
>>> to be wide enough on all configurations. Switch the associated error
>>> print to %pa accordingly.
>>
>> Sorry for not noticing this earlier, but probably this should
>> have a Fixes tag. No need to repost just for this but I think
>> it should be:
>>
>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> 
> Hi, Simon (and Ivy),
> 
> This patch didn't make it into stable because the version committed 
> didn't have a Fixes tag.
> 
> It fixes the driver failing to work at all, and was tested on real 
> hardware, so it should absolutely go to stable.
> 
> It's commit f5f0fcfcb30c ("net: starfire: fix ioaddr sign-extension 
> causing ioremap() failure") in mainline.
> 
> Is there a process for forwarding someone else's commit to stable 
> without destroying the attribution?
> 
> Ethan


Oops, misspelled stable's email address. Fixed now.

Ethan
