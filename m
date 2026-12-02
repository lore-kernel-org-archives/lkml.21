Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225053;
	b=wuj0WvUIBLZV81CmwjYoDe1guREhYdHryv9zdLLtDCBg8aDPCycvqDWbBnkQgptemo4K
	 +KeiIBlwgdDoaDi37abW4ZiVmc7zVI9hxqNK3QCxN2D6Qn4JkZeYFIWWY5mUGHjIsYXR5
	 AAE9BffxBVmwxbdW7GrbMw/0/NghM0tTjZlI8VFBVjp6pBpR6WI6D0rLNMlfDQotxwJar
	 x0mc+QwWlmPLP5W5UdkvMBEMhVOcWVedBo4nQtNZzNaC2y/nKA7FJlGK+duqiDkipb9R8
	 7isI51ZwlvN5J2I/GyvumS3g8IWySFOs3/TQrT7CKlF9GT4qcOjfZKlAmN5bAeOAjeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=zBafDMcag03CvZT2j7V80bhsqmaM43Rp2zfTo2k7bgk=;
	b=kPErYCXciDl7x3Rsnlg08/7QcWF7n/h/RhcBEbe7x9AckmSn8HT179Ecpl0FJmsnp0YD
	 JQR7U2NbMbxXd5nG6crAsIK55aTGNlfXrYa9PLdqb3NDGlBUVWM5UIQ+7gvoCnz9nzeLs
	 9dW4U61StYJ9DoINXoL+ommadcB9tQa/vZqp/t/nmYvM74M2mCd49Gs80KAtQEnaeZLcD
	 tKqewn+lOxxKeu82K45EzSahLopTDamuszdP7XMwXt9Zo+ZNj526KNRBbgDhhRngys7y1
	 lcubDo7JlIy8EiOdWM2xY+4O/1soDzxmrXxW3XE4wFHPcY0O+i2FKM4tRqbftCSypbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=M7quayLX;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADEC606A31A;
	Wed,  2 Dec 2026 15:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=M7quayLX
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jfhPB1tyMz4xNtR;
	Wed, 02 Dec 2026 23:23:58 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796225038;
	bh=DtJhV2XnpFxbzNZV4224CJtCcTLKFzmGA5tzsoTQqJU=;
	h=Date:From:To:Cc:Subject;
	b=M7quayLXYaCtYsPDZco1r4hwy9LuWKM/t1mSNn0qR1uvX4XNxnIf3vzGJRGH9cTic
	 1G0ic4AkNrx+wIYtAyWqQnDcRx2mxaGx4MltIsGdOFI9uVkAhKGXkHJrUIirLse7QF
	 awKXlR0NIiNGSFyI+CZ8nAr2jb/uB2AIEml5hA+yMaSZr4SpLPzM8LRpFTBeTQS97r
	 1H+P43pbUucAOK7CYIyiqw4D/4iiG97sPKBNyAXpqKWPMLQJzwiEto9zjOCguji6wK
	 3lSLyFSleXqoDpFJDvlKRk3tCIVQWA4ZsOz3gsu3NLWFOXUdNmBxKa1EUEECEEOntw
	 TFWO+d4yNQ0Pg==
Received: from njb2app07.zte.com.cn ([10.55.22.95])
	by mse-fl2.zte.com.cn with SMTP id 6B2FNqmx002197;
	Wed, 2 Dec 2026 23:23:52 +0800 (+08)
	(envelope-from han.junyang@zte.com.cn)
Received: from mapi (njb2app07[null])
	by mapi (Zmail) with MAPI id mid204;
	Wed, 2 Dec 2026 23:23:55 +0800 (CST)
X-Zmail-TransId: 2aff6b10380b89a-a3842
X-Mailer: Zmail v1.0
Message-ID: <20261202232355597yBiJHMO2VzCQQD_sJdWdV@zte.com.cn>
Date: Wed, 2 Dec 2026 23:23:55 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <han.junyang@zte.com.cn>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
        <han.junyang@zte.com.cn>, <ran.ming@zte.com.cn>,
        <han.chengfei@zte.com.cn>, <zhang.yanze@zte.com.cn>
Subject: =?UTF-8?B?W1BBVENIIG5ldC1uZXh0IHY3IDAvMl0gZGluZ2hhaTogTVNJLVggaW50ZXJydXB0IHBvb2xzIGFuZCBhc3luYyBldmVudCBxdWV1ZQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B2FNqmx002197
X-TLS: YES
X-ENVELOPE-SENDER: han.junyang@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 02 Dec 2026 23:23:58 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B10380E.000/4jfhPB1tyMz4xNtR

From: Junyang Han <han.junyang@zte.com.cn>

This is v7 of the series. Patch 1 of v6 (firmware version check and
RISC-V readiness polling) has been applied; this version contains the
remaining two patches rebased on top of it. The review feedback on both
patches is addressed below; one item is not taken and is listed under
Review findings not taken.

The first patch allocates the MSI-X vector layout and manages the vectors
in per-purpose pools. The second creates the async event queue through
which the firmware will report events.

Some notes on the IRQ design:

The vector space is partitioned into per-purpose pools (async, RDMA,
vq). Event queues share a vector through an atomic notifier chain
attached to the IRQ, and the sharing degree is governed by pool
thresholds. The IRQ table hangs off a void *priv in the shared core
device: the PF, MPF and SF core devices each carry a different pool
layout behind that pointer, so a type-specific struct in en_pf.c keeps
the shared header free of PF-only details.

Changes in v7:
- Patch 1: select the vector layout from the device ID, so that a VF
  requests the 20 vectors it exposes instead of the 78 of a PF, and check
  the MSI-X table size with pci_msix_vec_count() before the vectors are
  requested. DINGHAI_PF now depends on PCI_MSI.
- Patch 1: keep the NVIDIA copyright notice on the IRQ pool code that is
  derived from mlx5's irq_affinity.c, remove the dead affinity == NULL
  branch, and make the comments and the overload message describe the
  sharing policy and its units correctly.
- Patch 2: check the valid flag of the message header before using the
  event_id, and clear it once the message has been dispatched. Remove the
  unused eq_table lock.
- The async event queue has no subscriber until the BAR message channel
  series; it is kept here because the vector allocation, the IRQ lifetime
  and the teardown order belong with the interrupt pools.

Changes in v6:
- Guard the IRQ table teardown in patch 2 rather than deferring the
  guards to patch 3, so the probe error paths of the MSI-X patch are
  safe on their own and bisection cannot land on an unguarded cleanup
  (sashiko review of v5).
- Review findings not taken from v5:
  The sashiko automated review of v5 [1], which was not posted to the
  list, reported four findings. The IRQ table teardown NULL
  dereferences on the probe error paths were real and are fixed in
  this revision. The remaining three restate earlier findings or
  do not apply: the BAR0 bounds item repeats the BAR 0 entry below;
  the 20 s legacy wait is the legacy-firmware detection itself:
  firmware that predates the compat region never populates it and
  the driver reports and proceeds in legacy mode after the timeout
  (see Changes in v4); and the health_version read cannot race the
  RISC-V core initialization: the readiness skip fires only for
  firmware with patch < ZXDH_HPIRQ_PATCH, which never reports the
  power-on flag, while firmware that does report health_version
  carries patch >= ZXDH_HPIRQ_PATCH and initializes the health
  buffer before the compat block reports ready.

  [1] https://sashiko.dev/#/patchset/20261014151200489685SCIlolykW0NGfL5EtQ%40zte.com.cn

Changes in v5:
- Drop __packed from zxdh_fw_compat and zxdh_health_buffer: both
  structs are naturally aligned with no padding.

Changes in v4:
- Fold the irq and eq table create() steps into their init()
  counterparts and route every probe error path through the same
  destroy() functions remove() uses, so cleanup has a single
  authority from the start (review feedback on v3).
- Give the pool name a buffer bound of its own (16 bytes) instead of
  sharing the 100-byte IRQ name buffer, so W=1 builds stay clean of
  -Wformat-truncation (review feedback on v3).
- Lower the compat region wait from 200 s to 20 s: the firmware
  publishes the block within 10 s of boot, so twice that leaves
  margin, and the wait now sits far below the 180 s udev event
  window raised on the thread (review feedback on v3).
- Wait for the compat block with a per-field readiness check instead
  of only the first dword: the firmware fills the fields one by one,
  and a dword-granular check can read a half-populated block (the
  "single write" justification given in v3 was wrong).
- Log the legacy-firmware assumption when the compat region wait
  times out, making the intentionally ignored timeout visible.

Changes in v3:
- Unmap the modern config MMIO regions on the probe error paths added
  in this series; they used to leak when the fw compat check or the
  RISC-V readiness wait failed.
- Skip the RISC-V readiness wait for firmware without the compat
  region: the erased patch field read as 0xffff and defeated the skip.
- Make fw_minor unsigned so firmware minor versions >= 128 are not
  rejected through sign wrap.
- Balance the per-CPU IRQ accounting on release, so pool teardown does
  not trip its leftover WARN; set the IRQ affinity for real with
  irq_set_affinity_and_hint() instead of only updating the hint; name
  IRQs after their pool instead of a hardcoded prefix; assert that the
  pool is empty at free instead of force-releasing leftovers.
- Clear eq->irq when the async IRQ request fails, so teardown does not
  treat the ERR_PTR as a live IRQ.

Review findings not taken:

- xa_alloc() with a NULL entry does not fail: __xa_alloc() turns a
  NULL entry into the internal zero entry as a reservation
  (lib/xarray.c), which is the reservation semantics the pool relies
  on.
- BAR 0 length checks against a truncated bar: the bar layout is part
  of the board firmware contract and the driver does not defend
  against a broken device, as settled during the review of the
  earlier device bring-up series (Andrew Lunn).

Changes in v2:
- Convert both firmware readiness polls to readx_poll_timeout()
  (Andrew Lunn).
- Read the fw compat block field by field through ioread*() accessors
  instead of an ioread32_rep() bulk copy, which misplaces the u8/u16
  fields on big-endian; no __le annotations are needed since each
  accessor converts from little-endian (Andrew Lunn).
- Use kref for the IRQ reference count (Andrew Lunn).

Junyang Han (2):
  dinghai: add MSI-X interrupt pools
  dinghai: add async event queue for firmware notifications

 drivers/net/ethernet/zte/dinghai/Kconfig    |   1 +
 drivers/net/ethernet/zte/dinghai/en_pf.c    | 121 ++++++
 drivers/net/ethernet/zte/dinghai/zxdh_eq.c  | 142 +++++++
 drivers/net/ethernet/zte/dinghai/zxdh_eq.h  |  62 +++
 drivers/net/ethernet/zte/dinghai/zxdh_irq.c | 401 ++++++++++++++++++++
 drivers/net/ethernet/zte/dinghai/zxdh_irq.h |  77 ++++
 6 files changed, 804 insertions(+)
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_eq.c
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_eq.h
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_irq.c
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_irq.h

-- 
2.27.0
