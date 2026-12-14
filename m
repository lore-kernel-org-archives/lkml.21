Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249851;
	b=nhmu/oVspd5AmE11jPfcgLeLMIHeMl+0ZC2BVRNN9BkM4Hhax+lWgk0seflr3DnRJPVA
	 72GzP7HGGCUAIZ2CpkNmUOp7oVD43MD3BXxKOZmvqZnl9ROVZTnqSaTQvflCr/r46Fp8A
	 EzqjuhTgYgj4dg31iWNTnyJnEQ8/NpDxTu/ffa6GX/mI4hzTTuzFlHXiwvRdDwF6mjtL+
	 vnh8QMtz5D3eeVaoqjzKfOtaehT2kHHsOL2W/sHjzjkvq/1uQOqtYr1NILU3IXynpGl55
	 euXrVrO0UIJOUzP5y/0LbJSLCL5/LAbnyWeGJ2n7ysZAEAxhldmXamNmtaHbWqgUkWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249851;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wI9K+qrN3zBJaCrYOt/17EpGUz0uf3f83QeAwfCXhuA=;
	b=fs6wpQyrdD739yX3UA9U5eJHKnnab4B68DwWHruD3WrdR3cbG9Z1iz8NrLbe3JhY6ZrF
	 SPY3AM+r9cS2gByGhOjyxv2AqR4fWoOV4viG2nU/O4SxDzPRKwuDyEjzTN6s0w2rn31ny
	 yVF70pzHz6je22ow0eSvnBIA9OGQMdw/R1aP80tjH81NI3+caUiCQzUv+dHp9ojzNQLa8
	 BIXDklymphBKPy3Tp5+OGuND0AUzHXih8/5AlwpPSL8ln6z+B853YSI7crR3wdJn9uNVd
	 rSQyIgCPU6lAz5ZkytfZDAvAZf6NY39lFym4U+IGGBtx8DqtbjIFvrBcBMhmWPVjL7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="F1R/gDsA";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=THdgpTtx;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEEB606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FEEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F1R/gDsA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=THdgpTtx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797249851;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wI9K+qrN3zBJaCrYOt/17EpGUz0uf3f83QeAwfCXhuA=;
	b=F1R/gDsAuSv6vJM4hNJQYuV/o7Fx1XyNuAtiNj8sFQ53sk3c8MMH63IFmViHLU+Dd9EdKa
	y3JERRFu/sv0s3dQjz5d4pGGANJ4IdYTh6pG/y7GYHKZjXC0SV9xaNty5rhxxIIJxqZuSe
	B0b1whYvmHu+IKao6swRzChVBQTAZEw=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-271-ndOxfT0OOg-l6BVSGJFX4Q-1; Mon, 14 Dec 2026 12:04:08 +0000
X-MC-Unique: ndOxfT0OOg-l6BVSGJFX4Q-1
X-Mimecast-MFC-AGG-ID: ndOxfT0OOg-l6BVSGJFX4Q_1797249847
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc070a980bso16755885e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797249847; x=1797854647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wI9K+qrN3zBJaCrYOt/17EpGUz0uf3f83QeAwfCXhuA=;
        b=THdgpTtxDhpCliOEvge7GFOr3CaYaTyr1WoCHTYl4FRumMUytRMrrWhmDQHBAmsHvA
         DqQZGJC934LBOXCbDWG6Y+sWZxZZFeCg/geI69ghpqJs2vKOT50wjfGW/jKobd3NP4hi
         LjceoL/Tv2JPy2X+c8N10h32/xLpjyrbsN+z0MUSFo2dAHM7+eeVnpfuFhT+uXvCpCd5
         R/FdaZ3ajNidmNv3oYxQPHI7tE6zZ8LvrUH2yFw8ejoZQO+Xi2bzbSlb74WGExl0pYbx
         nnLmsgLW2ff7PmbMPS4BZZOMnf394W1g0EmHS12tMgjqzpyqGmGTVFBis+RM6/csnQlL
         eTvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249847; x=1797854647;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wI9K+qrN3zBJaCrYOt/17EpGUz0uf3f83QeAwfCXhuA=;
        b=DxFyVG/fbjTgdGwQh2ZjOX2OPx6V++AaGsYEHOoAlcJl/+In+h0QSPDMQfsbZ4xcSK
         Fdg19D0Tti7Uli83tTXBbHfokZzl0yMq2xxb0F06YXCiknc/t7qx33yvQOzuUf6PHmJx
         i34qgoJaw/r89MyhSgoFxXOxglZAxDtJfVQRuzh37KRZwPCagjSvhs9qwR9qkJ2JMlJx
         v2ieuQt+zSp1Vw9MdYvD1HOvlW4SSf9hwNSYto99VfPMYpF0yK3eke6wX0Ko+hNvK0hw
         2GiixfnbPmR/Bb+EdWtZQbhkxwtF0G4yjLSa2W64pktb9EojCwnEUSWOQcaJuGTTGNME
         IgIQ==
X-Forwarded-Encrypted: i=1; AL+hErFtfZVsflexvUL0iNxVkd8ujNHS8CRLmKnBEKGlUdsHO3mmiHhNQ5F7jxb3leaKeRQMQSGD0+2nhheaYqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NSbg7RIO3i1yTQbqKYtL1giKKxKvXAu6qtb30iryqhAnTq2x9
	5DebzOmUmZH1fkG0GCWUhTJWLuqHB1B2IKNwc4E5Ax3/YviMc1AEo4L107V7DGidDN+jkFmQ1ev
	sp+fNcjdWzzIPhsETd1R/wiCpAVsa+vWASeLpRu6FNiWSMuFyDDatj1FkOGizj7H+uA==
X-Gm-Gg: AZFdTZfFLwDaDKfPXArDAtYy5ItHDdhDSeogs+zXybl84194mMvi553tWAVundyVr1y
	BtLkO4vfPKOmv9MC7JZXGb5l83ded4kXVf/ix8ArTfaQ/H3Jel5UV90sROppPVQgWwlZVZLACNS
	p0cXI3pBk1x223ZE4KPvgBqyEucXIiZoldWfae73lgke9JwQAtUU5vxO8yRCbJ3/E5wIoa1OLE7
	OA2Ui0qlCVcMGYINdZMYh69V+GFNfJXxtq2jYYqBj9i3FsGL7A0J+YaZxIweSHn4IsYKmpdgduJ
	xNhyuEnDkGxyBi+ZDMUeVktDjvkf3MZSfqYZ1/NYhnCHJ0IUqONE12tZ37X/E+ckiMjzx6GWySi
	MfXI/RqAyJySTAy6qxLHETzMXsCfhuD54DelgFBQVuPFcLL8LQGYEd2w5/avtCQeZMxxuB339cC
	ebi6nOX3l4LlcQzR06jHWMXXUnTIPOG0gDF6y3bFCsey5v
X-Received: by 2002:a05:600c:3e0e:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bc34d424e1mr114706915e9.9.1797249846689;
        Mon, 14 Dec 2026 04:04:06 -0800 (PST)
X-Received: by 2002:a05:600c:3e0e:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bc34d424e1mr114706515e9.9.1797249846305;
        Mon, 14 Dec 2026 04:04:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm9831544f8f.16.2026.12.14.04.04.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:04:05 -0800 (PST)
Message-ID: <da3b02cc-ef08-4c7e-a4e6-75bbf002a8b0@redhat.com>
Date: Mon, 14 Dec 2026 13:04:04 +0100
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
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: Tomasz Figa <tomasz.figa@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 ansuelsmth@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org
References: <20261206174843.34371-1-tomasz.figa@gmail.com>
 <179683144895.3148.8337214551887910303@kernel.org>
 <CA+Ln22GxG6gxNxsegcyLwFXXFyzWTaJFqoVDcmnPvuKB3h+JDw@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CA+Ln22GxG6gxNxsegcyLwFXXFyzWTaJFqoVDcmnPvuKB3h+JDw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/13/26 07:15, Tomasz Figa wrote:
> 2026年12月10日(木) 0:50 <netdev-bot+sashiko@kernel.org>:
>>
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 0 · Medium: 1 · Low: 1
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [Medium] The new macro BIT(2 + (_i) * 2) has no port range limit.
>> - [Low] The patch fixes a long-standing, user-visible bug, but the commit
>>    message has no Fixes: tag and no stable Cc.
>>
>> --
>>
>> net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
>>
>> This patch turns QCA8K_REG_EEE_CTRL_LPI_EN() from a bit index into a
>> BIT() mask, because qca8k_set_mac_eee() uses the result directly as a
>> mask. It also moves the fixed offset of 2 out of the argument expression
>> to address a checkpatch warning.
>>
>>> diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8k.h
>>> index 9563388930325..c33871f63cb28 100644
>>> --- a/drivers/net/dsa/qca/qca8k.h
>>> +++ b/drivers/net/dsa/qca/qca8k.h
>>> @@ -174,7 +174,7 @@
>>>
>>>   /* EEE control registers */
>>>   #define QCA8K_REG_EEE_CTRL                           0x100
>>> -#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       ((_i + 1) * 2)
>>> +#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       BIT(2 + (_i) * 2)
>>
>> [Severity: Low]
>> Should this patch have a Fixes: tag and go to net?
>>
>> The old definition has not changed since the driver was first added:
>>
>> Fixes: 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx family")
>>
>> qca8k_set_mac_eee() uses the macro value directly as a mask:
>>
>>          u32 lpi_en = QCA8K_REG_EEE_CTRL_LPI_EN(port);
>>          ...
>>          if (eee->eee_enabled)
>>                  reg |= lpi_en;
>>          else
>>                  reg &= ~lpi_en;
>>
>> With the old macro, port 1 gives 0x4, port 2 gives 0x6, and so on. None
>> of these masks reach the per-port bits BIT(4)..BIT(12). So ethtool
>> --set-eee has never set the real per-port LPI bits on any kernel that has
>> this driver.
>>
>> Without a Fixes: tag, stable trees may not pick up the fix.
> 
> Fair enough, happy to resend with a Fixes: tag if needed.

Since this was broken from day-1, the patch basically enables a feature and
is IMHO net-next material. Tag not needed.

>>
>> [Severity: Medium]
>> What happens with this macro for port 0 and port 6?
>>
>> The macro has no range limit. Port 0 maps to BIT(2) of QCA8K_REG_EEE_CTRL
>> and port 6 maps to BIT(14). Ports 0 and 6 are MAC-only CPU/SerDes ports
>> with no internal PHY.
>>
>> The vendor layout appears to define per-PHY-port LPI bits only for ports
>> 1-5 (bits 4, 6, 8, 10 and 12). Nothing in the tree documents BIT(2) or
>> BIT(14) as LPI enables.
>>
>> These ports can reach this path. qca8k_switch_ops sets:
>>
>>          .support_eee            = dsa_supports_eee,
>>          .set_mac_eee            = qca8k_set_mac_eee,
>>
>> dsa_supports_eee() returns true for every port. qca8k_phylink_mac_ops
>> does not implement mac_enable_tx_lpi, so the only thing
>> dsa_user_set_eee() checks before calling set_mac_eee is whether the port
>> has a phydev:
>>
>> net/dsa/user.c:dsa_user_set_eee() {
>>          ...
>>          if (!phylink_mac_implements_lpi(ds->phylink_mac_ops)) {
>>                  /* Port's PHY and MAC both need to be EEE capable */
>>                  if (!dev->phydev)
>>                          return -ENODEV;
>>                  ...
>>                  ret = ds->ops->set_mac_eee(ds, dp->index, e);
>>          ...
>> }
>>
>> Take a user port on port 6 (or port 0) that has an external SGMII/RGMII
> 
> Given that those are CPU ports, is that even possible?
> 
> In any case, I think that should be a separate patch adding a bound
> check to qca8k_set_mac_eee(), if really necessary.
I agree that should be a separate patch.

/P
