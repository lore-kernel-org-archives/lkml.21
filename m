Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242114;
	b=K9QF3CBbRQxszVCh7tkMML3NbaXsvVle5rpahfnijuq4pFgQWafTLhW2S9Tr+bNIHDLQ
	 j5whFPUOcHuuqeEvXgvd7GGl2QzpBmnb4IKFwuQlj7tg20t5dd+s6geCf7DuuiENo3tfp
	 E5Syi863b1D/feCgOrYkT/NiUzAiYYNk85ol58UMhlbZW6JVNRYbuILAHnTl8uxmN5dC7
	 +QOJCJOD5C96o+QfR86CKp/JZ8e25wz9KT+1MzDW6yMYrG9XTlH/d7uFRxqweTDjGOy8U
	 Z+Cp7rSG6PwFWDXkW6349aSwGDL/LxqpNA/A6ozYyBZgoeoSxVC0EBEeMG3SVO+WJ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QSkm6RUXYlv/0YkE4qluNX2Pqa058dem0uZytUTWz28=;
	b=c5ayTbT53FSlVtG/L0lRuF966o/1cHABwxrUaz8WMGlI9bei1oF+cu4ajXuus/f8ccq4
	 BTdfXOz9ymts9iYfW0fvdHGohEb8eU2jlu3pLrHwSF1kubPSfChVfEUup/Lgujfts84nT
	 SlD2MxCH/r3h4KrHpW7xG7SkstVmQXGH05y1zTLBEO4Aao2X8BI3ydSJrb1odMNLCnyU3
	 jg5z8sAp46BUNwWDvXzMLlrxfBAruWDbNpUN/TrHrGVOQQG1RyxfHLWcA0ZATEbV5nCsN
	 +VKubEymB/jrW6tRiaB4H11dvLKeSO+nyTKJRkwk3eFK7fn/CJNaCwy1urpijGAXAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=ILDhk08W;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5902606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5902606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=ILDhk08W
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9543c361cb3so450853285a.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798242113; x=1798846913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSkm6RUXYlv/0YkE4qluNX2Pqa058dem0uZytUTWz28=;
        b=ILDhk08W3RrmOTUlEoCsRsqxuMgH6iCurbVgNSfY1PKQs3TfZb4j+EBYMQX+dt+VQU
         oTipALRx9TGcXExZ5I/axeqjm40tAKd8+ZlwjJZrCUV4jpG6zqIX8TOXq1Tjpxz2OWIX
         m6Vs/ZxF+4apmqhBZnRS/lq7cSYFxNZQys82eprg/k//9ww/glYqSZmUVd7mvFQnW6nx
         aGXfxeQ5DP0T+ncO/D8hApKw94UD0qt42c2ikIhzH4B9ekGNc3dtacNgL8W5m0WU+Mb/
         VcMFspPqgNQkx50UrU+jXSSTA/Wkapf+cw4yh8DONkVCNnsJxWMTB9iRoPSmauHjOzTl
         hSJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242113; x=1798846913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSkm6RUXYlv/0YkE4qluNX2Pqa058dem0uZytUTWz28=;
        b=W00P1xIfPevBzyENLT2qi9NEdA+b3nkLdi8THTpygJr8E9gXOYvylBRLPofwLd2nYa
         cyr4g6XeSWWJ9DP0qPfsfKxBF1g0Q3GPxqpsYAo5F4tD0LGiXfTmOLuFjzoBOZByPuYy
         gWRmUIeAtYf5eyazhnlh7ibc21TDecalRv97639MtFNkRTgWtDoSylE7qfD/wPhtStq7
         k/0J80DXPH7ocBgqnS36fovADBOCGRkI0TkGJ/xCrJ6j28g9Rpunc8+wD6bY/X8rBq5/
         vq24RmzGR1pIWwmu50L8VAWfbT9MkeLpWmw5H7FYrJZsVVXSlSvkawXxZM7FEJ8hgvw/
         Rrkg==
X-Forwarded-Encrypted: i=1; AL+hErHvJ25T+UV+i8I7X/GC+mr1ekjaE+o0Q0U1J0R97bVM6Rm2u+ds7JdDpaj4c6D1tqJnikF3DKXU6vEFYn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzW9y6XEDMri85xHFHNbY9u3juntEZ03WFxdmlhA+ztfUATz+m
	ORywWPl9a9bn/14XVLc9KRq7brVCC33qBiA4czdoYLp+3zar1L3+JXJ7wOD4F2/1z7s=
X-Gm-Gg: AZFdTZdBXgDPzbpv4a41Wto+RICpAC/aa/Fk5o+dZ2mtpGhShHvRpTUEwCcwAEIStgC
	79kIGeJp81TT0RCcriq9ua7E9Nex5Gw/jplKeeU+dCsya+wgohFOHCC/NeCAZ98sTaAwxTq2iXP
	FsKZ3NuPAbi0pLK1BTa87Kc1YnfEKPC/SokHAGPVau4NasrG2EDlIXmSW/LHPVyLeQyKLPxq2XE
	mctXqOYDi4CnJpYaIL9663OANC5fDzDowUC6MB//7dEO6NpWranRjz7Kd5I/na36R2L5lyINJga
	GG2pTL7iSfbrpUOY/YBTi9Cb+iBbbEBZzmZMqPZkjgs39t18MHIfzwhwqs3F9FvWg7ZJ77mnMcL
	HMVcFJXAYLsRbdillmqhPu13KTfrU8ocVMhwLh6R1niXUWaD00LUIq/MDeWd6cHzwn3cbIU1tiB
	xUihTIugN2NWp+snBzM4vLy+A6u3QGDPcUy9mAge4Vp1uK7ARi+jSs9A0sO8RFwjg8Qu4Z3nQ9p
	4cpiyE4SfPpCV1a0tDTq6F7JKNaAONdzKWQumI2BD3OjGZM5Dk4caZ6e5LhzmjbmmLsOaHqRnsc
	mXgdFOOR8dmOKsjFm7YHPuWp9YVu0I3FPzB12hdjbJqgeJ6VjTDssk62JT2fkHHOd7N41o4Zjlp
	p8CTqhNLJpIUhsKyxbRMA48is
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr1733264385a.83.1798242112947;
        Fri, 25 Dec 2026 15:41:52 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm1595326585a.20.2026.12.25.15.41.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:41:52 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] nvmet: support offsets in Error and ANA log pages
Date: Fri, 25 Dec 2026 18:41:49 -0500
Message-ID: <20261225234150.77636-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225234150.77636-1-bugs@stellman-greene.com>
References: <20261225234150.77636-1-bugs@stellman-greene.com>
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

nvmet_execute_get_log_page_error() and nvmet_execute_get_log_page_ana()
ignore the log page offset, so a host reading either log in chunks keeps
getting data from the beginning of the log. Return the requested portion
of each log without clearing the ANA change AEN if the offset is
rejected.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 11ad507784ed ("nvmet: add error log page cmd handler")
Fixes: 72efd25dcf4f ("nvmet: add minimal ANA support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with all three patches on nvme-7.5-staging 51eeae9c13d6 in arm64
QEMU with KASAN: offset reads failed before and passed after.
A reproducer is available on request.
---
 drivers/nvme/target/admin-cmd.c | 63 ++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 33 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index 3285c4828018..515ad98f39a7 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -219,34 +219,31 @@ static void nvmet_execute_get_log_page_error(struct nvmet_req *req)
 {
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	unsigned long flags;
-	u32 offset = 0;
-	u32 len;
+	size_t offset = 0;
 	u64 slot;
 	u64 i;
-	u16 status = 0;
+	u16 status;
 
+	status = nvmet_check_log_page_offset(req,
+					     sizeof(ctrl->slots));
+	if (status)
+		goto out;
 	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (status) {
-		nvmet_req_complete(req, status);
-		return;
-	}
-
-	len = min_t(u32, req->transfer_len,
-		    NVMET_ERROR_LOG_SLOTS * sizeof(struct nvme_error_slot));
+	if (status)
+		goto out;
 
 	spin_lock_irqsave(&ctrl->error_lock, flags);
 
 	/*
 	 * The NVMe base specification requires the most recent error to be
 	 * the first log entry, so walk the ring backwards from the slot of
-	 * the last error and stop at the end of the requested buffer.
+	 * the last error and copy only the requested range.
 	 */
 	slot = ctrl->err_counter % NVMET_ERROR_LOG_SLOTS;
 
-	for (i = 0; i < NVMET_ERROR_LOG_SLOTS &&
-	     offset + sizeof(struct nvme_error_slot) <= len; i++) {
-		status = nvmet_copy_to_sgl(req, offset, &ctrl->slots[slot],
-					   sizeof(struct nvme_error_slot));
+	for (i = 0; i < NVMET_ERROR_LOG_SLOTS; i++) {
+		status = nvmet_copy_log_segment(req, &ctrl->slots[slot], offset,
+						sizeof(struct nvme_error_slot));
 		if (status)
 			break;
 
@@ -257,6 +254,7 @@ static void nvmet_execute_get_log_page_error(struct nvmet_req *req)
 		offset += sizeof(struct nvme_error_slot);
 	}
 	spin_unlock_irqrestore(&ctrl->error_lock, flags);
+out:
 	nvmet_req_complete(req, status);
 }
 
@@ -597,45 +595,44 @@ static void nvmet_execute_get_log_page_ana(struct nvmet_req *req)
 	u16 ngrps = 0;
 	u16 status;
 
-	/*
-	 * The header and one descriptor per enabled group are the only bytes
-	 * written below; zero the whole transfer first so the unwritten tail
-	 * does not leak stale kernel memory to the host.
-	 */
+	status = nvmet_check_log_page_offset(req, SIZE_MAX);
+	if (status)
+		goto out;
+
 	status = nvmet_zero_sgl(req, 0, req->transfer_len);
 	if (status)
 		goto out;
 
-	status = NVME_SC_INTERNAL;
 	desc = kmalloc_flex(*desc, nsids, NVMET_MAX_NAMESPACES);
-	if (!desc)
+	if (!desc) {
+		status = NVME_SC_INTERNAL;
 		goto out;
+	}
 
+	status = NVME_SC_SUCCESS;
 	down_read(&nvmet_ana_sem);
 	for (grpid = 1; grpid <= NVMET_MAX_ANAGRPS; grpid++) {
 		if (!nvmet_ana_group_enabled[grpid])
 			continue;
 		len = nvmet_format_ana_group(req, grpid, desc);
-		status = nvmet_copy_to_sgl(req, offset, desc, len);
+		status = nvmet_copy_log_segment(req, desc, offset, len);
 		if (status)
 			break;
 		offset += len;
 		ngrps++;
 	}
-	for ( ; grpid <= NVMET_MAX_ANAGRPS; grpid++) {
-		if (nvmet_ana_group_enabled[grpid])
-			ngrps++;
+	if (!status)
+		status = nvmet_check_log_page_offset(req, offset);
+	if (!status) {
+		hdr.chgcnt = cpu_to_le64(nvmet_ana_chgcnt);
+		hdr.ngrps = cpu_to_le16(ngrps);
+		status = nvmet_copy_log_segment(req, &hdr, 0, sizeof(hdr));
+		if (!status)
+			nvmet_clear_aen_bit(req, NVME_AEN_BIT_ANA_CHANGE);
 	}
-
-	hdr.chgcnt = cpu_to_le64(nvmet_ana_chgcnt);
-	hdr.ngrps = cpu_to_le16(ngrps);
-	nvmet_clear_aen_bit(req, NVME_AEN_BIT_ANA_CHANGE);
 	up_read(&nvmet_ana_sem);
 
 	kfree(desc);
-
-	/* copy the header last once we know the number of groups */
-	status = nvmet_copy_to_sgl(req, 0, &hdr, sizeof(hdr));
 out:
 	nvmet_req_complete(req, status);
 }
-- 
2.53.0

