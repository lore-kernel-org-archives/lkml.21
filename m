Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200983;
	b=kMB0+zmz87X3aW0Z3BK4TybKrdKONz51hdSx0BmhZ8DYs2VxV47cNL4AIyp9I6a06CKs
	 gkfvF5DUD9BCoOqxG3FDWLZPctMiuxvf9Axwaroc3c1VaBEZkYBbmY9rz7fZtxGr9dh/N
	 GX5V08JvxZqhf6WRelVhgoYPN3VyTZc6F8cqTMOjj5OuoB2/Z+F/XcK4gaC7uwboupfK+
	 epFl9oH5l8wMgPIvRyYLsgWV25tdZyJUOG8nUFqCtFniR94+HcHX2F9pRdhxJaG5/RVyr
	 oI8qNioaxJRe59cz3YUmLgGkY0N5KdXTLFWYfV2ISM7lugCMc5CqcvZiEmJE0E9LG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=Zh/tRz0opnPj+6tUYUA8AA395PKkbNeTsf3PW44MJVE=;
	b=3OhghMH34dDqIp6DnWA1Ne10KacA6VRuPgfPw/JvLKlAC75ZyT6Gndft8TSyupP5WjQl
	 ukSbS9MbX8i4lSjjseWA3W3EQUHUcM/1XQyetWLgRHd0VioRCqNYHirvnGSPZV2b2wxmM
	 z5YApsigQKkiGBtjTbhsEIxB188pWWKvHusMrFOCbC/oSh2C0bp5rPs1FQRRvieACRjjc
	 sn+07VDQM5jL1PK/oqF3ndaznYG26jPuRraQw3ZzRL6mnvbwO13j3IOKV+McQiNwFkXjH
	 HcS4RW3/4zByMl0moP+2FkwC/sNqYJtmIl4jPQ5evWG7qMPuSowIu+rGX6dwroYqECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=QLCxsjX0;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075EE606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=QLCxsjX0
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1745931a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797200980; x=1797805780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zh/tRz0opnPj+6tUYUA8AA395PKkbNeTsf3PW44MJVE=;
        b=QLCxsjX0RbXjEN45r4ZQeXJIw1lUb188/cI+omjM81j0AT0qwOsXGCqLYPdaZCvdyl
         WJCY1qSgyXLv6U9TvBrdqZUqKZ+akqaa5c3cmxTy74ClGJbEuS5d/gs6PX5U+4AiYQh3
         FyK/j/bOALROsqmwPhr90+11rv9rCnDHwt+jY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200980; x=1797805780;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zh/tRz0opnPj+6tUYUA8AA395PKkbNeTsf3PW44MJVE=;
        b=D8Gk2Hi5g+q8JnNNFuwM3kOvweVDuGIW+hEUMkwQew//hencFH7f9oorvj2ohmgDza
         482K6FomVLy54ZWag7ZjHImxlweQw18Zc4gtmkxyig9mv0Lu9/1jkHXHpM3ayEh+sYl7
         HeiMkJSvJw3dCvVm8XsvatxJWOrGp6uuerSX31BUzl+4PYmdwvvMho/VkX8qStifoLVv
         O2o+fnzkk6E2VO/pqpCa64JnODzCVp/r/VmDiotEIorfnPEdp/grjU6e/dj/6Xbd/MTu
         8jgcKhfhUKQnufHHo3UC7b6ZGIpCvxK6ss8c5BFWGkf4j4DZIzz1Mpwav3YXCvMepGZp
         chcQ==
X-Gm-Message-State: AB4q+uGGeNhiiZbghJ1FibpyZUcRW/dxY9mZOw7AhzaSR+SdnVG5UMBN
	XumJzvt2XE0xd0oMAZjk/E3+cIYUTmVhorz7Hixi+XOb4aX/2/JEjlG00hY/nHetS2OBx5ynk69
	dMpi7LeI=
X-Gm-Gg: AZFdTZdtK954q8id60DOhWUNFvGjmKQoGYUnD47YdYnfNNPEVTUcQgR8R4ENlCgm1ju
	cgkfbOjmHEKGegUbBY9abTMu1smx3NMQZLHljDkKnxIedlLiGtJwDKQ8C+0zt0OR3E7tAdcp7o1
	vW7n29lswLM9gqdW9GucmTlE3m+lIRMu8hpBfwcn0SWYxObj+8KKHCvGcut3XOrSnGs+Mtc8rOr
	wkUYBZfOen3DGlT6g6FzX+AgWogUrPEi+HwxBevmm/1PP1SKpVe+YH9+0LMlm70RdYGw+Toot3Z
	j8GKLux2Fhh50YtUq6nzZO/9j9qTPknU4MVzEja4/zcZj+Zv6Mg3Iq9Jrd52dNzeHeh8HwukNtz
	4TeI522LYjfVDnr61AWvTjb8C28xpfxmnU/6suTCo3qDa9QJorxHf8c5IVYT418qnQvGTQGY7cW
	ld6mK2E+xKPs8SryOFYgyPfrA0elPyP0GjVoasqxVmvos8cqizUTT0zPRI0tgYduFAYSbYVmjue
	QBdSUMeBTau6Jfp1cimWf3mlpevwEDN0YaDYCE05qIUPoNW8bwkifs/knMlh9J0sWzrFtjvD861
	bW82FAZ78m7qsbgw0nKnizyjKt8a1e/9soGeYWS11DAnWpQ41RVbY1H2Pd65uF88+hCj/VLUx/v
	QcvepCoUkhXL/X8dOPPjEGoU6
X-Received: by 2002:a05:6402:548a:b0:6b8:7dd3:b587 with SMTP id 4fb4d7f45d1cf-6c36c478a53mr2316476a12.19.1797200979752;
        Sun, 13 Dec 2026 14:29:39 -0800 (PST)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com. [209.85.208.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0fdfcsm1373023a12.23.2026.12.13.14.29.39
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:29:39 -0800 (PST)
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so3480559a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:29:39 -0800 (PST)
X-Received: by 2002:a05:6402:e99:b0:6b4:583b:daf5 with SMTP id
 4fb4d7f45d1cf-6c36d5eb4f0mr2624338a12.43.1797200978413; Sun, 13 Dec 2026
 14:29:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sun, 13 Dec 2026 14:29:21 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg+YoaaypJr9FubZPmc2mfMyXKQ3jd1hxu28ZQsH9M5QA@mail.gmail.com>
X-Gm-Features: Aa3M54oJybTHSrIyfI4fDd0ROlgX_0CTaTlklcFAUrrMHfVv53s_86wmRsXaBfs
Message-ID: <CAHk-=wg+YoaaypJr9FubZPmc2mfMyXKQ3jd1hxu28ZQsH9M5QA@mail.gmail.com>
Subject: Linux 7.4-rc7
To: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

So there's nothing particularly surprising here. And that obviously
includes the "it's not surprising at all that it's a big rc7".

There's various small random fixes everywhere, and I suspect that the
vast majority of them were for things that were pointed out by various
AI tooling. Not like I tried to do the stats, so take that with a
grain of salt, but I don't think I'm stating anything controversial
here. Lots of random small edge cases, often in setup/teardown
ordering etc.

Full shortlog appended, but it's mostly drivers, with some filesystems
(smb and fuse, but small noise elsewhere too), and some core kernel
and networking. With the usual selftest and documentation updates.

So we're still on track, and I'd once again like to point out the
obvious: the holiday season is approaching, and everybody should get
their ducks in a row *before* the holiday season starts, and just take
the season off. If you don't have stuff ready for when the merge
window opens up, just admit it, and then let it go.

If it didn't happen before the holidays, it sure as hell shouldn't
happen *during* the holidays.

In fact, just ignore that LLM noise for the season - just delete it.
No need to feel guilty about ignoring it.  The machines will happily
repeat it endlessly later anyway, you're not missing anything
important.

[ And for all my US peeps - the holidays is not "two days around
Christmas day". It's two _weeks_, for chrissake! Take some lessons
from Europeans for a change. "August" does not exist in the work
calendar, and nobody should get anything done late December and the
first few days of January ]

              Linus

---

Aaradhana Sahu (2):
      wifi: mac80211: Handle AP_VLAN in station link changes
      wifi: mac80211: fix MLO sband lookup in sta_set_rate_info_tx()

Aaron Conole (1):
      MAINTAINERS: Update Eelco Chaudron's and Aaron Conole's email address=
es.

Adriana Kobylak (1):
      tools/bootconfig: Makefile: Create destination directory

Aibing Chen (1):
      Input: ili210x - widen the firmware address types

Aleksei Berezin (1):
      usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650P=
I

Alex Kononov (1):
      usb: xhci: Demote isoch buffer overrun message to debug level

Alexander Egorenkov (3):
      s390/sclp: Bail out on invalid GDS entry
      s390/sclp_tty: Bail out on invalid GDS entry
      s390/sclp_ocf: Fix calculation GDS values length

Alice Ryhl (8):
      rust_binder: report EINVAL for unknown handles
      rust_binder: treat ESRCH as BR_DEAD_REPLY instead of BR_FAILED_REPLY
      rust_binder: validate handle in get_node_info_from_ref()
      rust_binder: read u64 pointer in BC_FREE_BUFFER
      rust_binder: clamp write_read buffer sizes to usize::MAX
      rust_binder: reject transaction sizes exceeding usize::MAX
      rust_binder: align scatter-gather buffers to u64
      rust_binder: use u64 for node and handle reference counts

Amaan Cheval (2):
      gve: do not verify the XDP configuration on program or pool removal
      xsk: initialize the struct netdev_bpf passed to ndo_bpf

Amir Goldstein (1):
      fuse: refuse kernel-internal files as passthrough backing files

Amir Hosseini (1):
      tcp: avoid table_perturb overflow on single node hosts

Amirreza Zarrabi (1):
      tee: optee: allocate a bitmap for all valid notification keys

Anandu Krishnan E (3):
      misc: fastrpc: remove dead context drain in fastrpc_user_free()
      misc: fastrpc: drop the DSP-response reference on channel removal
      misc: fastrpc: fix context leak and hang on signal-interrupted invoke

Andrea Mayer (2):
      ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()
      ipv6: rpl: unclone the skb before modifying the packet

Andrea Parri (1):
      tracepoint: Defer static call switching for faultable tracepoints

Andrey Starostin (1):
      ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23

Andr=C3=A9 Draszik (1):
      power: supply: core: fix use-after-free of supplier names

Andy Taylor (1):
      Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)

Anh Nguyen Hoang (1):
      devlink: fix bus name copy size in notify filter set

Antoine Tenart (1):
      tracing/probes: Fix race between probe execution and event file remov=
al

Antoni Marzec (1):
      Input: xpad - add 8BitDo Ultimate 3-mode PID 201b

Ard Biesheuvel (1):
      kallsyms: Omit unnamed local symbols from System.map and kallsyms

Armin Wolf (1):
      drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI

Artem Shimko (2):
      watchdog: dw_wdt: use devm_reset_control_get_optional_shared_deassert=
ed
      watchdog: dw_wdt: manage reset line during system suspend/resume

Artur Kowalski (1):
      soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs fil=
e

Avi Weiss (1):
      uprobes: avoid postponing return-probe SRCU lease expiration

Bart Van Assche (2):
      locking/rwlock: Pass rwlock to __acquire*() and __release*()
      locking/rwlock: Report lock acquisition in non-debug do_raw_*_trylock=
()

Benjamin Kelenyi (1):
      arm64: dts: qcom: agatti: Make the ADSP remote heap no-map

Beomseok Kim (1):
      drm/nouveau: Clear fence channel in no-signaling path

Bharat Dev Burman (1):
      ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming 15 dk-2xxx

Bin Luo (1):
      tracing: Sync and disable fsnotify_work before removing trace instanc=
e

Binye Qi (weearc) (3):
      ASoC: amd: Add ACP ACPI flag override for MECHREVO WUJIE
      ASoC: amd: Add ES9356 SoundWire support for ACP70
      ASoC: es9356: Fix jack detection on MECHREVO WUJIE

Bj=C3=B6rn T=C3=B6pel (2):
      MAINTAINERS: Add Bj=C3=B6rn T=C3=B6pel as an AF_XDP reviewer
      bnxt_en: Acknowledge the NQ before completing NAPI

Bobby Eshleman (2):
      MAINTAINERS: add Bobby Eshleman as vsock co-maintainer
      vsock: only undo SS_CONNECTING when connect() fails

Bram van den Heuvel (1):
      USB: quirks: add NO_LPM for Kingston DataTraveler Duo

Changyul Lee (2):
      slimbus: messaging: hold lock until transaction is completed
      drm/amdkfd: lock event_mutex while counting events for CRIU

Chen Yu (1):
      sched/fair: Expand SIS_UTIL scan depth for small LLC system

Chien Kun Niu (1):
      xhci: Give back URB under lock in xhci_urb_dequeue()

Chris Bannister (2):
      rtnetlink: look the device up under RTNL in full rtnl_getlink() reque=
sts
      rtnetlink: queue the rtnl_getlink() reply before releasing RTNL

Chris Mason (5):
      mptcp: reclaim forward memory after coalescing skbs
      mptcp: don't charge a shared page twice at accept()
      mptcp: don't charge the backlog twice at accept()
      fprobe: Use unique IDs to tell fprobes apart
      fprobe: Remove asm/fprobe.h

Chris Sutherland (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 17IWC11

Christian Brauner (2):
      fuse: make readdir requests big enough for the largest dirent
      selftests/fuse: test listing directories with long names

Christian G=C3=B6ttsche (5):
      selinux: zero-initialize permission name array in masked av dump
      selinux: restore the context string on -ESTALE retry
      selinux: prevent stale AVC insertions after policy changes
      selinux: keep pending boolean values across policy loads
      selinux: do not cache permissive grants after enabling enforcing mode

Christian K=C3=B6nig (1):
      drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4

Christian Loehle (1):
      power: supply: max77759: initialize registration, configurations

Chuyi Zhou (1):
      sched/fair: Use the task's cfs_rq for PELT on delayed wakeup

Claudio Forain (1):
      drm/amd/display: Disallow idle on cursor update during ISM hysteresis

Cosmin Tanislav (3):
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on=
 T2H
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on=
 G3E
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on=
 G3L

Cryolitia PukNgae (3):
      hwmon: (gpd-fan) Allow forcing the Duo board quirk
      Documentation: hwmon: (gpd-fan) Update Duo and Win 5 documentation
      Input: atkbd - skip deactivate for all HONOR laptops

Cunhao Lu (1):
      usb: core: hcd: Skip PHY rollback on failed autoresume

Curtis McBurney (1):
      net: keep txq->trans_start on repeated netif_tx_stop_queue()

Daniel Machon (1):
      net: sparx5/lan969x: don't report host FDB entries to the bridge

Daniel Palmer (1):
      Input: amimouse - fix the buttons

Daniel Quolke (1):
      USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver

Daniel Wade (1):
      scsi: target: iscsi: Queue login_work under sk_callback_lock

Daniele Ceraolo Spurio (2):
      drm/i915/pxp: access the component data under lock when sending
IO messages
      drm/i915/pxp: access the component data under lock when sending
stream messages

Danny Zimmer (1):
      USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad

Dario Binacchi (1):
      drm/stm: ltdc: create blend mode property

David Carlier (1):
      tracing: Do not cache the event across trace_pipe splice calls

David Hildenbrand (Arm) (1):
      mm/rmap: avoid reusing batched TLB flush generations

David Pieters (1):
      USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall

David Westen (1):
      net: wwan: iosm: return the callback result of synchronous tasks

Derin Eryilmaz (1):
      ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X 16-bg0xxx

Diangang Li (1):
      io_uring/dma-buf: release the I/O context before the target file

Dickson Wu (1):
      tls: avoid recursion in tls_rx_rec_wait()

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth(=
)

Dmitry Torokhov (6):
      gpio: arizona: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow
      gpio: tps65910: Fix firmware node reference count underflow
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: wm831x: Fix firmware node reference count underflow
      gpio: cros-ec: Fix firmware node reference count underflow

Dragos Tatulea (1):
      net/mlx5: Fix RoCE steering use-after-free on eswitch mode change

Drif Abdelmalek Mohamed Said (1):
      lsm: don't call d_path() when current->fs is NULL

Eason (1):
      Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026

Eduard Zateev (1):
      wifi: mac80211: use owner vif for AP VLAN station TXQs

Eduardo Mucelli Rezende Oliveira (3):
      tools/bootconfig: Preserve arrays starting with an empty value
      tools/bootconfig: Reject extra positional operands
      Documentation: bootconfig: Document the current config limits

Ekansh Gupta (1):
      arm64: dts: qcom: glymur: Fix fastrpc compute-cb reg values for cdsp

Elkin Cruz (1):
      wifi: nxpwifi: fix UAF after skb_realloc_headroom() in bridged RX

Eric Biggers (2):
      crypto: aes - Flush dcache in CBC-CTS and XTS linear fast paths
      lib/crypto: gf128hash: Link libgf128hash before libaes

Ethan Nelson-Moore (1):
      watchdog: it87_wdt: remove documentation references to removed
module parameters

Felix Fietkau (4):
      wifi: mac80211: keep the monitor chanreq empty without a channel
      wifi: mac80211: release monitor channels on suspend
      wifi: mac80211: remove real monitors from the driver on suspend
      wifi: mac80211: reject a monitor channel without a running interface

Felix Kuehling (1):
      drm/amdkfd: Check ownership of device pages for DMA mapping

Fil Dunsky (2):
      Input: sx8654 - use the SX8650 soft-reset register
      Input: sx8654 - check SX8650 status read errors

Filipe Manana (4):
      btrfs: wait for async dio before dirtying folio in btrfs_truncate_blo=
ck()
      btrfs: fix zeroing tail of copied inline extent when reflinking
      btrfs: avoid copying too much memory in the logical to ino ioctl
      btrfs: return -EIO when attempting to start/join transaction
after shutdown

Francesco Dolcini (2):
      arm64: dts: ti: k3-am69-aquila-dev: Keep DP_PWR always enabled
      arm64: dts: ti: k3-am69-aquila-clover: Keep DP_PWR always enabled

Francesco Valla (2):
      spi: virtio: fix mode bits propagation from device to driver
      spi: virtio: fix DMA alignment

Frederick Lawler (1):
      ice: Fix page fault on XDP_PASS skb allocation failure

Fr=C3=A9d=C3=A9ric Mah=C3=A9 (1):
      drm/nouveau/disp/nv50-: don't divide by zero when the DP link is
not trained

Fuad Tabba (1):
      arm64: barrier: Hide the ternary nospec helpers from the compat vDSO

Georgiy Osokin (1):
      tee: shm: don't warn on an oversized page array in register_shm_helpe=
r()

Gou Hao (1):
      erofs: reject turning inode_share on during remount

Greg Kroah-Hartman (1):
      Documentation: embargoed-hardware-issues: remove Konrad from the docu=
ment

Grzegorz Nitka (1):
      ice: remove redundant cross-timestamp PTP command

Guangshuo Li (2):
      slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
      drm/amdgpu: Fix potential stale ACP domain on initialization failure

Guenter Roeck (8):
      watchdog: starfive-wdt: Drop runtime PM reference if starting
watchdog fails
      watchdog: starfive-wdt: Balance pm_runtime_enable() on probe error pa=
ths
      watchdog: starfive-wdt: Avoid unclocked register access in
remove and PM paths
      watchdog: starfive-wdt: Fix runtime PM usage count leaks in
probe and remove
      watchdog: starfive-wdt: Drop runtime PM reference before
registering watchdog
      watchdog: starfive-wdt: Stop ping worker on system suspend
      watchdog: starfive-wdt: Avoid unclocked MMIO access in
starfive_wdt_set_timeout()
      watchdog: dw_wdt: Stop ping worker on system suspend

Guo Zihao (1):
      Input: xen-kbdfront - bound the backend-supplied keycode

Haishuang Yan (2):
      net: update RX queue kobjects during device unregistration
      fou: unclone skb before changing the outer header on receive

Hang Zhengyang (2):
      sched_ext: Don't enable or disable a task being forked on class chang=
es
      sched_ext: Don't enable a task twice when it migrates during fork

Hanson Wang (1):
      drm/i915/display: Refresh global state after non-atomic sanitization

Haocheng Yu (1):
      gpio: cdev: fix memory leak in lineinfo_changed_notify

Heikki Krogerus (1):
      MAINTAINERS: Add entry for the TI USB PD controller driver

Heiko Carstens (1):
      s390/mm: Skip holes in identity mapping in set_memory()

Hiroki Nakajima (1):
      gpio: cadence: Restore irqsave locking for the generic chip lock

Hongyan Xu (1):
      tee: avoid accessing dma-buf shared memory after put

Hongyu Guo (1):
      scsi: leapraid: Bound the phy index used to update card links

HyeongJun An (1):
      tee: qcomtee: user: check the parameter count from the supplicant

Ian Rogers (2):
      wifi: mac80211: Return 0 from ieee80211_reconfig_nan_offload_de()
      wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in drive=
r

Icenowy Zheng (4):
      drm/verisilicon: disable the output before enabling it
      drm/verisilicon: nuke planes' atomic_enable hooks
      drm/verisilicon: check old state CRTC in plane atomic_disable
      drm/verisilicon: nuke planes' atomic_disable hooks

Ido Schimmel (1):
      ipv6: Do not insert a route whose nexthop device left the netns

Igor Sousa (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83W=
A)

Isma=C3=AFl Bahloul (1):
      ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index =
bits

J Sangster (1):
      ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitma=
p

Jack Yu (1):
      ASoC: rt712-sdca: extend settling time in PLL2 clock patch

Jacob Keller (1):
      ice: fix computation of ETF timestamps for E830

Jaeyeong Lee (1):
      wifi: cfg80211: initialize BSS nodes after failed rehash

Jamal Hadi Salim (1):
      net/sched: act_gate: bound the cycle time and start time arithmetic

James Buck (2):
      watchdog: sbsa_gwdt: restore WOR on resume
      hwmon: (scmi) Keep sensors the platform cannot configure

James Clark (4):
      net: phy: broadcom: fix two-step P2P timestamping
      net: phy: broadcom: fix one-step P2P timestamping
      net: stmmac: xgmac: fix disabling flexible PPS output
      Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"

James Hilliard (6):
      nvmem: layouts: onie-tlv: check both field header and value bounds
      nvmem: core: validate DT cell bits before allocating the name
      nvmem: retain the provider node until device release
      nvmem: drain keepout and cell post-processing accesses
      nvmem: exclude disconnected providers from callback admission
      nvmem: release write protection when the provider disconnects

James Sawyer (1):
      ipv4: do not trust ICMP-locked PMTU while forwarding

Jason Xing (2):
      net: reset the mac header in __dev_direct_xmit()
      xsk: fill in header offsets for TX checksum offload

Jens Axboe (3):
      io_uring/bpf-ops: only let the registering link unregister
      io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL =
loop
      io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Jerome Brunet (1):
      drm/etnaviv: hold the core in reset while runtime suspended

Jerome Mohm (1):
      vsock/bpf: do not count psock->ingress_skb as data to read

Jianbo Liu (10):
      net/mlx5e: Initialize IPsec XArrays with XA_FLAGS_LOCK_BH
      net/mlx5e: Stop counting packets dropped by IPsec RX SA rules
      net/mlx5e: Fix IPsec SA modify/stats update race
      net/mlx5e: Drain pending hardware event work before freeing IPsec SA
      net/mlx5e: Drop IPsec tunnel traffic if the neigh cannot be created
      net/mlx5e: Fix IPv6 neighbour fallback for IPsec tunnels
      net/mlx5e: Copy back only replay_esn after an IPsec ESN update
      net/mlx5e: Validate neighbour events before updating IPsec SAs
      net/mlx5e: Serialize IPsec netevent MAC snapshots
      net/mlx5e: Create IPsec flow counters once per SA

Jianping Li (6):
      arm64: dts: qcom: talos: Make the ADSP remote heap no-map
      arm64: dts: qcom: kodiak: Make the ADSP remote heap no-map
      arm64: dts: qcom: glymur: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8750: Make the ADSP remote heap no-map
      misc: fastrpc: avoid duplicate DMA mappings in fastrpc_create_maps()

Jiayi Zhang (1):
      selinux: read the inode SID once in selinux_inode_permission()

Jingxuan Xie (1):
      af_packet: prepare the virtio header before reserving an RX frame

Jingyi Sun (2):
      perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()
      sched/pelt: Avoid 32-bit overflow in accumulate_sum()

Jinke Han (1):
      x86/kprobes: Fix boundary check in insn_jump_into_range()

Jiri Slaby (SUSE) (1):
      serial: rp2: remove ports on IRQ request failure in probe

Jiwoo Kim (2):
      xen-netback: serialise multicast filter list updates across queues
      xen-netback: reset the hash configuration when the control ring goes =
away

Joe Damato (4):
      bnxt_en: return the RING_FREE status to callers
      bnxt_en: check HWRM response if completion never arrives
      bnxt_en: stop DMA before releasing rings the firmware did not free
      bnxt_en: refuse to open a device with stopped DMA

Joey Lu (1):
      drm/verisilicon: fix DC8200 primary plane disable clearing FB_EN

Johan Hovold (1):
      tty: reset ldisc to N_TTY on reopen after hangup

Johannes Thumshirn (1):
      btrfs: zoned: fix possible race for reserved_active_zones

John Garry (1):
      scsi: core: Clear cmd->flags for terminal queuing error

Jon Hunter (4):
      arm64: tegra: Add regulator for Jetson AGX Thor thermal sensor
      arm64: tegra: Add regulator for Jetson AGX Thor system EEPROM
      arm64: tegra: Add regulator for Jetson AGX Thor module EEPROM
      usb: xhci: tegra: Fix missing semi-colon

Joonhoe Kim (1):
      usb: typec: ucsi: Leave the mux to the altmode driver for alt
mode partners

Jorge Ramirez-Ortiz (1):
      firmware: qcom: pas_tee: handle a NULL resource table

Josef Bacik (1):
      usb: gadget: uvc: fix oops on a premature STREAMON

Juan Agustin Niccolini (3):
      seg6: check segments_left in the pulled SRH to fix an out-of-bounds r=
ead
      tun: clear the socket file pointer on release to fix a struct file UA=
F
      tap: clear the socket file pointer on release to fix a struct file UA=
F

Juergen Gross (3):
      xen/events: take xenbus device reference for events
      xen/blkback: avoid freeing xenbus-device before end of use
      xen/pciback: fix config space access validation

Junyoung Jang (1):
      netfilter: nfnetlink_queue: drain cleanup work on netns exit

K Prateek Nayak (1):
      sched/core: Use root cfs_rq to track zero_vruntime_fi for core-wide p=
ick

Keisuke Tsukuda (1):
      net: fec: fix TSO DMA mapping failure handling

Keith Busch (1):
      MAINTAINERS: remove bounced email from nvme-fc

Kevin Wang (1):
      drm/amdgpu: preserve userqueue WPTR BO relative offset

Kory Maincent (AddSecure) (1):
      net: pse-pd: tps23881: Fix FOLDBACK register access width

Krzysztof Kozlowski (2):
      firmware: stratix10-svc: Use proper atomic to fix possible double fre=
e
      arm64: dts: ti: k3-am625-var-som: Correct missing space

Krzysztof Wilczy=C5=84ski (1):
      PCI/sysfs: Fix pci_write_legacy_io() lockdown checking

Kuniyuki Iwashima (10):
      tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_rcv().
      tcp: Fix reqsk abort condition on ICMP errors.
      tcp: Check ip_sk_accept_pmtu() in tcp_v4_err().
      tcp: Pass inet_sdif() to __inet_lookup_established() in tcp_v4_err().
      tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err()=
.
      tcp: Skip active TFO blackhole detection for passive sockets.
      tcp: Correct wscale mismatch in tcp_acceptable_seq().
      tcp: Don't queue skb to listener's backlog.

Kwonyong Lee (Null2Root) (1):
      perf: Fix use-after-free read of ctx->task in event_function_call()

Kyuwon Cho (8):
      wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
      wifi: mac80211: clear the MBSSID options when starting an AP fails
      ip_gre: clear the optional GRE fields in ipgre_header()
      ip6_gre: clear the optional GRE fields in ip6gre_header()
      ip6_gre: return the full header length from ip6gre_header()
      gtp: don't account echo responses to the ingress device
      tipc: check the monitor record length before reading it
      sctp: use GFP_ATOMIC for ASCONF primitives

Lai Jiangshan (1):
      userfaultfd: remove the unused waken flag

Lee Jones (20):
      Input: stinger - zero-initialise driver state in stinger_connect()
      Input: axp20x-pek - skip IRQ handling during sleep without input devi=
ce
      Input: mt6779-keypad - enable keypad clock before programming registe=
rs
      Input: pinephone-keyboard - request IRQ before registering input devi=
ce
      Input: wacom_w8001 - use reinit_completion() in w8001_command()
      Input: cyapa - validate firmware image size in cyapa_pip_check_fw()
      Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
      Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status s=
ysfs
      Input: matrix_keypad - only stop and start active device across sleep
      Input: applespi - disable touchpad registration work on removal
      Input: xen-kbdfront - check info->ptr and info->kbd before dereferenc=
ing
      thermal: intel: hfi: Pass byte size to alloc_pages_exact() and
free_pages_exact()
      thermal: int3400: Clean up ODVP attributes after unregistering
thermal zone
      watchdog: da9063: Stop ping worker on system suspend
      watchdog: octeon-wdt: Serialise countdown and IRQ state with
per-CPU raw spinlock
      thermal: intel: hfi: Guard against uninitialised hfi_instance on
allocation failure
      i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in
lpi2c_imx_dma_xfer()
      i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
      i2c: cgbc: Propagate hardware errors when polling read status
      watchdog: dw_wdt: Guard shared IRQ handler during system suspend
and resume

Lee Mann (2):
      ASoC: tas2783-sdw: restore the stereo split when no SDCA function dat=
a
      ASoC: tas2783-sdw: only split the stereo stream when the amps share a=
 link

Lee Shawn C (1):
      drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Lennard Kittner (1):
      usb: core: Add quirk for HyperX Cloud III S Wireless dongle

Li RongQing (1):
      ice: Fix uninitialized ndlist in ice_lag_rebuild()

Li Wang (2):
      virtiofs: fix potential unmount or device removal hang due to
stuck FORGETs
      Documentation: note that fuse request timeouts do not apply to virtio=
fs

Lin Tzu Yang (1):
      Documentation: gpio: virtuser: list the accepted direction values

Linus Torvalds (9):
      ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
      myri10ge: fix arm64 build error
      nospec: add ternary_nospec() and ternary_nospec_eq()
      x86/nospec: implement ternary_nospec() and ternary_nospec_eq() with c=
mov
      arm64/nospec: implement __ternary_nospec() and __ternary_nospec_eq()
      net: use the new ternary_nospec_eq() helper in sock_from_file()
      fs: don't speculate past fd type checks
      fsnotify: don't speculate past inotify/fanotify fd type checks
      Linux 7.4-rc7

Liu Chao (2):
      watchdog: aspeed: bound the pretimeout before scaling it
      watchdog: aspeed: bound the timeout before programming the reload val=
ue

Liyin Zhang (1):
      spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words

Logatharshan Thothiralingam (1):
      drm/amdgpu: wait for queued user submissions at suspend

Long Zhao (1):
      dt-bindings: gpio: pl061: add Ambarella CV75 variant

Lorenzo Golluscio (1):
      ASoC: qcom: audioreach: Fix payload_size in
audioreach_shmem_set_media_format()

Luca Leonardo Scorcia (1):
      Input: goodix - sync the irq controller while starting firmware

Lud=C4=9Bk Habarta (1):
      drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Lukas Herbolt (1):
      scsi: target: core: Keep Block Limits VPD page 64 bytes without
atomic writes

Luo Yifan (1):
      wifi: nxpwifi: validate TID in ADDBA and DELBA command responses

Lyude Paul (4):
      usb: core: Add quirk for Gigabyte Aorus Waterforce X II AIO coolers
      Revert "drm/nouveau/intr: do not unmask hardware interrupts while una=
rmed"
      drm/nouveau: Update my email in MAINTAINERS
      rust: Update my email in MAINTAINERS

MD Danish Anwar (1):
      arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Typ=
e-C

Maciek Machnikowski (1):
      ice: ptp: serialize E825 PHY timer start with PTP lock and incval

Mahdi Yari (1):
      usbnet: don't lose rx mode updates that arrive during set_rx_mode()

Mani Tofigh (1):
      btrfs: fix loss of fsynced file after link into new dir and unlink

Manik Bajpai (1):
      media: intel/ipu6: serialize vma_list accesses in the DMA ops

Mario Limonciello (2):
      drm/amd: Apply the suspend state guard to dGPUs
      drm/amdgpu: run prepare-phase eviction for hibernation on APUs

Markus Haberlander (1):
      i2c: cgbc: Fetch the status of a write transfer

Markus Klotzbuecher (1):
      spi: omap2-mcspi: lock the DMA request bit updates

Masami Hiramatsu (Google) (6):
      uprobes: Add missing read memory barrier in prepare_uprobe()
      uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
      tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_s=
rcu
      kprobes: Cool optprobe when dequeuing from optimizing_list
      kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
      kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed

Mathias Nyman (6):
      xhci: check for halted host before accessing virt devices in
xhci_check_args()
      xhci: Fix reporting incorrect supported speeds in roothub BOS descrip=
tor
      xhci: sideband: avoid use-after-free of stale virt device pointer
      xhci: sideband: check virt device under xhci lock when stopping endpo=
ints
      xhci: fix use-after-free for errors mid TD on empty halted rings
      xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()

Matthieu Baerts (NGI0) (6):
      mptcp: pm: kernel: c-flag: keep local_addr_used in sync
      mptcp: keep an orphan while it can send its data
      mptcp: limit an orphan probing a zero window
      mptcp: count orphans as TCP does
      mptcp: return EOF after a DATA_FIN, as TCP does
      mptcp: wake up blocked senders when no sf left

Maulik Shah (1):
      soc: qcom: rpmh-rsc: Update CMD_MSGID_LEN to 4 bytes for read request

Maxin B. John (1):
      gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range(=
)

Mehmet Ilhan Bayoglu (1):
      usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3

Melissa Wen (1):
      drm/atomic: reject colorop property changes in async flips

Michal Pecio (2):
      usb: xhci: Fix ep0 maxpacket update on enabled slots
      usb: hcd: Cancel BH giveback works on removal

Mike Rapoport (Microsoft) (1):
      s390/kdump: Write protect the crash kernel memory by its virtual addr=
ess

Mikko Perttunen (3):
      soc/tegra: pmc: Support nested PMC power domains
      arm64: tegra: Make the NVDEC power domain a subdomain of NVJPG on Teg=
ra210
      arm64: tegra: Override ethernet FIFO sizes on Tegra194

Miklos Szeredi (19):
      fuse: fix fuse_create_open() error path
      fuse: allow O_DIRECT opens of dax inodes
      fuse: don't invalidate page cache of dax inodes on create
      fuse: don't truncate under a shared inode lock in fuse_direct_IO()
      fuse: fix readdir cache size overflow on 32-bit
      fuse: reject FUSE_NOTIFY_STORE on a DAX inode
      virtiofs: fix DAX range leak on unmount
      virtiofs: don't abort DAX removemapping on allocation failure
      virtiofs: retry request submission from the worker on -ENOMEM
      fuse: don't take a lookup count on the root inode
      virtiofs: fix forget leak on submount unmount
      fuse: add FUSE_IS_EXTMAP_DAX() helper
      fuse: don't clear the rhashtable key of a removed backing
      fuse: reject zero backing ID in FUSE_NOTIFY_BACKING_MAP
      fuse: check for zero 64 bit backing ID on open
      fuse: don't allow changing the size of a DAX inode
      fuse: don't allow server side copy into a DAX inode
      fuse: don't allow FOPEN_DIRECT_IO on a DAX inode
      Documentation: fuse: document extent map passthrough

Mohammad Shahid (1):
      tcp: fix division by zero in tcp_cong_avoid_ai()

Mukul Joshi (2):
      drm/amdgpu: allow sparse UALink accelerator IDs in pPod validation
      drm/amdgpu: reject errored peers in UALink local vPod integrity check

Nguyen Le Duy (1):
      rust_binder: make work items of a deleted node a no-op

Nguyen Minh Tien (2):
      ASoC: dt-bindings: sun4i-i2s: Add Allwinner A733 compatible
      ASoC: dt-bindings: sun50i-h6-dmic: Add Allwinner A733 compatible

Nguyen Ngoc Thang (1):
      rds: free zerocopy cookies when the socket is destroyed

Niklas Cassel (2):
      ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors
      PCI: dw-rockchip: Clear stale link down interrupt before unmasking it

Nilay Vaish (1):
      erofs: use page_private() in z_erofs_is_shortlived_page()

Nilesh Javali (1):
      scsi: qla2xxx: Take the port from ISP control/status

Omar Alzand (1):
      nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Micron 2200

Pablo Neira Ayuso (2):
      netfilter: nf_conntrack_reasm: Implement limits on extension
header parsing
      netfilter: nf_conntrack_reasm: do not set transport header to
fragment header

Paul Moses (1):
      tcp: Skip congestion control updates for the same instance

Paulneja (1):
      wifi: nxpwifi: bound the pairwise-cipher OUI walk to the IE length

Peder Bergan (1):
      rust: bindgen: Preserve sched_statistics alignment

Pengfei Zhang (1):
      workqueue: Fix stall on pending pwq with no inactive work items

Pengpeng Hou (1):
      drm/stm: select REGMAP_MMIO

Perry Yuan (2):
      drm/amdgpu: keep PTL disable requests across GPU reset and resume
      drm/amdkfd: Fix leaked PTL disable request on process exit

Peter Chen (2):
      MAINTAINERS: Make Xu Yang the ChipIdea USB maintainer
      MAINTAINERS: Move myself to reviewer for Cadence USB3 DRD driver

Peter Zijlstra (1):
      perf: Fix refcount_t underflow / UAF in detach_task_ctx_data()

Petr Krac=C3=ADk (1):
      usb: cdc-acm: Restore CAP_BRK functionality to CH9102

Petr Oros (2):
      ice: fix DPLL registration on boards without the SMA clock mux
      ice: skip the SW pin description on boards with generic DPLL pins

Petr Vaganov (1):
      selinux: fix uninit-value in selinux_socket_connect_helper()

Pierpaolo Iannelli (1):
      net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy

Piotr Pi=C3=B3rkowski (1):
      drm/xe/guc: Don't send the multi-queue disable KLV to the media GT

Pooyan Azad (1):
      Input: raydium_i2c_ts - validate report parameters

Priyanka Mani (1):
      zloop: fix NULL pointer dereference when restoring a device

Przemek Kitszel (1):
      ice: lock VF config while changing its MSI-X vector count

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Qihang (1):
      virtiofs: fix lost wakeup on a full virtqueue

Qing Wang (1):
      perf/core: Preserve parent lost counts in inherited group reads

Ramesh Shanmugasundaram (2):
      i2c: riic: Fix the bus busy poll timeout units
      i2c: riic: Wait for bus free after bus recovery

Randy Dunlap (1):
      vt: modify a constant prefix that looks like a ReST target

Risto Pajula (1):
      drm/nouveau/fifo: use global nonstall event on legacy FIFO

Rob Herring (Arm) (1):
      arm64: dts: qcom: ipq6018: Drop undocumented 'qcom,ipq6018-wcss-pil'

Roman Popov (1):
      ALSA: hda/realtek: Add quirk for HP ProBook 455 G8 mute LED

Rongguang Wei (2):
      tun: keep the socket filter on the device
      selftests: net: add TAP socket filter attach tests

Rosen Penev (7):
      gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
      gpio: mvebu: restore suspend-time irq masks under gc->lock
      gpio: mvebu: don't re-mask irqs unmasked during early resume
      gpio: mvebu: don't request the PWM GPIO under a spinlock
      gpio: mvebu: report the PWM line's own enable bit
      hwmon: (it87) Clamp limit values before converting them
      hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes

Rui Cao (1):
      power: supply: mt6360_charger: Set the input voltage limit in CHG_CTR=
L6

Ruide Cao (3):
      l2tp: revalidate IPv6 flowlabel after ancillary data
      ipv6: udp: revalidate flowlabel after ancillary data
      ipv6: raw: revalidate flowlabel after ancillary data

Ryan Brue (1):
      power: supply: core: give each supply's epc_sem its own lockdep class

Sandeep Haemoon (1):
      net: ethernet: mtk_eth_soc: reset dma_addr for every RX

Sanman Pradhan (2):
      nvmem: core: reject reads and writes beyond the device size
      nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()

Seyediman Seyedarab (1):
      ALSA: usb-audio: Add QUIRK_FLAG_GET_SAMPLE_RATE for Razer Kiyo X

Shahyan Soltani (1):
      Revert "drm/amdgpu: get rid of amdgpu_drm_ioctl"

Shakeel Butt (3):
      cgroup: don't lose a task in css_task_iter when a migration fails
      cgroup/freezer: check own tasks and descendants for the frozen state
      cgroup/freezer: test the freeze trap bit under siglock

Shenghao Ding (1):
      ASoC: tas2781: Fix wrong config count used in fw header parsing

Shirong Zhao (1):
      wifi: brcmfmac: drop glom superframe on header parse failure

Shiva kumar Martalu Gachanti (1):
      usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub

Shukai Ni (1):
      tee: fix page count in register_shm_helper() error path

Shuo Qin (1):
      watchdog: hpwdt: Set parent before initializing the timeout

Stefan Ghetu (1):
      nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len

Stefan Metzmacher (20):
      smb: smbdirect: don't register MRs on a torn-down connection
      smb: smbdirect: don't post sends on a torn-down connection
      smb: smbdirect: handle errors from smbdirect_iter_to_sgt()
      smb: smbdirect: give back the send credit if waiting for a recv
credit fails
      smb: smbdirect: don't post a partial PDU after a send error
      smb: smbdirect: introduce smbdirect_connection_invalidate_rkey()
and its logic
      smb: smbdirect: use separate cqes for MR registration and invalidatio=
n
      smb: smbdirect: don't let INIT_[DELAYED_]WORK() undo a disable
from the teardown
      smb: smbdirect: don't warn about a status changed by a concurrent tea=
rdown
      smb: smbdirect: don't expose DMA addresses as iova of our MRs
      smb: smbdirect: don't let MR work requests miss the QP drain
      smb: smbdirect: wake up the credit waiters after a failed send
      smb: smbdirect: give back granted receive credits if a send fails
      smb: smbdirect: don't let the connection setup overwrite a teardown s=
tatus
      smb: smbdirect: use the socket argument in __SMBDIRECT_CHECK_STATUS_W=
ARN()
      smb: smbdirect: don't accept new connections on a listener being torn=
 down
      smb: smbdirect: don't deregister an MR before its registration comple=
ted
      smb: smbdirect: set the listen backlog before calling rdma_listen()
      smb: smbdirect: don't let concurrent teardowns move the status backwa=
rds
      smb: smbdirect: don't warn if a teardown races with the connection se=
tup

Stephen Smalley (2):
      selinux: check FILE__MAP when rechecking remapped backing files
      selinux: do not include the creator sid as part of the
superblock context comparison

Sung Byeongchan (1):
      safesetid: use real GID for GID policy lookup

Sungwoo Kim (1):
      ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

Suraj Kandpal (1):
      drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance

Suyuan Wang (1):
      i2c: sh_mobile: Disable runtime PM on probe failure

Sven Eckelmann (1):
      batman-adv: clear skbuff timestamp on send

Takashi Iwai (1):
      ALSA: core: seq: Fix race at SNDRV_SEQ_IOCTL_SET_QUEUE_TIMER ioctl

Tanmay Jagdale (1):
      i2c: octeon: Fix infinite loop in clock divisor calculation

Tao Zou (1):
      scsi: target: tcmu: Fix inode use-after-free in global data block poo=
l

Tariq Toukan (2):
      net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure
      net/mlx5e: Fix channel stall after NAPI moves to another CPU

Thadeu Lima de Souza Cascardo (1):
      drm/amdgpu: pass job id as part of amdgpu_vm_update_params

Thierry Reding (3):
      arm64: tegra: Fix address translation on Tegra264
      arm64: tegra: Fix memory size unit in comment
      arm64: tegra: Remove PCI ranges from VISION chiplet

Thomas Wei=C3=9Fschuh (1):
      x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuil=
d

Tian Xuechen (1):
      gpio: mxs: Fix potential stale handler on probe failure

Todd Freed (9):
      net/mlx5e: ring the tx doorbell when an accel offload drops a packet
      psp: don't encapsulate ipv6 packets with extension headers
      net: don't fragment decrypted skbs
      ipv4: icmp: don't quote decrypted payload in icmp errors
      ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors
      ipv6: don't send redirects for decrypted skbs
      selftests: drv-net: psp: test ipv6 tcp socket with extension headers
      selftests: drv-net: psp: test that ipv4 psp packets aren't fragmented
      net/mlx5e: psp: tso: replace only the length in checksum seed

Tomasz Figa (2):
      media: videobuf2: Attach deduplicated DMA-buf using maximum plane len=
gth
      media: videobuf2: Fix dma_buf reference leak on
__prepare_dmabuf() error path

Tomasz Lis (1):
      drm/xe: Delay preempt fence retries during VF migration recovery

Tom=C3=A1s Senart (1):
      io_uring/net: recheck buffer exhaustion after bundled receives

Tristan Madani (3):
      wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary
      wifi: nxpwifi: validate ext_scan buf_size against event buffer length
      wifi: nxpwifi: validate command response size against buffer length

Tung Nguyen (3):
      tipc: fix memory leak on error path in tipc_mcast_xmit()
      tipc: reject implicit connection using service-range sent from
connection-oriented socket
      tipc: reject SYN sent from a connection-oriented socket to a
datagram server

Tvrtko Ursulin (3):
      drm/msm: Check drm_sched_entity_init() return value
      drm/etnaviv: Release context id on failure
      drm/etnaviv: Check drm_sched_entity_init() return value

Tyler Baker (1):
      tee: shm: sync DMA memory for the device before it is lent

Umesh Nerlige Ramappa (4):
      drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
      drm/i915/pmu: Use a delayed wakeref put in get_rc6()
      drm/i915/guc: Range check GuC-provided engine class and instance
      drm/i915/guc: Reject unsolicited deregister-done G2H

Uri Dar (1):
      net/mlx5: Enter error state on surprise removal

Viktor Korsnes (2):
      wifi: nxpwifi: fix hex parsing in nxpwifi_parse_cal_cfg()
      wifi: nxpwifi: add missing header to HOST_CMD_CFG_DATA

Vinayak Katoch (3):
      misc: fastrpc: fix NULL rpdev dereference when session alloc fails
      misc: fastrpc: fix init ordering race in rpmsg probe
      misc: fastrpc: make put_work scheduling lock-free

Vincent Donnefort (2):
      ring-buffer: Let the reader spin on head page update
      tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused

Vinod Govindapillai (2):
      drm/xe/pm: update pme flag on GT C6 state poll failure on runtime sus=
pend
      drm/xe/pm: update the platforms supported for PM PME

Vishal Gupta (1):
      wifi: nxpwifi: fix race on scan_processing in nxpwifi_scan_networks()

Vitor Soares (1):
      wifi: brcmfmac: skip bus_reset cancel when the work was never initial=
ized

Vladimir Zapolskiy (1):
      scsi: core: Resume the device before an SG_SCSI_RESET reset

Waqar Hameed (7):
      docs: ABI: power: rt9471: Fix invalid inline emphasis
      docs: ABI: power: rt9471: Add newline for paragraphs
      docs: ABI: power: rt9471: Fix mismatched quote
      docs: ABI: power: rt9467: Fix invalid inline emphasis
      docs: ABI: power: rt9467: Add newline for paragraphs
      docs: ABI: power: rt9467: Fix mismatched quote
      docs: ABI: power: rt9756: Fix invalid inline emphasis

Weidong Wang (2):
      hwmon: (aspeed-g6-pwm-tach) Clamp duty cycle before scaling by clk_ra=
te
      net/rds: tcp: bound the memory held for an incoming message

Weihong Guan (1):
      USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F

Weiming Shi (1):
      perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS

Weiqin Zhu (1):
      usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A

Wentao Liang (2):
      Input: pinephone-keyboard - fix firmware node reference leak
      net/x25: release the route on a nonblocking connect

Xiang Mei (3):
      wifi: nl80211: reject ADD_LINK for an already valid link ID
      wifi: cfg80211: don't parse the SNAP header of a too-short A-MSDU sub=
frame
      udp: unlink GSO segments before per-segment receive

Xiangwu Lai (1):
      scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe
failure and remove

YanXin Li (1):
      erofs: validate fsoffset alignment and fix metadata reads

Yaohan Li (2):
      scsi: ufs: core: Disable exception work before removing hwmon
      drm/amdkfd: invalidate destroyed events and track all active waiters

Yew, Chang Ching (1):
      media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8

Yifan Feng (3):
      erofs: keep the current mount options on remount
      llist: add __llist_add_local()
      rethook: link the node before replacing the return address

Yifan Zhang (1):
      drm/amdgpu: skip PCI slot reset and resume if the device was not prep=
ared

Yifei Sun (1):
      ipv4: keep scanning the leaf when a nexthop object is unusable

YuanZhe Liu (2):
      wifi: mac80211: handle failure to re-add interface on address change
      gpio: mpsse: return -ENODEV when the USB interface is gone

Yuanfu Xie (1):
      watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled

Zakaria Belkadi (1):
      scsi: target: core: Reject emulated data-in commands with a
data-out buffer

Zhan Xusheng (1):
      nfsd: don't block on a file lease while holding the parent lock

Zhang Heng (1):
      ALSA: hda/realtek: Fix mute LEDs on HP 255 G10 Notebook PC

Zhao Li (5):
      wifi: nxpwifi: cancel channel switch work on teardown
      wifi: nxpwifi: stop AP TX after preparing channel switch
      wifi: nxpwifi: own beacon data used by channel switch work
      wifi: nxpwifi: stop AP when delayed channel switch fails
      wifi: mac80211: parse wrapper TPE elements without an extension offse=
t

Zhengping Zhang (1):
      nvmem: airoha-smc-efuses: Fix the SMC function ID for eFuse read

Zhenwen Liang (1):
      tracing: Order var_set against the variable value in tracing_map

Zhiguo Niu (1):
      erofs: print error code in erofs_err() of erofs_readdir

Zhu Lingshan (1):
      drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Zinan Zhou (1):
      drm/meson: constrain the DW-HDMI regmap range

Ziyang Guo (1):
      selinux: recheck backing files on remap_file_pages()

Zxyan Zhu (1):
      net: stmmac: remove STMMAC_DOWN

bob (1):
      fuse: fix stale @dax kernel-doc for struct fuse_conn::vdax

guohongyu (1):
      wifi: nxpwifi: validate tid in the RX reorder-table lookup
