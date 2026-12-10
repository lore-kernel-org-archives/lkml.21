Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872924;
	b=E92K+1AiG+DSa55f/Xl+ow29/8KdZS8BFRVLoq7i+mwp3ItYrlo4cCPRCLbFODzR89ZG
	 bTK6T9LBXOzl3BXJYAALB8BsYvtsBIEUoQ3qmCQj1gYTFnBWyERurpAb+Cgj+qqqCqz1F
	 iOL/EhrubJSunbEp3TUkHnOj/LxoILCZExr/HYYa3nQ5xAh2MEA7RWx9+A0/NTJuCDCb8
	 BX3cZLFbd1sNyUt1/yRIvQTPkr9ConqJwyh1GsfLX2yFj5qh6D2JSfjx2PYMdV2IbzBje
	 DGRV5dJIhFeRBXjbHOGOnMfD/C/QPjHTaUsMHq4mkr3b7NE2uoopvxbjSf6EJh9ucVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=EPlOE1zQrJfApcWZ+lCpmIg8wLYjkz/t2+uQ0PMDy1E=;
	b=uAhF4CMyPe1PV1oEsXJIWOkv7v9w2bDJow2aYMwltCM5WsO3BYEOsO4k6SRsnzzpShDV
	 xBPvCy3+6NFEw2A1G9m+25rxB83GQxvtfuplBook6JOHhqmyVgSjpOLXg8qNrdLIZqEDo
	 8N2W0nk8UkM73vsefNbKt1IbK2l3DAv2T6XHodstLN66JeIgh9zF+icZFDPahMG1D+Yqm
	 lQ2g62YzxmV0s02IzS3pTx0CK4tjMG3pdeBFQ6gt0PbquLX4cBHypW45ZB7ZPo9uas5Wq
	 3axFN0G/YTNyZ8weoGJCLVNvYYLp8Vg/HAmbJ5kM4XWojOutJw57tL41y9+vP79DuPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvDAcTTi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CDB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvDAcTTi
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8451a619da7so141554a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:22:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796872923; cv=none;
        d=google.com; s=arc-20260327;
        b=gjssvehXSoehWadnxgRxgdbGkxAJVVja04bDYfEGfRowVqIsNloB2m8oZfG9beRfEx
         LPm0d8ZRmv9+j1BfOCJ+XKw7ZiB13DeFzG/QIHwiFfNC4C8FNAQWcIuyaLeO9Rmie2Db
         U2G5ZZ+VYL0dk47Vc4nLskkTInEdUoSRxXKFBYegykX+p32V8JWkVPXVaf4Aa5M55sz7
         RRViu+Vj+1wpCEU6KOY0hommctHeXykru5MV+Acvl2AeKyYgszAS4iRTv8mwly2qJpag
         cvNH955kXdtN7aNCl7ma6jIIX8eg9HP9V1SsbjuhucU73+C4HKtHjY0ZcMdyfVszwCTy
         JNbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=EPlOE1zQrJfApcWZ+lCpmIg8wLYjkz/t2+uQ0PMDy1E=;
        fh=NblNMpPnEY1XpJhy08RMJkWM+5XkLvH7/Jacm66zHuc=;
        b=kDOGSX8ydKrDEhkxGZ5cJ5bYEqh++xDiIorSeVXojA9qLM2xrT9a6dD+AUo5cADR1l
         mYAGHKvUfaFdu1oJ9EiclraJ7Rhcm9oIv4F71gUcOq0QTYg+4kKcMwDvkb4CPmgL8rlp
         EVtAWqYVfM1DNx0wmlWaPGdTrYEFyFqpxKsspy+2+zDVDSX+kKAsBzHCQYCQBI1J3l6T
         0Q4Xeq3J/tllIU2YV3DtePhiCyFYVi6wOjs7YbvkDu++KwMyeIUHQdNV4Qet2bD4OUsG
         yh5x5REAfWymhQtSp5aNX5amwJSIVCibFcMGZMHtNOF3vMa1KqfI2idMFrYdW6Nmz4sz
         RCmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872923; x=1797477723; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPlOE1zQrJfApcWZ+lCpmIg8wLYjkz/t2+uQ0PMDy1E=;
        b=vvDAcTTiOzpoUCyvSmTmPP/UdKR5UebEi91Ts4cfVxW5IYAAMY1w3awzouzpwm8zHU
         kQSGbjCITF1ZTU7WJ98tp+XWINRbMyon0eVRlw59Z4CdBdsZ1YZio47xN4dvLCrOcAqi
         W5yWa6M4DUve8fctXI4rEeae2T/0LK7ypUpEZrkbC/9UoqW0Msy+uwz6avGh2mmQACCy
         90+3Rh//aI18Ib6vPbPhtlit3zjl/nSJw4ixZW+2lZagXeNfqelNMr3oroNACrip/BPd
         J15A3Q9FKobgtkwrJVYgzGW1nNnnHodUZrprSPh0VgIkWJDZpQWeoxe62eZ026uLRAXw
         94rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872923; x=1797477723;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EPlOE1zQrJfApcWZ+lCpmIg8wLYjkz/t2+uQ0PMDy1E=;
        b=s5eUadDr+ET7TSa01eaWaMBmzmJXFfdHT9JXoiCdEUXDnV8Ai/3oo3rkhTSF+0sdVs
         cbX9LVkLKNkSnwEPW2gQvuXkjc12L2EmV0bDyEufgzvYPftpOiFa40Qhwgt2rpsl7wjt
         lDYTNALpRm6bIX8NL/aeXap4Ge2yvVFAsvkroO+NWuxtOm6iGIGhSJZoVENG4yGcNfW1
         fdYexRgOmi+r68tPoDhQxoDYaXd/rEsAL+qn9Tc5IfL81vEp9P6MG4tHPnTt55DutTYz
         PIASIWM028tN6jYn5PNrYSUPqbn3sRIJUbhhoXB2PR8lAmT6FMvs/DazaSm17NVbBrsD
         g8xQ==
X-Forwarded-Encrypted: i=1; AL+hErFvI9aiavJHP8+D4qyzG96w8h8WuJHcHwNwbbfq7BJ1kmYxADqsbanaw9ic1zVF/H0gItVM1X/C2JLKSvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgJwESF6qAGCG9FlLmbOHktpJkBSB7UGpqvHid6t41oS7uKW9t
	qHoEJyd2fTL5GR0A5UdtGskulmwjZXM1ctw3dGptvw1oMoI5WQq/kFwe9ce5CQ5nd4XtD9Qugam
	CwnfxoXE520WM+C60j7BZzFQLJs2gZg==
X-Gm-Gg: AZFdTZe7M+6CRo6E1HLTx3OeoGYzC3HDF9PFc2M1g6RsLPP4Lcra9ufagT5bcssuP1R
	aKbEA8MzoftpWlrK0ymxLUM8vekkfiuxnyc+0gqdsOZmCCbhAsd4v4FBx5UNqhOQ75Xpa/ZanmR
	Q+NdZdHzWatUONXDJj+ph8Ayj6yTeppPIWbgEWGf4hGo5sLSDqC0zk76pxpju7gp6O6GGgeJ8BU
	H1diLHOEiGRgpzb71/yGagGTmqom7iIOSSvvZObhNjaHxsjgoRs55z5GXf9mIJaZMV6uSQFdhHF
	6m516vG9j94sUwiuSbuPpsFcizF2qocqwmAIOnUDJ4ZnDqHpAEMl20wEV+3ixH/tEB+o3usn0MS
	F9IM8eVLCKePEbF2CtP7o+bUEZdwCfYbMxps+uyAPD85Yet0hBKEM9ipu
X-Received: by 2002:a05:6808:f06:b0:572:f1d1:d6c2 with SMTP id
 5614622812f47-57f93e2d763mr4761079b6e.18.1796872922602; Wed, 09 Dec 2026
 19:22:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Thu, 10 Dec 2026 11:21:44 +0800
X-Gm-Features: Aa3M54oA12lNqQiApdMmxgfCW4WAAxMtI1ha-1Plf5FgVc52p96kXkiaXtlX8yQ
Message-ID: <CADCevRbDr_WvspUkiwNUHOdumffa56w3iBuu8N0gKDDzfedytw@mail.gmail.com>
Subject: [BUG] net: veth: null-ptr-deref / rtnl_lock deadlock in
 napi_disable() after failed veth_set_features()
To: Peter Zijlstra <peterz@infradead.org>, netdev@vger.kernel.org
Cc: aisec@cuc.edu.cn, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi netdev maintainers,

While fuzzing linux-next (next-20261204, commit 29beb21c21ad), we found
a reproducible bug in drivers/net/veth.c where a failed GRO enable
(veth_set_features() returning -ENOMEM) leaves dev->wanted_features and
dev->features out of sync, causing a NULL pointer dereference GPF in
napi_disable() on linux-next and a permanent rtnl_lock deadlock on
mainline v7.4-rc6 when the interface is subsequently brought down.

=== Summary ===

1. On a fresh UP veth device (GRO initially off), enabling NETIF_F_GRO
   via SIOCETHTOOL (ETHTOOL_SGRO) calls:
     __netdev_update_features()
       -> veth_set_features()
         -> veth_napi_enable()
           -> veth_napi_enable_range()
             -> veth_create_page_pool()
               -> page_pool_create_percpu()

2. If page_pool_create_percpu() fails with -ENOMEM, veth_set_features()
   returns -ENOMEM. __netdev_update_features() logs:
     "set_features() failed (-12); wanted ..., left ..."
   and returns without updating dev->features. As a result:
     - (dev->features & NETIF_F_GRO)        == 0 (NAPI is NOT enabled)
     - (dev->wanted_features & NETIF_F_GRO) == 1 (stale wanted flag)

3. When the veth device is later closed (ip link set <dev> down or
   cleanup_net), veth_close() checks veth_gro_requested(dev):

     static bool veth_gro_requested(const struct net_device *dev)
     {
         return !!(dev->wanted_features & NETIF_F_GRO);
     }

   Because dev->wanted_features still has NETIF_F_GRO set, veth_close()
   erroneously calls veth_napi_del(dev) -> veth_napi_del_range() ->
   napi_disable(&rq->xdp_napi) on a NAPI instance that was never enabled:

   - On linux-next (next-20261204), netif_napi_add_config() is called
     after veth_create_page_pool(), so rq->xdp_napi.dev is still NULL.
     napi_disable() -> netdev_lock(NULL) immediately crashes with a
     KASAN null-ptr-deref GPF.
   - On mainline v7.4-rc6 (and on linux-next if GRO had previously been
     enabled and disabled once on that device), rq->xdp_napi.dev is
     non-NULL while NAPI_STATE_SCHED | NAPI_STATE_DISABLE remain set, so
     napi_disable() spins forever while holding rtnl_lock(), deadlocking
     the networking stack.

   Other callers of veth_gro_requested() (veth_enable_xdp(),
   veth_disable_xdp(), veth_disable_range_safe(),
   veth_enable_range_safe(), veth_set_xdp_features()) suffer from the
   same state mismatch after a failed veth_set_features().

=== Crash Log (linux-next: 7.4.0-rc5-next-20261204) ===

[   51.698403][ T9572] vqa_7a: set_features() failed (-12); wanted
0x0000612e4fdd49e9, left 0x0000612e4fdd09e9
[   51.815100][ T9584] Oops: general protection fault, probably for
non-canonical address 0xdffffc00000001ce: 0000 [#1] SMP KASAN NOPTI
[   51.817331][ T9584] KASAN: null-ptr-deref in range
[0x0000000000000e70-0x0000000000000e77]
[   51.818862][ T9584] CPU: 3 UID: 0 PID: 9584 Comm: ip Not tainted
7.4.0-rc5-next-20261204 #1 PREEMPT(full)
[   51.820625][ T9584] Hardware name: QEMU Standard PC (i440FX + PIIX,
1996), BIOS 1.15.0-1 04/01/2014
[   51.822281][ T9584] RIP: 0010:__mutex_lock+0x124/0x1dd0
[   51.824986][ T9584] RSP: 0018:ffa000001362ec20 EFLAGS: 00010202
[   51.824986][ T9584] RAX: dffffc0000000000 RBX: 0000000000000000
RCX: 0000000000000001
[   51.824986][ T9584] RDX: 00000000000001ce RSI: 0000000000000000
RDI: 0000000000000e70
[   51.824986][ T9584] RBP: ffa000001362ed90 R08: ffffffff8904e16b
R09: 0000000000000000
[   51.824986][ T9584] R10: ffa000001362eda8 R11: 0000000000000000
R12: 0000000000000000
[   51.824986][ T9584] R13: dffffc0000000000 R14: ff1100002e6fa000
R15: 0000000000000e18
[   51.824986][ T9584] Call Trace:
[   51.824986][ T9584]  <TASK>
[   51.824986][ T9584]  napi_disable+0x3b/0x80
[   51.824986][ T9584]  veth_napi_del_range+0xd0/0x8b0
[   51.824986][ T9584]  veth_close+0x147/0x200
[   51.824986][ T9584]  __dev_close_many+0x34b/0x720
[   51.824986][ T9584]  __dev_change_flags+0x301/0x860
[   51.824986][ T9584]  netif_change_flags+0x8e/0x170
[   51.824986][ T9584]  do_setlink.constprop.0+0xac0/0x4060
[   51.824986][ T9584]  </TASK>

=== Minimal Reproducer ===

With CONFIG_FAILSLAB=y and CONFIG_FAULT_INJECTION_DEBUG_FS=y:

1. Helper program (veth_gro_repro.c):

#include <errno.h>
#include <fcntl.h>
#include <linux/ethtool.h>
#include <linux/sockios.h>
#include <net/if.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

int main(int argc, char **argv)
{
struct ethtool_value val = { .cmd = ETHTOOL_SGRO, .data = 1 };
struct ifreq ifr = {};
int s, ffd, nth;
char buf[32];

if (argc < 3)
return 1;
nth = atoi(argv[2]);

s = socket(AF_INET, SOCK_DGRAM, 0);
if (s < 0)
return 1;
strncpy(ifr.ifr_name, argv[1], IFNAMSIZ - 1);
ifr.ifr_data = (char *)&val;

ffd = open("/proc/self/fail-nth", O_WRONLY);
if (ffd >= 0) {
int n = snprintf(buf, sizeof(buf), "%d\n", nth);
(void)write(ffd, buf, n);
}
ioctl(s, SIOCETHTOOL, &ifr);
if (ffd >= 0) {
(void)write(ffd, "0\n", 2);
close(ffd);
}
close(s);
return 0;
}

2. Steps to reproduce (100% deterministic):

  mount -t debugfs none /sys/kernel/debug 2>/dev/null || true
  echo 0 > /sys/kernel/debug/failslab/ignore-gfp-wait
  echo 0 > /sys/kernel/debug/failslab/cache-filter

  for nth in 5 6 7 8 9 10 11 12; do
      ip link add "vqa_${nth}a" type veth peer name "vqa_${nth}b"
      ip link set "vqa_${nth}a" up
      ip link set "vqa_${nth}b" up
      dmesg -C
      ./veth_gro_repro "vqa_${nth}a" "$nth"
      if dmesg | grep -q "set_features() failed"; then
          # Triggers instant NULL-ptr-deref GPF on linux-next,
          # or permanent rtnl_lock deadlock in napi_disable() on v7.4-rc6:
          ip link set "vqa_${nth}a" down
          break
      fi
      ip link del "vqa_${nth}a"
  done

=== Possible Fix ===

Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
XDP"), XDP attachment/detachment no longer modifies NETIF_F_GRO in
dev->features. Checking dev->features instead of dev->wanted_features
in veth_gro_requested() (or renaming it to veth_gro_enabled()) ensures
veth only tears down or assumes GRO NAPI when NETIF_F_GRO actually took
effect (when the device is down, veth_set_features() returns 0 so
__netdev_update_features() still updates dev->features before
veth_open()):

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index XXXXXXX..XXXXXXX 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1168,7 +1168,7 @@ static void veth_napi_del(struct net_device *dev)

 static bool veth_gro_requested(const struct net_device *dev)
 {
- return !!(dev->wanted_features & NETIF_F_GRO);
+ return !!(dev->features & NETIF_F_GRO);
 }

Please let us know if you would like a formal patch submitted against
net.git, or any additional testing/information.

Best regards,
Yuyan Dang
