Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413940;
	b=wJERkTUm/0OVDcB6v3bpfUV8arI4UK4PialoP044kj0ErcMxf/pvT6v5iLV0S4xtGkq6
	 WROBs+9Sskt89Lqac3JrsfwESRkW/n9uDlza9t8U+jxYW/P4qeaaGBxdcRN7X9Im54mDH
	 nrQuUZcT8gMwFYmoH/r5hh1SWrZLU7JwBunG9pI4w1YmTVB9b5AU+nncZHweZhYK79w/M
	 rKHG+5zelQE6IdGiARWxuXpf9ygg3QSULgiZJ56r0xon0xnq184sz7H7b7MuxbhRG2rbt
	 xpDMrS9Va0idUWTvz1MC+WcWOTbqMuneWCNCnDGCGpcuoqH31y+B62gqnNMwaqwsaIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413940;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=CRRHlnDdx1VlT5rDDgCjHsr7/7Z6A4w10FAmCZe65Hc=;
	b=bdP1OC03cAzpVYB8WHAbn6aRV2jgMCw9Sf4Q2ISaFK3SAGbnjJ2gqCcjzjmu3j4pQF3w
	 nvuMQfH4ZYj28SlLzt/ECNZXbR+nb/HbId3P7vmL+NZHXn6BkvHrLoBOM7+X+pRDMWxxJ
	 9D8e9u/BrwKicIdbZQ1tb5qil/LWyVsh9uKHYL6P92vHGNa04A6CBXviu1fbc+QHRZmOY
	 24je56XFQbnXI1JyRq+nom0TW5BO42+u6LJpqHO8cUDaM/rSP4JUAWr8BFJLT8QnT/3wg
	 zD3OdecvkLqv4OSe5TPmwjk1WubNQES6z65+fX8Om1eLLIb8r0dw/MQwfyc/uQDJXOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fcWoL7DE;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19DF606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fcWoL7DE
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3874cf7625cso1638912eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:52:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413939; x=1797018739;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CRRHlnDdx1VlT5rDDgCjHsr7/7Z6A4w10FAmCZe65Hc=;
        b=WF5ObAHj4qTo6bA0g+aRFgY4tWumMoLTEc5i5vNqy1zxGbp0azsO06Wnnr8bR+TlMb
         fqXiXOZFf1WGWRSMnyaRjkijPdD9/8QiZKyAjL4oljSIfcqoVGyqyKscbZ1fPasZwPsU
         BLc9Mw0MnDl3INqmjpXczCu2Hh/BdzzaOT/1fY2fpI7ymDsL79A6mkUCSPycrXu8DCRC
         1EWCw2UG+Ffrh3YKGB6kzOtPZFKy7AgZDsb6l4g9d+Fare9TtkwmRIjJyotbp9NQGsqf
         jb1gxyeTEf7hdVq8Ne3xmCxpSob8oWDXnYNM4t+hTlq2ty+0T5hbHzEV2b2lTmyfCr12
         CpZg==
X-Forwarded-Encrypted: i=1; AL+hErGSByhXhfSEBcuvo/vlXW4UTbSOjhroVKRNK6zo3OANpvVoMii355Ns+asU7YERBhC5C4ixWrzAOkSnqOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXOAJ0eXiSeip6bQH8BnSFN8Ca9Gz33RzOzKzAdVCFGILyo14M
	D8FlAOB37KjoB6pxdWKjni2K13c03T+th9dimz0Hld54wV70HmEP/2LJsLqGKylbCGtip/9vHyg
	cuA32wS3F6HIjURbuH6wkP/C7KblVrH6DUjN9yPx5w69D1+QrTwOuiKZ7+g6qtgv0gfXKuERrWq
	nKuSBlAHn3z/GOrND9Yxo26vtjiTAC53bHWZYAT7XAiDsC4n09KYL5z2WjooS23FV2z3+8iZI4N
	9NTnWmUUHfbJ6rUoNOqyQS6
X-Gm-Gg: AZFdTZedV/Dj2rqyXgw/e184YFJzvhpqniuQQ/Rqi1j9U/FUl50ThiYQmb3H/jD0nCK
	SbiWpLO0ahp0SDh1tDNf0XlrhgIGeHxyUI3gO8ba5OEOTjYZwdZOizWmDHML9iogPm3k6IFrygL
	bF5ewwf740o8C8OVZf5HM5XqAt6V5Bs8K5uf57cXYeZBqqYCxmFVv5hBYEbM73hE5KMd28tue/4
	sZ0fYYjEhs+7T4Fq+dMvMB7Bv7nnDQ2jm2IwrJ0t8NTfAPQ12V+t6sHFgHdDMexx36Grimhz8jy
	aH2CuOlvvA7Ij4JkXbGKHokn6NPtN7fUouuqdxIXrEk/SO0/Togo80oRVXE5uwV3l0p40/ILFVO
	MIoI0J6ZQmnnim5g/xQPr0+9iQuyXKrOMXbWTfA13jBertSgj9MoCdOnHwAXY/uiNDBo/MLiHfQ
	TTB3QCuK/Z9nEhUJGyJxExbsQZgqsYIiiZ7/DyQ+dG
X-Received: by 2002:a05:693c:2214:20b0:387:44b1:3b3b with SMTP id 5a478bee46e88-387521ec52dmr2925894eec.42.1796413938688;
        Fri, 04 Dec 2026 11:52:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521e3153sm491959eec.20.2026.12.04.11.52.18
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:52:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso1181353a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796413937; x=1797018737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CRRHlnDdx1VlT5rDDgCjHsr7/7Z6A4w10FAmCZe65Hc=;
        b=fcWoL7DEsVql1Aka7xarZrfvx7AEg1nbuwH95y50JW4LP/sEu8vABdRdRHnSQisZDQ
         o5WE6AuCWUVkOARHBrrxpkaRNi8LIr7rcQwpdxTiGKexlWZodwNcXkVAFmPxX7+A3DPO
         iMujsIPZOEXhVez5UX50jn4rWDxgJRVRAwVIY=
X-Forwarded-Encrypted: i=1; AL+hErGoEvcoH5NT6SPBO6ciOGhju5LMoISx1xZFWObtspGznOsmYjWvkvxsFTg+QPLWB53AnojOf496231yfOA=@vger.kernel.org
X-Received: by 2002:a17:90a:e18b:b0:3b1:2d60:66cc with SMTP id 98e67ed59e1d1-3b5e054af04mr2677633a91.8.1796413937065;
        Fri, 04 Dec 2026 11:52:17 -0800 (PST)
X-Received: by 2002:a17:90a:e18b:b0:3b1:2d60:66cc with SMTP id 98e67ed59e1d1-3b5e054af04mr2677618a91.8.1796413936580;
        Fri, 04 Dec 2026 11:52:16 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm11000776a91.6.2026.12.04.11.52.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:52:15 -0800 (PST)
Message-ID: <b525cdc0-ec40-4d4d-a04d-bbe47215fef0@broadcom.com>
Date: Fri, 4 Dec 2026 11:52:13 -0800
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
Subject: Re: [PATCH net-next 2/2] selftests: net: add test for ipv6
 strict_router_selection
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, yoshfuji@linux-ipv6.org,
 dsahern@kernel.org, shuah@kernel.org, kuniyu@google.com,
 jiayuan.chen@linux.dev, angus.peng@broadcom.com, maoyi.xie@ntu.edu.sg,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 bcm-kernel-feedback-list@broadcom.com
References: <20261130222631.1786545-3-florian.fainelli@broadcom.com>
 <179635843244.3146.11978347577706164720@kernel.org>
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
In-Reply-To: <179635843244.3146.11978347577706164720@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/3/26 20:27, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 5 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] dut_has_lladdr() in
>    tools/testing/selftests/net/ipv6_strict_router_select.sh (line 115)…
> - [Medium] reset_state() (lines 135/137) creates the two default routes
>    with `ip -6 route append default via fe80::N dev rN`.
> - [Medium] The strict-mode ranking added by commit "net: ipv6: add strict
>    RFC 4861 6.3.6 default router selection" does not hold for ECMP…
> - [Medium] pref_supported() and the positive control in
>    test_enabled_no_probing() infer the kernel config from runtime…
> - [Medium] setup() writes net.ipv6.conf.default.router_probe_interval=1
>    in the same sysctl command as the required…
> - [Low] The setup() comment (line 83) says router_probe_interval=1 second
>    is "the smallest the sysctl allows".
> - [Low] ip-sysctl.rst and the RT6_STRICT_RANK_* constants (VALID 0x200 >
>    PROBING 0x100 > UNREACH 0) define three reachability tiers.
> - [Low] test_enabled_incomplete_sticky() starts the resolver with `dut
>    ping -6 -c 1 -W 1 -I r2 "$GW2" &>/dev/null &` (line 364).

All five Medium points are addressed in v2. The scope link$ match, the 
ECMP-coalesced routes (now nexthop objects) and the hard skip on 
router_probe_interval were real and are fixed. CONFIG_IPV6_ROUTER_PREF 
is now detected from the sysctl it registers, so the preference and 
probing tests fail on a regression instead of skipping. The ECMP-sibling 
ranking limitation is now documented in the commit message and 
ip-sysctl.rst. The three Low points are fixed too.

pw-bot: cr
-- 
Florian
