Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416031;
	b=Ry+Pg3TzM/uvfIg/eSzJnQxxRpLleZ9EP2MvIO6Hc3NguN6iLehu+THEmBXS43Pwz4qj
	 4+2oo18Vjd4PM+0jZzNh0QZElTdGrmDA8SRqfpDO9AoIiJeneaaO8PVZC/qwHzlB0w0s/
	 +sCXtu7iBrn6KiEArnkMPuI+UeEeEAA9KdYUQj4t0suA5bk+FPw9t6Z3A9yhzjEOtkzks
	 /FMPGi1SWai4nTd+Uglm3v0jx3+5aPOrKhdCiuSGuqeKGOIJhenvjcoszMzZFprhkHpLi
	 DhimR1oFNPRNx3U5U+azJVbkav6I3ay/KiE4L3NMUQJCdhxgYYZ+r2KDo1W7VjbNn/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416031;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=fl9Y3uutiXzTBnMl/bj6JQx9nmbD2MDjCKlCaUkmx3I=;
	b=N/g48kbWJWLvmqdYd7Hv1NrYZkFxxeNybSmJ8/D3XRHNDYeBrcnsElDo0sTpdP4sByjx
	 xUl1VWxcfmDa5CiikRci5FYDwrcoMmF9HbybUW/5Yqdi1sAVDBB9HsXPJ9/xl5RDR5HVu
	 xnXWEj/rC80kdRYmU8GRBfT9fSeSaX9fyXqx1RU10MvfrgsBt+4cK/2K34NefcF88HAMF
	 RR6rlalT9WYKHLx/bGE9oPFe8BCACyeLofS6p/gRAsvfXrt7IYY61LMDVxZz/sN6uP7BI
	 Mp521pCcX7aU3OpQKnFELxrIUHq/J3ZpCYSVOo3duOHZjVacHd+zq0pWZGMGmocyBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=p+7yUZGA;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12889606A692;
	Wed, 16 Dec 2026 10:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12889606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=p+7yUZGA
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F010DA012B;
	Wed, 16 Dec 2026 11:13:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797416021; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fl9Y3uutiXzTBnMl/bj6JQx9nmbD2MDjCKlCaUkmx3I=;
	b=p+7yUZGAee6lYVyrn7YHI/ZbbRJSf2YyX9SmL8lbFnK3qiJj6U5qVx3FkcE8g2/yrM6C/m
	HR/OKPWtdUm3Ki3zjjMiUxFyxCJMBRpOiSK5kPmNPhUCV8NkycZN9QwBQHvO2GL+OmtwWL
	j/MRttI8cQ9lVTtHf81H/JMMKw6M5dqOEvFMakzNDH9JfJAl38t3253ysn35hhUmmYIhYq
	XT9Y+pPjF0E7qzn8G9iVxMFrXpYHafOeXSvWelt5mSSHqz/6iV5yOuNxAvzD6X+MjQzhzb
	vvl8RukpeNWcCQl9ino8lQ/IabUJoRgtAz3rvtsyUQW5RYXkSeouNUH/fM/V/w==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:13:38 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Tristram.Ha@microchip.com
Cc: theo.lebrun@bootlin.com, Conor.Dooley@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
In-Reply-To: <DM3PR11MB8736BFA85DFEF3A985317775EC5F2@DM3PR11MB8736.namprd11.prod.outlook.com>
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
 <89c5557aa4c073cb7d2c9d641c3bbba1@tipi-net.de>
 <DM3PR11MB8736BFA85DFEF3A985317775EC5F2@DM3PR11MB8736.namprd11.prod.outlook.com>
Message-ID: <775273b8ca1a5b615ab9e3ffd4df3467@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 16.12.2026 00:41, Tristram.Ha@microchip.com wrote:

> [...]

> The mentioned commit is the one that mac_capabilities was set when the
> phylink model was used.  The macb_mac_link_up() where rx_pause is used 
> has
> no problem.  The issue here is rx_pause is not set because of the wrong
> mac_capabilities.  I have not verified that commit d7739b0b6d15 worked
> correctly, but previous versions before phylink change did not have 
> this
> issue.

IMHO cc0a75eb0375 only converted the existing Asym_Pause setting. Rx 
pause
is broken since d7739b0b6d15, which switched PAE from tx_pause to 
rx_pause:

   -             if (tx_pause)
   +             if (rx_pause)

So I think that one is the better Fixes tag.

> [...]

>> > +     /* MAC cannot send PAUSE frames so the correct advertisement is
>> 
>> It can, via NCR TPF. The driver just doesn't use it?
>> 
> 
> I am not sure what you meant about able to send PAUSE frames as 
> rx_pause
> is only used and tx_pause is ignored in macb_mac_link_up() because the
> hardware cannot send PAUSE frames.
> 
> In my hardware version that never works, and the datasheet does not
> mention that capability.  If you can make it work maybe you can submit 
> the
> new code?  Then maybe this change needs to be conditionally set 
> depending
> on macb_config.

 From SAM E70 datasheet GMAC_NCR [1]:

   TXPF (bit 11): Writing one to this bit causes a pause frame to be
   transmitted.

[1] 
https://onlinedocs.microchip.com/oxy/GUID-174CB4CE-C435-49E8-BF01-3B8ABC11F056-en-US-8/GUID-4AD943F6-3B24-4329-87FC-D1447DCDFEF1.html

macb.h has MACB_NCR_TPF_OFFSET. The MAC doesn't send it on its own
though, so this probably needs some work in the driver. I can have a 
look at this.

> [...]

Regards
Nicolai
