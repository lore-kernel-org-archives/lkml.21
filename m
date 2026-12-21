Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891113;
	b=hzQ+o8gVq8Zi1BrMHMcu7gymJn1ZE80KWfF/UrEg22Z0NeavWQjevbDAYNQROkenUfaL
	 0L+8o5ii59MdLr5kQkc3XuOcz3pXc9YZ8NVyQmEtU6+zZPDEZKp7vrLI8HlttsmSV/lao
	 5scgmcB1qsEdssdmf2sT39FxlqUnHc7Y291gfqH7DYwIaLBZqETa94oDJO6lq3v1bH9hU
	 W6qBMnONLDlg/js/b+6hu+WODN1gGN02XPD/QXvzEWYBIpJ/Wd/wntoOGoZp9mZUHS3hN
	 6A5BkE61Xm59M2PkrNRPt3ZaEJWn9EDY2P6ZYKFbtvr/8jnO+3j6tg5NS2VS2NYfNSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bVh7MuzHJKcdRdRNiSl6PUK/aU7mrqkXDAQpEJl66vc=;
	b=U98ktkqqhUJUd0AXB21uY4HGtOS63qv0NANdUlm/1allV+AnIIuCXG/acmPlrsEolRPA
	 22dUxPgR3SFdyfb2QEj38am0iipITdSG5TLtG3pdB9jejFGEHOiuc6keR3/NnHo3ZWhg8
	 eq31nkojJbO2pKIL/AvOgAQ9bMjnyecjvKz1C9PNX5EzEGY4EfQjmr0X2NCoKb8EeIXd6
	 Rka/Fk9gEZRdQ2+Qjo0q0ymi/V3GHxjx2nSMKk0chA3L0BkOrbZayyB40SStPX7x2HFn8
	 z8OU8kVEYQSzhyOrHQQRD8NdeC9RE/zIu2Owc6g8FBpCXubp5nwZBzVduE3t70xZdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYrThVGz;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38BB606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38BB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYrThVGz
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab8092b33so302151eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891112; x=1798495912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVh7MuzHJKcdRdRNiSl6PUK/aU7mrqkXDAQpEJl66vc=;
        b=jYrThVGzhJXkXgW5qouI63/kwI8VFhNbe8bq7KHd805lhDjZgABq8sqz0ScJoQtcxD
         6OHNPt5T/lq+efOcLS+ySuo1L9AEO0j+K6EJv48nYckW5Qtcf9x2VsG60s6jy3oMn/it
         CvKU9zZZ37ULfl0UEDmg0jbpKn99rtTg8Fkqci6uHqUGV1KxYy6Y40k9QxBgCMfxjiLj
         gKZJsed1Sswip37azRgbfmqkScF/ooNLbPQpuTWUvAsY46YIUh0Mwq7a/NHBrEEGMedd
         Y16g/DtG/FOeXkOzwiWfKbmCdD0lZy1gEdGgJauqhDSjdkYb43ReRNNWn0WUcWjTG+gr
         YEqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891112; x=1798495912;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVh7MuzHJKcdRdRNiSl6PUK/aU7mrqkXDAQpEJl66vc=;
        b=BJ8haTu51944gzYcXa4oWcysJfiea2Lfy8wEQCYlt0xzSliuICcONCT7xos/PKGuB2
         JIphSIfs0WTknaLAkZJPDssRnkQHPud4ChRhNFFXCscUyzKqkVpmCBdQ1mWa4/chEpJx
         ap6SAJaJMunCBWgMyvKL4SSEWrco47oTX+G/xiDvbaqnPmvmERaXToC6wTpgG4bdq95y
         t8YzpwZq7pSj3fz+Q9nYuyqW1rWBjt2DpQ3+WstU3x2j/clV4YW9mJI8/givISx+Y6iA
         dPfAAhX00hlCtMGRX5l4B8XczIUqzjlKcBL7goOHdTB6BrlCMX4zXzpX4PIvKP2mEuro
         ghEQ==
X-Forwarded-Encrypted: i=1; AL+hErHD+LoXkE4O05F9z0mE+zZI7qXLU9T4IieR/7GI4sYlnw9JXm9MGrKc0hXiLBMYp2RI8ez0iTcJx4Qflng=@vger.kernel.org
X-Gm-Message-State: AB4q+uGouFzaVjvXsoIbqyYPQofgZaUdyQEYFERZlmCdTuAMxW9UkT0D
	AQBLlHWZX2/mhmOGhiADMBokngUXbEYKofkLvxjYTXy2Bo8P58HXq8qh
X-Gm-Gg: AZFdTZdYKbvBcedC71JAwdn8n6e1m9N8a8XEbdZyk5nBKOmPGcjd2r8Vnqy1yWy5mLy
	F0GjrZBGFfK03ZuvEdLi4hwSlFgt5nmmZpCrCGZBh590rXim9inULyLGg/8fQQzqMQl+yzY276n
	dD9BRAxh4Nnr9NAKMe0ZiR0GnlottovvRx+b0cfQuFCciTV+EGqjcIEu0QrorCRhPR9X41R+PAW
	vha76SntrSG1AbbfNA1i1+BSFvYbdqa0H4nuAahdlMpqAqDn5EJjsS68NWS7tbc8wWld0TyxXJ5
	JgS03u5GlRTkn5SIgSkUhEldqavtcLM9l08VG1Oas9SuZ6N+qIl12i6af3kQqbdHhxMFfWv51dx
	Ln7DfTFn+omoI1PY1nL0sWzG8ZgCDbEkKOIqf0Ea5eqQIBunvKTL4JgKCz6dJcAwOT6HasQcQLl
	BPCFPUz0Nd8uAoc6zxgQC9A9gK0i+PCgg161YwXSValKB0tcPy8UFADGVCz8eeApo9obZ8lWGjh
	v8bHjpGFetO2amhzNT4P64p279kNdkE63SbQHfEcfmH6aQ+mDHqQh23n2wR5B461Ey7xoG/hmNL
	ELVsbt96c63vXvds+DNcGwd/76EW76gUytDvTzimHKNSddfM2wWQR5g+9mAJcP0h4s569fkVgnn
	C3riFb+rHflHVZO4hnNRag4E=
X-Received: by 2002:a05:7300:550:b0:386:b070:6f1c with SMTP id 5a478bee46e88-38a9cfc1ed2mr12191722eec.21.1797891111765;
        Mon, 21 Dec 2026 14:11:51 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm27826716eec.29.2026.12.21.14.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:11:51 -0800 (PST)
Message-ID: <7a07a3f1-729c-40d9-a84d-2d530ba3ad31@gmail.com>
Date: Mon, 21 Dec 2026 14:11:49 -0800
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
Subject: Re: [PATCH net v7 07/10] net: au1000: restore RX buffer addresses
 when restarting the MAC
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261215040455.33732-8-f.fainelli@gmail.com>
 <179753432662.3147.14304058932245766213@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179753432662.3147.14304058932245766213@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 11:05, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In au1000_init() (drivers/net/ethernet/amd/au1000_eth.c), the new
>    RX reload writes rx_dma_ring[i]->buff_stat with writel().
> 
> --
> 
> net: au1000: restore RX buffer addresses when restarting the MAC
> 
> The MAC DMA engine advances each RX descriptor's buffer address as it
> transfers data, and the reset path only clears the control bits. This
> patch makes au1000_init() reload every RX descriptor with the starting
> address from rx_db_inuse before setting RX_DMA_ENABLE.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ea2766343d518..ec28ed33bf698 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
>> @@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
>>   
>>   
>>   	for (i = 0; i < NUM_RX_DMA; i++)
>> -		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
>> +		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
>> +		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
> 
> [Severity: Low]
> This isn't a bug, but should this use the same accessor as the
> completion path? The commit message says the descriptor is reloaded "as
> the receive completion path already does". However, au1000_rx() writes
> the same word with a plain store:

This is a good suggestion as a follow-up to this patch series.
-- 
Florian
