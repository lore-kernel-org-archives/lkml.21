Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101984;
	b=kF47OdoNtdhdAm/43wgA4QK5tJO0Z1yxLvif/gRZPVXZf+fxgpqSgANWNd4IEqIGl/O9
	 pDZCUOVE2My+zPEdSnX7Dm/5LR0PxrXx9Jrv/pG9GaC09l99zdpnDL96xP483iAYc6I64
	 c3uL9nLunJN+zSB6w/6tQhLRIhlSNxv7FlTu/5BfzD31/UGnKh8HazwfUNYEcT0/AUHp7
	 ukU49TquH1vFPgqVLBr0lqduUVHjgZbU2fkPcg+Mm/zPFhlfkA0roa4TfHZ1nqPBIgFQ9
	 M/y4vuBDazPS8lX4Yt5ql5FMc4QalQv5W6L4kuIOpGGYTlT9uLOJZYLg2IMMVBtxZDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=4g/0bUVbli1EcHy9wp5qIsYhJup6jaXBigsO2F2D488=;
	b=MkmczZbngyPWkRCC37+5l2ZW1gEBfWkx/qNWYp6fIw7HRt8yk41bhbQ/2epxCetKgKM1
	 c5uEt9oCFrtlKy8ZtKLATnTIayGqJCnDCM/4uzekhv63qtFq9uBSF9fi9Ei9AQ1zMh6bj
	 LOxTuPPyFbXepyGVqDppIz5T9uoAMn3qGynIzEFq+fsfzv8JRhs+Qh4uh1QUeL18JArMV
	 nQ3skdovWDaqClKATQBhA3BCMuHjP3oHtfexLIFzYrLmzILQDntuJG0YDFLntxry47Ci+
	 sgIP8+jVilbjHBAHlx77rZQH0A2m9NeTNOqbqUNeNmQsGTEIvPR6XDu0xlcldWSswqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNs4wkti;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2587E606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2587E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNs4wkti
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f554371927so17349615ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101983; x=1798706783; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4g/0bUVbli1EcHy9wp5qIsYhJup6jaXBigsO2F2D488=;
        b=vNs4wktiy5YtV0tbdGNAplmf6QgPkC6JUx9mCRwIwbxznhCTujWD/2xNtXxAiz6YQl
         TP8iIkAtmgjJtjLv59egGwTm/mBo++4BbnjSqdpWvWGBiAY/sNYUshuxIk1j5DB73OFA
         ibVgn47ksskFu2hdblBSsnEepeOfAcsF7HD9FuSHFyo0gC/8meUXWbtBOZTYiI5UcqFm
         JXsHe/2sL6LQa4DLMxTVpXAls6L4qt8s3gNrprVcSmVt7FFrYbNJw/XTNM8AZIq8tzrU
         qmUh7dvDQgHJfYKRvDnXJ6UT5WTYX8Bpk7MCshZcoMm/lTyRqmmnX7ggt/jAzkcmrA3f
         q0zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101983; x=1798706783;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4g/0bUVbli1EcHy9wp5qIsYhJup6jaXBigsO2F2D488=;
        b=13C0q1G1BVYaWe0ny7Qf17cnXjJnzEhgM3GlbkFi+ZS4GCRdw1skkF/Str60eNkpbL
         yiVP8peWAKu8y7lHkSu48G1Z1YfhgH6caiHjlcmufUwH4smxNvzprpuT7LR8uYSAAdJt
         sQ1UJEy5ING8Rb/hqPJz1KuWAvtZXIfn49d3Q4thZcOHBuDXAQhRI4TOFBYWOtarxF+e
         HkMAbgRNk3BVdrt7kt0bid5L/W4YR1VobUQKOd2HV9OxeGcRYJDI0/rpJEzZcgjvJqSL
         mbh5CxIX9tNj5hmL4hB29EF1iXQz46fEn6G6nrgWTUPuIRsgLUDJ1enA9hPBmuRTdk1c
         oZ5g==
X-Forwarded-Encrypted: i=1; AL+hErE9r7RrPyV6iW0w72hO1NchwGwUcYn9HSXuv1Gdy9F3FEPoKQGiBMwKA2AMAJbQm1NoHyPVhFH2Q0MDRCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB1nSEG9VAKVsVg3z0WQF2UQF8V0qXNntFM6pRYHaA7JWtaRSa
	AoMR+I/2NGc137nBjNMXmkeJdaSCYGL06U7E0nC3H4Ob+jdXgWu6g7dg
X-Gm-Gg: AZFdTZd1Jzpqvnnwqx50/NzXEY1fKe6stLL3EBIyQNNKRUFBAAp4hZ5UV2juxSe4cZg
	Y6ZVtjGOtRd5Ska5ZOWow5eCMNquls3LPhTWiTF+8F7kXLtm9iuucCigoG60fOdHnAMTiLFsgzt
	28Qkfd1Bh6dls/gwEch1+oBG5Jxz6wIpZdTLgPawEs+MXvLjMQlp4PGiERTAAI/+3XlsimGsFWB
	OzkCBzAOWPBaeJNNj6DWTYr1SsQ/FSxJ/TVIdUxktgDeZPGwbvuhnOrZUF7dLW446ycnKMZMfb9
	b+ie1oLjKqZr3v5879/FlCfCRSwqvepqrKNw3H7ngU3kRcuC/4Z836MZ2v0L+H9RdbiRJbXLiTr
	fyEHeE99wqe9x/iJgHTR+aj6rCmzAryGw7mtzJwi0PIQuR5Hciwy5jQW2ESOhan3jDTqX/6bkoQ
	Pa4Ci4Ej8MFCLUSbcLmOqQev53KNjpC5zUGO+zLbtHAl83XHc0rPln7haWXA3nEuwna/lTAAbQU
	CadK4nwr2BnlwAVyMDk1yxwRyiB3zs1R6BbUlHfnsZHWY9+TvMBGZmhGGZSpBGLTrTsKrs+mf9E
	kQ77njDiKwspEyz//qT29cvBrX3VeqN/3zBOdyIXco0QxHdXh6Aj+dhwhmGHCg==
X-Received: by 2002:a17:902:d4c7:b0:2f7:15a1:50c9 with SMTP id d9443c01a7336-2f77215237cmr58717705ad.23.1798101983492;
        Thu, 24 Dec 2026 00:46:23 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm111639785ad.22.2026.12.24.00.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:46:23 -0800 (PST)
Subject: [PATCH] cxl/hdm: Hold the region lock when checking the decoder
 region
From: Alex Guo <alexguo1023@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
 Richard Cheng <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:46:16 +0000
Message-ID: <179810197685.3856667.3284225068817879188@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

cxl_dpa_free() and __cxl_dpa_alloc() test cxled->cxld.region while
holding only cxl_rwsem.dpa, and then read the pointer a second time for
dev_name() in a dev_dbg(). The pointer is protected by cxl_rwsem.region:
cxl_decoder_detach() clears it and drops the region reference under the
region write lock without taking the dpa lock.

A detach racing with a dpa_size write can therefore make the second load
see NULL, or see a region device that is being released. The argument of
dev_dbg() is evaluated when the dynamic debug site is enabled, so this
can dereference a NULL or freed region. The flags test has the same
problem. 

Take cxl_rwsem.region for read before cxl_rwsem.dpa in both functions.
This is the same order cxl_region_attach() callers use (region, then dpa)
so no new lock order is introduced.

Fixes: b9686e8c8e39 ("cxl/region: Enable the assignment of endpoint decoders to regions")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    d03fcf50ba56 (cxl: Convert to ACQUIRE() for conditional rwsem locking): 
      the current lock layout; callers that need both locks take region 
      before dpa (region.c __attach_target()), which this patch follows.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/cxl/core/hdm.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/cxl/core/hdm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index 6329eb3b9214..132c12d4ee18 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -597,6 +597,7 @@ int cxl_dpa_free(struct cxl_endpoint_decoder *cxled)
 	struct cxl_port *port = cxled_to_port(cxled);
 	struct device *dev = &cxled->cxld.dev;
 
+	guard(rwsem_read)(&cxl_rwsem.region);
 	guard(rwsem_write)(&cxl_rwsem.dpa);
 	if (!cxled->dpa_res)
 		return 0;
@@ -659,6 +660,7 @@ static int __cxl_dpa_alloc(struct cxl_endpoint_decoder *cxled, u64 size)
 	struct resource *p, *last;
 	int part;
 
+	guard(rwsem_read)(&cxl_rwsem.region);
 	guard(rwsem_write)(&cxl_rwsem.dpa);
 	if (cxled->cxld.region) {
 		dev_dbg(dev, "decoder attached to %s\n",
-- 
2.43.0

