Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985725;
	b=AmWqHUWSNLB1u/ENYZkxDKttwJFx5mb75jRyFzM1GgMe5WqpzYFVoYmxE5fPgPR462VT
	 iJeLmafraW02hg6UEU9hCdn+SGMnqJ+fwLWx+3RlfPyx86agC2hYSlQ1UUVuVTl/1J6/v
	 0MX1L9S9xw2Ug5VF3veDs32t7ArY3PsNebWlH35VGjhgBetuS5BBxNSlB2sq5Zlh5R8J3
	 7YtpxMr0Tf7c2AwH4X91tdppPd0u+SLZn+7Hjq6sXSYDbBPeUCCFKNPhQFBglU6Wa82UV
	 oo3h2fTPiicnGSRw4Sj8yyBpUyKLecJ6S7/FhjM68Nepqmq9tk7HRy/nLXfd3854w2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RYcNth4jT8Ce1Q0ASJBKEacG2Wxgusxl5ru6nvJOYfQ=;
	b=haGRSy4Zf8Njk1i7s224pZI8/qd3MHDqO3ilykl3XM3NZF+AZxZcHptC3xQVTIRWzyoa
	 cnCQ+AKcSmLd6Po6q537W6eOmtJRMFrOvaAiPV5j5sFntFkSmQFE/tq4orHvllMT3FNKv
	 V8tLE3gjCXyxxdYly91nENYMN4L6C1B7o2sBlcW9cPIZnweIwHdwimTP2vRH5EfAxW742
	 QLmsNgzCguTUzKM7gWwg/SCussBChB2Wbdh2eQGGyhJY4tCXRrHJZm5WfRqV8eTyBQHeb
	 G7tIDAIeIIlE7VQw6OW/KBHeQTIYWX2WBhRfuJ/iHpM2fCubuX9h5VxoYFytipK248w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPoC8nd1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65599606A31A;
	Fri, 11 Dec 2026 10:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPoC8nd1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D441E1F0093B;
	Fri, 11 Dec 2026 10:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985725;
	bh=RYcNth4jT8Ce1Q0ASJBKEacG2Wxgusxl5ru6nvJOYfQ=;
	h=From:To:Cc:Subject:Date;
	b=nPoC8nd1+0mtERe0C6p9zEyLdOe3s6byR2nKMztJ/G9JQ7gd9LogI2c2oaGQqvTGU
	 908SBR7I/TsT2BAtygrAmRj4AF5T8AMPsdRVeN6dwTSZkHLjY/CyxZXDCZ4toiXfeo
	 NciaGEgRhuV91KmL66NtC2YwRuQCbM87+L+EYdyqJuER0C4awHGiCFjmGHfVGeajqh
	 KsPsVs6bqMClEKlJ/StqNMZOkQGjDSnEzSV2owcKTFhiTyn8nN9Lx2g+I7qwhbnGkM
	 ea/ohrN9SMzJ8EyxcCkNjxYVevuliTcveyGMMN6KOcN4cfKqvM872ZAfaGYtuiOUXX
	 +JyvMekA1Df0g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Aristo Chen <aristo.chen@canonical.com>,
	Gavin Liu <gavin.liu@mediatek.com>,
	Jens Wiklander <jenswi@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	Rodrigo Zaiden <rodrigoffzz@gmail.com>,
	Sumit Garg <sumit.garg@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 00/10] tee: Fix validation, refcounting, and lifecycle issues
Date: Fri, 11 Dec 2026 10:40:29 +0000
Message-ID: <20261211104200.3403178-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This series fixes ten input-validation, reference-counting, bounds, and
teardown lifecycle bugs across the TEE core and drivers.

Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Cc: Aristo Chen <aristo.chen@canonical.com>
Cc: Gavin Liu <gavin.liu@mediatek.com>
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
  tee: optee: Preserve notification arriving concurrently with wait
    timeout
  tee: optee: Check tee_shm_get_va() errors in
    handle_rpc_func_rpmb_frames()

 drivers/tee/optee/core.c          |  4 +-
 drivers/tee/optee/ffa_abi.c       |  3 ++
 drivers/tee/optee/notif.c         |  3 ++
 drivers/tee/optee/optee_private.h |  1 +
 drivers/tee/optee/protmem.c       | 17 ++++----
 drivers/tee/optee/rpc.c           |  4 ++
 drivers/tee/optee/smc_abi.c       |  3 ++
 drivers/tee/qcomtee/call.c        | 19 +++++----
 drivers/tee/qcomtee/core.c        | 66 +++++++++++++++++++++++++------
 drivers/tee/tee_shm.c             | 15 ++++---
 10 files changed, 100 insertions(+), 35 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

