Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272716;
	b=yQ06nDgRJ/FiAGLYO/m3z1XzVAZr8moQb+gZRT47SNd/tc500+KbIJkTgH5Xl5GKRqnQ
	 L58xGIkKUOs09t/JQsTXm8GGrO7r05GXS5cG0h0Tppu7alkqeeB9YV1CQf5ga7SRgnGdm
	 XXSL/VAH/QXHYoRzHiRc4Km6Rn2Z15X+TtwrkhPoD4idstYj4YYP8VCMavg6ZLGxFHYAb
	 ljFDppTpVGtq8Qf4qa7CtPVssXNqggknP1D5WLghb8I29grphwNfGLgyRl8CFwyQR3JNH
	 GlKUCIE6rKVYcodSESsmd79hKstU7JJYLHCpxbS2FkGx4wYWYUcnGbDp47QsBw0e+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272716;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=b0uh64sPTB1j2bXBT6uim4/4QnCa/WyTOqH5f8BVnhs=;
	b=rFjwYSLuXmNg86HByNCuv3pi5mj3m14StC/4yP/TuxLSi/nUKHYVxjsrLLeBU35Sx9CJ
	 cH4QyboOadxYwDTRTFzfJ4ka1iMrjPp3X+O8zcxtdGO3ogNgbuLShf3j7P1DAPWJHsZiO
	 W3LReK0P0+pluKMZLl8u4Em56ayU8xxqrxM7SooABbkb9ueTpOo8SfQIBWMX2gfuKWoix
	 GNuv6HE2ieGIe4CCXYh7ODJDfFDcdEuW5ZMqCu6o/SWi4Ej5mRjyCyOkTp5Mg76BwYU4/
	 GScp3aQsJlwWlMja15djjCKVpmdg9plnc974LFYZojz6+7weeaaGTEV/7RXMiEb37Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KNSIJy6k;
	arc=none smtp.remote-ip=209.85.160.225
Received: from mail-qt1-f225.google.com (mail-qt1-f225.google.com [209.85.160.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA9D606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA9D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KNSIJy6k
Received: by mail-qt1-f225.google.com with SMTP id d75a77b69052e-53644b28706so193021951cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:38:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272715; x=1796877515;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b0uh64sPTB1j2bXBT6uim4/4QnCa/WyTOqH5f8BVnhs=;
        b=kXKDi85QDxRZDICnfFlvV+ccCfuXRmmfum3qU8Wmfrp/CxSA8b0gD30l9MwfhEhddP
         Jin5QPUpI0u7IKWim/zz9uebXMgCijQ9tWWtXTU27XQ2ZF778vXqqp5sEWnmcsnvoKy8
         kHVKQoY44RxspJk+yKlqjaZgT/zUEIGWvIeMxk+OCm5Pl86nx6+aZFrDo0F1jK2ioFfN
         7wTbuS9848NhImv+YB3+qRWBeoc8WbN9KHepry8fPN+iznQz9CNEmWfEGEYWPqLIwCKA
         guDfSjyRUx0euoCUhewVI9qPv86Gwu/wkXqgEDjOtGFE96x+2wESejTuxKXsQGInPnza
         XGjA==
X-Forwarded-Encrypted: i=1; AL+hErG+n2IRRm+YjpwPYJ/lBpyeVcNNOX3u5HoYVGIvwN5PoDp2KydsJy9DCgvnbMy6qRendv9l/oioh2u17r4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YZOoXkWa7rhCmWkHdaDCuv/O2TikHzRC6fxaetDOOyFjv1OhL
	CKWfm4BH1BfGx8fKLBSnMmYvAcwoQQWy2lszBq9ix1HDdiSj5dynpT0TjQ6k7ctScx54sI6o1j5
	Gq1piSSmnyyspqP6ZxrPob0/crmHSOZXs0j+gjls/ArWgfwPiNVbX2LWWu4p7pTfHbxB5pPCWzT
	mouWywqs+FSBDvfoGENEhT2lhvyYtJi6vbRBPy9OdZovv5nTL0tlThyyqTtGkDbewmKB6p1Y+X7
	a+0eoYZIJ9w9k37gRhM9eIT
X-Gm-Gg: AZFdTZfdV5Bv8kIBLHLXQ87dcpKDESHd+TnMjbF7s6L3S7qsoqMS5luWszBOV7ZjxXF
	aLrFxcq9zjZxwT8z9NTXVKxTRsQcwh/mK/YFMbEeqmvUbwe1q/m3SzyVWX4rJihRY95P+YTHKFe
	lQ5JekwlMkxeWE/Bm5mphzuiRkvBWzkyj3b3xm7H3JAf9qvnymsXaKzkeLcJ71HECtp9kCW1h16
	ezqZHaA5HIb9C6Zg9T2YL2BJhT2KoeFjax22yomDEYT/N3XfJ7KqDaN4QNBwv7w20VKKBSrOYS0
	Xhl9ZDUMPuwu32pcn6wYl45aP/51/JyIR2tkFPHm9mELXDebJbqB2f7KCSSOlLl5rWz4HZPOvPm
	UH0HVPEwiU+MDwl36dgnoXV63LbFyynUTgxnxDvFgY7ZMbQGrU3UHe9mbkmNr0ibvHyNtmt7Ael
	r46G5ceNYi4c7sgupL60LV8SiNMj5j2jZ+YanQZqVstEM=
X-Received: by 2002:ac8:5d55:0:b0:55d:34f7:3d19 with SMTP id d75a77b69052e-55d76a5ddeamr797186641cf.56.1796272714705;
        Wed, 02 Dec 2026 20:38:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-55d7880eb01sm2203081cf.12.2026.12.02.20.38.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:38:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso16688062eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796272713; x=1796877513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0uh64sPTB1j2bXBT6uim4/4QnCa/WyTOqH5f8BVnhs=;
        b=KNSIJy6krVya+cRlXDPE/Kd0lEQfUJgRmT0XIVcX9km8u1IBfJqdhTiQ6JXS3mSu5+
         twu4mT7xN2CNQRkocWFeP+SJ8xMh/mmMFaJHOt8QAV7ZC0TRjiJbL/8KGqK+hLdk16Y5
         icgOLxkCXJ2ivc4NgawfdNlfMNmLxRvFFGrCI=
X-Forwarded-Encrypted: i=1; AL+hErFZ5/kGCKqYTeO5/Ka7anBzvnDr6h8NwGRkWlYqUyDelFwzcTv4697ji1yRU2+AuD3rzkuI0e0cSlH+Irs=@vger.kernel.org
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr7520002eec.32.1796272712777;
        Wed, 02 Dec 2026 20:38:32 -0800 (PST)
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr7519972eec.32.1796272711960;
        Wed, 02 Dec 2026 20:38:31 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm109321801eec.19.2026.12.02.20.38.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:38:31 -0800 (PST)
Message-ID: <6c32c119-26be-4217-ac8f-e74f543070d5@broadcom.com>
Date: Wed, 2 Dec 2026 20:38:30 -0800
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
Subject: Re: [PATCH net 2/2] net: bcm4908_enet: keep the RX buffers when the
 RX channel does not stop
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261202095611.156840-1-kudzo51@gmail.com>
 <20261202095611.156840-3-kudzo51@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261202095611.156840-3-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/2/2026 1:56 AM, Kordian Chmielewski wrote:
> bcm4908_enet_stop() frees the RX buffers even when
> bcm4908_enet_dma_rx_ring_disable() timed out, so the DMA may still
> write a frame into a buffer that has been freed.
> 
> Do for RX what commit e2785f0ff0a2 ("net: bcm4908_enet: release the TX
> ring on stop") did for TX: return the timeout and, when the channel did
> not stop, leave the buffers to the DMA. They are leaked: the slots
> forget them, so that nothing frees them later, not even the error path
> of the next open().
> 
> The wait itself can also give up too early. Its 2 ms deadline is counted
> in jiffies, which is a single tick at HZ=100 or HZ=250, so it can pass
> after the first read of the channel config. With the change above, such
> an early timeout would leak all the RX buffers. Wait with
> read_poll_timeout() instead, and still clear ENABLE on every read that
> finds it set, as the loop did.
> 
> Sashiko's reviews of the TX ring series pointed out both problems, the
> second one in a TX copy of this loop in v2 of that series. I have not
> seen the RX channel time out on the hardware.
> 
> bcm4908_enet_remove() still frees the descriptor ring, which the DMA may
> also write to, after a stop() that timed out. This patch does not
> change that.
> 
> Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

