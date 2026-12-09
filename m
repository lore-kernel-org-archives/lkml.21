Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840471;
	b=4/HNH1X0jEG6q1U3nyHT+PIKOJjaukoyZKK6yvEhYteWsZ73m/S23235ENoejlrZ6/K/
	 7NODP8UuBheLVwfd8Zkma85XGixwdnl1+CvQGYwga6la13YoZHt0slZAmr5IPYNVhWE0C
	 yFL/BQxlILjNUiHzN1G7O6jkZS51Y8eKw+7qblzgOtMDFReGM241LU2RXboiIOfOAIlJT
	 ZEywYwf27EhcJUAxqHtYHgsa7EjxCXgp6cAX74ztt0ES14baI35A6StHUYOp5yDM3jA4p
	 oZX+JqwhMzQH0ZuSy+O4GqMqfLiNGz+EeNXmu/Bs1aawON/ps6rJA9i0wF4Hx1Gzotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840471;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=0tOTDULDtsfKR73IVfX+BQ083k8hCB00lB8ax4eIcyI=;
	b=ANJD6s8K2KXzsgAbEsSfb8jSegXK6iGoxpDfvBcXAk9+xp2lFyLkrCEIkrd+B/C4g7PR
	 3njA+qWuvaBkzR7RZyR4JYk1/mtXIf3cblSWRt9cShfvyLiAotzlQeRzGN+gD3xH66ZeJ
	 FhXWl7Zsu2NDe0n2rvwj3LeEM1uyyjMDWXslPjmsvMhTHbrpCv/UHBlfMkCNJ2LIOXSR1
	 +xYcdMQyuX5wU1cZkWJNgyDBV7KT1uirZLwZj0GQhbZXDBb1USVJOFb2KL9TLdeRG896y
	 niVAI9LXqxw1Gxrrgo6hFqpoPfP7CkObPDWxsK8cwKCM6MVFrSuylc/dpQB0W+4K3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DsNrXb+N;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1605606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1605606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DsNrXb+N
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso513770a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:21:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840470; x=1797445270;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0tOTDULDtsfKR73IVfX+BQ083k8hCB00lB8ax4eIcyI=;
        b=WtVOJBELXVaBA/4E4OdTnuD06vO8yrsQzp8h+cF7AnAXn/hdCVg0Va8beOo/v5qvj8
         xrjGmcc3aA0Qw0W5vzd/pwXckpKTaM4s0vojXgjOuPpPRuXoBeEuP4h+iABQoOK9+TfA
         b6vBFtlSUy8w26g3wQJJafl9xqSLXjiGNTcZEO5XTVmq0kBEDtsMYtBOGIWqx/8yFSMN
         LpSZSrwNsbZpgqOMYgcVuaKjijoYsDQBw+eiJnlgQ96HitgiDB9dXgrim5Vcy2CDmCTB
         8KTynSQveTyMIm76Qau7lFvFTN6cwr4IqGvI2kO5XfVFGf/9G9h1aMzaz9i+ICCzpPOf
         2LEg==
X-Forwarded-Encrypted: i=1; AL+hErHhiZSmx7Ebx90EJfup0ONEKsis1hi6VhZiMYcaqYNFokfhVt9mi4x1za5jWcd7SNplZis9PWk6GScRL2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHsRPen/VispZaLNJdoEgxz5bRGWNbCqJCX2BjQqUfVtnkRSi+
	A98QaTVLX3ECljF6e+/hfLWWDWEn593FhmTK406Vjy229MFh5Ty7WX+pZykdFykrX5XMkCqXszM
	x6hbuoGz+i0eVAmSRB5YrdL1faQHmDD/jk0NdBL0LIoL38fnrNy7iD4BpYnzQF28+TsfCJML/B+
	TAf1jc/PCD9zI5H8KoyvZIYtnaQPLE4HVA4tY0lbW1jpjULqO2SvTN9rsyeZ4B06BoM/wcxMGWz
	mwbsPcx5DhlzXDMZr+lYmVn
X-Gm-Gg: AZFdTZc9+ER+hC27fn9OUbnwluAsnSBZkvCiARKfawjjgc1298r8JMQeR8P/WB0H6Vd
	Q8Y3PPINSo8vNmI9IKCC48MIf8tzv++kmo1XQOGR+STrzSzCtPqCbV9nxw14+8WPmbvZUEOfcep
	SyS7bDp3udNgTY69lHS53xFDmJ6xmL04AY5sxT9doGvvY2tzac0qF1ZlZaaq7iE9IjyPQ/R13tK
	jWQXN60anZFWNpEMfuXzh5oYaOmJW/8tRM2dB++fqc0eTHHIEBHtB6pB8SrMOR43FocGT9dOLBc
	u8y7Gc9XZf3avKHPQufKWfmZm6F1zOGGFSuhJmTKCeZLAJuly1NJyhbydgiJtCQclHiL9JLPUKL
	kvOY0ba+g0aw4Ohtzy//017N1GPzrihu36HTffs9jnZJDLKH6muVgRJ4R1Bb/Uss0LcPdg8PSm1
	TU+NGjFzHRKjKWriM8j6GDJWjs2yY9pFXaONrLQHSl
X-Received: by 2002:a17:90b:1f8e:b0:3b0:a7b5:c046 with SMTP id 98e67ed59e1d1-3b86f7529a5mr4134578a91.54.1796840469938;
        Wed, 09 Dec 2026 10:21:09 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8707beebdsm848626a91.0.2026.12.09.10.21.09
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 10:21:09 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2bde4c78so15807071cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796840468; x=1797445268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tOTDULDtsfKR73IVfX+BQ083k8hCB00lB8ax4eIcyI=;
        b=DsNrXb+NZv3Y+6Twaxkl7gnbYORhn/oN7XgVCeDVwNsrMD60pYCdsu5uHUdzj+pyqm
         Gq85UnICs+V+5CMl12B5Aa1pdFDReBST0RlSyTHOMnW+8cCcwyOSNTuqudBe+jE8qYVj
         MIR7Lai8ukbHu0EgYjabIZ9i2DkAIGpGTitw0=
X-Forwarded-Encrypted: i=1; AL+hErGDCi/w/KhG78Ew5s9Uj/9GK6QI8UZBQKP95poTgHgnstv9rLJQdjocnrRg/VB8PN9sg7cUS4vscX/vCLE=@vger.kernel.org
X-Received: by 2002:a05:622a:1f1a:b0:55d:3201:308f with SMTP id d75a77b69052e-55e7d8cb409mr48634421cf.9.1796840468546;
        Wed, 09 Dec 2026 10:21:08 -0800 (PST)
X-Received: by 2002:a05:622a:1f1a:b0:55d:3201:308f with SMTP id d75a77b69052e-55e7d8cb409mr48634071cf.9.1796840468072;
        Wed, 09 Dec 2026 10:21:08 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm26118681cf.1.2026.12.09.10.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:21:07 -0800 (PST)
Message-ID: <73deb5ae-4254-4caf-8dd9-8adae8409a1f@broadcom.com>
Date: Wed, 9 Dec 2026 10:21:04 -0800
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
Subject: Re: [PATCH net-next 2/2] net: bcm4908_enet: disable BH while open()
 fills the RX ring
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261209152016.3293927-1-kudzo51@gmail.com>
 <20261209152016.3293927-3-kudzo51@gmail.com>
Content-Language: en-US, fr-FR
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
In-Reply-To: <20261209152016.3293927-3-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 07:20, Kordian Chmielewski wrote:
> bcm4908_enet_dma_alloc_rx_buf() allocates the RX buffers with
> napi_alloc_frag(), which takes them from a per-CPU cache meant for
> softirq context. NAPI calls it that way, but open() fills the whole ring
> through bcm4908_enet_dma_init() in process context with BH enabled, so
> a softirq that allocates from the same cache on the same CPU can
> interrupt an allocation. With lockdep, the lockdep_assert_in_softirq()
> of local_lock_nested_bh() in __napi_alloc_frag_align() also warns about
> such a call.
> 
> Disable BH around the loop that fills the ring, as
> __netdev_alloc_frag_align() does when it calls the same allocator from
> process context.
 > > Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>   drivers/net/ethernet/broadcom/bcm4908_enet.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
> index 21b228c197b1..10f0893fb1da 100644
> --- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
> +++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
> @@ -376,14 +376,18 @@ static int bcm4908_enet_dma_init(struct bcm4908_enet *enet)
>   	int err;
>   	int i;
>   
> +	/* napi_alloc_frag() must not be interrupted by a softirq */
> +	local_bh_disable();
>   	for (i = 0; i < rx_ring->length; i++) {
>   		err = bcm4908_enet_dma_alloc_rx_buf(enet, i);

Another option is pass a flag indicating whether we are calling this 
function from bcm4908_enet_dma_init() or bcm4908_enet_poll_rx() and use 
netdev_alloc_frag() in the first case and napi_alloc_frag() in the 
second. This would make the BH disabled section narrower, too.
-- 
Florian
