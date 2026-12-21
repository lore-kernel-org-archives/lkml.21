Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843286;
	b=qs8aMRnWq1T79SwfsivxWb/ChpqY3B/QQW+LUWAG4FrHXU8zB3HSJTHlN3oGiENt7dAq
	 6qldyPUJ2c6PVbMfMEymVXE+ng/n0NprWA54s9rSrSzslZCBzWofxirZcIcHaifo0Tunp
	 wCmt17V1rF/64trpwYjhfe4CdhmvAef6jnC6lvWIEx9/sHc0Yf0ivGkn1pLRUl9Qyl4JP
	 oks3i9ms9e2s9LNeZSArGTDUoEAclEf6p2XaSjcro55gc7vck/4TPv23NW2AtQNGj76tr
	 mPOAbaI2j4Uw5soIneOpr6tN5HWLt+ETefxp5RhKZZT14G+6ooJBWa5ubUGq0YppV9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VyjaEIysypQcp/2q/o6gmw0t2amCBOpjV7xEnbCozsg=;
	b=Rgur86ls5k91jCwe0En3jzGjKdpWoEHDrJ6Y7rnJZ1nvylCeQFu0vTdc+CZWWZ0+Xiks
	 TlyalaVZ1Olo97EQFJz0LaSEDam+S+tdMVSkwUxSV3cxGl3TfdDmgDbxB525CQIIiQg8E
	 s/kU5EUbXndqc+n8zQNnfXIUL1KPUvJHppdhTeap6yAJana/sYZB+IKUAzQjDhZOHxAcP
	 fkcVBIN48GKF3+frqziQIfjkYHOHsclHvNo8rvJJjaILLlhK6X+NZvXellBtiEsee45lM
	 VpqhJvu3qrlSe5G/YGZPySbLNui7msiM38tobTHEPtOakaX+oYbpKTYis03yN4jDLrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/ftWEFy";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5137D606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5137D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/ftWEFy
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2267243a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843286; x=1798448086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VyjaEIysypQcp/2q/o6gmw0t2amCBOpjV7xEnbCozsg=;
        b=C/ftWEFynJquIkThuZNJIPawTEigCEOhzw2gsIUXgSw7CPoYMRBkdllTrcf5aI+lld
         fY0i3vjV+RJUFZ4Rtefl79dc7zGepTGBGFcoZ6nZ+Vdsiyj9+YerJ7qdBZ6xK0P0FiCc
         13vKfAOWKyrCk58s6o7cK8USSFhhR5LE4ocdvu3nW33vp5gMmlBgSd+g5wdvHGtDHdm3
         uKcBrx6DTddi1aVRP5dO1gw/PsNVQl57S+IDMurT5wPXgjSmfK3o62zJSWqVwOK+S4SM
         Io2916ASPU0S+DiAPqJAV9A6c2bYZ9M94W2ciq5ElVxK1c79ZGhBahfAS6p7DuNsuD1F
         PpGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843286; x=1798448086;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VyjaEIysypQcp/2q/o6gmw0t2amCBOpjV7xEnbCozsg=;
        b=ahsOJzwO2VTYvbUfU3Wf/dtNX0nddwsYU+HjYaZlN+90wAabyU12CrEhQLzmqeRqyu
         90Kiv3O06/2zygkQa6pfMkOc6dOY3glXKZt3sP1CNQF3PcMptG8n+TndTk8UG0aMGuqk
         YHPkeiczPPoqzh6BDEw7FAI//HgTl7nLbmttipVOsYVowv8Si8w3gGIu7OjrhbonPGgs
         gEken/Xs/KD3KTHarYdtZNAK1/giSCMPS6SZAhuVmOHvWvMpetSLzCe/WRMe9qJnuODB
         4O79abKsepBXVWTcf0MWn0PPyP2BVAFjVmpuN2MJUZ2l6uhzLDPT1Ra5ifLCyI1J8SzT
         GFaA==
X-Forwarded-Encrypted: i=1; AL+hErHPBmi37jjqwQqyHSch4Uuea17j2Smf7WdbEmAfbZ78E7SynE8OOHskHW54+Ka7JFuyPqe+znA4THtq73c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE92AO5c7b16IW2WacMxEpSVgPGu6QKbcpcqMT4AoJW30c7JwL0
	NYGI1udCtEmWXBn5w4axEuugMcYy/JOWCQXykkA3mLFOrjC9DpdZvact
X-Gm-Gg: AZFdTZdU1hfwCQ78TaEW0YhcKOuCrwDOAx/Q+bl2cQd76AfT1SIKnnY2GkScbbMny+q
	8qOZmJkTWc2KWqDyxM6PGVrRLWjN1REaHjQnINr04xIlPIJEIEpPbVUDh/XnosLHWtsy0lyAntC
	9LU5p83GceKVFHDyxgrClfLqTOJWnUJ1a0bUUX6NN+ia24MeDUpcqdf9FyY2I+ETX1/nNUzRFGc
	Y7x/31sm7Q6vpPlSg/D7yAL83NJRR3ii4Dxo7RCq8LDIiWBQyxEzgT+YH0NK1ahAjkgdw8gyU9C
	wwxZxrInaXqGteRj7Uv9VGAU4Cwwx6lupd0DCDLtC0WsK8NquK5qqL84gAUFEKboTYO/+uadS0a
	vTMABOG2Lk1FyfUIDKGrXsV+kTRtsPlKr02wIItJ7RKO8mFqFgXRGsgRMB2Wuz2LU5vyyWBMxCx
	Xm7msWHUj9AWhdh7G8ZDRqzZHhvWeZyGcG5dP2J9PoMXSISbrZwGIjrQkbO9r9OhE/POYad/ly2
	0UD6GmR1UrHIniNFa/HT2Lw2Lv7fl1DibjWGHsteZnIdZrX5+RpY6HyIyrIe9+lefca0B80dW+n
	gefQpVEf71WUe5mu1AF71lEMNTn/7swRHRH0d+1otForXQYf7A==
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr4159448a91.20.1797843285584;
        Mon, 21 Dec 2026 00:54:45 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm5396446a91.17.2026.12.21.00.54.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:54:45 -0800 (PST)
Message-ID: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Date: Mon, 21 Dec 2026 17:54:33 +0900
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
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 0/4] vxlan: fix NULL socket deref and IPv6 multicast
 group handling
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Under ipv6.disable=1, vxlan_sock_add() ignores -EAFNOSUPPORT on the IPv6
socket for collect-metadata devices, leaving vn6_sock NULL. Joining an
IPv6 multicast group on such a device dereferences vn6_sock in
vxlan_igmp_join().

Failing those joins only inside vxlan_igmp_join() also exposes rollback
bugs in vxlan_multicast_join_vnigrp() and leaves partially committed
state when configuring unsupported IPv6 multicast groups.

This series fixes multicast rollback and group-used checks, prevents
NULL socket dereferences, and validates IPv6 groups upfront.

Patch 1 fixes vxlan_group_used() and multicast join rollback.

Patch 2 guards NULL sockets in vxlan_igmp_{join,leave}() and rejects
unsupported IPv6 multicast groups in vxlan_config_validate().

Patch 3 zero-initializes group and rejects VXLAN_VNIFILTER_ENTRY_GROUP6
when CONFIG_IPV6 is disabled.

Patch 4 rejects unsupported IPv6 multicast groups upfront on
RTM_NEWTUNNEL in vxlan_process_vni_filter().
---
Changes:
v3:
  Patch 1 (new):
  - Fix vxlan_group_used() family/NULL-socket checks and guard multicast
    join rollback with vgood, vxlan_group_used(), and default-group
    cleanup. (Sashiko.)

  Patch 2:
  - Reject IPv6 multicast groups upfront in vxlan_config_validate() when
    IPv6 is disabled or an up device has no vn6_sock. (Sashiko.)
  - Drop the vgood-is-NULL rollback justification from the commit message
    and do not carry forward v2 review/ack tags due to the code change.

  Patch 3 (new):
  - Zero-initialize group and reject VXLAN_VNIFILTER_ENTRY_GROUP6 when
    CONFIG_IPV6 is disabled.

  Patch 4 (new):
  - Reject IPv6 multicast groups upfront on RTM_NEWTUNNEL in
    vxlan_process_vni_filter() when IPv6 is disabled or an up device has
    no vn6_sock. (Sashiko.)

v2: https://lore.kernel.org/all/57fbe990-2291-4680-8434-0aa6900062da@gmail.com/
  - Return 0 instead of -EAFNOSUPPORT from vxlan_igmp_leave() when the
    socket is missing so callers do not abort when there is no membership
    to drop.
  - Document the rollback and failed-update paths that reach
    vxlan_igmp_leave() with vn6_sock NULL. (Fernando Fernandez Mancera.)
  - Rewrite the commit message around the vxlan_open() bring-up path to
    clarify why d074bf960044 is the introducing commit. (Jiri Benc.)

v1: https://lore.kernel.org/all/b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com/

Wentao Luo (4):
  vxlan: fix multicast join rollback and group-used checks
  vxlan: fix NULL deref when joining a group without a socket
  vxlan: vnifilter: reject IPv6 group when CONFIG_IPV6 is disabled
  vxlan: vnifilter: reject IPv6 multicast groups without IPv6 support

 drivers/net/vxlan/vxlan_core.c      | 11 ++++++
 drivers/net/vxlan/vxlan_multicast.c | 58 ++++++++++++++++++++---------
 drivers/net/vxlan/vxlan_vnifilter.c | 32 ++++++++++++----
 3 files changed, 77 insertions(+), 24 deletions(-)

