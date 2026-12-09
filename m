Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796802809;
	b=ifu6Yi/zRFWxxe/vq5w54HXqmlfFALtmNbIaCHFFtYIOocJdwkHNWqdKd1Fh88BJV/pQ
	 /Ya+P8FqtBNhZTJZZG6BuFtbSnPAojyYkScV14dUYPX5JLEYmz4zuy5smWegp21+36sxM
	 X4hyx1eEY0VdG+PeA+n/0tewW78pbtLEVVTFopCLERvIUNwObtbOnHlBsjbR1C6xeXvOO
	 bZAimJTOmEN7SseysnbEyBljWxhzN3wCQo5hqs1jlpm5AGboZoHVPgdrz5QlyYqaQoJvd
	 lXehxmySRj2O1h28z6UOYx31o4SaWnXSGxZ64f6nFmVrI2WrSzxxyiCdDek5/szTadA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=u99nHIlAX+vlTpfJM3BUQWJfOnoYm2Zu6c9BTH7LGQs=;
	b=IsumfpT1xIJa/uWKOt6soVjvdMAoNktheOhTdN1Qj4aQen2KwXc3fCyLmURLUstf22hC
	 rVSrBrF/Z9SwiLVPlUXAIhcXRjVDAFugjZS6jFEwhqnuNOGyfdLMzmOUPhXO6ahMleWpV
	 d8wfqtrUoYvXGJjSTCPC1mRTIIvg2bkRQPmHi9fop9JjZwSJ4vRegz2aI7XoOKpGWZT2H
	 OnxS9hCYleWcdzaXWMcFLO2FOgRfuR7IanUQ3QDd4/iXuEdVs+PxI06kyTO5AoWz4PjvV
	 YVHfzQGnK/A2eSXz0pEnze58xU4HwNBCAI0i7mfrPgNHQLQRmhrF7JiA4Ssr0nC5Zgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDLZ8n2u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6686B606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6686B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDLZ8n2u
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4a76f63b243so1401874fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:53:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796802808; cv=none;
        d=google.com; s=arc-20260327;
        b=oe2sKXRDJdnmEGt8nvR9osiIbSBRs31big4PfLZP4kA0sKMg7+Tmip3q92s5WVwTgF
         VjniV5r0VC8a2iSATIrvCD61YSZHW5UrB4SZEz6Ovu4uy0vcyt82HPz/doXlooab/fma
         5R+bfqdLg4bWPj/3PmmDnOeP9yCXI/fnD9LM+a4QUihaRrJB+JUKSfPq+EEgi4YsYBRK
         ow4KdxEB6d1K5PDmqJqX9xBgakwRbTIG+YOtA7VQRfnsFT4NKGdw3iZVke+48O7SLigo
         OSb8xej63ogcnHjKyKTdFiz8z5J/D5C6Q+XJQRARlFSTvHRa/4uO2stj7tPX3E4IpVY1
         R5OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=u99nHIlAX+vlTpfJM3BUQWJfOnoYm2Zu6c9BTH7LGQs=;
        fh=FvgOBIpLfRiCkxy4goM3PVNjTKqPDMaApETzvpV1d1g=;
        b=QUEM7Byx9lEGybFkSdPbZ0321F0l2fCVB5w/PEyP9cHPLWnquDCcsIBTJRG/Evlbbe
         f3hOkKDTPUYl+A2VsZaf3WRWae+K0vvr1+4oK6qZkq/OV1PiN8Wh6SU8hPf+1/w2u+8Q
         +rUkuiMKVEkUsuGS2ORLCLr1kf8347P6uoYX/aKFX75wB72+er8aYuXRfqBx8TNXdcnc
         +/hHAMRg2e5KVziw+HgLgcj9qUz1SBldml5UAp8PMlHCKFFIBs9IZpbgT2nxtw+lHzag
         /aybaLBRdTtYC/9floQ92f7rtdMgwoVNq93PwFYuQmjdmf0L7PPBK1TtRVQ/uSLh+fEJ
         rGIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802808; x=1797407608; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u99nHIlAX+vlTpfJM3BUQWJfOnoYm2Zu6c9BTH7LGQs=;
        b=WDLZ8n2ulptSfEytxtvCboxsRDyFKyJymd/8cNriKinGwhSSkzCc1qMiqTylW136Ur
         4MRWVx3ZMZ630toHRhXCmkMo04r+bq0x5dpo/SJw/nsCm7XYUlHY/ZeiqaizNf6xdmkw
         AoI7BeQNfZEWKyrhViAyOx8j7PwyjnmVzQ1jcRMAzu3ozWSKRfuN9Khq0NmjRlTJq/Id
         2GZyiBB3KvoTpzbBJGj/y49ByVdiK8jXQN7V17fnELrpdZYF9ANe+peBxkAhG1iX3iJo
         e7jDoTjCUoIduU2tZhgr4IyX9q89ND5dsn7JYv0UFgt0Kw2aF9HDWDMDB4rfKKTmZN5F
         wmrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802808; x=1797407608;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u99nHIlAX+vlTpfJM3BUQWJfOnoYm2Zu6c9BTH7LGQs=;
        b=ceDH1MA3/G3FLB/PL+D5bFeljxPeK6NfXsKIAf4AXK/CdNSKziL+D3oAyMDOnsdWXv
         J18xl4HMojmBovIedMVM30UnCLv+mtUZ+7CZrtHfin5cR3PcZBpa5pK+v3utUFCGWLLZ
         +lJrt2B2U2mGGmNpf9BTFg33HbLdhNugMeJYskildDqHPgATI0j9h6MciU+KNYZooeZo
         kC3S00HGfEyJ1waPd9fI/mMUedKrjCxWH6IfV00MoKqbx1UQO27JPWX5AU2mwRfec/rs
         Ty/UlGpLJjxB4gmF/5K4O+4TWZ31zeJAyEM85+YyHqJKqwyWiZ8EQQGK8PS6VI2Ood7X
         M4SA==
X-Forwarded-Encrypted: i=1; AL+hErE4F/h+eiyk3IdUwG/chF0GkL/Xk8sw2hfr0erNJfHuiW2v0K34TKDTju1UbhLtNNy7qJOnZ1I+da3usu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pFoCQlG1vIaQA0LS+M+vIqEtNT4CGGFXLQtbopLSO5naQWStb
	5TgsiY5p0fRqXVSt8krzVUFHJUTkLkQ2SPrzGm33BAtIJD/Cc2jBQfmKe60x4DqBFvs2YjuErYF
	DT56IZukt5gmOEefmxZ/45Adp+5EYPw==
X-Gm-Gg: AZFdTZejMqERxiW7P5L/fZjXgoHMPaQayASwGRgU0jfJKS8aHEIZAtjD7+LoHmLaJEc
	8mmujJOt/c3cV2m/Mcnodwo1p57ruVOvzmzsmuPy9dYkB/6yzSGtYRN1gfsNSje2fzj23rv8TgB
	EnuyGxBpz1Nkaenw6nDpFSabeVnAvkhu9LyhSu12eaoJw6+vOZ9IMcMSSaX94u1QREfaNCHgFqg
	bg6vs+GhIedgWF5ALPgmsgw/Sn+z4KaGg+uNOlMb2bswnOlbXWaeoTZJR5qvj2pyMylGslg+kYX
	w9XlDDnPWZibM+YFHGAEGx0mU5acfV+3nWkCmSlOnqyZ8KgoBrOOIFNjoxdU0BpsExVgYG0ks8M
	++x+HeWlQTlsYD1nx9cpAyOP9lFGH55w+9fI=
X-Received: by 2002:a05:6808:1585:b0:4b8:4703:db97 with SMTP id
 5614622812f47-57f7af4007bmr3876522b6e.32.1796802808210; Tue, 08 Dec 2026
 23:53:28 -0800 (PST)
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
Date: Wed, 9 Dec 2026 15:53:17 +0800
X-Gm-Features: Aa3M54ooOANWCnF_BUZwJkmvh7j0qKchk9pp8UhzdCDo8LAyksATr1fPlYBPGz0
Message-ID: <CADCevRZeaYh4F-xVsagsPnkSPzne3vaZRsBZBVU-1krEhE002g@mail.gmail.com>
Subject: [BUG] net: veth: null-ptr-deref / rtnl_lock deadlock in
 napi_disable() after failed veth_set_features()
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, aisec@cuc.edu.cn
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
<Your Name>
