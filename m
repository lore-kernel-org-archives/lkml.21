Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024931;
	b=kD1XhmflS2X/qfBYKgCzvZXXVPehGgyOy22x4tf41HlY6DDFugzixpI1f1/zPCbC+lCJ
	 VoNu4Ap2ktu21LRDl42+064Cwz8kxLD0aF64BeUcO01j+lrI109eGhb1IrAmmPb4t3O2B
	 3hDiieFQxyrFxdwAbqrh6ntQYZCZVtRuuYgjNxXQGr4BZhvrg4qb7/Ha4x4baQA6g2jij
	 7sNTxko4SAjOl42PL8zeKqq0OfCILJmZZ7tctbk9yNeY3MonMEwGxlAZIchvd8w3iKCoq
	 5GMwVC5VebpySf8dZrAJNkq//0mCwDhGYnLtSJ5uRMS/+ZUFbw66Q9p5+8NjMYhOdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IErD7/vQzsBPbBGKy6ge6w4bpz9nPJufGSDXf52rM6k=;
	b=y/JnK0aZC/lGMY6Ycas3iD2QOwcLKxwSCPb3YcFT4+X5Hw6Bu/Oi+Z2qtVBLZhz9OwvU
	 K7e9ASIAAyOifi9TZqO5fCY/QIdQK+TSw7LtaTL7II6z7nlrsn9rHFIs5sd2krtypo0cV
	 Q0qm6bknC3uaDjA5LkoLaHiWhGxZgdVobCB9Ie9ehPP4Ms5CQioWc4JalxfIH8lKMerDN
	 ea26R6D2kj5mZnaodj+g3n8aNbHAMIK7/UnN29VFGmBnasZlSGmbzwiLzeo3mXX8Izu/P
	 vb9DfSqYRVt42RBu4J8yBY0rTXQlJlkYVNGLnFwbGTDubcxaU2p+Ccp5PhVq5rwD8Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT2azQcP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC89606A31A;
	Wed, 23 Dec 2026 11:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT2azQcP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD4C1F000D9;
	Wed, 23 Dec 2026 11:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024930;
	bh=IErD7/vQzsBPbBGKy6ge6w4bpz9nPJufGSDXf52rM6k=;
	h=From:To:Cc:Subject:Date;
	b=kT2azQcP5dWv96bwXAU/SU7YtEINO3ZTtrTR0O/Ft///KjB6HLOPzIQM7GRq8wqXO
	 tLQn9ewAwA6V9eCTnpEj8dfuXJy4XcucT6o76Syors258FOCUaYHC8T+sZFVX7eSjP
	 Xrh8OMz5HmgGSwgiUjLDoQBU5ik2UiXSgsysZYhHuFn7oXPqw+z8dDLw8Ord8pwRxf
	 1eotLdGcWCjsFikJWTswhXiEFCeVU0o/c8IHOoNSgxu1xWUSdA89DDmgS5BZm3La5l
	 30HbbjrEbjcBimpZ6PESd4y/HbIcXzF758PrNAJkL9Y6TAWYG6ZyMrEj9fV5wssmt7
	 VPGK9rtdNrIAw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Javier=20Gonz=C3=A1lez?= <javier@javigon.com>,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Andreas Dannenberg <dannenberg@ti.com>,
	Aristo Chen <aristo.chen@canonical.com>,
	Jens Wiklander <jenswi@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	Rodrigo Zaiden <rodrigoffzz@gmail.com>,
	Sumit Garg <sumit.garg@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH v2 00/10] tee: Fix validation, refcounting, and lifecycle issues
Date: Wed, 23 Dec 2026 11:20:27 +0000
Message-ID: <20261223112206.439748-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

These issues were reported by Sashiko.

This series resolves ten issues across the Qualcomm TEE, OP-TEE, and
core TEE drivers covering input parameter validation, object reference
leaks, QTEE message buffer bounds checks, probe registration ordering,
workqueue lifecycle teardown, dynamic protmem pool refcounting, DMA
allocation overflow checks, and NULL shared-memory handling.

v1 => v2:
 - Rebase onto latest linux-next
 - Collect Acked-by and Reviewed-by tags from Sumit Garg on patches 1,
   2, 5, and 7 (drop v1 Reviewed-by on patches 4 and 8 following rework)
 - Drop v1 patch 9 (optee_notif_wait() cleanup) per Sumit Garg
 - qcomtee (patch 3): drop the redundant qcomtee_msg_args() check,
   snapshot msg->counts and shared-memory offset/size/object-ID fields
   with READ_ONCE(), and validate async buffer offsets, object counts,
   and consumed sizes in qcomtee_get_async_buffer(), async_release(),
   and qcomtee_fetch_async_reqs()
 - qcomtee (patch 4): synchronise driver teardown against racing user
   opens with qcomtee->ctx_lock/closing, hold a refcount on qcomtee->ctx
   across user contexts, destroy qcomtee->wq after unregister, and
   document the new struct fields in kernel-doc
 - optee (patch 6): move INIT_WORK(&optee->scan_bus_work, ...) into
   probe before tee_device_register() and call disable_work_sync() at
   the start of optee_smc_remove() and optee_ffa_remove() before SHM
   cache / async notification teardown
 - tee / optee (patch 8): keep min_size as u64 in get_protmem_config()
   and optee_protmem_alloc_dyn_pool(), validate against zero and
   SIZE_MAX - (PAGE_SIZE - 1), and round up with DIV_ROUND_UP() so
   non-zero sub-page requests succeed on 16K/64K page kernels
 - tee / optee (patches 9-10): split the NULL tee_shm guard in
   tee_shm_get_va() and the RPMB RPC error-check fix into two separate
   commits with distinct Fixes tags

Cc: "Javier González" <javier@javigon.com>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Cc: Andreas Dannenberg <dannenberg@ti.com>
Cc: Aristo Chen <aristo.chen@canonical.com>
Cc: Jens Wiklander <jenswi@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: op-tee@lists.trustedfirmware.org
Cc: Rodrigo Zaiden <rodrigoffzz@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>

Lee Jones (10):
  tee: qcomtee: Validate all parameters for TEE_OBJREF_NULL credentials
  tee: qcomtee: Release input objects rather than input buffers on error
  tee: qcomtee: Validate QTEE message buffer offsets and sizes
  tee: qcomtee: Defer tee_device_register() until probe initialisation
    completes
  tee: qcomtee: Release callback input object references on early invoke
    validation errors
  tee: optee: Initialise scan_bus_work in probe and cancel it on removal
  tee: optee: Serialise dynamic protmem pool teardown with
    refcount_dec_and_mutex_lock()
  tee: Reject zero or overflowing page_count in tee_shm_alloc_dma_mem()
  tee: Guard against NULL shm in tee_shm_get_va()
  tee: optee: Check tee_shm_get_va() errors in
    handle_rpc_func_rpmb_frames()

 drivers/tee/optee/core.c          |  3 +-
 drivers/tee/optee/ffa_abi.c       |  4 ++
 drivers/tee/optee/optee_private.h |  1 +
 drivers/tee/optee/protmem.c       | 23 ++++----
 drivers/tee/optee/rpc.c           |  4 ++
 drivers/tee/optee/smc_abi.c       |  4 ++
 drivers/tee/qcomtee/async.c       | 71 +++++++++++++++++++----
 drivers/tee/qcomtee/call.c        | 52 +++++++++++++----
 drivers/tee/qcomtee/core.c        | 93 ++++++++++++++++++++++++-------
 drivers/tee/qcomtee/qcomtee.h     |  8 +++
 drivers/tee/tee_shm.c             | 15 +++--
 11 files changed, 218 insertions(+), 60 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

