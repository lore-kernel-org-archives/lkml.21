Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820344;
	b=CSltR7zAW9PY+im2HIr3UQscJiLqcOJUCVHackfDYVeYSo1M2IBvM2pdapUNMNEUomz+
	 yp2ZzUKS9wNDOZr6+VfcykXaoR7WPOlKGQji02d0o+jyeaLFfel59OQIB2ms2Wyr1wHPL
	 lbo61lqN71geiGrcXPFzhAGtHtSDSV6A5sLe7SmYDekb5hy0VsjohYFljB6Pj8knd7kMs
	 z1tiCIBS3G/PXHLVrIujY14GI69aD/ACAaeQfl8nF0pZ90ppIZuJolB7avi3rFgPS96eJ
	 fUkeEz7lqfRrEPhLu/uVZkVrEGcZDKcfibvrzx9ePRUj6lu1hSm37CaLBH50quXeDvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1V8vmrs5E3DszL5WD89N+Y2kjAsVUUjvhmMcLOHDgqc=;
	b=dRogK6f2cHJuVGMKyxesBCueR+XW8Ry141B7MZzCLr6qsUh0NteVxRYLHTUyQ8d0cw8S
	 dl1RkTKlfRLRaJ3f0bnIEO/bh58efz4AkaprPUEuPfEx2+hHuFenZJeqL1fuoHqakVoiN
	 WaJbfqRXUrgLmb4yEAp5hNOSvLXbTAB1N4pPEVOyUW0FVSMA6Vkk1MJEeXjxyK4i4y02R
	 RwfbFTr4YBUIqKuVJ/XQTUE3RSDfsRTLxUOwLS5ygucWHCtTB5OkSz+YlS3+0npiTRQ3D
	 s6mxT8BMxJsi4fOj9RVoD7nMBe7jX4WiE21St0Z7VlmL2LUiwSQNeD5bZOrNOVJSjuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YXZbM8yD;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D84606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 16:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YXZbM8yD
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so4994153a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 08:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1798820343; x=1799425143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1V8vmrs5E3DszL5WD89N+Y2kjAsVUUjvhmMcLOHDgqc=;
        b=YXZbM8yDE1jDkylUdKa/6jFjgaBPSccUna9XBHG/P8RF/vp6t5BtHLydPronIiXKtg
         zUl3KC2neVwfJqIaqc9FHfPgz+hmiZ6VF9hyU05o4VyCM1MSCqDAJm/+e5qVin5EVN7b
         Cpt2cR5fS3BBjSdBgKkdTorO6c0oRkHCC6op+eOcGDHU2a5OCeP/ZaUaZKXErRwHSKuC
         j/u5BRD+XtKrhR+g5Da/Wqb9BCfxLO5kaMsQ6M0+HbVp+XbyLpQ7zEa9XkNT2BsXc7zX
         ka3k50hxxpy2KNnq4uA+r/ZCbcqFtFeAnHk0HfmdHKxbp0VHRP1SWz+wOl3PvltUqsBo
         YjGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820343; x=1799425143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1V8vmrs5E3DszL5WD89N+Y2kjAsVUUjvhmMcLOHDgqc=;
        b=GVhXoWSvLmousNg3CsDg4TwKA60h2srnIWnaD5f0AHc/axHto8fJvHyyIKwCJN+WGM
         /8SUmDYKcOu43bK4y2G5dM0W1miz1dHWAcclIp8vzD13ZNAuEP+pjibEd9PgwEsqCFZa
         +l5egkFb4s4geWytNGwldhu276V7T0EX1jzPZ2nc5d28A3U5BbjLERD3DwAu5vsQ1jRf
         6Nm/YaDAuaxITkWmYtqlburGDb1tmPBq/ee+z/0TMp/HZLuGQnYfAkDnOlTiGnQwOcmj
         f8bgyNIyllYuGRoJWHtBQVMigKLZLLda2+TGAGz4kyKmOXAGeq0fYD8XSx+FfzDV7/WI
         FEhA==
X-Forwarded-Encrypted: i=1; AL+hErFOO0ZGcMEh4js6u5c60v005VI7x9kdXlaP7wAtNJ7YaTfhA8gAttyHq4NbpYMZ6bn9EPlXpTHGIabj9BA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCgjwv9+VCs+kesODsOWGAWiFAlkkMNKcI9MHY54q0C0ZZ2bLh
	yv4PduMD6RcREiL6USVu1yLXvqsRr0CT1GfjQx7nnyvhL52smgBE6iWGrW4padVQeBM=
X-Gm-Gg: AZFdTZcPXSX/Ay2Bfuql6JJbOQko90l//lzKUlrFWJQ16BokEIb0XMPiGneO64zbOqj
	w+B3F2FkWXHhqsVrOlUrKlfiUiJ9CJSMZtJq9dNzii667wACNDStmnXBBAUDpNZvzhp5/hAopjw
	iQPRuC9FQyt/PqPtlc9Sf/RxAn6Apg5dRPBMyUWAamhXBhywJCVP2lTqeLG/ehvgzXQZOquATij
	q6/t9vg7/6Jqsa3u5ScKBukLOdcHyb3Jb+4zTLjvtvr1gumJzSvJ6C0j4la11KjjRmv3aNGieAh
	vcBD1Xa5ZQuUnBIsDQpiFUBf8Ghw8gIA8zY853WSJQDSh+UOolpKrgiU795ObH7jylcTghCTfh4
	W3Sguj+mAaUoI2oHDdXJDiuA4HAO75lFegpdbkT2pOJOprLW6+2bLsfLf9y6WoZpyNM5JW92zfu
	FWSx9yCblOhPqvvEPa1HSLxXS+dQsZBKONrPqY0tpc53i+W1Jb9y+DkIehBPOyvflN2qp/4JaTH
	OSGoQjB5u3sAVl2SqNPIX8IXB9ZgDFGLH51t7e5Dhfrw0CtMjMv+y+LfPIDFgIx0owQy9g8IDJw
	R+MY6NNn//T1FkcdAN4qDzXW5gXUNhQq05ozf9jl9wHMcApoMn41HjlNwP6v7tpyPZuZOIT2gdf
	/CIe5YzevNZNNp5luIl1iNrh/jtUEZyuDlbYW7GrNDNXrH/FkBcHHBaMFKtk=
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr17943232a91.10.1798820342751;
        Fri, 01 Jan 2027 08:19:02 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:9c93:44b0:4c6d:77ac])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm38014537a91.7.2027.01.01.08.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:19:02 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-rdma: reject a second completion for a command already answered
Date: Sat,  2 Jan 2027 01:18:51 +0900
Message-ID: <20270101161851.2088411-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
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

When a request owns a memory region and its response carried no remote
invalidation, nvme_rdma_process_nvme_rsp() posts a local invalidation and
returns, leaving nvme_rdma_inv_rkey_done() to end the request.  Through
that window the request is still MQ_RQ_IN_FLIGHT and its generation
counter has not advanced, so nvme_find_rq() accepts the same command_id
again: a peer answering twice reaches nvme_rdma_end_request() three times
for req->ref = 2.

  refcount_t: underflow; use-after-free.
  ------------[ cut here ]------------
  kernel BUG at lib/refcount.c:37!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:refcount_warn_saturate+0x9a/0xd0
  Call Trace:
   <IRQ>
   __ib_process_cq+0x139/0x480
   ib_poll_handler+0x6e/0x280
   irq_poll_softirq+0x2c0/0x580
   handle_softirqs+0x1ff/0x8e0
   do_softirq+0x41/0x90
   </IRQ>

Nothing is freed: the third decrement makes refcount_dec_and_test()
return false, so nvme_rdma_complete_rq() is not re-entered.  A peer gets
the report -- BUG() under CONFIG_BUG_ON_DATA_CORRUPTION, WARN otherwise
-- and the reset the neighbouring "got bad command_id" path raises.

Refuse a second response for a request.  blk_mq_request_completed()
cannot serve as the predicate: while the invalidation is pending the
request is still MQ_RQ_IN_FLIGHT.

Fixes: 2f122e4f5107 ("nvme-rdma: wait for local invalidation before completing a request")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Reproduced on nvme-7.5 (aa83af9da4f6) with a patched nvmet-rdma that posts a
second copy of a response while the initiator still has a local invalidation
outstanding, over rdma_rxe, two VMs, KASAN=y, CONFIG_BUG_ON_DATA_CORRUPTION=y.
The host side ran unmodified except for this patch.

  arm            duplicates posted   refcount underflow   duplicates refused
  unpatched #1                  15                    1                    -
  unpatched #2                  27                    2                    -
  patched   #1                  42                    0                    4
  patched   #2                  34                    0                    2

With no duplicates posted, both kernels are clean and I/O completes on either
side of the patch (no false rejections, no WARN, no reset).

Two things a reviewer may want to push back on:

- The patch escalates to nvme_rdma_error_recovery(), matching the adjacent
  "got bad command_id" path.  That does mean one reset per rejected duplicate;
  in the runs above the patched arm reset more often than the unpatched one,
  which merely replaces a silent refcount corruption with the reset that a
  protocol violation already earns elsewhere in this function.  Dropping the
  duplicate without error recovery would be quieter, but silent is the wrong
  default for a controller that answers twice.

- I have not observed the ordering where the stray decrement lands before the
  send completion, which is the variant that could matter for more than a
  report, and I am not claiming it is reachable.

nvme-tcp has been getting blk_mq_request_completed() guards for a related
family of duplicate/unexpected responses.  That predicate is not usable here
for the reason given above: nvme-rdma defers completion past the response, so
the request is not yet MQ_RQ_COMPLETE when the second one arrives.

 drivers/nvme/host/rdma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
index c45e45dec28789..940e1ae7cc61fa 100644
--- a/drivers/nvme/host/rdma.c
+++ b/drivers/nvme/host/rdma.c
@@ -82,6 +82,7 @@ struct nvme_rdma_request {
 	struct nvme_rdma_sgl	data_sgl;
 	struct nvme_rdma_sgl	*metadata_sgl;
 	bool			use_sig_mr;
+	bool			rsp_seen;
 };
 
 enum nvme_rdma_queue_flags {
@@ -1560,6 +1561,7 @@ static int nvme_rdma_map_data(struct nvme_rdma_queue *queue,
 
 	req->num_sge = 1;
 	refcount_set(&req->ref, 2); /* send and recv completions */
+	req->rsp_seen = false;
 
 	c->common.flags |= NVME_CMD_SGL_METABUF;
 
@@ -1730,6 +1732,15 @@ static void nvme_rdma_process_nvme_rsp(struct nvme_rdma_queue *queue,
 	}
 	req = blk_mq_rq_to_pdu(rq);
 
+	if (unlikely(req->rsp_seen)) {
+		dev_err(queue->ctrl->ctrl.device,
+			"Duplicate completion for command_id %#x on QP %#x\n",
+			cqe->command_id, queue->qp->qp_num);
+		nvme_rdma_error_recovery(queue->ctrl);
+		return;
+	}
+	req->rsp_seen = true;
+
 	req->status = cqe->status;
 	req->result = cqe->result;
 
-- 
2.43.0

