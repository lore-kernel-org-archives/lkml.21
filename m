Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980826;
	b=5Gp6NmkkUdQcT3V6Sxq7nj/iEKN+yZJd+suQqygYNif7Zg7a26If/2yMayTi0CmC65hv
	 ytxwdySueVmduRLbEeSGuEpyam6fdog+/QL3HIS/Sdi6pJkzaShLqgg4b189AKxvNQmbo
	 fO+GQVyeKt4Br4s3qVsb/vJ3FQ9NDTFQPQvxkbw0J5KWNbDqTL9lffiVI7nc+AhbIwYa+
	 X1m9IMBopMQAmDTlwfnTQuIAz1muc3/LViUNqydyMItttfGgt1ZWe9YzHmHEA/n6pO1eQ
	 df3GyOmRtpBu7wnveJmLWM6ezRZ6aa/Yr6BJE4c+7T9RARto/8lDsRTMt9yNye1G5gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=0xw8CcEJYF6KszgcW/z185gfsfyh96XVvXb4Nd3HYUQ=;
	b=SEY5HVqVzjkekOrYgFk52zQ0WHald0iK2aaqlii5rFD6XyHZ8L9RDL5rfQ5ZDuQMXTq2
	 2Xn5i8WOQYxsh4lTFFWlyE0SxZVPZKAfLbqbcdPzwgYyqehI/zEeG4zYQH2L9rAqoB6po
	 mxDepDMltP0oNzs7Y3IjRDlop2yWaBU5tiGF3XEWtVR+7ypp1tSqwjT33RDl9wquvX/+N
	 JFe+jXuW87fm7MkMWLQDgGlhBqz9RMFrZ3+Jz0XgxI+ZvzlalW90CSQnMqbY69icyqExc
	 ka6O1NamaRJRBo3AHSj6/2kquynYl3JzUI6/Xja7kUGrhv481SZK/tAhDgYcbncV05Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=s8sSIt9c;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DCD606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37DCD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=s8sSIt9c
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4c685c751so84975267b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980825; x=1796585625; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0xw8CcEJYF6KszgcW/z185gfsfyh96XVvXb4Nd3HYUQ=;
        b=s8sSIt9cprrd62xKcmeaVS8/6zgVdCLzVR6+aEKKGaHixGgCMlK4ZbOERrjqIvXGqN
         ou5L5c//zq6blX/OVJJPG4uWoMCR3EO9Vl0G0M37eJglxVrtcWiEqQAlpIgX08bxqWRf
         7VQOMdZGCoG00y2dbGxx1mGqN348tTMDkldjg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980825; x=1796585625;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xw8CcEJYF6KszgcW/z185gfsfyh96XVvXb4Nd3HYUQ=;
        b=pjG2wmwH5n9aoxjuuy5HAmU4CvQNrBbocy2z2vLpZZmtdUhgtUbY7WeXHT3/LkIllh
         zHZl2ftQ3q16TvRfaiWkOvgwzNWvauyZea11qOzocr89njw4psBGX4tCyc/wIjy5OcKw
         wF8v24sB7gglbd8ZaePgFHpnOBqGCdoCIkIoZRZHmAgpkDb+Ckj1GeF1e21MXdgrKDX3
         3e9YL+ElMhEHcj3wnC4eyEnL3SRp7ellytYN9VRX+3o5j7FXhhvy4u6rzSMzWWkumZ2+
         wS2E1d5oxIpgmWneSBp3tVAwACZMimuTLJ/bqBHdOxXnffGETDm1+X6LzccdVDlOoDA+
         OPuQ==
X-Gm-Message-State: APuU4Z8huu0QKOfZWviBi7hVZEvzsFhKilzeik31nORMVG+/mXEWoHVr
	rKEYZCVJxxoDLnX3prUdQJCMeCgGuhT9n1Tx7k4pW6NBg5ZwkDmUC0gj+Fy6ZKcgerU=
X-Gm-Gg: AZFdTZeNJvaCdmcSAz4H2heBGdft6bo5oYjRDDiTO65A1WzvFr/S8uAyPaJtyjppD9o
	4ZVRf5Du3F3ktHu8N5XHsMPRrZVB2/mc97mD0+HBiFcSw/VKvUUYsaJGKCoZvnQ9SPDpT7CLjmO
	UUiqvBNtYE+0NQGAtOWPg1/nGysfJ2YDpravGNhqGpvwL642jGe4oCW+0+xPtVeShMC+mvXw3JS
	OkyQkW6T4sHaN9zEvnNYdCskyDoP3Mm9y6kNQCNg1mDu+ZIE8n4aQ5PTq54fURjFsL1JdyYCJfS
	gvMG4QJPODT7Z/vxZM7Esp8LkbYaq0QfK5P08dHFTkWRNloATb0iquXXk2szrPFTR5iBU3sIUO3
	AMAOIBZf63tVs1Xd0z7qO1j8LMk7QWUqn2qlW4fgNlP2tIZnQWLDJq7hdJCpZD/vuwiBICTwn4f
	+KFe0UidJs+PE/AmKV/leBeVESkzUptIRhRiiB4HmvB7kKRIRXdC3SII6wr5zY8TnDQL+j3i+2M
	7XXRvFq0Yl66on1J0KdbKvxnvs+WSkGL1OF8I+8DrTYaCfa+1vP5LLo4Ktqr/Hq9bc4siJJQ6Q9
	4xoFNmEY8if/Q5FdCWiZV9yHjOxOM9OLi143LJIZIKQSFlw3cwOkXcXugyc1y3+4rtR6L6dktxG
	gZKuvcdFzWLThinzpe//cnn1aTjsDemeH3d3BXY1rHm9FStBDTipAConnhhjuEuBPHBP9D4s8Y4
	TC5i+XlUeiZw61bRRqD9jp1GbfQhuFLlc1m66hTabSGRm7ncqvi7/n5E3BN9pmfq2OuZhq/KC6Y
	41+GAoIdFAWXgDKOvVvzHg=
X-Received: by 2002:a05:690c:6c92:b0:8b3:7782:675f with SMTP id 00721157ae682-8b5204bb6b2mr108620567b3.66.1795980824907;
        Sun, 29 Nov 2026 11:33:44 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520309d3esm120477107b3.30.2026.11.29.11.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:33:43 -0800 (PST)
Date: Sun, 29 Nov 2026 11:33:42 -0800
Message-ID: <d49050ef05ee5b92add1685d7cecad3634efdedd.1795963468.git.chris@chrisdown.name>
In-Reply-To: <cover.1795963468.git.chris@chrisdown.name>
References: <cover.1795963468.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] comedi: Reject MAP_PRIVATE mappings of the buffer
To: Ian Abbott <abbotti@mev.co.uk>,
    H Hartley Sweeten <hsweeten@visionengravers.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

comedi_mmap() maps a buffer that wasn't allocated for DMA one page at a
time with remap_pfn_range(). For a CoW mapping, remap_pfn_range() only
works when a single call covers the whole VMA, since it records the pfn
in vm_pgoff so that vm_normal_page() can tell the original pages from
CoW copies.

So today a MAP_PRIVATE mapping of more than one page fails with -EINVAL,
while a mapping of a single page succeeds and gets its vm_pgoff replaced
with the pfn. comedi_vm_access() then computes the buffer offset from
that pfn, which is well past the end of the buffer, so reading the
mapping through /proc/pid/mem or ptrace fails.

A private copy of a buffer that the driver keeps writing to isn't useful
anyway, and comedilib only ever maps it with MAP_SHARED. Let's reject
CoW mappings up front, as other drivers mapping pfns do, so the result
no longer depends on the size of the mapping.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/comedi/comedi_fops.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/comedi/comedi_fops.c b/drivers/comedi/comedi_fops.c
index d31214f1a8c1..862590dc7fcf 100644
--- a/drivers/comedi/comedi_fops.c
+++ b/drivers/comedi/comedi_fops.c
@@ -2527,6 +2527,16 @@ static int comedi_mmap(struct file *file, struct vm_area_struct *vma)
 		goto done;
 	}
 
+	/*
+	 * remap_pfn_range() can only set up a CoW mapping in a single call
+	 * covering the whole VMA, but we map the buffer page by page.
+	 */
+	if (vma_is_cow_mapping(vma)) {
+		dev_dbg(dev->class_dev, "mmap() must use MAP_SHARED.\n");
+		retval = -EINVAL;
+		goto done;
+	}
+
 	size = vma->vm_end - vma->vm_start;
 	if (size > async->prealloc_bufsz) {
 		retval = -EFAULT;
-- 
2.56.1

