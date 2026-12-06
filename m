Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599121;
	b=mpUBexvg1ovmkro/CnzoxE0BMK5pceMm5WJoQUKi1njGpM4KoC2YjHUqeXO6V8sM1MSv
	 lBSxbi2bsPUQZobCkCFt4sOO+4BrfhcklY1m20AO5UDA5EcRPMRuwiJ2n7Qe0FQFIDy5O
	 s9VcqNZe/2gG/jNfK+7kvP0ybOwEXEy/W+al4PA75FJv6iVakpuQ5ZUGJH7yJa1mN0Eji
	 LEHib/JXwhLs8p+DzMvwQ4lWna592KA9E4RBWqwzxNR/j19tyvHQKygjcOmX8OiatILpX
	 UyJzjdJiFhFu3bsUvxetp9eqD6fvcy126o5fe2d9gxK+RkccRjdDtn/+rd2Feoj8EDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Date:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eJWccnr55P5eviX0irXmrKySv571lfFjp3nkte+fq/M=;
	b=silhoeoahXrpaLHRerEtSh4/X9uJcaL0j7n9tJYrxjbCuI802UD2G4whok8yx2Pv5VoL
	 RN2FtwWYE8XcjLF7AtA6j40VGs3dKmL3AtbA9f47qOUjqnkeeu8mo+pdFRmoau6ef0yTR
	 iH0JURn4L8UoE/3bE6hG2wglcUMrg+lb0QDBAAUA9f67dbsgbck/EWmn+G7sLJfb8BHjC
	 wjt7zPxq7ZehckA3dnAxpzy+Fo1M6L1cTPBW2Fem/p7rqG8ogZ8JVnLN5xDtfi9g0pr0I
	 zk+fekC0ei1gVzYhnzeI9IYrbZymnW+PGw0y2v8VjAxrmIzoQnVRwUCdEb2zU34MiOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=NllFDtGj;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FD8606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FD8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=NllFDtGj
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so1602921b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796599119; x=1797203919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJWccnr55P5eviX0irXmrKySv571lfFjp3nkte+fq/M=;
        b=NllFDtGjfhnrwHiELu15v+1ag7LlvWJKhZxwQCllVkrE39An+Gw3CqpV00VJHcN1XE
         UdOccd0HsYXpC/6sLRV6mvNvxgDYhQ/4V7i1ZFqaSwLQkGk3EOw2e/Xh8WoLols4WGZr
         SP1T7TU61ontYGuaNKDtBelRjCa5jcp+RaUm4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599119; x=1797203919;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eJWccnr55P5eviX0irXmrKySv571lfFjp3nkte+fq/M=;
        b=fhTLerKkLpU5D8ywCT9z1F4gDVHhiugT59xM4Kb296y7UiBS0nLtsDMoRa/qSx+qoI
         i+xz9hCY1GNvDoW5rD75yXQhZzgDT7z/343v9QNXZPRITTunIcJc8fdwXTZHlVpo0QdQ
         UvpiONR6aNLgo8kZlJdwqB8HsI9dQrjVNHWHowvCdDjq4FEuE+iQTCRFf2YBylG+Ywy9
         1BKKTDwe3cwEhcRgkWGigbUz2T5IHeJNHilAgYnzjbnGysid2RueLnnV/vSXlIHDIEpK
         z7ZVVTiKOTITK0UUokh2IhDShwrAexMhIJ0ntKKW0cQu5AB155skK5s1fKh2sFqO2BDr
         3k5Q==
X-Gm-Message-State: APuU4Z/eTiQE2FHpKO+F9bqfD4I4CDRYoIATOQrvaQiFqtdXf4apQKg5
	mbEgUQafn2nDIHpHStcUngaUtXuDmVl1Dhxmiu3Ut1BLQIcxM6eKjkGm+0veivLFAJqXRLVwSbJ
	S5UaU748SYA==
X-Gm-Gg: AZFdTZcoT9B1SF3JbcXlHOtQYhDe8WMLNHTni1VM5bl4RLSlqDbtES1Y0iy6vb+9qR2
	xUwIEqYZ0fdzA/5ITnMz3+HkHliL8u5DEMc7emuANs7jsRKMwOUQP4ZBdAKrETkBptlI0xVWYU4
	hookAkWd+jlQEbDZuz8vjGwhMhI0sjrm/vTAvsYwuGgy9p85JvRh1fp4BX3nO+Macad9JD94+OD
	SVLcZhu+dB5k/1ZWqAVGfpHcOkmWybv6ZYlWoeubJ0ey14P68yy5EUt0YVGyxqwLpt5O/wd3ibE
	+Br4fOFyHwY5adwnGEAps6F9uvjjVUgWURwBW3NoTQV2Xlecc34BH00j6N4boLwqjddmix7MQR2
	wTqP11BaBeD7rkP5PFHEsEOJAgINSUajK3Z7yB9RI1XFzpqHVru5nu21GigWSNSwE/6PRVGVg1L
	J425GasEEPsMWC3EDLoJoCik8RXtMDj4B/XVX/MHLIxkx7y6vPg+j26RI/Fnd6qAM4y8Qwym2dn
	zja2Ym2GDLX/kciFhkUkvD6+undn94pyFNe1NsPpBAX3aM3TnnBYw6OAV+f/LZkid47SVKRGfHN
	8uC8IVt98CLbaTT1bYaVA5fpGyNeX6t/b8/Sid7rFwUrC9bp
X-Received: by 2002:a05:6a00:b51:b0:886:6b5a:78 with SMTP id d2e1a72fcca58-8de2cb4fbbemr9066746b3a.14.1796599118551;
        Sun, 06 Dec 2026 15:18:38 -0800 (PST)
Received: from [192.168.86.56] ([2601:1c0:5f02:1f4:7505:4b14:f288:c1ae])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8dfe398387dsm2349224b3a.49.2026.12.06.15.18.35
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:18:36 -0800 (PST)
From: Linus Torvalds <torvalds@linux-foundation.org>
To: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Date: Sun, 6 Dec 2026 15:18:34 -0800
Message-ID: <gmail-patch-mxcgq4lc.y6dfpf5e8nx5@linux-foundation.org>
Subject: Linux 7.4-rc6
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we're getting closer to a final 7.4 release, and the release
candidates are slowly - oh so slowly - starting to shrink.

Of course, "starting to shrink" is still way above the historical sizes:
this is not a small rc6 release by any means.

And it might be time to start talking about the upcoming holiday season:
if everything continues normally, 7.4 will be released just before xmas.

And I expect everybody to relax over the holidays. Including me.

So I don't actually think I'll start doing much merging immediately
after the 7.4 release - ('ll certainly do some of it, but not very
actively.

But I *also* don't want to see people sending me delayed pull
requests.

Not only are merge window pull requests supposed to be ready before the
merge window starts (as *always*, even if some people seem to be very
confused about this, despite it being a rule for over two decades by
now), but I really don't want people to try to make those pull requests
over the holidays anyway.

Put another way: the next merge window will be a very leisurely one and
I expect to drag my feet because I have family around and other things
to do. But that does *not* mean that pull requests could then be late.

Quite the reverse: I would want everybody else to get their pull
requests lined up early, so that all the other maintainers can also go
into holiday food coma hibernation mode.

Let's make the holiday season quiet and calm for everybody. Line
everything up *before* xmas. Send me your pull request for 7.5, and then
just close up shop.

Because if things aren't ready, they aren't. Don't think things are so
critical that they have to happen for 7.5 if you can't get it done before
xmas. There's a whole new year coming up, and we'll have releases that
don't have holidays.

Anyway, on the current rc: nothing looks particularly odd. Drivers,
networking and selftest updates dominate, but there are various fixes
all over: core vfs, some filesystems (smb, btrfs, xfs), some
architecture work (x86, arm64, parisc). Lots of mostly fairly small
fixes, spread all over.

So it's large, as everything in 7.4 has been, but nothing looks off
apart from the sheer size ot it. And it *is* smaller than rc5 was,
which is admittedly not saying a whole lot.

Please keep testing. 

               Linus

---

Aamir Ahmed (1):
      vhost: Run TIF_NOTIFY_RESUME work in the vhost_task loop

Adi Prasan (1):
      net: mac802154: fix race between slave_close() and in-flight async tx

Adriano Cordova (1):
      ieee802154: register a device type for the wpan dev

Ahmed Yaseen (1):
      MAINTAINERS: Add Ahmed Yaseen as co-maintainer for ASUS notebooks

Aibing Chen (1):
      net/mlx5: fix a stack over-read in the QP debugfs

Alex Deucher (4):
      drm/amdgpu: move tmz init into early_init()
      drm/amdgpu/gfx11: don't enable gfx on pipe1 with tmz
      drm/amdgpu: allow dispatch tunneling on GFX12
      drm/amdgpu: allow dispatch tunneling on GFX12.1

Alexander Selishchev (1):
      ALSA: hda/realtek: Add mute LED quirk for HP Pavilion 14-dv0xxx

Alexander Sverdlin (1):
      gpio: ep93xx: skip IRQ state update before resource request

Alexandre Cassen (1):
      net/mlx5: HWS, fix action STE double free on rule update

Alice Ryhl (1):
      workqueue: fix cancel_work_sync() on ordered workqueues

Amir Tzin (1):
      net/mlx5: Fix left shift overflow calculating sf_bar_length

Anand Moon (1):
      i2c: spacemit: Avoid sleeping during bus reset in atomic context

Andrea Parri (2):
      io_uring: close poll activation race when enabling rings
      io_uring/cancel: arm local work wakeups only for submitter

Andrea Righi (1):
      sched_ext: Fix unbounded format string reads in the bstr kfuncs

Andreas Kemnade (1):
      gpio: tc358762: fix reset gpio handling

Andrew Morton (1):
      ocfs2: unregister the JBD2 shrinker before journal shutdown

Andrew Stellman (4):
      nvme-auth: validate DH value length when reusing a group
      nvme-fc: initialize result on transport failure
      tipc: free the tunnel packets when failover tunnelling stops early
      nvme-hwmon: clamp threshold input before Kelvin conversion

Andrey Misiurov (2):
      ieee802154: keep the original error after a netns rollback
      pfcp: drop packets until the device is initialised

Andrii Tereshchenko (2):
      xfrm: iptfs: make room before copying a continuation in reassembly
      xfrm/compat: pass on the translated length of a socket policy

Anfernee Cao (1):
      pmdomain: core: clear states after freeing them

Anh Nguyen Hoang (1):
      smb: client: fix shift of SID authority[0] in sid_to_key_str()

Anil Kaushik (2):
      genetlink: Reject joining multicast groups no family owns
      selftests: net: test joining genetlink groups no family owns

Ankit Gupta (1):
      nvme: limit Write Zeroes to 65536 logical blocks

Anton Ivanov (1):
      um: vector: Possible underflow and races fixes

Ard Biesheuvel (1):
      arm64: Fix transient negative image size observed by the linker

Arina Kharlamova (3):
      selinux: reject a 65535-byte xfrm context that ctx_len cannot hold
      ALSA: us144mkii: Do not submit a MIDI URB when there is no data
      hwmon: (da9052) Tie the tsiref regulator to the hwmon device

Arnd Bergmann (1):
      mmc: sh_mmcif: rework sg_miter handling

Arpith Alexander (2):
      media: ipu6: Check firmware is started before close
      media: ivsc: csi: Add sensor node in bound callback

Artem Novak (2):
      mmc: bcm2835: restore scatterlist after DMA setup failure
      nvme-pci: add missing newline to pci-dmabuf.h

Artemii Mashanov (1):
      net: mlx4_en: report the actual RX classification rule count

Arun Iyengar (2):
      gpio: sysfs: free the chip attribute group name on unexport
      drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred

Aryan Arora (1):
      mac802154: Cancel scan work synchronously during hardware teardown

Ashish Kalra (1):
      x86/sev: Handle DR7 accesses in the #VC handler after GHCB teardown

Atanas Filipov (1):
      mailmap: add entries for Atanas Filipov

Aveline Noir (2):
      mm/hmm: account for subpage offsets in device-private PMDs
      hwmon: (coretemp) Fix missing sensors with uneven core counts

Avi Weiss (3):
      fs/stat: reject invalid flags for empty paths
      bpf: Prevent reopening BPF token inodes
      bpf: Clear invalid tail bits when populating a cpumask

Baek Kyu, Kim (2):
      xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
      gpio: avoid undersized array bitmap in get fastpath

Bartosz Golaszewski (17):
      pinctrl: qcom: fix a use-after-free bug in system shutdown path
      pinctrl: qcom: fix incorrect pull-up reporting
      pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied
      pinctrl: qcom: sm8250: mark egpio as a GPIO pin function
      pinctrl: qcom: sm6115: mark egpio as a GPIO pin function
      pinctrl: qcom: milos: mark egpio as a GPIO pin function
      pinctrl: qcom: eliza: mark egpio as a GPIO pin function
      pinctrl: qcom: hawi: mark egpio as a GPIO pin function
      pinctrl: qcom: kaanapali: mark egpio as a GPIO pin function
      pinctrl: qcom: maili: mark egpio as a GPIO pin function
      dt-bindings: pinctrl: qcom,milos-tlmm: drop nonexistent gpio167 from pins
      dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent gpio70 from pins
      dt-bindings: pinctrl: qcom,ipq6018: fix the pins pattern range
      dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing parentheses to pins pattern
      dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count

BeaCox (1):
      mmc: dw_mmc: drain bh_work on host removal

Bean Huo (1):
      nvme-pci: add NVME_QUIRK_APST_BUF_512 for Micron 2100AI/AT

Ben Grisdale (1):
      drm/mediatek: dsi: Fix handling of long packet reads

Bilal Hashim (1):
      nvme-pci: validate dmabuf size and sg_table bounds in nvme_dma_buf_io_map()

Bin Luo (1):
      nvmet-fc: put queue ref after FCP IOD cleanup

Björn Töpel (1):
      bpf: Use the checked TCP header length in the syncookie helpers

Bob Zhou (1):
      drm/amdgpu: keep the address of cleared PDEs with translate further

Bommu Krishnaiah (1):
      drm/xe: Hold a fence reference while waiting for migration

Boris Brezillon (5):
      drm/panthor: Avoid false positives in iova_mapped_as_huge_page()
      drm/panthor: Fix iova_mapped_as_huge_page() for imported BOs
      drm/panthor: Consolidate the is-huge-page-mapping test
      drm/panthor: Actually check huge-page mapping on sparse regions
      drm/panthor: Remove redundant panthor_fix_sparse_map_offset() call

Boris Burkov (1):
      btrfs: fix double release of data space on failed direct IO COW write

Brad Fitzpatrick (1):
      um: time-travel: don't use uninitialized fds from START ACK

Brandt, Oliver - Lenze (1):
      mmc: dw_mmc: Read clk-phase DT settings earlier

Breno Leitao (1):
      iomap: don't update i_size of block devices on buffered write

Carl Egbert (1):
      ALSA: hda/realtek: Fix mute LED regression on ThinkPad T440/T450 family

Carlos Maiolino (2):
      xfs: move _right_neighbor_result trace before erroring out
      xfs: force all shared extent swap to use rmap shared path

Caspar Adriani (1):
      media: amd: isp4: fix self-deadlock in isp4sd_start_stream() error path

Cen Zhang (5):
      xfrm: keep the mode module pinned until destroy_state returns
      xfrm: keep old state references until migration deletion completes
      xfrm: hold migrated states through rollback
      Bluetooth: RFCOMM: Hold the listener across child unlink
      Bluetooth: RFCOMM: Close the socket before transferring its DLC

Changwoo Min (1):
      sched_ext: Reset task fields after ops.exit_task()

Changyul Lee (1):
      memstick: core: Remove the host ID after device_del()

Chengfeng Ye (1):
      netfilter: conntrack: wait for RCU readers before freeing the hash

Chris Down (4):
      cgroup: Fix divide error on long fractions in cgroup_parse_float()
      selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min
      kho: don't release incoming bootmem areas when kho_init() fails
      kho: don't fail kho_init() when debugfs is disabled

Chris Mason (21):
      lsm: put the copy up creds when an LSM hook fails
      fs: validate atomic writes after O_APPEND and limits
      xfs: recheck direct write alignment after write checks
      tcp: drain the queues of a listen() that fails
      mptcp: drain the queues of a listen() that fails
      mptcp: clear inet_opt in the child of an IPv6 listener
      mptcp: leave an orphan's DATA_FIN to the worker
      mptcp: initialize drop_req in subflow_init_req()
      tcp: do not pass a BPF reqsk to an MPTCP listener
      ipv6: do not wait for a running gc in ip6_dst_gc()
      bpf: Reject raw tracepoint links on coming modules
      bpf: Reject kprobe_multi links on coming modules
      bpf: Read the pid ns once in bpf_task_from_vpid()
      sched_ext: Don't skip NONE tasks in sched_ext_dead()
      lib/buildid: Check FMODE_READ before __kernel_read()
      lib/buildid: Check the offset before __kernel_read()
      lib/buildid: Check the file type before __kernel_read()
      lib/buildid: Limit the number of ELF notes per parse
      bpf: Destroy inode storage after an RCU grace period
      bpf: Don't use an unset inner transport header
      bpf: Keep skb->transport_header for ESP offload

Christian Aurich Zanettini Martins (1):
      fork: Don't let copy_exec_state() fail before rt_mutex_init_task()

Christian Borntraeger (1):
      KVM: s390: Don't kick vcpus for floating IRQs that are no longer pending

Christian Brauner (14):
      cachefiles: fix buffer size in cachefiles_preset_object_xattr()
      fs: reintroduce SB_I_MULTIROOT
      fhandle: only warn about disconnected directories
      fs: let pivot_root() move userspace_init_fs when nobody shares it
      fs: don't reset userspace_init_fs when PID 1 stops sharing it
      mount: pass flags to alloc_mnt_ns()
      ns: don't call the namespace LSM hooks for kernel-internal namespaces
      ext4: don't use the kiocb after a direct read was queued
      user: don't let a chrooted task join a user namespace
      mount: don't let an empty mount namespace undo a chroot
      selftests/namespaces: test joining a user namespace from a chroot
      selftests/filesystems: test empty mount namespaces from a chroot
      namespace: allow bind mounts of ephemeral procfs files again
      selftests/filesystems: check that ephemeral procfs files can be bind-mounted

Christoph Berliner (1):
      drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

Christophe Kerello (3):
      mmc: mmci: stm32: reset and restore SDMMC state on system resume
      mmc: mmci: stm32: release the delay block before enabling it
      mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC

Clément Le Goffic (3):
      pinctrl: scmi: report an off setting as not set
      pinctrl: scmi: refuse an inexact drive strength in milliamperes
      pinctrl: scmi: convert the drive strength with MICRO / MILLI

Cong Nguyen (1):
      i2c: omap: do not deselect the mux-state twice in remove()

Cosmin Ratiu (1):
      xfrm: replay: Fix late packet handling with ESN crypto offload

Cunhao Lu (1):
      pmdomain: rockchip: Roll back power-on when leaving idle fails

Daniel Machon (2):
      net: lan966x: return an error for XDP frames that are not queued
      net: sparx5/lan969x: only check the DSM calendar on sparx5

Dario Binacchi (1):
      pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Dave Airlie (1):
      i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace period

David Carlier (4):
      mm/damon/stat: avoid 32-bit overflow in idle time milliseconds
      tracing/filters: Fix glob matching on zero size string fields
      tracing: Fix trace_event_file leak on read-only instances
      tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays

David Hildenbrand (Arm) (5):
      net: skbuff: limit folio refcount when copying skb frag references
      net: skbuff: limit folio refcount when rearranging skb frags
      net: skbuff: limit folio refcount when splicing pages into skbs
      net: skbuff: limit folio refcount when splicing from sockets
      mm/hugetlb: charge the copy made at fork to the parent

Ding Feng (1):
      statmount: retry an overflowed seq buffer before any other check

Dmitry Baryshkov (2):
      drm/bridge: lt9611uxc: read the flash back in read mode
      drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dominik Maier (3):
      xattr: require inode owner or CAP_FOWNER to write user.* xattrs on sockets
      inet: release newly acquired port on inet_csk_listen_start() hash error
      perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER

Eduard Orehov (1):
      selinux: initialize sport/dport in __ad_net_init()

Elkin Cruz (2):
      phonet: fix use-after-free in can_respond()
      pinctrl: tegra186: Fix register bank for AON drive pin groups

Enzo Matsumiya (1):
      smb: client: fix -EACCES when creating read-only file without O_EXCL

Eric Dumazet (1):
      net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()

Eric Sandeen (1):
      xfs: pass proper leaf argument from xfs_rtrefcountbt_broot_realloc()

FUJITA Tomonori (2):
      rust: arch/um: Fix loading Rust modules
      net: tn40xx: terminate the PHY software node property array

Fan Wu (1):
      kernfs: recheck of->released after acquiring the active reference

Fei Shao (1):
      drm/mediatek: Validate gamma_lut size

Felipe Pesce (1):
      ALSA: hda/cirrus: Control SPDIF out pin on MacBookPro 11,1

Felix Hoffmann (1):
      can: j1939: avoid address-claim timer deadlock

Fengnan Chang (1):
      iomap: disable I/O polling when direct I/O must wait

Fernando Fernandez Mancera (1):
      netfilter: synproxy: prevent unbounded recursion in transmit path

Filipe Manana (3):
      btrfs: tracepoints: fix wrong order when printing extent map type
      btrfs: fix return value to report partial success for direct IO writes
      btrfs: fix missing device freeze allow on btrfs_rm_device() failure

Florian Westphal (3):
      MAINTAINERS: don't CC netdev on netfilter patches
      netfilter: conntrack: limit master chain depth
      netfilter: synproxy: fix double tsoff application in server ACK TSecr

Frederik Schwan (1):
      drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Frieder Schrempf (1):
      mtd: spinand: Do not re-enable continuous reads vetoed during variant selection

Gabor Juhos (1):
      mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions

Gautam Gala (2):
      KVM: s390: reserve mmu cache before stopping migration mode
      KVM: s390: vsie: Do not overwrite guest 3 state on early validity icpt

Gianfranco Mariotti (2):
      ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
      ASoC: qcom: sc8280xp: move Arduino Monza config out of qcs8275_priv_data

Gu Bin (2):
      tools/virtio/virtio-trace: fix swapped read/write label in path error
      tools/virtio/virtio_test: advance next_reset by reset_n, not completed

Guangshuo Li (2):
      pmdomain: imx: gpc: remove all initialized power domains
      memstick: ms_block: Fix potential block buffer leak

Guicai Ma (1):
      KEYS: Protect key instantiation and rejection against type removal

Guixin Liu (11):
      nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
      nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
      nvme-multipath: delete the ANATT timer after draining ana_work
      nvmet: zero the reservation report tail beyond NUMD
      nvmet: bound zone append to BIO_MAX_VECS segments
      nvme: guard nvme_strlen() against all-space strings
      nvme: trace the Set Features Save bit from the right position
      nvmet-fc: clear the DMA address of the fod that failed mapping
      nvme-fcloop: initialize port structures before publishing them
      nvme: mask the status before checking for Host Identifier Inconsistent
      nvmet: read CRTO from the capability register

Guoshuai Yang (1):
      xfrm: esp: reset outer TCP GSO metadata on espintcp input

H. Nikolaus Schaller (1):
      pinctrl: ingenic: Fix hardware dual-edge interrupts on X1600

Haibo Chen (1):
      mtd: spi-nor: clear the default read_sr2 opcode for Octal DTR flashes

Haipeng Lin (1):
      pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Hans de Goede (2):
      platform/wmi: Allow wmi module to load when acpi_disabled is set
      mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion

Hanxiang Xu (1):
      ALSA: ctxfi: wait for a running system-timer callback in the free path

Hao Ge (1):
      ALSA: pcm: derive the audio timestamp for the DEFAULT type

Haoli Zhang (1):
      Bluetooth: RFCOMM: hold port reference during TTY registration

Haoxiang Li (2):
      drm/mediatek: dp: Unregister child devices on probe failure
      drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Hengyu Liang (1):
      bdev: do not report a statx block size below the block size

Henry Martin (3):
      net: zero the tail of ha->addr when allocating address list entries
      mm: report all-zero cachestat for DAX mappings
      net: fix xfrm_state refcount underflow and leak in skb_ext COW

Herbert Xu (1):
      mm: kvmalloc: Bail if called with soft or hard IRQs disabled

Himal Prasad Ghimiray (1):
      drm/xe/guc: Scale suspend wait timeout with preempt timeout

Ho Jie Feng (3):
      memstick: mspro_block: don't hand a finished request back to the host
      memstick: mspro_block: wait for running dispatches in mspro_block_stop()
      memstick: ms_block: don't erase the old block of an unmapped LBA

Hou Tao (1):
      nvme-pci: handle the missed doorbell write due to passthrough req

Hristos Nenkov (1):
      fuse: preserve daemon-owned ACL permission decisions

Hui Peng (1):
      can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Hyunho Song (2):
      ipc/msg: keep expelled receivers from taking new messages
      ipc/msg: serialize receive permission checks with IPC_SET

Hyunwoo Kim (1):
      mptcp: fix use-after-free of the subflow context on the delegated list

Ian Rogers (8):
      xfs: initialize error in xfs_getfsmap_rtdev_rtbitmap()
      net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()
      watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
      drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()

Ido Schimmel (2):
      bridge: mcast: Fix source list rollback on failure
      selftests: bridge_mdb: Test failed source list replace

Ilia Snezhkov (1):
      drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Imre Kaloz (2):
      firewire: core: retry page batch allocation in fw_iso_buffer_alloc()
      firewire: ohci: retry page batch allocation in ar_context_init()

Ivan Vecera (2):
      dpll: send the device delete notification on the last unregistration
      dpll: zl3073x: do not block DPLL callbacks while PTP ops wait

Jaeyeong Lee (1):
      netfilter: conntrack: prevent helper extension relocation

Jagadeesh Kona (1):
      clk: qcom: gcc-glymur: Use PWRSTS_RET_ON flag for USB GDSCs

Jakub Kicinski (2):
      ice: don't unintentionally switch to symmetric RSS hash
      iavf: don't unintentionally switch to symmetric RSS hash

Jamal Hadi Salim (2):
      net: xfrm: interface: restore dst_orig on every xfrm interface
      net/sched: sch_teql: unshare the header before writing and fix retry strip

James Clark (1):
      net: stmmac: dwmac-socfpga: disable split header on Agilex 5

Jan Sebastian Götte (1):
      pmdomain: core: Wait for device link removals before dropping genpd->dev

Jarkko Sakkinen (2):
      KEYS: Return user session keyring on lookup
      KEYS: Reject keyring creation with overridden credentials

Jernej Skrabec (1):
      mmc: sunxi: Report manual stop errors correctly

Jesse Zhang (3):
      drm/amdgpu: unlink userptr bo_vas under the notifier_lock
      drm/amdgpu: reject userptr BOs at address 0
      drm/amdkfd: only fence and flush the devices whose queues got suspended

Jianbo Liu (5):
      xfrm: Give GC list nodes their own storage
      xfrm: Serialize device state teardown
      xfrm: Wait for an RCU grace period before freeing device state
      Revert "xfrm: serialize state GC with device state flush"
      xfrm: Serialize offload stats updates with x->lock

Jiaxing Hu (1):
      pmdomain: rockchip: switch off the subdomains of a regulator domain at probe

Jiayi Zhang (1):
      tap: do not take consumer_lock in tap_sock_destruct()

Jiayuan Chen (4):
      tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
      tcp: fix spurious RST when SYN_RECV race is lost
      tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry
      bpf: Fix stale skb->csum in bpf_redirect_neigh()

Jin Qi (1):
      net/mlx5e: fix NULL pointer dereference in arfs_create_groups()

Jinjie Ruan (1):
      net: hinic: Don't fail probe when firmware lacks rx-vlan-filter

Jisheng Zhang (1):
      net: stmmac: fix uninitialized axi_blen array

Jiwoo Kim (1):
      futex: Don't check lock_ptr of an unqueued requeue-PI waiter

Johannes Thumshirn (2):
      btrfs: zoned: don't release active zone reservations for conventional zones
      btrfs: zoned: don't fail start_transaction() after a forced commit

John David Anglin (1):
      parisc: uaccess: Avoid double evaluation of ptr in __get_user()

Jonas Karlman (2):
      pinctrl: rockchip: Fix RK3506 pinctrl support
      pinctrl: rockchip: Fix pull configuration readback on RK3506

Jonathan Schmid (1):
      mmc: core: clear MQRQ_XFER_SINGLE_BLOCK for new requests

Joonas Lahtinen (1):
      drm/i915: Reject relocation writes to RO userptr

Josef Bacik (1):
      mptcp: pm: don't let listeners pin their netns

Juan Agustin Niccolini (1):
      tls: set the copy cursor before cloning plaintext

Juan Raul Rodriguez Gil (1):
      ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Jun Yang (2):
      net/sched: act_csum: reject over-long packets before adding the offset
      rxrpc: Fix kvec overflow when padding a path-MTU probe ACK

Junyoung Jang (1):
      tcp: do not BUG on an unreadable urgent byte

Jure Rebernik (1):
      r8169: clear RxOverflow before unmasking interrupts

Jérémy Jean (2):
      xfrm: fix IPv6 first-fragment protocol decode
      xfrm: fix selector matching for IPv6 atomic fragments

Kalesh Singh (1):
      mm: swap: make swap_header badpages a flexible array

Karl Mehltretter (1):
      media: videobuf2: finish prepared buffers in VIDIOC_REMOVE_BUFS

Karthik Poosa (1):
      drm/xe/hwmon: Improve mailbox power limit init and visibility

Karthikeyan KS (1):
      vhost-scsi: use FOLL_PIN for DMA page pinning

Kees Cook (1):
      mmc: mmc_test: Set "cnt" to the allocated size explicitly

Khan Zhao (1):
      tools/virtio: add a vhost dirty log test

Kory Maincent (1):
      net: pse-pd: tps23881: Fix reported power class

Krzysztof Karas (2):
      drm/i915/gem: Count mapped pages in a folio
      drm/i915/gem: Free sg table on failure to acquire second folio

Kuba Piecuch (8):
      sched_ext: Factor out release_dispatching_and_lock_task_rq()
      sched_ext: Fix ops_state and ops.dequeue() locking races in dispatch
      sched_ext: Remove scx_wait_dispatching()
      selftests/sched_ext: Test that ops.dequeue() runs with the task's rq locked
      sched_ext: Enforce SCX_CAP_BASE in core-sched task selection
      selftests/sched_ext: Add sub_core_caps test for core-sched SCX_CAP_BASE
      sched_ext: Reject rq-lock-sensitive kfuncs from ops.sub_caps_updated()
      selftests/sched_ext: Add sub_caps_kfunc test

Kyle Zeng (5):
      xfrm: serialize SA activation with state deletion
      net: openvswitch: make transport checksums writable
      RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. when yielding
      LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
      KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding

Kyuwon Cho (11):
      sctp: pick the AUTH key by the data chunk type that is sent
      ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
      net/sched: sch_cake: use rcu_dereference_bh() in the cake_mq sync loop
      ipv6: anycast: delete the anycast route under idev->lock
      tipc: compute the rekeying delay without wrapping
      tipc: require a NUL-terminated media name
      sctp: keep the port of a bound socket when adding an address fails
      tipc: initialize the whole connect retry delay
      xsk: keep the charged page count when pinning a umem fails
      ipv6: skip walkers of other tables when a route leaves the tree
      vlan: drop the promisc/allmulti references on the real device on delete

Lad Prabhakar (1):
      net: stmmac: Advertise TX checksum offload only when supported

Lee Jones (4):
      tracing/histograms: Reject non-string fields for synthetic string fields
      watchdog: npcm: Enable clock before checking running state in probe
      watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback
      watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation

Lee Keon-Hyeong (2):
      mac802154: free a replaced child
      mac802154: look up children by extended address

Leicheng Xie (1):
      Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Leonard Lausen (1):
      pmdomain: rockchip: Manage the RK3576 GPU domain supply

Lin Huiyi (1):
      drm/amdgpu: Unwind UALink peer GART mappings on sw_init failure

Lin Jiapeng (1):
      sctp: preserve the peer transport during INIT error cleanup

Lin Tzu Yang (5):
      nvmet: fix one-byte overflow in configfs string show callbacks
      nvmet: use scnprintf() in the passthru device_path show
      gpio: virtuser: fix one-byte overflow in lookup entry key show
      gpio: virtuser: refuse the atomic attributes for lines that can sleep
      gpio: virtuser: report the right dev_name before the device is live

Linus Torvalds (1):
      Linux 7.4-rc6

Liu Ying (1):
      drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()

Lorenzo Stoakes (ARM) (2):
      mm/msync: return -ENOMEM if page-aligned length overflows
      mm/vma: drop mm asynchronously in vma_start_read()

Luca Leonardo Scorcia (2):
      drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
      drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Luke Macken (1):
      nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS AM6B0

Luxiao Xu (1):
      netfilter: bridge: detach conntrack template on invalid IP frames

Lyude Paul (2):
      .mailmap: fix alphabetic sorting of Lance Yang
      .mailmap: add aliases for my many identities over the ages

Ma Xinmeng (1):
      netfilter: nf_tables: only disable tables on a dormant transition

Magnus Karlsson (1):
      xsk: parse Tx batches in packet units for all shared-UMEM pools

Mani Tofigh (2):
      mm/swapfile: drop a large unmapped swap-in folio in unuse_pte()
      net: don't leave napi->timer queued when deleting a napi

Maoyi Xie (1):
      ieee802154: look up the wpan_phy dump ifindex in the caller's netns

Marc Zyngier (2):
      irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
      KVM: arm64: vgic: Linearise AP list pruning process

Marcin Bernatowicz (1):
      drm/xe/pf: Restore default PF scheduling on failed VF enable

Marek Szyprowski (3):
      clk: samsung: exynos-audss: Propagate -EPROBE_DEFER from input clocks
      clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe
      clk: samsung: exynos5-subcmu: Defer probe until power domains are available

Mark Bundschuh (1):
      smb: client: handle zero DataOffset in CIFSSMBRead()

Mark Korenberg (2):
      btrfs: zoned: finish the zones of a relocated block group
      btrfs: zoned: don't treat a negative zone reservation as free zones

Mark Syms (1):
      xen-netfront: unregister the XDP rxq before destroying its page_pool

Martin Blumenstingl (1):
      pinctrl: meson: meson8: fix I2S pin group names

Martin George (4):
      nvme-sysfs: serialize DH-HMAC-CHAP secret updates
      nvme-fabrics: bound reconnect_delay to avoid overflow
      nvme-fabrics: bound keep_alive_tmo to avoid overflow
      nvme-fabrics: bound fast_io_fail_tmo to avoid overflow

Masami Hiramatsu (Google) (4):
      tracing: Reject backup instance opens only after autoremove is queued
      tracing: Hold file reference in splice buffer_ref
      tracing: Return EOF on empty readonly instances
      tracing: Fix deadlock and UAF when rmdir races with backup autoremove

Masanori Suto (1):
      ALSA: ua101: clamp playback packet sizes instead of rejecting UA-1000

Mateusz Nowicki (1):
      mmc: mmci: do not count a data CRC error as a complete transfer

Matheus Barbosa (1):
      ASoC: nau8822: reprogram PLL after it has been disabled

Matt Turner (6):
      parisc: align the boot wrapper's page-aligned BSS
      parisc: Let RCU watch interrupts taken from idle
      parisc: unwind: Stop at interruptions from user space
      parisc: Use inc_irq_stat() for the FP assist and unaligned counters
      parisc: Don't enable interrupts in ipi_interrupt()
      parisc: Don't sleep with pdc_lock held when taking down a CPU

Matthew Auld (3):
      drm/xe/vm: restore userptr invalidations on VMA op unwind
      drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
      drm/xe/sa: allow callers to specify interruptible suballocator waits

Matthew Brost (1):
      drm/xe: Bump the LRU on a successful page fault

Matthew Schwartz (1):
      mmc: sdhci-pci-gli: GL9767: Wait for UHS-II wakeup before LPM

Matthieu Baerts (NGI0) (2):
      mptcp: don't leak an orphan when the PM closes its last subflow
      net: add __sk_net_refcnt_upgrade() with a GFP mask

Maxime Ripard (1):
      MAINTAINERS: Add Luca Ceresoli as bridge maintainer

Md Haris Iqbal (3):
      block: fail a delayed bio if its disk was removed
      block: clear BIO_ERROR_INJECTED when a bio changes device
      block: copy BIO_ERROR_INJECTED to the split in bio_split()

Michael Haener (2):
      mmc: add ISSI IS22TF128G to fixed secure erase time quirk
      mmc: core: saturate erase timeout instead of overflowing

Michael J. Ruhl (1):
      drm/xe/vsec: VSEC requires soc-remapper

Michael S. Tsirkin (3):
      vhost: set dirty log bits without pinning pages on x86
      Revert "vhost: split out-of-order used ring batches at every wrap"
      vhost: reject used ring batches larger than the ring

Michail Andreas Michalopoulos (1):
      smb: compress: fix LZ77 match length on big-endian

Michal Dzik (2):
      Bluetooth: hci_sync: Don't make a periodic advertising set connectable
      Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Mika Westerberg (2):
      MAINTAINERS: Update Intel SCU driver maintainer
      MAINTAINERS: Update I2C Designware driver maintainer

Mingbing Zhai (1):
      virtio_balloon: drain update works on probe error paths

Mingming Cao (1):
      MAINTAINERS: update ibmveth maintainers

Miroslav Cimerman (1):
      btrfs: zoned: skip missing devices when releasing active zone reservations

Moritz Hiller (1):
      nvme-pci: wait for MMIO to come back after resume from suspend

Mukesh Kumar Savaliya (1):
      .mailmap: update email address for Mukesh Savaliya

Munique Feitoza (1):
      ALSA: usb-audio: Fix Mic Capture Volume resolution for WebCamera 32e6:9221

Myeonghun Pak (2):
      memstick: r592: shut down the detect timer on removal
      memstick: rtsx_usb_ms: disable poll_card work on removal

Nguyen Cong Thanh (1):
      can: mcp251x: deliver the TX echo before RX frames of the same pass

Nguyen Ngoc Thang (2):
      xfrm: iptfs: force a dst reference before queueing an skb
      netfilter: nft_synproxy: only handle pure SYN and ACK packets

Nguyen Thanh Nhat (1):
      ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

Nikolay Aleksandrov (1):
      net: keep skbs that carry a socket out of gro_cells gro

Nils Büchner (2):
      pmdomain: mediatek: Don't power off default-off domains in probe cleanup
      pmdomain: mediatek: mt8183: Fix silent audio from premature sync_state

Oleg Keri (1):
      pmdomain: qcom: rpmhpd: don't clamp gfx and gmxc before sync_state

Oleg Nesterov (1):
      signal: fix lockup in complete_signal() racing with mt exec

Orgad Shaneh (1):
      mtd: cfi_cmdset_0002: also clamp the write buffer of an x16 part strapped to x8

Patrick Delaunay (1):
      cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Paul Cercueil (1):
      pinctrl: ingenic: Swap ID_X1600 and ID_X1830

Pavel Begunkov (1):
      io_uring/zcrx: don't sync dma-bufs

Pengpeng Hou (6):
      watchdog: atcwdt200: select REGMAP_MMIO
      hwmon: (lan966x) Select the MMIO regmap backend
      hwmon: (xdp710) export the OF module alias
      hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
      hwmon: (ltq-cputemp) depend on HWMON=y
      hwmon: (pmbus/ltc4286) support building the sensor as a module

Peter Zijlstra (3):
      sched/core: Introduce __set_cpus_allowed_force()
      sched/core: Introduce __select_fallback_rq()
      sched/core: Absorb pi->lock into set_cpus_allowed_force()

Peter Zijlstra (Intel) (1):
      sched/core: Fix race between set_cpus_allowed_ptr() and CPU hot-plug

Petr Vaganov (1):
      mac802154: fix uninit-value in ieee802154_header_create()

Philip van der Matten (1):
      ALSA: hda/realtek: Add mute LED quirk for HP OmniBook 5 16-ag1xxx

Philipp Stanner (3):
      dma-buf: dma-fence: Fix timestamp misordering
      drm/sched: Prevent overwrite of non-existing timestamp
      drm/amdgpu: Fix timestamp misordering

Piyus Kedia (1):
      can: j1939: do not pass a NULL skb to the socket layer

Praneeth Balasubramanian (1):
      hwmon: (it87) Lock the device while reading the temperature sensor type

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Qican Ma (1):
      Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Qiliang Yuan (4):
      nvme-multipath: keep a large delayed_removal_secs from wrapping around
      nvme-multipath: apply delayed_removal_secs changes to a pending removal
      nvme-multipath: don't wait for a grace period in nvme_mpath_set_live()
      ipv6: reject released nexthop object routes in ip6_dst_check()

Qu Wenruo (5):
      btrfs: fix anon_dev leak when snapshot creation races with a root read
      btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST
      btrfs: relocation: release path on copy failure in move_existing_remap()
      btrfs: props: validate property values loaded from disk
      btrfs: defrag: fix missed extent when the lookup lands on the next inode

Raag Jadav (1):
      drm/xe: Unplug the drm device on probe failure

Raghavendra Rao Ananta (2):
      KVM: arm64: vgic-its: Bound PINTID during ITE table restore
      KVM: arm64: vgic-its: Add signal checks in scan_its_table()

Ralf Lici (1):
      ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown

Ricardo Ribalda (1):
      media: videobuf2: publish buffers in bufs_bitmap under mmap_lock

Ridong Chen (1):
      sched/isolation: Publish new HK_TYPE_DOMAIN cpumask under cpuset_mutex

Roman Gushchin (1):
      6lowpan: fix netdev_priv() type confusion in lowpan_event()

Roman Vivchar (1):
      drm/mediatek: mtk_dsi: do not enable HS clock in pre-enable for LPM panels

Ryan Brue (2):
      pmdomain: mediatek: Don't power cycle domains on probe deferral
      drm/mediatek: ovl: Report coverage blending on older SoCs

Ryan Prinz (1):
      ieee802154: 6lowpan: validate fragment offset against datagram size

SJ Park (3):
      mm/damon/core: make kdamond freezable
      mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()
      mm/damon/core: do not update stat for core filter rejecting region

Sakari Ailus (1):
      media: ipu6: Tell about not being able to obtain frame descriptor

Samarth Narang (1):
      mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped

Sean Christopherson (14):
      KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge SPTE
      KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
      KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline wraps
      KVM: x86: Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC
      KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may block/yield
      KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
      KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
      KVM: WARN if there are in-flight memslot updates when a VM's process exits
      KVM: Set mn_active_invalidate_count when the VM's mm is released
      KVM: Invalidate all GFN=>PFN caches when VM and/or its process is dying
      x86/fpu: Bail early from guest XFD update if XFD isn't supported
      x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if guest FPU isn't in-use
      x86/fpu: Ensure guest FPU is resident in hardware when updating actual XFD MSR
      KVM: VMX: Ensure pCPU is valid before sending IPI to deliver posted IRQ

Sean Rhodes (1):
      mmc: rtsx_usb_sdmmc: allow legacy SD init after CMD8 timeout

Seifelden Abdelmonem (2):
      media: amd: isp4: hold buf_list_lock while sending buffers at stream start
      media: amd: isp4: return capture buffers with V4L2_FIELD_NONE

Seiji Nishikawa (1):
      nvme-tcp: fix use of a released socket in nvme_tcp_poll()

Sewook Seo (1):
      xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Shahyan Soltani (1):
      drm/amdgpu: clear root PT after setting vm->is_npa = true

Shakeel Butt (1):
      memcg: free the private ID of a memcg that never comes online

Shao Mingyin (4):
      nvme-fc: initialize I/O queues added during reconnect
      nvmet: fix the CSTS state iteration in debugfs
      nvmet: validate the LBA format count of a passthrough namespace
      nvme: bound the reservation report retry loop

Shashank Mohan Jain (2):
      iomap: fix offset truncation in iomap_fill_dirty_folios() on 32-bit
      ipv6: fix ioam6_id_wide sysctl on 32-bit architectures

Shawn Shao (1):
      io_uring: enforce task restrictions on blind MSG_RING

Shay Drory (1):
      net/mlx5e: TC, use the owner eswitch for encap neigh updates

Shirong Zhao (2):
      hwmon: (emc2305) fix division by zero for a small tach reading
      hwmon: (tmp513) avoid divide by zero from rounded-down current LSB

Shuai Liu (1):
      mtd: rawnand: samsung: fix pages_per_eraseblock calculation

Sihyeon Park (1):
      net/ncsi: bound channel walks by a valid Channel Count

Simon Mikuda (10):
      Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open
      Bluetooth: hci_event: Don't report a cancelled PA sync as failed
      Bluetooth: hci_event: Terminate PA sync transferred while not pending
      Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
      Bluetooth: hci_sync: Sync to an RPA broadcaster without its IRK
      Bluetooth: hci_sync: Write the default page timeout to the controller
      Bluetooth: SMP: Check the key size against le_min_key_size
      Bluetooth: hci_event: Don't keep the handle of a failed PA sync
      Bluetooth: hci_event: Terminate a PA sync nobody accepts
      Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound

Sk Anirban (1):
      drm/xe/survivability: Fix infinite loop in aux info traversal

Stefan Ghetu (1):
      drm/panel: raydium-rm68200: Set prepare_prev_first

Stefan Metzmacher (8):
      smb: smbdirect: add smbdirect_socket_get() and smbdirect_socket_put()
      smb: client: return the real error from smbd_get_connection()
      smb: client: change server->smbd_conn only under server->srv_lock
      smb: client: pass server to smbd_get_parameters()
      smb: client: pass server to smbd_register_mr()
      smb: client: don't use server->smbd_conn without a reference or lock
      smb: client: don't use zero RDMA limits without a connection
      smb: client: use a counter for the nonce of encrypted messages

Stephen Howell (1):
      i2c: rtl9300: set sda_num before registering adapters

Steven Rostedt (2):
      tracing: Fix crash on lseek of recursed_functions file in WRONLY mode
      tracing: Free all event filters after RCU synchronization

Stjepan Poljak (3):
      virtio_ring: return an error pointer from vring_create_virtqueue()
      virtio_ring: reject a split ring size that is not a power of two again
      tools/virtio: vringh_test: check that a split ring must be a power of two

Stuart Summers (1):
      drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()

Suraj Kandpal (1):
      drm/i915/pps: Reject eDP ports whose PPS is already in use

Suyuan Wang (5):
      net/x25: inherit the listening socket's security label on accept
      net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF
      um: vector: Don't clean up NAPI that was never set up
      drm/imagination: Destroy the common FW object when HWRT data setup fails
      drm/imagination: Don't truncate the layer count in max_rts

Takashi Iwai (6):
      pinctrl: amd: Correct irq-enable readback poll timeout
      ALSA: usb-audio: Fix missing 64bit conversions for 64 channel enhancement
      ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
      ALSA: pcm: Reject hw_params with buffer size changes while mmapped
      ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
      ALSA: pcm: Prohibit linking from/to OSS substream

Takashi Sakamoto (1):
      firewire: core: fix use-after-free in build_tree() error path

Taniya Das (1):
      clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs

Tariq Toukan (2):
      net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
      net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure

Thomas Fourier (1):
      memstick: ms_block: fix double free in msb_ftl_initialize() error path

Thomas Hellström (2):
      drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed
      drm/xe/vf: Free preempt fences on rebind worker retry

Tian Xuechen (5):
      gpio: mxc: Register syscore callbacks after the platform driver
      gpio: loongson: Fix potential use-after-free on unbind
      gpio: sifive: Unregister the GPIO chip on unbind
      gpio: xlp: Unregister the GPIO chip on unbind
      gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds

Tianyi Gao (1):
      ice: do not report CHECKSUM_COMPLETE when an XDP program is attached

Tuo Li (1):
      drm/panthor: Fix NULL pointer dereference in sync signal cleanup

Tushar Nimkar (1):
      .mailmap: update email address for Tushar Nimkar

Uladzislau Rezki (Sony) (1):
      mm/vmalloc: use dedicated unbound workqueues for vmap drain

Uma Shankar (1):
      drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK

Umesh Nerlige Ramappa (5):
      drm/xe/oa: Ignore a HW tail pointer outside the OA buffer
      drm/xe/oa: Use the drm device address_space for the OA stream fd
      drm/xe: Reject vm_ops->access on BO mappings of an unplugged device
      drm/xe/guc: Reject a duplicate deregister-done G2H
      drm/xe/guc: Sanity check GuC-reported hwconfig table size

Usama Arif (1):
      eth: bnxt: fix the agg page pool recycle ring size

Uwe Kleine-König (The Capable Hub) (1):
      virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

Valerii Sokolov (2):
      media: intel/ipu6: move busy check to ipu6_isys_vidioc_s_fmt_vid_cap()
      media: intel/ipu6: clamp crop top offset in ipu6_isys_csi2_set_sel()

VeroFess (1):
      NFSD: Check the entered export on a mount crossing

Vikrant Yadav (1):
      pinctrl: airoha: fix bias readback in airoha_pinconf_get()

Vincent Donnefort (2):
      ring-buffer: Use irqsave for the reader lock in ring_buffer_poll_remote
      ring-buffer: Avoid reader_lock deadlock during panic

Vincent Jardin (2):
      ipv6: check the scope of the best source address candidate in a VRF
      selftests: fib_tests: test IPv6 source address of a VRF

Vincent Larkin (1):
      ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam

Vinicius Pedrosa (1):
      pinctrl: sunxi: a733: do not switch the mux to read IRQ lines

Vivian Wang (1):
      mailmap: update Vivian Wang's email address

Walter Weber (1):
      ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering

Weiming Shi (1):
      nvmet-tcp: reserve connect header digest and align PDUs

Wenbo Sun (1):
      ipvlan: update port flags only after ipvlan_set_port_mode() succeeds

Wentao Guan (1):
      inet: reject unhashed sockets during timewait purge

William A. Kennington III (1):
      hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+

Xiaolei Wang (1):
      mmc: core: use GFP_NOIO for SD cache flush buffers

Xuanqiang Luo (1):
      mac802154: avoid extra skb references in RX queues

Yao Zi (1):
      pmdomain: rockchip: Only put clocks that have been successfully obtained

Yaohan Li (2):
      virtio_console: defer HVC polling out of the virtqueue callback
      vhost: synchronize worker freeing on vhost-net teardown

Yashvardhan Saraf (1):
      smb: client: don't let the mfsymlinks probe overwrite an earlier error

Yasuaki Torimaru (1):
      xfrm: account XFRMA_MARK in xfrm_sa_len()

Yehyeong Lee (1):
      nvme: reject a controller type change on reinitialization

Yifan Feng (3):
      btrfs: tests: zoned: fix NULL check of the active bitmap
      mm/damon/core: fix damos_walk() hang with zero watermarks interval
      mm/damon/core: do not overwrite wmarks.activated in damos_commit()

Yifan Zhang (1):
      mac802154: validate pinned interface before beacon transmission

Yige Jiang (4):
      drm/mediatek: Keep the mutex node reference across deferred binds
      pmdomain: imx: gpcv2: Take a reference to each PGC node
      virtio: Release the OF node when unregistering the device
      drm/exynos: hdmi: put bridge reference on probe failure

Yiran Qiu (1):
      netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack

YuanZhe Liu (1):
      net: ethtool: do not call get_regs() for zero-length dumps

Yuanfang Zhang (1):
      mailmap: add entry for Yuanfang Zhang

Yuho Choi (3):
      virtio-mem: only mark the device ready in kdump mode with vmcore support
      vdpa/mlx5: Don't free QP buffers if destroying the QP fails
      pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Yuwei Chen (1):
      pmdomain: samsung: fix device node leak in exynos_pd_probe()

Yvan Janssens (1):
      KVM: s390: vsie: Rewind the PSW of ESA mode guests in the right format

Zhan Xusheng (2):
      mm/slab: restore the rcutree. prefix of the kvfree_rcu parameters
      mm/slab: don't queue the page cache work under krcp->lock

Zhang Heng (2):
      ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th
      ASoC: amd: yc: Add DMI quirk for Acer Nitro AN515-46

Zhang Jiao (1):
      parisc: fix incorrect resource flags assignment in eisa_probe()

Zhao Li (1):
      Bluetooth: hci_serdev: stop write_work before closing the port

Zheng Shuhao (1):
      Bluetooth: hci_sync: invoke destroy callbacks outside lock

Zhenwen Liang (4):
      nvme-tcp: avoid overflow in the R2T length check
      KEYS: encrypted: Wait for RCU callbacks before module unload
      KEYS: trusted: Wait for RCU callbacks before module unload
      smb: client: use clear_and_wake_up_bit() for the inode flag bits

Zhigang Luo (1):
      drm/amdgpu: align the sysvm GART start to 8GB

Zhiling Zou (2):
      xfrm: ipcomp: account full fragment pages in truesize
      netfilter: xt_IDLETIMER: restrict to init_net

Zhiqi Zhang (2):
      net/sched: dualpi2: refresh head timestamps after trimming
      cgroup: Preserve sign for fractional input

Zhu Ling (1):
      mmc: core: Mark the end of a truncated scatterlist

Zi-Hao Huang (1):
      drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

Zihan Xi (1):
      xfrm: espintcp: select receive path by skb protocol

Ziheng Wei (2):
      ALSA: FCP: avoid leaking uninitialized heap memory in fcp_ioctl_cmd()
      firewire: core: defer old_rom assignment until kmemdup() succeeds

Zijie Zhao (1):
      ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

koraynilay (1):
      vfs: fix file_getattr hint to request xflags

wangqing (1):
      perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure

zoan37 (3):
      drm/mediatek: mtk_crtc: Look up connector routes in the CRTC's own mmsys
      drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy
      drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable
