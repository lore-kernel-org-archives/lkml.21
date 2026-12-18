Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618484;
	b=0pdv9j3e3HfXnBklc1hxvldUxyxeRETGHOWOprPxftFu3lU2itOBsQzbwrkDPPb+HLUF
	 FHfyP9SLlWQabvviUIQLeNFKBNUukQYDQRvf8FGsSmOBwCLtjGgDID/vr+NPRnmQxNBBx
	 EOZEuvJBPIywFtGiUOBrH1Ivf5HJFn2GQfhDJ263hX5KY9bZco8NKsqIVm28Rbh3324dF
	 GtBjEjCs9+qjeQ1Qa5uuCPolMiw24uz6UfKvKQMxgEI8/7ODkJEQF7Y/ub/FDrI3LCvP4
	 EKdZ7rH9ujW7Zby2oMWx5pRYw+nh/1gPDJbfNmh1iZGY9hdpgZGtvkhTjrV4bR1k8gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rhzT4bzl+0yDLs77swBPPfy1+iEEZ+UCd9glMzQZ3nE=;
	b=NSEIwOEBZ3c0CafL1EshQJbNWrD0j20E+PylehHDfGh9V+lJPYwEXww8PD5zMDHWlBLe
	 3he7YLvUlJqeZPCYH5bWjFd+UeogA2Hn3pAfsdZpgO0WBn3dpD/5y7q5wDoHToUbxj//m
	 SyAYYqf+mQwBf+kN5oufuU/T/PoUvnCFDWkzGPRUwy0M37KkW8rm0HltEDKO2JGhh6JH1
	 jeMP406z182HTnGhCiJDXdYeOWrvA+YTEL58AroBena0LwgdKsudQqEGlkyFLB2A6xxxn
	 S7huVQuQOWLVvWHivjhVOQf8CmLVuoryCoPCRJOwBi+h7iaAwY5naiprPLf5JzF8f+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K6iTI4B5;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A88606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A88606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K6iTI4B5
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5365f9a04c5so26345981cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797618483; x=1798223283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhzT4bzl+0yDLs77swBPPfy1+iEEZ+UCd9glMzQZ3nE=;
        b=K6iTI4B5kB52Ex0y+5AM2Ic0KgQWniiqy9K08Hv2wppnX9f09i8Au3ABHTbyHfy/Pa
         RAbiXoUin7iJvvba7/6rqq07uPLui6xM/q9fEe25u+DcVuXCk/5nfvpala4FKO33Jq9D
         AAFjkYc+cdOXrkQC4xJd5FF6cnyFM7kASH/dKSJwPREVNP1ZI/2XUYl3WawYGxxgMoK7
         zgnlPlysqfWwZSPkaLPAFfGjgkf9s1sELkRt5nLB48mRcdUAkZuUuXJ4abxIg1Vrt8p1
         7GVsLr2DmfiWsx+01h3JNcpOEnjATqiWjntQqsYzT6zDMZuDEa/NmhQhnneDF3xYj28l
         Iepw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618483; x=1798223283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhzT4bzl+0yDLs77swBPPfy1+iEEZ+UCd9glMzQZ3nE=;
        b=FBNFzYkyMB9FdBo1CgyPDk+sezGZEiSyfe6OPGmcDY9fXKoGlijf3MIhJNv8YUbu60
         MkLdnVfQ+aDI/qMHmK2SxSxwAoQgKNDRRsOaoKxAzq46lzn6Y4QHaQm6ZElY48vJzsQM
         TB4UcFWQXmPVoNW8QaveKzxvgWDGtwjLq9emPLGOoauDbAoZ68uySxjbSRFLT+xIBF+u
         TjqaMJWZc+miFanlJBGsKSYWjv7N0/mSr47zT1oj1OVEzpy/AnN8Hv49BFd+4s0/2qPe
         vwqD7CvYkx4dBSoOJnBOiO2DwwOFHmfigTb4Fo0cR2fhxaJEFJEZeZW6BUwK1goxAxy5
         HtLw==
X-Forwarded-Encrypted: i=1; AL+hErHC0HG47U/vml43JP++oXzmMr9weA23JiiPlTK7TBwBIQWBJzFExIEyerT1meAQ5tCLGyORLITT8skKTpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMACXNx8VJYbgxGtRLf+LoMTa2jEywiR1fYn4K4KZBRyHJ3tQ7
	mIjRoaDwqEJpIvsO6OaAbobhpgPgkkUj3AIPqjGfI/KqLwHmYerueh6Kza1aMKhbAeS4852Ia4P
	bkbtSK/Q=
X-Gm-Gg: AZFdTZfbVpvhKJOFPQFpaU42BLJCGKA0SaqUmzj1dE1/RPWUKHDcZzX3IvJ213RLAyp
	hUYEXlrmMpCCEAhOs9ELvuRaTZtLhKxVjGKMkiZd9Fop0FMAmEjEHFkJwxppWLY8NUNDMuVNQ3k
	h9iRSVEFcroA5GiJe0BXdPdb8pWZrxPgvWP1wGmcywXQXrJkHIFzGV5zumvXs6d5ipX9HtgI9hK
	TdJvwaVb5nXrbyrTyW+k3Kv9ZP9QsGs72/+dCNPAgqTVPBJ4gfL5+gako96sQduk0EQRgJbeYX1
	VLAKoHLF+1fD2Zae8r467O2Hg4IzB7S20jV2Ru94OzqPahOJaoOSa7rAXOLKpgyrgjXGNIFBoZo
	0s4LHqOnR9GFREPdAqdT55uX0ehenzqj1KZJRt27OwGCP4wYVjLDfho0jPE1h5m1rwIfF491pr+
	RbUQAsJyvfn07v47AL6Oef5oUgPI8QluCP/TWIVpbKHZh7YnMy7p879aNnFHEut8N/fTy5Thdfc
	xeX5n+Zh1jEt6FDizDtVCMCbUu6JJvP8H6KwwGCl2AgGUkA4zOwps0PAHUm+Wi+hdh9xNo2JDq/
	i2eENbnWANlGwwcHMhRuXwR8txsa3nA90NiR92rk2bo3J6iJCx5T4cs+lZOhW7EJlQvE3/8yEBv
	GmYBF6m53lF2PCC9OYJpP6wv5aeF79xqJ2RHXLS9QKbKZ
X-Received: by 2002:a05:622a:1a9d:b0:560:2217:32e4 with SMTP id d75a77b69052e-5605082684fmr102798871cf.0.1797618482445;
        Fri, 18 Dec 2026 10:28:02 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3846:c538:3783:4275])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d190fsm76062586d6.9.2026.12.18.10.28.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 10:28:02 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvmet: pci-epf: complete commands on the SQ's bound CQ
Date: Fri, 18 Dec 2026 13:28:01 -0500
Message-ID: <20261218182801.61350-1-bugs@stellman-greene.com>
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

The endpoint records which CQ an SQ is bound to but uses the SQ ID to
select the CQ when allocating an IOD. If SQ 2 is bound to CQ 1, the IOD
ends up on CQ 2 instead of CQ 1. Use the CQ bound to the SQ when
allocating the IOD.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 94ee8708c91f ("nvmet: support completion queue sharing")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
v2: use sq->nvme_sq.cq->qid as Damien Le Moal asked; Christoph's
Reviewed-by from v1 kept.
v1: https://lore.kernel.org/r/20261216151916.84147-1-bugs@stellman-greene.com

Built pci-epf.o with W=1 for arm64 on nvme-7.5 aa83af9da4f6, with and
without the patch, with no warnings. A userspace test of pci-epf.c showed
an SQ created on CQ 1 completing on CQ 2 before the patch and on CQ 1
after.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92f..d876d28bd3258 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -664,7 +664,7 @@ nvmet_pci_epf_alloc_iod(struct nvmet_pci_epf_queue *sq)
 	iod->req.port = ctrl->port;
 	iod->ctrl = ctrl;
 	iod->sq = sq;
-	iod->cq = &ctrl->cq[sq->qid];
+	iod->cq = &ctrl->cq[sq->nvme_sq.cq->qid];
 	INIT_LIST_HEAD(&iod->link);
 	iod->dma_dir = DMA_NONE;
 	INIT_WORK(&iod->work, nvmet_pci_epf_exec_iod_work);
