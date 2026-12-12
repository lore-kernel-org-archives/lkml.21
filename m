Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045879;
	b=S/7Ho/d+AxcefhcZ3OV0Ie4/o3sh2GvX2HkW3ID+ZcbivXFyTpWMkk2LNhmWkY4eGPd4
	 obLY9cl1Bv0Zq2eCPQKKjV/kiONKGCqsRnZhZTC/TsOBs8T6FjY91MjQpJ9A2t/mTKqp/
	 9QUcf20kHfRAGIpY+Ma1xftoshs62dojKSE/WcFMQW3nnLn4o6WFL8d6Soom6N3D5nLPx
	 bpAbSnVYLzNWD3myGfsLbNzeKmJjVz4mL3QD134z/hTLwcIJvkcXcV6TAjOhJwnm8lyP4
	 yjj+ZesyGtUj0fwrDSa80C1JCoV8OBHBExO1nxG/FJzHT0Znv57rL+DJl2OdkjmA1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LlXmGihwcgW9Dgq7L/ZOWDJ0bYA4Yk0d4S84gciAQCw=;
	b=2RVZ4BmR4HK2gr+d7xqun/0i0Be1MCkZ0B8nZ+s32dYxIVAGixvqAigNhDIs4bXBSnTD
	 sKKJpGzNiBuLLp67AnNIHuYdnjgAagtEhcjiF9EuRviKK+/FrzTR7jvyVWEflzO2RrJr+
	 /43n7mjiyA/DE0vUsWRhcQzrjQXBPeUvRuLKaXD5FxaSYG2RC7PiL7yst+YTeuFWwOBsj
	 cnesTa+Yb0K5399+p4zzeu61K3X41Me8qAExyjHG067kD5FRM0pdYAeiNN0rLWULDRVnl
	 OMmQnMlE9/yZcm/xVZjmLUzMvLcTWega3DebWH/Pg1oskkgCYOaWSkuNWDpYGfUcJqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Z/40tp4P";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F5C606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z/40tp4P
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-930c0f9c1b1so143931885a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045877; x=1797650677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlXmGihwcgW9Dgq7L/ZOWDJ0bYA4Yk0d4S84gciAQCw=;
        b=Z/40tp4PYsh56UVT980bKnrLq+QW8naS2I1YCMHORfEVKmbKG5rpHn4ybyD6MQyfKn
         3tQkSAfyBKF6RpwKdxCsxPJMqwPUQwuWMWJWQ9NZU23TaJgE5m4vfsBsSTUL90TyDg8F
         5z/cTGsSjv3+vvcZTwNByepxkt8ccuEsVND5iXDhmxqxMrz4pOwJmV6KBmJyJ9C8++EI
         DX/yh0De48j9fpwgiCCbCYO67zV/dKT+Hu3SDy2JvGgmhhFQ/Vkbv+S8v+Mzgq0hRt0p
         zv9PXgEDVd0EYnBenu0cuOSF/nZCFYUQtkPLFABSQn+SPEsoHMeZqPzRV0AHCoq2i6pm
         LipA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045877; x=1797650677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlXmGihwcgW9Dgq7L/ZOWDJ0bYA4Yk0d4S84gciAQCw=;
        b=F0qlARTxKevtSCXpZiuKI6lBJsjmJMvJJbSbw+X/VV5l4xBNVuMcRfRHJXh9vXUy5r
         GzQNBUOXE4aaOJTXKZF7EPw3t0KIEuEkmXZbWqkhWxV47y/k+3wCZD5ygGHHQ318VD73
         vIsL1JV8rUliuW6Wia6OjazyE7Er9WFeKRsiytPZfHaF1J9hWQwiYdTFsfCosMEAszXg
         bHjCSWiEnG+xCBP8v7+XZfkP/umho/rbmH3y+jsZhSMmhwY2ivDXFllX33Dk+YPnAGX3
         7HQtgRn5fygsGctS9bS+1LcUNtUjlbgeCvYi1y4SL6DsdQz9+OdEwiKXG1yMT/KdIgMf
         Hq0A==
X-Forwarded-Encrypted: i=1; AL+hErGOxqmLmg+/OUAl5L4xSHd4W9b5GuuP9UBe2oSKUHbwoMX93IXFD+nUAPSjhKZ97hzdHmJ4VHc0XTik+Pk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ex5VGZHocUeUc4jjridmtzsxSCfGpWJojsXFWy5uggKIfy/Pk
	/vz1fv0YTZUmM2gIPLFi7CsOsOeA//4Z0ew6m8uhdhWpWZODjRKK2IaNxPjpWPiAbSA=
X-Gm-Gg: AZFdTZdaOSwaRbVccBQZ2agmKemZN1zXZvBdegiHfQzpj+7Zvi2dHh0s3pE93p5lKNz
	LLeUoGil51baAnIE7zwiZfOqdeGvlI3QPyQ/kP71TekLpTFpvHh3nJcEIdywllGv5OPJbSadcfh
	O8xEQuaJURUny83xaMnK01gNyEeilqGrfaibB+sARiB6yUlxHEjnjlZVFP8cRr1wuqFCC5QD86U
	Jj/tDSKou6XPYyQ6TmcNUVscpuSQ2LCVt6gY2DqmhLwEMF+pL+f46ZZuee1rm5462+DBErjBjd7
	UGxgCTQL3pLQIYWcafojmpV2nPtafn2wL+td6ElqzTdg9RFfsuDfyeTf99nb/PrgxaFHNg23RPh
	6RAKf1S2TWQCkhN7HLr6MSszyhwH0Sh7T6ZVmbdW9LSCpY8WQ0Iev+gD8BDpbwUWp4MDNyMrbzc
	hYwQSsKGC52dNxLti4FdhYRvXBMEFMU/2L8upBH2sCDej4tZSI90/sOXBMVJ7RuDWsMvsXpIML9
	59rWC8lIfdIaUuVu8ET8q4z6wNcZ5WgQVJA48wAx0rua/nFbxLtSkcljEUOLsTpMTAwmI38HB+x
	Oj4En9Ta1O84ezQ5Ygk/u3/xLFPBCmjNzcfkOI1jmc8Mmba6SA+a/mXxkQ8oq/xT+7L3CiFz3tN
	CuA==
X-Received: by 2002:a05:620a:7004:b0:94a:d8ed:ad7f with SMTP id af79cd13be357-94afdf3cd4dmr38877685a.70.1797045876711;
        Fri, 11 Dec 2026 19:24:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fb8sm380722485a.11.2026.12.11.19.24.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:36 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-rdma: reject inline data on admin queues
Date: Fri, 11 Dec 2026 22:24:35 -0500
Message-ID: <20261212032435.8982-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

Admin queues don't have inline pages, but nvmet_rdma_map_sgl_inline()
doesn't check whether the command is on an admin queue before mapping
inline data. In testing, this caused a kernel Oops in
nvmet_copy_from_sgl():

[   37.875755] Unable to handle kernel paging request at virtual address ffff700200000000
[   37.875758] KASAN: probably wild-memory-access in range [0xffff801000000000-0xffff801000000007]
[   37.875760] Mem abort info:
[   37.875760]   ESR = 0x0000000096000005
[   37.875761]   EC = 0x25: DABT (current EL), IL = 32 bits
[   37.875763]   SET = 0, FnV = 0
[   37.875763]   EA = 0, S1PTW = 0
[   37.875764]   FSC = 0x05: level 1 translation fault
[   37.875765] Data abort info:
[   37.875766]   ISV = 0, ISS = 0x00000005, ISS2 = 0x00000000
[   37.875766]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
[   37.875767]   GCS = 0, Overlay = 0, DirtyBit = 0
[   37.875768] swapper pgtable: 4k pages, 48-bit VAs, pgdp=0000000044d58000
[   37.875770] [ffff700200000000] pgd=0000000000000000, p4d=10000001000b6403, pud=0000000000000000
[   37.875774] Internal error: Oops: 0000000096000005 [#1]  SMP
[   37.884829] Modules linked in:
[   37.885258] CPU: 4 UID: 0 PID: 119 Comm: kworker/4:1H Not tainted 7.4.0-rc6 #1 PREEMPT(full)
[   37.886350] Hardware name: linux,dummy-virt (DT)
[   37.886723] Workqueue: ib-comp-wq ib_cq_poll_work
[   37.887293] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   37.888171] pc : kasan_check_range+0x98/0x1a8
[   37.888711] lr : __asan_memcpy+0x3c/0xa0
[   37.889124] sp : ffff800080eb7710
[   37.889537] x29: ffff800080eb7710 x28: dfff800000000000 x27: ffff0000ecc2b230
[   37.890260] x26: 1ffff000101d6ee8 x25: 0000000000000001 x24: ffff0000ed244800
[   37.890897] x23: 0000000000000400 x22: ffff0000ed244800 x21: ffff801000000000
[   37.891690] x20: ffffde780dbc7320 x19: 0000000000000400 x18: 1fffe0001c096d48
[   37.892199] x17: ffffde780e8cb6a8 x16: ffffde780e8c926c x15: ffffde780e8b53c8
[   37.892702] x14: ffffde780d432dbc x13: 0000000000000000 x12: ffff700200000080
[   37.893130] x11: 1ffff0020000007f x10: ffff70020000007f x9 : dfff800000000000
[   37.893560] x8 : ffff8010000003ff x7 : 0000000000000080 x6 : ffff700200000000
[   37.893990] x5 : ffff801000000000 x4 : ffff700200000000 x3 : ffffde780dbc7320
[   37.894426] x2 : 0000000000000000 x1 : 0000000000000400 x0 : ffff700200000080
[   37.894883] Call trace:
[   37.895045]  kasan_check_range+0x98/0x1a8 (P)
[   37.895315]  sg_copy_buffer+0xf0/0x1b8
[   37.895548]  sg_pcopy_to_buffer+0x14/0x20
[   37.895791]  nvmet_copy_from_sgl+0x70/0x104
[   37.896052]  nvmet_execute_admin_connect+0x204/0x544
[   37.896350]  nvmet_rdma_execute_command+0x1e0/0x334
[   37.896647]  nvmet_rdma_handle_command+0x378/0x9e0
[   37.896937]  nvmet_rdma_recv_done+0x288/0x794
[   37.897201]  __ib_process_cq+0xc8/0x1a0
[   37.897434]  ib_cq_poll_work+0x48/0x148
[   37.897667]  process_one_work+0x5f0/0xcb8
[   37.897912]  worker_thread+0x3ac/0xaa0
[   37.898147]  kthread+0x36c/0x41c
[   37.898345]  ret_from_fork+0x10/0x20
[   37.898566] Code: 14000004 91002084 eb04001f 540006e0 (f9400086)
[   37.898930] ---[ end trace 0000000000000000 ]---

Reject inline data on admin queues by returning SGL Invalid Offset.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN, sending the
Connect from a modified host: Oops before, SGL Invalid Offset after.

A reproducer is available on request.

 drivers/nvme/target/rdma.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index f386c388da18..42d0dda0e589 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -877,6 +877,8 @@ static u16 nvmet_rdma_map_sgl_inline(struct nvmet_rdma_rsp *rsp)
 	/* no data command? */
 	if (!len)
 		return 0;
+	if (!rsp->queue->host_qid)
+		return NVME_SC_SGL_INVALID_OFFSET | NVME_STATUS_DNR;
 
 	nvmet_rdma_use_inline_sg(rsp, len, off);
 	rsp->flags |= NVMET_RDMA_REQ_INLINE_DATA;
-- 
2.53.0

