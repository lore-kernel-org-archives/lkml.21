Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575894;
	b=i8SHqxhqilh/yfrLSuzV58NrieqGxC9NMNA9ggjNgUc39LetjyRxl/3jhRSWgYqxXN3l
	 mkkm6ZjoFk0WHxAtWu2tty/dyZQ3hnYpQrYC2+seCNYZApgM1iUJu7k48CTntnoUtyil3
	 vMThbB5FG841dOb0ZyKpfXUIKdXDijmfs6O5mFSm3E5XzHP8oeEBBTPub3boYw4ZY7eBZ
	 rXAPAQRTlTA+T30OCxR2wQmsq/vHDUbv2A4BNMbY0ULMHIccft2u2c4qsOMsmKm900vQ/
	 qV+opHDVnUqTdNgeRVMAwnm5nxC3vCVysUZjmg4G8E9kJDrXdi/e4g/E1feEChGNd5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pgIZ/dUeR2vldyBTEePzlx2zjjISSAKbfhsPMBbfqXs=;
	b=AInOuXG4VFSp8BbHEjaxGGEpn5fRulw2xzc7Jl374aFbE/VOqTUaSIoivqIpoadf3sLi
	 zJjXZa0lg2I6T6pXsPd/3gcI3NMutJh2dXE1z4PCsFqmZvDSbMu2t5ZUfaDebVTwlkI6n
	 cZl9RIF0pF0zZMgqAFjT4mzBuG/1R6JNR6rhnXV6NVazZDujhAfXBNjpQvoXLfZ7Njvam
	 Z8KzP61YzWVMnqMnXh4GuGX5/7MNjMRBQr0rw+1d27bukzBJuUQSGuDCBIQ0RE3gP7utv
	 MaZD9RZMbhALdr10Zt1a71HeIuRaBuckWChbPBetwvhI//65kt4V4OQKQSv6plIAsUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzxInf79;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7180606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7180606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzxInf79
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so913256a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797575893; x=1798180693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pgIZ/dUeR2vldyBTEePzlx2zjjISSAKbfhsPMBbfqXs=;
        b=vzxInf79M3fOpPiDdhfJC41ymidzfq8z9yuuWLZHUomiZL+pYkZAMDDe6DnCI7ahpV
         12/kqkQXn3GkSdWdiqr4cNe+NRB10Uivl96F1zCj6egewf1mDCYEg9eZPxjF+DtkTBaR
         WHX8gLZCbhier7iekUALSwYAkAEaMkgu8YEuF5SvMCeZJpmqqwu36aaiBsPUxG09Vtu6
         pM8/idzOLdE+7V3bc+4Rqwu4V+hB6FFkh1TKn+/rc28qsViWm29/Q/qzyqrvFa2rXRh9
         bMmflN/cDCYVewnqgSSI7f4F9JMkIME0/W14hp3WkZRKEV0YeWmzJ/anSRhuo/SCNyKh
         +i7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575893; x=1798180693;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pgIZ/dUeR2vldyBTEePzlx2zjjISSAKbfhsPMBbfqXs=;
        b=qVbzTYcPIzUOJKAPYCDJkw2AuMATL6Ngs9RpEGpKTasAcGoG+4+tdFSBtUSO1TzD4B
         H2bRFcMdopiMcoonvs/DgYa983Na0crOQRQUZ2VKL2PYcif+NbkuXzLWzr07d2PE/li2
         tQp5wJspG9aZNU9zJ7CBIgjK0/UKNXo0Sw+sak06DICXOSr+GA9FRYE0vJZm/vbnNSmB
         n7vGYH/vSM6ssZRXkrZJnY2Cw1SZ8+oCh30DjWeeONqtbixVpma3NqW4/MdwECkWoBCW
         4r6jy0LN2+e6I3brGp08H3CSTtlirrNeGF7sPTlsHo3LzVifoEMlnjk+kpAYh4HB8JOq
         D2LA==
X-Forwarded-Encrypted: i=1; AL+hErGBz+VW7ok0sXm0ND8yr94g4IO8rDT8NS0b2a4Y06VlzTckOlaLalvPtNgyobjVaX9trkaBD0whdHNbcN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBnCP4+Z9qP1Qyu/OmXQNKmxheerXxr3l96tDHDvPZEyFOxhCG
	Bt5lVOlzruR3qznJ3dsnnJy5COxUmmbEjqNQiEGINhRK+sChUcfusY4z
X-Gm-Gg: AZFdTZcWxp+u1CmUDkdNEKBfYeFxtlstWb5NJke91xdCz8lZ0dXKe3FHNsMwTULH0De
	ruwkWzjF1ckPGpY/mxU1vCRi0+oM3qj8d8Ao+N54kK4UOvaApNAo2VzFQ756y1xcu7TxG3mqWWJ
	h/pmayqBn8CTT66NaYScc8rS2IGLM7KGSPEJUu7crLfXotFhBAObPo3IlCvaRhocRvBLwzdpHIp
	fDwum7QeKjAEsSqDuRMMsGjjrF0cSYdgutmrdewi6wO9W7k/I5rY5Q2prjvd8kEGEi9wT58OaPe
	B5yRZLTivsCRNDEGHSAobJzuZaZSgaUiJhbbE6TIrz793y2RmCSgA7ZGE+iz95+C8HWVE5hGKct
	LaaIvowCJpnUpI0tN5GpDSVSqvcqT5P0Zvp2RIRs3vE2RRcg5QpHAm5nz0NUbgCpBpGHUPy6fVK
	Q3LfNv6s8roUcAN7T+qm6lJozP2/XVWPRWqvWKVunKw7Tl7NAUY70cJpX28+SDpku5PAjYW6nMJ
	q+SKc31bTU9T3ZjvHMcczI0+RlAKapeGHx4r/tFr+skZdsfG3XaPIR9OYIt+dFNZvUD4IqR12Fb
	zj1iBhcA1LWnF8FC9Raj/7/AfZ1fs0y52yVec3NxxQGmDV24AA==
X-Received: by 2002:a17:90b:2710:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b96f55b2d0mr3543521a91.6.1797575892464;
        Thu, 17 Dec 2026 22:38:12 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939a3casm1296070a91.0.2026.12.17.22.38.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:38:12 -0800 (PST)
Message-ID: <fb3f77a6-a33e-4f75-a73b-e1dbad9d489a@gmail.com>
Date: Fri, 18 Dec 2026 15:38:00 +0900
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
Subject: Re: [PATCH net v2] vxlan: fix NULL deref when joining a group without
 a socket
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, jbenc@redhat.com, fmancera@suse.de,
 guwen@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, kuniyu@google.com,
 antonio@openvpn.net, ecree.xilinx@gmail.com, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
 <179755344417.3147.7617173234879041173@kernel.org>
From: Wentao Luo <luowentao077@gmail.com>
In-Reply-To: <179755344417.3147.7617173234879041173@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026/12/18 at 9:24 netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The patch makes vxlan_igmp_join() return -EAFNOSUPPORT for an
>   IPv6 group when vn6_sock is NULL (an external or vnifilter device…
> - [Medium] The commit message says that when the first per-VNI join
>   fails, vxlan_multicast_join_vnigrp() runs its rollback loop with vgood…
> 
> --
> 
> vxlan: fix NULL deref when joining a group without a socket
> 
> This patch adds NULL checks for vn4_sock and vn6_sock in vxlan_igmp_join()
> and vxlan_igmp_leave(). A join now returns -EAFNOSUPPORT when the socket
> for that address family is missing, and a leave returns 0. This fixes a
> NULL dereference under ipv6.disable=1 when an external or vnifilter device
> uses an IPv6 multicast group.
> 
>> diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
>> index a5ef6f66f00d4..6341cf3da44d7 100644
>> --- a/drivers/net/vxlan/vxlan_multicast.c
>> +++ b/drivers/net/vxlan/vxlan_multicast.c
> 
> [ ... ]
> 
>> @@ -38,6 +41,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
>>  	} else {
>>  		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);
>>  
>> +		if (!sock6)
>> +			return -EAFNOSUPPORT;
>> +
> 
> [Severity: Medium]
> 
> This avoids the oops. Do the callers that now get -EAFNOSUPPORT leave
> committed state behind?
> 
> vxlan_vni_update_group() changes the FDB entry, the stored group and the
> old membership before it tries the join:
> 
> drivers/net/vxlan/vxlan_vnifilter.c:vxlan_vni_update_group() {
>     ...
> 	ret = vxlan_update_default_fdb_entry(vxlan, vninode->vni,
> 					     oldrip, newrip, ...);
> 	...
> 	if (group) {
> 		memcpy(&vninode->remote_ip, group, sizeof(vninode->remote_ip));
> 	...
> 			ret = vxlan_igmp_leave(vxlan, &old_remote_ip,
> 					       0);
> 	...
> 			ret = vxlan_igmp_join(vxlan, &vninode->remote_ip, 0);
> 			...
> 			if (ret)
> 				goto out;
> 	...
> out:
> 	return ret;
> }
> 
> The out path does not restore any of this.
> 
> vxlan_vni_add() has already put the node into vg->vni_hash, vg->vni_list
> and the socket VNI hash. It also sends the notification whatever err is:
> 
> 	err = vxlan_vni_update_group(vxlan, vninode, group, true, &changed,
> 				     extack);
> 
> 	vxlan_vnifilter_notify(vxlan, vninode, RTM_NEWTUNNEL);
> 
> 	return err;
> 
> So under ipv6.disable=1, "bridge vni add vni N group ff05::1 dev vxlan0" on
> an up device returns -EAFNOSUPPORT to the requester. Listeners still get
> RTM_NEWTUNNEL, and later dumps still show the VNI.
> 
> vxlan_changelink() works the same way. It calls vxlan_config_apply() first,
> then returns join_err from vxlan_multicast_join() without reverting the
> config.
> 
> Once the IPv6 group is stored, every later "ip link set vxlan0 up" fails
> with the same -EAFNOSUPPORT through
> vxlan_open()->vxlan_multicast_join()->vxlan_multicast_join_vnigrp(). The
> device stays down until someone removes or changes that VNI.
> 
> The commit message relies on this leftover state:
> 
>   vxlan_vni_update_group() stores vninode->remote_ip before joining so a
>   subsequent stop, delete, or group update calls vxlan_igmp_leave().
> 
> Would it be better to reject an IPv6 group before anything is committed?
> For example, vxlan_process_vni_filter() and vxlan_nl2conf() or
> vxlan_config_validate() could check ipv6_mod_enabled() and point
> NL_SET_BAD_ATTR at the group attribute.
> 
> The missing unwind predates this patch, and other join errors such as
> -ENOBUFS can reach it too. With this patch, though, the error is
> deterministic for this configuration.

Valid point. Rejecting an IPv6 multicast group upfront when IPv6 is
disabled / vn6_sock is missing (before updating FDB/VNI/config state)
avoids leaving stale state behind and avoids emitting RTM_NEWTUNNEL on
failure. I will add upfront validation in v3 while keeping the NULL
socket checks in vxlan_igmp_join()/vxlan_igmp_leave().
> [Severity: Medium]
> 
> The commit message also says:
> 
>   vxlan_multicast_join_vnigrp() runs its rollback loop when the first join
>   fails (vgood is NULL), ... Returning 0 lets those callers continue
> 
> Is that rollback safe to run? Before this patch this configuration oopsed.
> Now it runs the rollback every time the device is brought up:
> 
> drivers/net/vxlan/vxlan_multicast.c:vxlan_multicast_join_vnigrp() {
>     ...
> 		ret = vxlan_igmp_join(vxlan, &v->remote_ip, 0);
> 		if (ret == -EADDRINUSE)
> 			ret = 0;
> 		if (ret)
> 			goto out;
> 		vgood = v;
> 	}
> out:
> 	if (ret) {
> 		list_for_each_entry_safe(v, tmp, &vg->vni_list, vlist) {
> 			...
> 			vxlan_igmp_leave(vxlan, &v->remote_ip, 0);
> 			if (v == vgood)
> 				break;
> 		}
> 	}
>     ...
> }
> 
> If the first multicast VNI fails, vgood stays NULL and the loop never
> breaks. vxlan_igmp_leave() is then called for every multicast group in
> vni_list. That includes IPv4 groups after the failing entry, which were
> never joined.
> 
> vni_list is sorted by VNI. So under ipv6.disable=1 this happens every time
> the lowest-numbered multicast VNI has an IPv6 group.
> 
> The loop also counts a join that returned -EADDRINUSE as a success. The
> rollback then leaves that group without the vxlan_group_used() check that
> vxlan_multicast_leave_vnigrp() does.
> 
> Two vnifilter devices with the same dst_port and flags share one vxlan_sock
> through vxlan_find_sock(). Can the rollback on device B call
> ip_mc_leave_group() on that shared socket and drop an IPv4 membership that
> a running device A joined? A would then silently stop receiving multicast
> BUM traffic for that group.
> 
> vxlan_multicast_join() also joins cfg->remote_ip before it calls
> vxlan_multicast_join_vnigrp(). It does not leave that group when the
> per-VNI joins fail:
> 
> 	if (cfg->flags & VXLAN_F_VNIFILTER)
> 		return vxlan_multicast_join_vnigrp(vxlan, cfg);
> 
> The error path in vxlan_open() only calls vxlan_sock_release(), and on a
> shared socket that just drops a reference. Does the cfg->remote_ip
> membership then stay until the shared socket is closed?
> 
> The rollback logic predates this patch. However, the commit message treats
> it as a safe path, and this configuration now reaches it on every bring-up.

Agreed, the rollback path is broken:
- When vgood is NULL, vxlan_multicast_join_vnigrp() never breaks and
  calls vxlan_igmp_leave() on unjoined entries.
- Rollback skips vxlan_group_used(), so it can drop active memberships
  on a shared vxlan_sock (both when vgood is NULL and after -EADDRINUSE).
- vxlan_multicast_join() does not leave cfg->remote_ip when
  vxlan_multicast_join_vnigrp() fails.

I will fix the rollback path in a separate patch in v3 and drop that
claim from the commit message.

pw-bot: cr
