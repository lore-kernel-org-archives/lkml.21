Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085655;
	b=nGvUf6s4m8me0RxgkRolIHU02sHOQ9wkooQdWo8GCWfk6OBdGQmEAdvWj/sOs69Gk8MV
	 LxkM1R8UTGnBxQ5Wwq7FiXYVxaMfRIn76sZTrs94VXQeF0Gb4knJnBBiaWBxA4tQFoFY6
	 nzd60PT+XUGv22UEU51Ou3UMwz4dQHzHolbWH5YDMSTJGgjdVJAxzaCMh/0cYcWngB5Zb
	 ijLEkDkRbqh+CYceQ1IzOLX60IF7fzSFwz0h3JjYT2++qswSOYY0u6dITJxbGDqZcPtwq
	 Y4YSEGixs5zzIol0axDzX9DVGj9wIQG93JIaGYLhJ7mrnZBBx6y3f03d12Q/m6iVdcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SvU0EgA88W/FLw0q1sB881E4M71KPVf2O7evzEpeu+Y=;
	b=Lz9POvlwLMenXrNJwmCl6xd2W+0O/VJEcw8WX5jisGvWCgHBvZmzWjJ94y6Hkzm7XX95
	 00T2cOLnYrqeHspj5d/Zs5RwoS34DESTlf0LW6TLUHSt0/eKsdQtVk3y5XxInoyUKAR2G
	 Cuzc0eNfpNfAj+60/kYS2PxOUzpX9+UVJ4M8dTN3BIdRLsVY/Y726a/cwzM1RXHbcNWnk
	 F81S3+JqbkfBiFjBvkl91e+8T/+hkTiy5xE6rxonW4+9L7xH/6A1aMAabuWe834yrJY1z
	 qAd8eJ9fmiJThwnqPv9g4zDTfac7915Kp/V8oltTCwejqx97ywdXt3PyD/gB6Di+jug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KzAKXmTL;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12AF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KzAKXmTL
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2662398eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085654; x=1798690454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvU0EgA88W/FLw0q1sB881E4M71KPVf2O7evzEpeu+Y=;
        b=KzAKXmTLtJprd9yUnHquXbqIX+1cbDE+X2B863HSLGJGnn3JsZ+97KTSs2Vw/T6V3K
         0PJ4SBeU7Ko5h7XFOYfy+sntPcdC/h7jaWBklIIYC3PpV/fSKtCEt0N13XneNSE+UQoQ
         vk+702pZYXKe5NgrNkHFKMSFe1ltFuju0nBihAP2iSdQRvpzefb89M2lyJ1STM4iAuXV
         IKqzF+4gzJRaQc85vnNMA/OiupvdvsIUGTKb8B8wIcw5xUfAk+tdAUeYt1HZQhaijMDD
         M0cEhECnDl2Fyft52rOh11YsOJnY0ETflBSzqugigJrtTWq8WsInQJ2emoTWs1u++xAO
         xSPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085654; x=1798690454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SvU0EgA88W/FLw0q1sB881E4M71KPVf2O7evzEpeu+Y=;
        b=jo7QliWfsLvOeDnZxgMgYXYUvp6HBGcOxJ5v7Ka8UYPOm9RwDaC1suEK67nz8yw43p
         1eVGqkQN8POkCVxgKoCF8u0zxbkrJZ+MdldBFMs7WGJvXhQo3+337MW5UA8yYBIG+Mim
         s3kcIFFYTTKB0w1N/PvdWgc7rlzPIIxNKPEe49lI9il9bwYFHsY5ETeiFZ/wBhrpS2zK
         7mxE0qtPdRjZYaYVgZsp4/JnXNAGFjLBMpYgMl3Lp+IcNSZ3/pCtM4n/GaUZAIfRAR0o
         IiDwfTVp84C5suC8rLSSbLz4qsd7JCPIV40KVLXUHw5e61UtGSnqehWRUE3bbwOxH02o
         Rqsw==
X-Forwarded-Encrypted: i=1; AL+hErE/WCAZrPS09kXr8Y5ZfpyhJId2fVwNPMOwTGoe+QBIn8tGzjDGHCCG2a3rDXKSGUZIUGyOCB6+5iRYETg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNo5fQkmnNYFzfw6ovjFKImD5LXmW86kVrI8ppWBWXRmSNqjls
	0/ZmLkU1pNWBLEXEcTgWyBh2+fRU7wySjj78F5QjA5hQv7oSj+5pffRF7P7UadeLpgqlafpI55D
	gFlmY
X-Gm-Gg: AZFdTZd2ZTlbSL2X9VkLoYTp6/DYnYONjwD/ii+SJeJOgSY2hdiAr2sxx90fibLnLnP
	Y0zF7ns37wtftaqXoJWut87oq2+lqxygf5WX3QlnBVMkH9Cyow+t9nzaqWRfdMbyXjb2kHxCoPh
	haRUjcsMihiB+CGGEFppuXRKDNdyztz/YRf/w16jrC1We20SfSczw17OevlhRrG6xDnqy9auj1Y
	46+Q2uEoecgKnKCO1vkwLACmVX82JR7q7IpJnnUPaLKqswWT3c5f8ZDsYdD6KU7faxvvT2fIWA9
	/ZQ0dbBGzvOGpsesKRP0OUnm0YYDmO/0hMwFe41fZK5BTmhlJZewJpe7xp2po9m+4f6TxP3rAgA
	xneXVR4+ie7BiGl/mCKlGm3l69CW32VKqPvj0o8bEcQ2M3ZzkscmZdFACnDjXYnHkwv4HTLv48L
	Ar34IY4nktNlWUx8VG86mPsje9ZKzUCtbJWNscrHfM4JrWBP5MzQqUo0o97eJInFdoIE3irQ+Ek
	ItRLQe2T7HDGeTHkARhb+1l8UtPVdIOXE0Y1UOJ57L45OnnDHYqGn1HvXLzAiJNtFxcMXsjpgJw
	43kBMrBZQ4ppfxgzSZGpYpmi9mwsVlu84FBbH24HaiIofRBIVLW6WZIK7+pTsJUE9WXo6jcQjBS
	TJfQ=
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr10671613eec.15.1798085653569;
        Wed, 23 Dec 2026 20:14:13 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:13 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 00/17] TP8028 Rapid Path Failure Recovery
Date: Wed, 23 Dec 2026 21:12:47 -0700
Message-ID: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This patchset adds support for TP8028 Rapid Path Failure Recovery for
both the nvme target and initiator. Rapid Path Failure Recovery brings
Cross-Controller Reset (CCR) functionality to nvme. This allows an nvme
host to send an nvme command to a source nvme controller to reset the
impacted nvme controller, provided that both source and impacted
controllers are in the same nvme subsystem.

The main use of CCR is when one path to the nvme subsystem fails.
Inflight IOs on the impacted nvme controller need to be terminated
first before they can be retried on another path. Otherwise, data
corruption may happen. CCR provides a quick way to terminate these IOs
on the unreachable nvme controller, allowing recovery to move quickly
and avoid unnecessary delays. In case CCR is not possible, inflight
requests are held for a duration defined by TP4129 KATO Corrections
and Clarifications before they are allowed to be retried.

On the target side:

* New struct members have been added to support CCR. struct
  nvme_id_ctrl has been updated with CIU (Controller Instance
  Uniquifier), CIRN (Controller Instance Random Number), and CQT
  (Command Quiesce Time). The combination of CIU, CNTLID, and CIRN is
  used to identify the impacted controller in the CCR command.

* The CCR nvme command implemented on the target causes the impacted
  controller to fail and drop its connections to the host. A CCR for
  an impacted controller ID outside the subsystem's cntlid range is
  rejected, so that on a distributed subsystem the host tries another
  controller instead of treating the impacted controller as reset.

* The CCR log page contains the status of pending CCR requests. An
  entry is added to the log page after a CCR request is validated.
  Completed CCR requests are removed from the log page when the
  controller becomes ready or when requested in the Get Log Page
  command.

* An AEN is sent when a CCR completes to let the host know that it is
  safe to retry inflight requests.

* CQT is a subsystem attribute in configfs, attr_cqt, and defaults
  to 0. Changing it disconnects the existing controllers of the
  subsystem so that hosts read the new value.

On the host side:

* CIU, CIRN, and CQT have been added to struct nvme_ctrl and exposed
  in sysfs. CIU and CIRN can be used to construct and manually send
  admin-passthru CCR commands.

* New controller states FENCING and FENCED have been added to make
  sure that inflight requests do not get canceled if they time out
  during the fencing process. FENCED exists so that the controller
  state machine does not have a transition from FENCING to RESETTING.
  Instead, FENCING -> FENCED -> RESETTING. This prevents a controller
  being fenced from getting reset. Only after fencing finishes is the
  impacted controller reset.

* The fast I/O fail timer starts when a controller enters FENCING, so
  the time spent fencing counts towards fast_io_fail_tmo.

* Controller recovery in nvme_fence_ctrl() is invoked when a LIVE
  controller hits an error or when a request times out. CCR is
  attempted first to reset the impacted controller. If it fails,
  inflight requests are held until it is safe to retry them.

* Updated the nvme fabric transports nvme-tcp, nvme-rdma, and nvme-fc
  to use CCR recovery.

* A controller can be deleted while it is fencing. The transport's
  ->stop_ctrl flushes the fencing works, so the delete path waits for
  the fence without holding any transport lock.

Ideally, all inflight requests should be held during controller
recovery and only retried after recovery is done. However, there are
known situations where that is not the case in this implementation.
These gaps will be addressed in future patches:

* A manual controller reset from sysfs of a LIVE controller will
  result in the controller going to the RESETTING state and all
  inflight requests being canceled immediately, and they may be
  retried on another path. A reset issued during a fencing window is
  rejected by the state machine.

* A manual controller delete from sysfs of a LIVE controller will also
  result in all inflight requests being canceled immediately, and they
  may be retried on another path. A delete issued during a fencing
  window waits for the CCR attempt to finish, but ends time-based
  recovery early: inflight requests are released when the delete
  starts and may be retried on another path before CQT has expired.

* In nvme-fc, the nvme controller will be deleted if the remote port
  disappears with no timeout specified. For a LIVE controller this
  still results in immediate cancellation of requests that may be
  retried on another path. A controller that is already fencing is
  handled like the manual delete above.

* In nvme-rdma, if the HCA is removed, all nvme controllers will be
  deleted. Deleting LIVE controllers still cancels inflight IOs, and
  they may be retried on another path. Controllers in a fencing window
  are handled like the manual delete above.

* Resets started by the nvme core rather than the transport, on an
  ANATT timeout, a persistent AER error, or a keep-alive allocation
  failure, move a LIVE controller to RESETTING without fencing it.

Changes from v7:

- Rebased onto nvme-7.5-2026-12-18

- nvmet: Rapid Path Failure Recovery set controller identify fields
  - Clear CIU, CIRN and CCRL in the passthru Identify Controller
    override

- nvmet: Implement CCR nvme command
  - Reject a CCR whose impacted controller ID is outside
    [cntlid_min, cntlid_max], so that the host tries another controller
    on a distributed subsystem

- nvmet: Implement CCR logpage
  - Reject a Get Log Page whose transfer length does not match the size
    of the CCR log page

- nvme: Rapid Path Failure Recovery read controller identify fields
  - checkpatch fixes in sysfs.c

- nvme: Introduce FENCING and FENCED controller states
  - Start the fast I/O fail timer on entering FENCING and let it expire
    in FENCING, FENCED and RESETTING, so the fence time counts towards
    fast_io_fail_tmo
  - A request issued while FENCING or FENCED is no longer always failed:
    a multipath request still fails with a host path error and is
    retried on another path, any other request is requeued
  - Update the commit message accordingly

- nvme: Implement cross-controller reset completion
  - Do not read the CCR log page unless the controller is LIVE

- nvme-tcp / nvme-rdma: Use CCR to recover controller that hits an error
  - Error recovery only claims FENCING; the RESETTING fallback is gone
  - fencing_work returns early if the controller is no longer FENCING
  - Cancel fencing_work in ->delete_ctrl

- nvme-fc: start error recovery instead of aborting timed out IOs
  - Mark every request aborted by __nvme_fc_abort_op() as cancelled, so
    a synchronous caller sees -EINTR. A timed out Set Features could
    otherwise let nvme_set_queue_count() bring the controller LIVE
    without I/O queues
  - On an association setup failure, abort the outstanding requests and
    wait for ctrl->iocnt to drop to zero before deleting the hardware
    queues, as the association teardown does
  - __nvme_fc_abort_op() uses cmpxchg(ACTIVE -> ABORTED) here, moved
    from "nvme-fc: Hold inflight requests while in FENCING state", and
    no longer returns a value
  - Update the commit message. Hannes's Reviewed-by is kept; the two
    items above were added after his review

- nvme-fc: perform error recovery directly from ioerr_work
  - Add ->stop_ctrl, which flushes ioerr_work and cancels connect_work,
    so that a delete cannot race with error recovery re-arming
    connect_work. ioerr_work no longer calls nvme_stop_ctrl()
  - Log a failed transition to CONNECTING
  - Update the commit message

- nvme-fc: Use CCR to recover controller that hits an error
  - nvme_fc_start_ioerr_recovery() only claims FENCING, like nvme-tcp
    and nvme-rdma

- nvme-fc: Hold inflight requests while in FENCING state
  - Hold a controller reference across the ctrl->iocnt wakeup, since
    completing the request drops the op's reference
  - Count an AEN op down only after the op has been reset
  - Remove FCCTRL_TERMIO and the ctrl->lock around it; nothing needs it
    once every abort is counted
  - Update the commit message

- nvmet: Add support for CQT to nvme target
  - Clear CQT in the passthru Identify Controller override

- nvme: Add support for CQT to nvme host
  - Move cancelling fenced_work in the nvme-tcp and nvme-rdma
    ->delete_ctrl here from the earlier patches, where fenced_work did
    not exist yet

- Collected Hannes's Reviewed-by on patches 7, 9, 11, 12, 14 and 17

v7: https://lore.kernel.org/all/20261114030454.2836543-1-mkhalfella@purestorage.com/
v6: https://lore.kernel.org/all/20260920182936.2317916-1-mkhalfella@purestorage.com/
v5: https://lore.kernel.org/all/20260712022437.3743117-1-mkhalfella@purestorage.com/

Mohamed Khalfella (17):
  nvmet: Rapid Path Failure Recovery set controller identify fields
  nvmet/debugfs: Export controller CIU and CIRN via debugfs
  nvmet: Implement CCR nvme command
  nvmet: Implement CCR logpage
  nvmet: Send an AEN on CCR completion
  nvme: Rapid Path Failure Recovery read controller identify fields
  nvme: Introduce FENCING and FENCED controller states
  nvme: Implement cross-controller reset recovery
  nvme: Implement cross-controller reset completion
  nvme-tcp: Use CCR to recover controller that hits an error
  nvme-rdma: Use CCR to recover controller that hits an error
  nvme-fc: start error recovery instead of aborting timed out IOs
  nvme-fc: perform error recovery directly from ioerr_work
  nvme-fc: Use CCR to recover controller that hits an error
  nvme-fc: Hold inflight requests while in FENCING state
  nvmet: Add support for CQT to nvme target
  nvme: Add support for CQT to nvme host

 Documentation/ABI/stable/sysfs-nvme |  26 +-
 drivers/nvme/host/constants.c       |   1 +
 drivers/nvme/host/core.c            | 252 +++++++++++++++++-
 drivers/nvme/host/fc.c              | 385 +++++++++++++++++++++-------
 drivers/nvme/host/multipath.c       |   2 +
 drivers/nvme/host/nvme.h            |  26 ++
 drivers/nvme/host/rdma.c            |  73 +++++-
 drivers/nvme/host/sysfs.c           |  26 ++
 drivers/nvme/host/tcp.c             |  73 +++++-
 drivers/nvme/target/admin-cmd.c     | 133 ++++++++++
 drivers/nvme/target/configfs.c      |  36 +++
 drivers/nvme/target/core.c          | 122 ++++++++-
 drivers/nvme/target/debugfs.c       |  22 ++
 drivers/nvme/target/nvmet.h         |  20 +-
 drivers/nvme/target/passthru.c      |   1 +
 include/linux/nvme.h                |  70 ++++-
 16 files changed, 1141 insertions(+), 127 deletions(-)


base-commit: aa83af9da4f65d3b75e0c7c1012d1423918c45ce
-- 
2.56.1

