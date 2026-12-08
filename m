Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756531;
	b=SDPwojZolVZ1zU2BL6RxQPArmpp3JtuWpuPRnP2BLO3goNAF4xleg18v9t7o8lx9PB94
	 3UihtT0HtpSg09As3D4eRe+cMlIM8a5waPXaFFvDsO9JjIqzLs0YuIxagPd9344MRR+9V
	 8ItUw7Jn5TaWjBE3/Z361RoBGkfVwvmoZZoMB6+0z8C+D5L8MChcc18AozVmnqKWlftYq
	 0S/kB84+XU4LkSJeLxxXnI9PdfuAAufceCz/7z9vuHpv4neRXqfmgspZ3paEmkpLokQs8
	 9f9jVXb+WxK9xE2oWKIQLJXDvReU81YljjXCpxEPDc4b0Z9SNW7xak3CJgx7yNF+Xjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756531;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=JunvDGajVQY8CNl0iSNpS1in6M+Od2Tie22Ieu8AzGQ=;
	b=u+nB6YEsMtj+L5M/BloJKRF+ETlY05W4vaQU1XFvdV48EV53avT73q34zdhG3anZvM05
	 mSk/M14vPajZ16sspsdY+wL8cZ4EmErzN0sMPsWs7fcTqAC6ILuyTD32ydzTm9K5j7WQj
	 YKEPalopG7wZtTlDgZJ+6VSRVjoXVbEeLEaLLTPe1TtTGJYRNcMsUK6WkJI60exAMzR7m
	 KtEdVGy+fpv5QpSTCSBZk+9nmw3aAVy3jXZPK56R1zfm/BP6QqOBevWp65XKnpuH03QPs
	 9bWmEsw/t/8zrE4dbFXF2pi4Ni7lm0udwl8NWVWdaZdOtAGJ7pdnnuk9GwpnoK5vM3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EAN8UPfF;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D4B60A2619
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D4B60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EAN8UPfF
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so53616b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:02:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756531; x=1797361331;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JunvDGajVQY8CNl0iSNpS1in6M+Od2Tie22Ieu8AzGQ=;
        b=xQTwFGGB0YpuuCe6DGBKNS3Mnine8Bvvx3RhJB90YQvsZmEjc1ShAu/GjCRBUkiUd2
         0+zFFgQhXuWJpmjAifkeOWNS9TYVB99twGnP5frxd1kni/COcu9rlv9NtaS5XGqYQLgx
         2HM8YCZS2wUtDLS4KoP5FrZ5aMys30PmaVkbqCsuFewmZVVaj16Dcobpz7C0Alb4dqcB
         5gqP1L8acUDGualK5d63c2oICz1OWDkiBNCbZqzl1T1lhyzCDGIH9/C80AJ3+jhr61WV
         zRjoYsBdkTfDy59K0y58OcRUHKtq7bK+fvz5FYBDHf4sVVW/uD5rMs7VvY50xRcxt096
         tO9Q==
X-Forwarded-Encrypted: i=1; AL+hErEJlLIMW4hyrikmpoCuqE+zcKgp6sQ7FPyaX4nwhL7SdrsW7FVT1rLXTxjkgb/qYHq5Oah1nWuqxBrq2mU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC18PN1aWPKWaKOb9eqYne9O4xTnFc/GVStf+FuTN2Plhbw6VK
	HZGW8glUbzkbPr0NNbTYBonTJ/0alNQjvD5A33fiFxfLLgky0KGm7FPcTVsBwxuN1S/QmdV0yLz
	sJp02Y0gWQWM+/b/TJS8nQ3b7G/LbQq6XzxgKq3j3U08FfFL6y9zwX67IoyQIyTVfZDyPiiuQeJ
	csAV11G0HC1dH9wvz68/MEa9izqMjzTgTSdCo7oOr5i0jQutYHlBzMnZLVH+yneF6xT0DA3mlox
	UYpAoaucEwt9x7REMRLHXbW
X-Gm-Gg: AZFdTZfScbacAiAQDj9bk9zRrOnRyXSoErWgkquoB4R9WbAXmJISEirvuDKy1wKJ6oA
	B0vAulI9s9hxVNrSuMz6bYZofhPFVmTAGUPNBP/VXDspDlx0qur0R4RxRjZSolAzO6knTK+2fUp
	FgADfuK3R2UehnQHAunE19Mpv+WBx+qs7qe+Fn0j4t3Y1Wjo1Z6RSk5hPqi0cM+36/NX1+yz9Zp
	R4n3xd9C1BcRaHVVTvoaPLYo3SLnRb58bwkskk2CK9zuY2iQXT4dtDsw31MjsUoAqJFhUDHOBuq
	alM1XayNAPYOQ4NVYZGoomKJy3zL7dllk4soFiNCpZwbpVUc3m1fS8aBe2wHGAxVhEYtXiy4WgI
	2eug5E/q+dqMrLhr39AAaW0pdQGpt7Sczx7PW90nhl9kgW55qowDAcI70oZ5ejrcjmvP8NFkPem
	LDz5BV5pNegkD0jWv7rgea9CxW9sZNOvTISEGjV+lR
X-Received: by 2002:a17:90b:2d8a:b0:3b3:b0f4:1bf7 with SMTP id 98e67ed59e1d1-3b86f3076c0mr544535a91.23.1796756530345;
        Tue, 08 Dec 2026 11:02:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddd45asm2086671a91.8.2026.12.08.11.02.09
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:02:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so90444b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796756529; x=1797361329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JunvDGajVQY8CNl0iSNpS1in6M+Od2Tie22Ieu8AzGQ=;
        b=EAN8UPfFQjEJuI1Es3QgjU5SFyH7LLh012DhugY+i2yFXFJipgcTk+vEYwMdGJ0ifA
         kPf0YBISrCuzGFk+3C/CDHC6vo+qBCSLY6o3ANuK6V1s04BPSr2b/iqr1kL2zKke/Z5S
         /Bx/a5XXH2xY4TL1gFeXiEuxLg2N0wABjRo+0=
X-Forwarded-Encrypted: i=1; AL+hErFRPstNO1hFBEMyKMH+TALZdQ3NlOlD+RQLHHY/MK7DrIv+s9ctvGYUKm6MoqfD8wlJsBJn3EwfgCBHsUw=@vger.kernel.org
X-Received: by 2002:a05:6a00:464f:b0:8e2:a5ee:b3bf with SMTP id d2e1a72fcca58-8e4fe91b5f2mr536518b3a.16.1796756528499;
        Tue, 08 Dec 2026 11:02:08 -0800 (PST)
X-Received: by 2002:a05:6a00:464f:b0:8e2:a5ee:b3bf with SMTP id d2e1a72fcca58-8e4fe91b5f2mr536464b3a.16.1796756527912;
        Tue, 08 Dec 2026 11:02:07 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7b3688sm252337b3a.22.2026.12.08.11.02.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:02:07 -0800 (PST)
Message-ID: <2b91c026-1fdc-4ded-b2c2-eb2a6dc39956@broadcom.com>
Date: Tue, 8 Dec 2026 11:02:05 -0800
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
Subject: Re: [PATCH netfilter-next] netfilter: nf_conntrack_sip: tear down
 expectations on CANCEL
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, bcm-kernel-feedback-list@broadcom.com,
 anand.gore@broadcom.com, pablo@netfilter.org, kadlec@netfilter.org,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, linux-kernel@vger.kernel.org
References: <20261201205747.478614-1-florian.fainelli@broadcom.com>
 <179650511304.3148.816369446918339593@kernel.org>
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
In-Reply-To: <179650511304.3148.816369446918339593@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/5/26 13:11, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The new CANCEL entry in sip_handlers[]
>    (net/netfilter/nf_conntrack_sip.c:1519) routes every CANCEL request to…
> - [Medium] The commit message misstates RFC 3261 and suggests a bug the
>    code does not have.
> - [Low] Before the patch, no sip_handlers[] entry matched a "CANCEL "
>    request line, so process_sip_request() left the loop and returned…
> 
> --
> 
> netfilter: nf_conntrack_sip: tear down expectations on CANCEL
> 
> This patch adds a CANCEL entry to sip_handlers[] that sends CANCEL
> requests to process_bye_request(). The goal is to release the RTP/RTCP
> expectations created for an INVITE transaction that is being cancelled.
> 
>> RFC 3261 requires a CANCEL request to terminate the pending INVITE
>> transaction it targets the same way a BYE would for an established
>> dialog, including releasing any RTP/RTCP expectations created for it.
> 
> [Severity: Medium]
> Is this description of RFC 3261 accurate?

You are right, the commit message overstates what RFC 3261 section 9.2 
requires. A CANCEL only asks the UAS to stop a still-pending request. It 
does not terminate anything by itself, and it has no effect after a 
final response. The 487 that follows a successful CANCEL already reaches 
process_invite_response() and flushes the expectations when invite_cseq 
== cseq.

The case we are trying to cover is <CONCRETE CASE, e.g. the 487 is lost 
or never traverses the conntrack, so the INVITE's offer expectations 
stay around until their timeout>. I will state that explicitly in v2, 
drop the RFC claim, and mention that flush_expectations() drops all 
media expectations on the master conntrack, not only those of the 
cancelled INVITE. If I cannot justify a case the 487 path misses, I will 
drop the patch.

> 
> Under section 9.2, a CANCEL only asks the UAS to stop a request that is
> still pending. It has no effect once a final response has been sent. When
> it does take effect, the UAS answers the INVITE with 487 Request
> Terminated.
> 
> That 487 (CSeq N INVITE) already goes through
> process_sip_response()->process_invite_response():
> 
> net/netfilter/nf_conntrack_sip.c:process_invite_response() {
>      ...
> 	if ((code >= 100 && code <= 199) ||
> 	    (code >= 200 && code <= 299))
> 		return process_sdp(skb, protoff, dataoff, dptr, datalen, cseq);
> 	else if (ct_sip_info->invite_cseq == cseq)
> 		flush_expectations(ct, true);
>      ...
> }
> 
> So the expectations for a cancelled INVITE already seem to be released
> without this patch.
> 
> The message also says the expectations "created for it" are released.
> However, flush_expectations() removes every media expectation on the
> master conntrack.
> 
> Is there a concrete case that the 487 path misses? Without one, and
> without a Fixes: tag, it is hard to tell what bug is being fixed.
> 
> The message also leaves out the one behaviour change: expectations are now
> flushed when the CANCEL arrives, even if the CANCEL ends up having no
> effect.
> 
>> diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
>> index b05dc8858d094..1e649bd2c0d8f 100644
>> --- a/net/netfilter/nf_conntrack_sip.c
>> +++ b/net/netfilter/nf_conntrack_sip.c
>> @@ -1516,6 +1516,7 @@ static const struct sip_handler sip_handlers[] = {
>>   	SIP_HANDLER("ACK", process_sdp, NULL),
>>   	SIP_HANDLER("PRACK", process_sdp, process_prack_response),
>>   	SIP_HANDLER("BYE", process_bye_request, NULL),
>> +	SIP_HANDLER("CANCEL", process_bye_request, NULL),
> 
> [Severity: Medium]
> Can this remove the media expectations of a call that is established or
> about to be? process_bye_request() ignores its cseq argument and always
> flushes:

Agreed. Reusing process_bye_request() is wrong here because it ignores 
cseq. A CANCEL crossing a 200 OK, or one targeting another dialog on a 
shared conntrack (forked INVITE, trunk), would remove expectations that 
are still needed. For v2 I will add a dedicated process_cancel_request() 
that only flushes when cseq == ct_sip_info->invite_cseq, matching the 
response paths.


> 
> net/netfilter/nf_conntrack_sip.c:process_bye_request() {
>      ...
> 	flush_expectations(ct, true);
> 	return NF_ACCEPT;
> }
> 
> flush_expectations() then unlinks every non-signalling expectation on the
> master conntrack. That includes RTP/RTCP/T.38 expectations that nf_nat_sip
> set up for SDP it rewrote.
> 
> Nothing checks that the CANCEL targets the INVITE this conntrack is
> tracking. RFC 3261 section 9.1 says the CANCEL's CSeq number equals the
> cancelled request's. process_invite_request() stores that number in
> ct_sip_info->invite_cseq.
> 
> Nothing checks that the INVITE is still pending, either.
> 
> The response paths are process_invite_response(),
> process_update_response() and process_prack_response(). Each of them
> flushes only when ct_sip_info->invite_cseq == cseq. The 487 sent after a
> successful CANCEL already passes that check.
> 
> So the new flush only changes behaviour when the CANCEL should have no
> effect:
> 
>    - A CANCEL that crosses a 200 OK. The 200 OK's SDP has already created
>      the answer expectations through
>      process_invite_response()->process_sdp(), and the CANCEL then removes
>      them.
> 
>    - A conntrack that carries several dialogs, such as a 5060<->5060
>      proxy/PBX trunk. A CANCEL for one transaction, for example the losing
>      branch of a forked INVITE, removes expectations that another dialog's
>      2xx SDP answer created afterwards.
> 
>    - A stale or retransmitted CANCEL, or one whose CSeq does not match
>      invite_cseq.
> 
> In those cases, RTP/RTCP that hasn't started yet is no longer RELATED or
> DNAT-translated to the ports in the SDP. The result is one-way audio or
> no audio.
> 
> Would comparing cseq against ct_sip_info->invite_cseq, as the response
> paths do, match the stated intent? Or could this rely on the existing 487
> path instead?
> 
> [Severity: Low]
> Before this patch, no sip_handlers[] entry matched a "CANCEL " request
> line, so process_sip_request() returned NF_ACCEPT without parsing CSeq.
> With this entry, CANCEL now goes through the CSeq checks:

Correct, a CANCEL with a missing or non-numeric CSeq is now dropped 
instead of passed through, the same as for the other handled methods. I 
will mention it in the v2 commit message.

pw-bot: cr
-- 
Florian
