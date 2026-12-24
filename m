Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102297;
	b=YYFbqs7zYw4nnxJK48PitM+llfSUharlTLlgjEVtYLTdm+tOVK0L6Y2EuihKmxNVHh7C
	 LyLHMGUY7dneFcQoj2gixkizBUd63rcRwHF2SHMdaIaVf7vw/RWYTJlkYav/dYgIz9w35
	 B6LpJelO81A5Vt+ro6wUdcbGhFoNlosKhacEnnBw8jgS3kmqg0JTFi/jgp8mxTiXRlXnl
	 dNWEg7zpzIkqUyNrklt+v4k62JQm+VQmgAMtcuKDQtof02CqHriEGynMVLFdqFigzTiQp
	 GUqF97/7ss5zpCOsbOgSd9902KKqrhdAOLyAK/HW1SA5u49HTlzIVIPk4gW8ZNqMqfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=4sAaBg0wkhFgRgugkdWFbI7Dl+PFenVr22NtxBfGkd8=;
	b=2/B7tqVye+eYVKJC/oLr9gDIo8Hz3lHPZD/NsxKgoZz3UHG99oe929Vv3TXFhlpg3eQC
	 MOjCaSd4tJk3Tx1JzOrsySh3GDl/JG4s1F9xplsQXqZmK3nD0+lEAs1of9gvojPm32dCo
	 qCE54hbNbkJyIu46mZ8agZ3ms7afNXuVqjWRtkdtYQqq952ufHOuJdC2NxdbBJqwRoKMR
	 6lu0f676P/ic1rXNXuhLCOZCz8Y7RsPpqh03AvJlqZ10Am89AiHO+p+yUbrUgdIYa+irE
	 3kjM5CtK9coYtGFIALpQoWWubXIEcuKpfbmq1PEwDPeZhBJXhwJvx7b3pE3Z1dX9jog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhJZQ92M;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AA0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AA0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhJZQ92M
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so2588590eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798102296; x=1798707096; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4sAaBg0wkhFgRgugkdWFbI7Dl+PFenVr22NtxBfGkd8=;
        b=OhJZQ92M1DU6ao/DtYVm77KS7gAv5RtPjk+16SF9CS2qAD6+FW7FIEe5O1YHo8BsaZ
         LEthjc7s+IMCmgHlzHa1F7JjxrNZ2SmKFWyeR4QAEAxmjeaYD7DUIaCk6OD2zA7rtSUw
         IZ49HtwlVS70S/V9LzIKXRJYSr2licUc7LNbRPALt6bBdhuRyU4RTfapSVitaG8AThmC
         xQc2gugA/FmeFoen8L+hssUMZAlrulvnXCYuJ6nop2x62lQ1RB6oPlkrUnzKiAFvR9qY
         vpAqX/Bl8czkrqbCHmrYfAhbB4AsG5OEa6SJBwcqb1b2zgNk41uv0DdZaDu0dxdEhNCY
         ZSYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102296; x=1798707096;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4sAaBg0wkhFgRgugkdWFbI7Dl+PFenVr22NtxBfGkd8=;
        b=DRtFRiWWbd58j4KEYdOrHYeRxNFem+SiROEybSQUb2xBy9RhxhnTgj3ttCKHD8lHU3
         r34gAPMi+LM/iD5eG00kjIvrXzKPk45wh8dhqM8LQ33JkY1ws2u7+OgL/0X3grEI/Nyr
         2qxQmCogN3fS+p+dt+rzfkTLMQ051bDp5g9JTtgJsi6icYwu3+Hs94uiCUYp9m1vZtl4
         JrvMObUhLq64824kIzj/99mLkIuDfF0hHsmEbMk3BbMhx+gtyFG6iFIRhxEywzNjlUm4
         fGgOvpGiRUm21iF2NsVu1dMxkULIN5RFUsHdeCn/SMluWI/396rAjKoLFhsWyYmV7UlX
         lPjw==
X-Forwarded-Encrypted: i=1; AL+hErFNM331KBFZzKE17XO5f+FhGdMoC2re9/a7IisPQgNGedeNRu/+CWbFYzjxpmBollLUJpyYHS5lA5cDMss=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEffY7npEqyBCCAOXIlw2th4w4m+bH2CkPqLrr1+4F5MpIG7mr
	xGNsfC+5Uepwj/d+mcrbciPv5mGVcPaSHQttadHpvzETkki+tILo0pUH
X-Gm-Gg: AZFdTZd8/iVt2AOA1dhxzNo4Gok4FC/r/L+tcX8JPAhb2AmV4/iBFvkoLTKbWrzp6+3
	n6OXoGudakL5cSTsbFGIelHdCx/6eVeGzqPz8MeJTdYPDdq8FpB9fz+scn/S3vOAExbd0sb1OTK
	IRWpU7hW6majIu3CmacdcBSnBFXwJ5p5F2x/fgM7HTA6J0tu2ymyAVr4V+EOGbjk6GPbnYCw+rx
	GZvP/3e16+kptaV0CvE35pm+zV+lzrfnHCtxQWuD0aQfKhSjDivArG5E5ZE7ifwfphCbyaHRBSa
	ElYwFeh/16caj84xqI+F1uoFriItCK+77N47tr/dli1nNdHj4SxmEixns6stdlJcNfWN+5D46Oo
	EILfC2iwvg06znlQ84wCGBlHlfQicHeBHxBc6y6+XfElFQp4mtyh+/MtcA54VN5IJJ5JXGUX7Zh
	nRJpQ/Djg67sFZ16Tf0WuccF7ioszfaZFsX5xprQpouT6pyszSbF8O/u3Fv8ORxYLCF0t7bumT3
	cDXBvMrG6hK4Q06LC6NAvZFMt8u5huxdtkEDHp/LoXpUGllcx+wpmQ+yrv0f5GywM9q10guJhbd
	Hf9qc1McG8ngVeJOklb1F/XTuxdBuJ5dnCwOtWqDpyaawQUmB7QXS5idPdDSeTR0YKHtBAqYu9r
	19PBlQqQ=
X-Received: by 2002:a05:7301:3c0c:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38b278d355cmr10249952eec.23.1798102295568;
        Thu, 24 Dec 2026 00:51:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm15059670eec.25.2026.12.24.00.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:51:35 -0800 (PST)
Subject: [PATCH] cxl/region: Don't read p->res after dropping the region lock
From: Alex Guo <alexguo1023@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
 Richard Cheng <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:51:29 +0000
Message-ID: <179810228961.3858999.16809764537767677485@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

cxl_add_to_region() samples the region state under cxl_rwsem.region
and then, after the lock is released, passes p->res to dev_err() when
device_attach() fails. p->res is protected by cxl_rwsem.region: it is
freed by free_hpa()/size_store() under the region write lock.
If the region is decommitted and its size reset while device_attach()
is failing, dev_err() reads the freed resource. 

Copy the resource while the lock is held and print the copy. The lock
cannot simply be held across device_attach() because the region driver
probe takes it itself.

Fixes: a32320b71f08 ("cxl/region: Add region autodiscovery")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
     cxl_add_to_region() region.c:3875-3889: p->res read after the 
	 scoped_guard on cxl_rwsem.region ended (3878); only cxlrd->regions_lock 
	 is held. p->res is freed in free_hpa()/size_store() (region.c:722, 748) 
	 under the region write lock. Trigger: device_attach() fails while 
	 userspace decommits the region and writes size=0; free_hpa refuses 
	 while the region is active, so this needs root and a tight race. 
      
    Build: Compile-tested with x86_64 allmodconfig: drivers/cxl/core/region.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/cxl/core/region.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index a048bd5c06cb..9deb414e1a5b 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -3839,6 +3839,7 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
 {
 	struct cxl_region_context ctx;
 	struct cxl_region_params *p;
+	struct resource res = {};
 	bool attach = false;
 	int rc;
 
@@ -3875,6 +3876,8 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
 	scoped_guard(rwsem_read, &cxl_rwsem.region) {
 		p = &cxlr->params;
 		attach = p->state == CXL_CONFIG_COMMIT;
+		if (attach)
+			res = *p->res;
 	}
 
 	if (attach) {
@@ -3885,7 +3888,7 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
 		 */
 		if (device_attach(&cxlr->dev) < 0)
 			dev_err(&cxlr->dev, "failed to enable, range: %pr\n",
-				p->res);
+				&res);
 	}
 
 	return rc;
-- 
2.43.0

