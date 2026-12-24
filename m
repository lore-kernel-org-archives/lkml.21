Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798115815;
	b=c3/XORijlUfVTCQ/4dVDV4WdgJuSMjSzdVrWQOl8m0XrfaIOeO0kNAF00EnhEQ96aEc2
	 nvbZHH93vWC2bf/GNSd6h+GbPNGFN0HfwK/hpNOjRhtGkXD9G4GgfSDHan+nh2G8gUj8o
	 MbhYUv201SuSqHcOwHSfwnXBNcVixK66akmi+r33i8cAnv6O/AqrQwjY6wGUW9tHkOVJ2
	 G2oGk/3sBwP/mnpqGwKSqnby7AgLv6Pl79RafvULnpABx0w4kIwLkzeWt4iwp60bk0FWD
	 Nt2hIpYGPhS8xOmcImb1FtA5oNpfLtPjz0oer7itV1AugJOMelQFLNchPG/BQFgWpHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8iHultF5M+kcdAbHLk5BGJT1P8cAybRpeaF/M7DikdU=;
	b=3wxXZK2rk6uxqmIyFR9vR3wfVHKPNEACTtQb87hp9AXIG5mIGTv3P3P+wJly6LkGQGPQ
	 U/jvm8+izoM9at6zVDROTD00QeBvWFTHsxDWb3rYr7vYlad0wlIuzP61h64lUEeKaIauO
	 X+hoIJlCFEshke4r+FLpe/ddw816JRlxVKQ/1djvZ+mxGYtZamU/Df91v3Gaa2gxMBwic
	 PXlPEK8Bzddw/VV0hR7gtMZ2dcTLDD8uHFBxF8uGeki8urq2DETypaaRCQfukRLBUgyLN
	 gxYQWnHjsNwwg40T7AMPJoZLMLjKGwco733Fv8oMPP/I9oALxcwRSVo7Xzc12myN+qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOgXu4Q0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADF0606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOgXu4Q0
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5608e3fb9f5so32832701cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:36:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798115814; cv=none;
        d=google.com; s=arc-20260327;
        b=bu1/eH8l2A14cRaeUdQFcJibK53Ncv1y/tEAi0D9A+qxuT5icNkTyOmn4wXJwNMbDp
         N1uZHZP2eALyxxGNXsn9Z0GUBI5hRu7rYil4afPTdDKrwDFP4eciJQT6Msb40upLmQ7q
         ekjpEE2tw5lc9xSZtyElNDyOvxDLQHZCUPWG3EhydwpRB4DJSjNtOqvMAVl+lGt6gWTk
         gN+HHtMZHn8wG1C8/GAJlfR28hMO4Vu42efzIr6VJEpOEo72jO0IFnFHUQPUfGqQfwUI
         yCqZbtsI7oUUF5gCu2YAD+19WYGsK1F0gjGfr6biTpd9BRLCnAljrEnlnMNyzUwGf85V
         jQXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=8iHultF5M+kcdAbHLk5BGJT1P8cAybRpeaF/M7DikdU=;
        fh=Xfi5LtYpG/GwRdWbi6FVfOPBTm8E0GQIEsHv3M/wI5I=;
        b=pJ99bHeMo+nOHYuv30dOnLFS/lKSHKzOdxrso6qzLYKg8xb6Dx2cedURpvnCvwtMgs
         XO/Be1rL9pJL+3cSEFGtXwqqPs7vLDKXvxpVFRJT1KfpL1BL8C0ZUcE86Umr3kS1m9D3
         EoZWBKvUzJC8xChmlYc6DjA2KPY4HPni4Y6PYgMrKxNuoxtC4Ia5DqheDIkLq7WM22mN
         DvVkNBXYBhkn0ZX2WUHWefhBw9SJrI960oFW2JTLeCyfOhrGwTsxzxD3Ra4gq4trANIW
         TTc1L4IuOgAjOLrnXraqsuUAAj2sj7wCmnEIxVCURfy1vFy64TpJtWCKgC6xvBAlV8ID
         FYvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115814; x=1798720614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iHultF5M+kcdAbHLk5BGJT1P8cAybRpeaF/M7DikdU=;
        b=GOgXu4Q0DIm+3IlFXxegdcbRNbNxsET2occ7rX+3ZSyXyoQsGUWQq+OUVObOCCGAFQ
         GMwnW77r3liTcCDhOiPREDCb4oXexDTgXIUoTh3n4HSCsrO/1bVTNGM3ctxSL6PfJKmK
         MlQdU9b1kc11WFADAHtyHVAfqUfs5QbM3ovYvc5ecmJrf89ucE6sxh7J4+u+bE1Yqtof
         AEJzUJF2MFM23Xqtykm301UbvV9dfeTGoAflAB/bVGxqPqqYOET4AGBHn40Ix+tO2zQL
         ffTXOkF34TmtnRr3afvRX9LwBmcfpQHBDqTxk8RmrlgLcVJnXi8dsqUCZuAtIJFyqAuV
         4OOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115814; x=1798720614;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8iHultF5M+kcdAbHLk5BGJT1P8cAybRpeaF/M7DikdU=;
        b=dL8nnrwJ+NVD+seLJDNhlJ7i4ONNN2UfR2ClwWc2x1pT/UyMNOikqIYsxPOiZoffQy
         XGyia/7Blz2KM5D9nZQonEzNPPnXUemXuB8TCk5LUWM0tH6HwfMUzer7AStKH7/ua4/p
         wbNeu44R9BoG6NFE+FLAeLKvbW5f1OQuYgluwy2K/iWkIImyAG9+xJ4YUVfcaKFns1t2
         GMc+f+21lN426D/p84UZN59fRZi+vYTaNLltxfVGoswzCxFOj9J7Pmum3/Kpc0Z4PisW
         ROT9JL88O6+xCrOISJ/M6rTD8dHz3cLsGvPU7KICj6RbQTfuUOA0h6MEMqfANGUmpl2Q
         Keyw==
X-Forwarded-Encrypted: i=1; AL+hErGsYQPe4xoKbmyFpjvi6z0wcLo+YJWsj/VMrfcb7CXqSno+I1NDB+SwhbiEv0pNcnWJeXmz/Tb55UIwqk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBTraax3gEc4f8SWRZgSES4Nr5X0TAR9/K6Qggs0ZJer43HvAG
	illG4TvpMd1OSVlSNw/c8uDWSH+WGND3b3ZytGrXRYerO8kLR40ateHI19/JYu+sGap2d5sElLS
	5g1oOA88K3i2onBsVzN8rKgxCT1gzLHg=
X-Gm-Gg: AZFdTZdR1flD7dYZPoXEdPJLr95hyGYDmA+rydDALxukcesDpf1Pwph1tAcgBZx8M2I
	YOAgHuTInQEDov4+GPEWyDtI6rWxnkeZdix/9uulIBS5TkE7N0/oavO7xCtYZdJ5yC96DjhHOvn
	BCA9fu1ZemqTLQWlCnHxBA5ClL3mQ8zit/3IK03oZUSscHni7qaaB7qQJLz79nCFUIKdKNCAe03
	II3WxKZbPHe77CYWyQcoaJsuCuTjDtFTVT9ayEieURbFcWI5fELn+gb5J0oZzwk7lvthplajLg6
	wfVCjqMhD2SAYFJ0txF3YU3UnAOJffVEliVA+Lctx4b4eDAJs9HA+uBd3YwH6YUvf0SIgCfAFjy
	oXH5Dg+E4TFL+TsVf/ZR02WTw2N47fToOSAMvEMczd/oXVeK4ItQ72zQAWYOfFCnkcRaiQqnhdn
	RxOsk=
X-Received: by 2002:a05:622a:a884:b0:560:8195:65f with SMTP id
 d75a77b69052e-5608f4881cfmr188310241cf.64.1798115813586; Thu, 24 Dec 2026
 04:36:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0JzQsNGA0Log0J/QtdGC0YPRhdC+0LI=?= <midimaxicraft@gmail.com>
Date: Thu, 24 Dec 2026 17:36:41 +0500
X-Gm-Features: Aa3M54rjm_bl-rcEr1TsatVpPOlnOXIelNxDDFwdKZzxxHyeK6OOYSvBW4RUT3g
Message-ID: <CAKRcyWBDs_CZpUUGNzCEuLv4GKQ+k-Bv0CLLuQYK-jMLb=0d4A@mail.gmail.com>
Subject: [BUG] wifi: rtw88: RTL8822CE initialization holds RTNL mutex for over
 one second
To: pkshih@realtek.com, linux-wireless@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I would like to report a performance issue involving prolonged global
RTNL mutex contention during RTL8822CE hardware initialization with
the rtw88 driver.

The issue was discovered while investigating a boot-time performance
regression after migrating from NetworkManager with the iwd backend to
standalone iwd.

## 1. Environment

Hardware:

- Laptop: MSI GE70 2QE
- CPU: Intel Core i7-4720HQ
- Architecture: x86_64
- Wireless adapter: Realtek RTL8822CE 802.11ac PCIe
- PCI device ID: 10ec:c822
- PCI subsystem ID: 10ec:c822
- PCI address: 0000:05:00.0
- Kernel driver: rtw88_8822ce
- Firmware version: 9.9.15

Software:

- Distribution: CachyOS (Arch Linux based)
- Kernel: 7.4.0-1-cachyos-bore-lto
- Kernel configuration: SMP PREEMPT_DYNAMIC
- Kernel taint: 4097 (P, O)
- iwd: 3.12-2.1
- OpenSSH: 10.6p2-1.1
- glibc: 2.44+r95+ga19add984c22-2
- systemd: 263-1
- linux-firmware-realtek: 1:20261124-1

The issue was initially investigated on kernel
7.3.9-1-cachyos-bore-lto and remained reproducible after updating to
7.4.0-1-cachyos-bore-lto.

Reproduction on an unmodified upstream kernel has not yet been
verified. I am reporting the observed RTNL contention rather than
claiming a regression between upstream kernel versions.

## 2. Problem description

After migrating from NetworkManager with the iwd backend to standalone
iwd, I noticed that sshd.service startup time increased from
approximately 20 ms to 1.0=E2=80=931.1 seconds.

Further investigation using strace and bpftrace revealed that OpenSSH
was blocked on the global rtnl_mutex while the rtw88 driver was
initializing the wireless adapter.

A systemd-udevd worker was also blocked on the same mutex.

The delay occurs before wireless association and DHCP completion.
OpenSSH is not waiting for network connectivity, DNS resolution, SSH
host key generation, or initial CRNG initialization.

The observed delay is caused by contention on rtnl_mutex during
wireless interface activation.

## 3. Expected behaviour

Wireless hardware initialization should avoid unnecessarily delaying
unrelated networking operations.

Where possible, lengthy hardware initialization operations should not
require holding a global networking mutex for their entire duration.

## 4. Actual behaviour

During wireless interface activation, the iwd process enters the
kernel through rtnetlink and holds rtnl_mutex for approximately one
second while executing the rtw88 hardware initialization path.

Other processes requiring RTNL remain blocked until hardware
initialization completes.

In the observed case, this significantly delays OpenSSH startup and
also blocks a udev worker.

## 5. Steps to reproduce

1. Use a system equipped with an RTL8822CE wireless adapter and the
rtw88 driver.
2. Configure standalone iwd to automatically connect to a saved
wireless network during boot.
3. Enable sshd.service with the default wildcard listen address configurati=
on.
4. Reboot.
5. Inspect sshd.service startup time using systemd-analyze blame.
6. If necessary, trace RTNL contention during wireless interface activation=
.

The initial iwd configuration was:

    [General]
    EnableNetworkConfiguration=3Dtrue
    AddressRandomization=3Ddisabled

    [Network]
    NameResolvingService=3Dsystemd

    [Scan]
    DisableRoamingScan=3Dtrue

    [DriverQuirks]
    PowerSaveDisable=3D*

The delay was consistently observed across multiple boots on my system.

## 6. Startup measurements

OpenSSH startup times:

NetworkManager with iwd backend:

    Boot 1: 27.405 ms
    Boot 2: 19.022 ms
    Boot 3: 18.945 ms

Standalone iwd:

    Boot 1: 1117.308 ms
    Boot 2: 1050.752 ms

Restarting OpenSSH after boot:

    Approximately 15=E2=80=9319 ms

With the DefaultInterface quirk enabled:

    Approximately 1023 ms

With explicit IPv4 and IPv6 listen addresses:

    36 ms

The change in network management configuration appears to expose RTNL
contention by changing the relative timing of wireless interface
initialization and OpenSSH startup.

I have not performed equivalent RTNL ownership tracing under the
previous NetworkManager configuration.

## 7. System call tracing

A strace capture of OpenSSH during boot identified the following slow
system call:

    socket(AF_NETLINK, SOCK_RAW|SOCK_CLOEXEC,
           NETLINK_ROUTE) =3D 6

    sendto(6, ..., 20, 0,
           {sa_family=3DAF_NETLINK, nl_pid=3D0,
            nl_groups=3D00000000}, 12)
           =3D 20 <0.949301>

The NETLINK_ROUTE sendto() call took 949.301 ms.

Subsequent recvmsg() calls and IPv4/IPv6 socket binding completed
without comparable delays.

This localized the startup delay to the Netlink request rather than
TCP socket creation or binding.

## 8. Lock contention tracing

Using the lock:contention_begin and lock:contention_end tracepoints, I
obtained the following measurements:

    LOCK WAIT comm=3D(udev-worker) pid=3D542
    duration_ns=3D999785351 ret=3D0

    LOCK WAIT comm=3Dsshd pid=3D830
    duration_ns=3D999796742 ret=3D0

    SSHD NETLINK duration_ns=3D1018030896

Both processes were waiting on the same mutex address:

    0xffffffff964191b8

The address was verified against /proc/kallsyms during the same boot:

    ffffffff964191b8 b rtnl_mutex

The OpenSSH kernel stack while blocked was:

    __schedule
    schedule
    schedule_preempt_disabled
    __mutex_lock
    rtnl_dumpit
    netlink_dump
    __netlink_dump_start
    rtnetlink_rcv_msg
    netlink_rcv_skb
    netlink_unicast
    netlink_sendmsg
    __sys_sendto
    __x64_sys_sendto
    do_syscall_64
    entry_SYSCALL_64_after_hwframe

The udev worker was blocked through:

    __mutex_lock
    dev_ethtool
    dev_ioctl
    sock_do_ioctl
    sock_ioctl
    __x64_sys_ioctl
    do_syscall_64
    entry_SYSCALL_64_after_hwframe

## 9. RTNL ownership tracing

A subsequent targeted bpftrace capture traced mutex_lock() and
mutex_unlock(), filtered by the address of rtnl_mutex, together with
selected rtw88 and mac80211 functions.

The following events were recorded:

    RTNL ACQUIRED comm=3Diwd tid=3D799
    timestamp_ns=3D7917487206

    DRIVER ENTER kprobe:ieee80211_open
    timestamp_ns=3D7917496904

    DRIVER ENTER kprobe:rtw_ops_start
    timestamp_ns=3D7917503638

    DRIVER ENTER kprobe:rtw_core_start
    timestamp_ns=3D7917506133

    DRIVER ENTER kprobe:rtw_power_on
    timestamp_ns=3D7917509456

    DRIVER RETURN kretprobe:rtw_power_on
    timestamp_ns=3D8942692229

    DRIVER RETURN kretprobe:rtw_core_start
    timestamp_ns=3D8942705893

    DRIVER RETURN kretprobe:rtw_ops_start
    timestamp_ns=3D8942707616

    DRIVER RETURN kretprobe:ieee80211_open
    timestamp_ns=3D8944281947

    RTNL RELEASED comm=3Diwd tid=3D799
    duration_ns=3D1026852319
    timestamp_ns=3D8944339353

    RTNL ACQUIRED comm=3D(udev-worker) tid=3D532
    timestamp_ns=3D8944373600

    RTNL ACQUIRED comm=3Dsshd tid=3D826
    timestamp_ns=3D8944393888

The measured RTNL hold time was 1026.852 ms.

Approximately 1025.183 ms, or 99.84% of the measured hold time, was
spent inside rtw_power_on().

OpenSSH acquired RTNL approximately 54.5 microseconds after iwd released it=
.

Measured function durations:

    ieee80211_open():       1026.785 ms
    ieee80211_do_open():    1026.779 ms
    rtw_ops_start():        1025.204 ms
    rtw_core_start():       1025.200 ms
    rtw_power_on():         1025.183 ms
    rtw_mac_power_on():        0.976 ms
    rtw_mac_power_switch():    0.902 ms
    rtw_pci_start():           0.011 ms

These durations are inclusive and should not be added together.

## 10. Hardware initialization call stacks

The interface activation path observed while RTNL was held was:

    rtnl_setlink
    do_setlink
    netif_change_flags
    __dev_change_flags
    __dev_open
    ieee80211_open
    ieee80211_do_open
    drv_start
    rtw_ops_start
    rtw_core_start
    rtw_power_on
    rtw8822c_phy_set_param

Multiple blocking events were observed during PHY configuration.

Representative stack:

    __schedule
    schedule
    schedule_timeout
    msleep
    rtw_parse_tbl_phy_cond
    rtw_phy_load_tables
    rtw8822c_phy_set_param
    rtw_power_on
    rtw_core_start
    rtw_ops_start
    drv_start
    ieee80211_do_open
    ieee80211_open
    __dev_open
    __dev_change_flags
    netif_change_flags
    do_setlink
    rtnl_setlink

Additional blocking events were observed through:

    schedule_hrtimeout_range_clock
    usleep_range_state
    rtw_parse_tbl_phy_cond
    rtw_phy_load_tables
    rtw8822c_phy_set_param
    rtw_power_on

and:

    schedule_hrtimeout_range_clock
    usleep_range_state
    rtw_read8_physical_efuse
    rtw8822c_phy_set_param
    rtw_power_on

The trace also contained an approximately 817 ms interval between the
last observed blocking event in rtw_parse_tbl_phy_cond() and the first
observed blocking event in rtw_read8_physical_efuse().

The current tracing data does not establish which operations account
for that entire interval. Therefore, I cannot attribute the full
initialization delay exclusively to msleep() or usleep_range().

## 11. Additional tests

I tested the following iwd driver quirk:

    [DriverQuirks]
    DefaultInterface=3Drtw*
    PowerSaveDisable=3D*

The iwd journal confirmed that the configuration was applied:

    Driver Flags: DefaultInterface PowerSaveDisable
    Wiphy phy0 will only use the default interface

However, the OpenSSH startup delay remained approximately 1023 ms.

This indicates that avoiding wireless interface recreation is
insufficient to eliminate the observed delay.

## 12. Workaround

Explicitly configuring both wildcard listen addresses in OpenSSH:

    ListenAddress 0.0.0.0
    ListenAddress ::

reduced sshd.service startup time from 1023 ms to 36 ms.

Both IPv4 and IPv6 listeners remained functional.

The total userspace boot time decreased from 3.985 seconds to 3.368
seconds, and OpenSSH was no longer on the systemd critical path.

This workaround addresses the observed OpenSSH startup delay without
modifying the kernel or systemd service dependencies.

However, it does not address the underlying RTNL contention during
wireless hardware initialization.

## 13. Questions

Is the approximately one-second execution time of rtw_power_on()
expected for RTL8822CE hardware?

Are there known opportunities to optimize the PHY initialization path
without violating hardware timing requirements?

Is it possible to reduce the duration for which the global RTNL mutex
is held during this hardware initialization?

Could this interface activation path benefit from the ongoing work to
reduce RTNL usage in the networking and wireless subsystems?

I understand that some delays may be required by the hardware. I am
not suggesting that these delays should be removed without validation.

My primary concern is that unrelated networking operations are blocked
for approximately one second while hardware initialization is
performed under the global RTNL mutex.

I can provide the complete strace and bpftrace captures, tracing
scripts, additional system information, and perform further testing if
needed.

I would also be willing to test proposed patches on this hardware.

Thank you for your time and for maintaining the driver.

Best regards,
Mark
