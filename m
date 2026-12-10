Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895191;
	b=gCBoH2qUgg3hIgmC+qKx5UJsIMn9/f8sb/0PvI81L91okzAa0TZehRQo+A7XPKKlCX6N
	 fA8MtxLwxhQgA9efBOwcpu0eqD5+hAU4LklR+EOYgid1PW5w8fkWfhEB/fXPI34XAC/0H
	 QfC8VzU//3+Ffkk+TOG0rRWV2CbPxZprxT+ZIdmN+McxIMHtdDyTYBlvVkjsOl0pub+lI
	 rTbFTWemWnCbi97abZgj8Pda53GQ1AJNUXdnc9ZrdsIHFBRT64rzt1FJuJU3rO8RyYUpP
	 /iDawvz21+expuv7QqpNnhznoZAAbOywyOUCUk1jwn2Mb2PKASgE7WPkXKtfYolu8xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895191;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y7cKL5zKlm69HysfGwNDjOYUdxk6HEuXGlcbS+YI/5E=;
	b=mSPrvY6e6A9IIa2p+5YGxjgLCur5JovpbgYKHaYoH6pB4qHWfyqIoOshdgFtstxIxiko
	 /74rHSqAWNimcsJ566SmEKeuwpHZagLRJhQXMEbVjwmiKOfdbjtya1f4Aya0JF9AZxi5L
	 LceGprlVizIERkvNME61h0FuYC3AeCZ3yHKzyz5VMsMIzCJds8yPqH/Ox2v7nLYDQ5Fbu
	 8OAQn3ov5ZQaeXZ3T7N8NlMJGXtV7nPCGimHWJKbJusr4zOU5WFddTzX82hvk4AP/n1bE
	 KpIHVK9VoHkDf8QHnscNasWJKCWNoKqtg12Zuu7LY6q5/tz0ouZCEEoHae1hEMUoipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=av7axlZf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JzTG+eUm;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC558606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC558606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=av7axlZf;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JzTG+eUm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796895189;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y7cKL5zKlm69HysfGwNDjOYUdxk6HEuXGlcbS+YI/5E=;
	b=av7axlZfwdUStbKIDbpS/aZP9LrgAu2iKf7TVODmEETQt6WyQqUCWkMgNW0XXEEaDfVbO2
	/RLYBQ+kiuqFMXALVUyhO01aUxqJtPm65hqpP9heb/kMiTKSybvNuFW80w6j76vaONZ6VF
	dCxpkUb5mX5v/MNWC0ClLc4cgryiY3Y=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-382-XmILi7oHPi-iqA46Pilkww-1; Thu, 10 Dec 2026 09:33:08 +0000
X-MC-Unique: XmILi7oHPi-iqA46Pilkww-1
X-Mimecast-MFC-AGG-ID: XmILi7oHPi-iqA46Pilkww_1796895187
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso4350145e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796895187; x=1797499987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y7cKL5zKlm69HysfGwNDjOYUdxk6HEuXGlcbS+YI/5E=;
        b=JzTG+eUmIMQuSShV/deONr4scqCLs65xprt+VIbu/fRm9WNVN7U/yM7Ga9nfDVXM3y
         PWs4Ddl1kRQORoAWa9BzaI/CX1JcIFTgUJ66S4kuD1IUIj546YjmrGoVxxO+HDSyDH7w
         vIGbYHlLNg8FqQAIPogY/Xd0yFSVlY9SK13oQ+qenjHD1QmYRPZVa79ZDnu5GER+w3Yd
         CtSqWPFj+1OeOE8vPMoxN/In+JdDmBTbNpvRSt79InFOHaTRsCI/J60IKBT2vbjFArup
         FnSkeX+DczLstH3x4I76kevN4gdu3lH3JBNynGnOSLK+xf3JnKW5JfZXbwsP86xLSm9Y
         ykew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895187; x=1797499987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y7cKL5zKlm69HysfGwNDjOYUdxk6HEuXGlcbS+YI/5E=;
        b=Cd/jvR7tBF2btpuS9kIwC4UGqodf/AizkH1TynN0373VAt1jRx/YQXmDmNJtMEV4GF
         garLZo6EBpqw1LZG+cRIczjqQiCHYg/DQ4nrMJ/TspdtdiTFdeRKh3pxfBUko4trpop8
         rLzxBd+H3BOahQ+vdxHXubRqt0+Le+0wNcFcv8/+ZAIbtwPfT9D2yDb+CIDeKk9UGE3N
         WVTCznntNvb4lN52rumlDNxfFFNFNReSF3QwJJpCpg3f5pn2YmegEv9MzNPw9mncNV1k
         vhbg1y5wTsOxVqe/5JGw0y/cYXkzP4HEKlhPO/OQr/TmB9JYatl9ekrQqG+cGPTgf9XV
         /zAg==
X-Forwarded-Encrypted: i=1; AL+hErEcWjcC6jqnPmQ4CkyjF6rUBTebWhYwjei/cdfRoYCe4y/TgMK7BwcY6eo6VxJVG+lib6mqvobjz4dtwNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zEyrBGaRzQb8xflJFPql5BZI5/VlKHk2ALgeyqY5NAba/R6vP
	DSpc0YZTDdlXLV24HGH2QVlnIz5A8SDCvygJlRt7+wfZJjhmWAtNTkN3akXptkk3QELNgUWDP/d
	hEPwYCF+jU/Bx5PKY2vc4ns9zQpbHDOJ5CPgvsGxARYbJlU/XwlryMEOwulItiJPyuWWCdA4cmg
	==
X-Gm-Gg: AZFdTZc6f/1RQGkrgw/aPT5bPWYi6u4WPiDMygmm9iYqZg7pKIKHSeGtjmiBRE1QNMn
	k1rGEc44RJdOINIARh/WU26hYUpTuY7IfqdAR5SFzeYFnIB7fs+8yGFfxx9GaQa3GGNBhJkOt/l
	taBHcGfDhbDav3Y3eZo7ZaLSi4kHlvAAYIX/DxfnxXIG5vE/hDRzOZ1XaDepli5BmLKT3FTtpb2
	iI2Q+NT+GUwH2dweMNgoJcSnSyEooaMHGacvOk6SZeIEqbV66ldaokl7n8fdLCV1bRyZpfuZRk3
	MarJOqNGaFnEeMgeEdwXYX6kgXuJK1qgYDLLgYUT2c/UGEp+hNn3l5u18DE4lCoURgxUfxSxT23
	5/l2RsEh5YHBtjtmFPSknk/RcL6wYBIO5L0/8FDKtOI0r+fbh6syWBeBsiLx4KnY6MF6vn2ZFQW
	eB3T4TW+wqlxQl7trnYeIy0s7OsdDm3wSFuyPQ6juBk7ml
X-Received: by 2002:a05:600c:a316:b0:4bb:e402:33ae with SMTP id 5b1f17b1804b1-4bc0ed34c5dmr77480895e9.16.1796895186552;
        Thu, 10 Dec 2026 01:33:06 -0800 (PST)
X-Received: by 2002:a05:600c:a316:b0:4bb:e402:33ae with SMTP id 5b1f17b1804b1-4bc0ed34c5dmr77480335e9.16.1796895185996;
        Thu, 10 Dec 2026 01:33:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc20f09aa8sm10911255e9.4.2026.12.10.01.33.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:33:05 -0800 (PST)
Message-ID: <5ef6a06e-cd2c-4190-b2a5-2413539d8b38@redhat.com>
Date: Thu, 10 Dec 2026 10:33:04 +0100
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
Subject: Re: [BUG] net: veth: null-ptr-deref / rtnl_lock deadlock in
 napi_disable() after failed veth_set_features()
To: yy d <dangyuyan0427@gmail.com>, Peter Zijlstra <peterz@infradead.org>,
 netdev@vger.kernel.org
Cc: aisec@cuc.edu.cn, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, linux-kernel@vger.kernel.org
References: <CADCevRbDr_WvspUkiwNUHOdumffa56w3iBuu8N0gKDDzfedytw@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CADCevRbDr_WvspUkiwNUHOdumffa56w3iBuu8N0gKDDzfedytw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 04:21, yy d wrote:
> Hi netdev maintainers,
> 
> While fuzzing linux-next (next-20261204, commit 29beb21c21ad), we found
> a reproducible bug in drivers/net/veth.c where a failed GRO enable
> (veth_set_features() returning -ENOMEM) leaves dev->wanted_features and
> dev->features out of sync, causing a NULL pointer dereference GPF in
> napi_disable() on linux-next and a permanent rtnl_lock deadlock on
> mainline v7.4-rc6 when the interface is subsequently brought down.
> 
> === Summary ===
> 
> 1. On a fresh UP veth device (GRO initially off), enabling NETIF_F_GRO
>     via SIOCETHTOOL (ETHTOOL_SGRO) calls:
>       __netdev_update_features()
>         -> veth_set_features()
>           -> veth_napi_enable()
>             -> veth_napi_enable_range()
>               -> veth_create_page_pool()
>                 -> page_pool_create_percpu()
> 
> 2. If page_pool_create_percpu() fails with -ENOMEM, veth_set_features()
>     returns -ENOMEM. __netdev_update_features() logs:
>       "set_features() failed (-12); wanted ..., left ..."
>     and returns without updating dev->features. As a result:
>       - (dev->features & NETIF_F_GRO)        == 0 (NAPI is NOT enabled)
>       - (dev->wanted_features & NETIF_F_GRO) == 1 (stale wanted flag)
> 
> 3. When the veth device is later closed (ip link set <dev> down or
>     cleanup_net), veth_close() checks veth_gro_requested(dev):
> 
>       static bool veth_gro_requested(const struct net_device *dev)
>       {
>           return !!(dev->wanted_features & NETIF_F_GRO);
>       }
> 
>     Because dev->wanted_features still has NETIF_F_GRO set, veth_close()
>     erroneously calls veth_napi_del(dev) -> veth_napi_del_range() ->
>     napi_disable(&rq->xdp_napi) on a NAPI instance that was never enabled:
> 
>     - On linux-next (next-20261204), netif_napi_add_config() is called
>       after veth_create_page_pool(), so rq->xdp_napi.dev is still NULL.
>       napi_disable() -> netdev_lock(NULL) immediately crashes with a
>       KASAN null-ptr-deref GPF.
>     - On mainline v7.4-rc6 (and on linux-next if GRO had previously been
>       enabled and disabled once on that device), rq->xdp_napi.dev is
>       non-NULL while NAPI_STATE_SCHED | NAPI_STATE_DISABLE remain set, so
>       napi_disable() spins forever while holding rtnl_lock(), deadlocking
>       the networking stack.
> 
>     Other callers of veth_gro_requested() (veth_enable_xdp(),
>     veth_disable_xdp(), veth_disable_range_safe(),
>     veth_enable_range_safe(), veth_set_xdp_features()) suffer from the
>     same state mismatch after a failed veth_set_features().
> 
> === Crash Log (linux-next: 7.4.0-rc5-next-20261204) ===
> 
> [   51.698403][ T9572] vqa_7a: set_features() failed (-12); wanted
> 0x0000612e4fdd49e9, left 0x0000612e4fdd09e9
> [   51.815100][ T9584] Oops: general protection fault, probably for
> non-canonical address 0xdffffc00000001ce: 0000 [#1] SMP KASAN NOPTI
> [   51.817331][ T9584] KASAN: null-ptr-deref in range
> [0x0000000000000e70-0x0000000000000e77]
> [   51.818862][ T9584] CPU: 3 UID: 0 PID: 9584 Comm: ip Not tainted
> 7.4.0-rc5-next-20261204 #1 PREEMPT(full)
> [   51.820625][ T9584] Hardware name: QEMU Standard PC (i440FX + PIIX,
> 1996), BIOS 1.15.0-1 04/01/2014
> [   51.822281][ T9584] RIP: 0010:__mutex_lock+0x124/0x1dd0
> [   51.824986][ T9584] RSP: 0018:ffa000001362ec20 EFLAGS: 00010202
> [   51.824986][ T9584] RAX: dffffc0000000000 RBX: 0000000000000000
> RCX: 0000000000000001
> [   51.824986][ T9584] RDX: 00000000000001ce RSI: 0000000000000000
> RDI: 0000000000000e70
> [   51.824986][ T9584] RBP: ffa000001362ed90 R08: ffffffff8904e16b
> R09: 0000000000000000
> [   51.824986][ T9584] R10: ffa000001362eda8 R11: 0000000000000000
> R12: 0000000000000000
> [   51.824986][ T9584] R13: dffffc0000000000 R14: ff1100002e6fa000
> R15: 0000000000000e18
> [   51.824986][ T9584] Call Trace:
> [   51.824986][ T9584]  <TASK>
> [   51.824986][ T9584]  napi_disable+0x3b/0x80
> [   51.824986][ T9584]  veth_napi_del_range+0xd0/0x8b0
> [   51.824986][ T9584]  veth_close+0x147/0x200
> [   51.824986][ T9584]  __dev_close_many+0x34b/0x720
> [   51.824986][ T9584]  __dev_change_flags+0x301/0x860
> [   51.824986][ T9584]  netif_change_flags+0x8e/0x170
> [   51.824986][ T9584]  do_setlink.constprop.0+0xac0/0x4060
> [   51.824986][ T9584]  </TASK>
> 
> === Minimal Reproducer ===
> 
> With CONFIG_FAILSLAB=y and CONFIG_FAULT_INJECTION_DEBUG_FS=y:
> 
> 1. Helper program (veth_gro_repro.c):
> 
> #include <errno.h>
> #include <fcntl.h>
> #include <linux/ethtool.h>
> #include <linux/sockios.h>
> #include <net/if.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/ioctl.h>
> #include <sys/socket.h>
> #include <unistd.h>
> 
> int main(int argc, char **argv)
> {
> struct ethtool_value val = { .cmd = ETHTOOL_SGRO, .data = 1 };
> struct ifreq ifr = {};
> int s, ffd, nth;
> char buf[32];
> 
> if (argc < 3)
> return 1;
> nth = atoi(argv[2]);
> 
> s = socket(AF_INET, SOCK_DGRAM, 0);
> if (s < 0)
> return 1;
> strncpy(ifr.ifr_name, argv[1], IFNAMSIZ - 1);
> ifr.ifr_data = (char *)&val;
> 
> ffd = open("/proc/self/fail-nth", O_WRONLY);
> if (ffd >= 0) {
> int n = snprintf(buf, sizeof(buf), "%d\n", nth);
> (void)write(ffd, buf, n);
> }
> ioctl(s, SIOCETHTOOL, &ifr);
> if (ffd >= 0) {
> (void)write(ffd, "0\n", 2);
> close(ffd);
> }
> close(s);
> return 0;
> }
> 
> 2. Steps to reproduce (100% deterministic):
> 
>    mount -t debugfs none /sys/kernel/debug 2>/dev/null || true
>    echo 0 > /sys/kernel/debug/failslab/ignore-gfp-wait
>    echo 0 > /sys/kernel/debug/failslab/cache-filter
> 
>    for nth in 5 6 7 8 9 10 11 12; do
>        ip link add "vqa_${nth}a" type veth peer name "vqa_${nth}b"
>        ip link set "vqa_${nth}a" up
>        ip link set "vqa_${nth}b" up
>        dmesg -C
>        ./veth_gro_repro "vqa_${nth}a" "$nth"
>        if dmesg | grep -q "set_features() failed"; then
>            # Triggers instant NULL-ptr-deref GPF on linux-next,
>            # or permanent rtnl_lock deadlock in napi_disable() on v7.4-rc6:
>            ip link set "vqa_${nth}a" down
>            break
>        fi
>        ip link del "vqa_${nth}a"
>    done
> 
> === Possible Fix ===
> 
> Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
> XDP"), XDP attachment/detachment no longer modifies NETIF_F_GRO in
> dev->features. Checking dev->features instead of dev->wanted_features
> in veth_gro_requested() (or renaming it to veth_gro_enabled()) ensures
> veth only tears down or assumes GRO NAPI when NETIF_F_GRO actually took
> effect (when the device is down, veth_set_features() returns 0 so
> __netdev_update_features() still updates dev->features before
> veth_open()):
> 
> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index XXXXXXX..XXXXXXX 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -1168,7 +1168,7 @@ static void veth_napi_del(struct net_device *dev)
> 
>   static bool veth_gro_requested(const struct net_device *dev)
>   {
> - return !!(dev->wanted_features & NETIF_F_GRO);
> + return !!(dev->features & NETIF_F_GRO);
>   }
> 
> Please let us know if you would like a formal patch submitted against
> net.git, or any additional testing/information.
It looks like this has been already reported by syzkaller:

https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GAE@google.com/

Please send the proposed patch formally.

Thanks,

Paolo
