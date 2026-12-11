Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014696;
	b=4ufuQM+KQXSWrbDCPukgGjNaZ2NQb+fyIKSCJHXQDD3/zJ+3bxYvtHOln52SV4+dUBhk
	 7e0EgEuvaSFWQ8EnyjH5BnyzD8OAgzorEZ9MpPHKE0MtmG9ttS7rwBB0NMaqT2MMPLEYv
	 wpyEfUVrlsyU/PLm9DxiKEHH0c4AZGiiOkcetN+UZfoM6TSbFlmkYnui4Ei+1xYh4mrTf
	 52WgyQMYeUAdY5AxQtP4KxN0KqI8Dvlnxer4bCQ1MBOFWc1+7shFC6CKnfVhdivzpX55U
	 0HPmXhJ8CyaPq8eP5BNpbFq+HCCTfkKIJVfa03OhKWxDaLTdkVaZtIE5iwpabSVH72A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMQ2FnPytoMNzFwPuV6ar5oTgSn8uG4mFLpMMvJ0Akw=;
	b=Opbdtqk64fZgfxkzge/aebidaEKmI5yeaCsxjtogThPoMuoByC4J0fVQNgDzf3ZM8vmc
	 STTEthRUw9eL+2jmInKXLSebajsuLRIO288bAldHdlzBpfy5wEtA5DvQJ9oOVWL384Jf8
	 CAlFmBEpvlUOtJkHmDAlPpd/0AUIo0CWYuwZe/BFkPs1f/IlCsPlOfi/bnWtvy0DOuCI0
	 uuAUi0rtNqxR1+49WDMY2wkh4DKPG2VhZooG17IKLZZeUM2OwC7aV18+S6plYkjxADEeL
	 mavnuPtQPhqUkqlwdwcj/wIfXW8cpQFs0vSDZ5iAhodWdAB+HHSV00m7aeGDOk+dubQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WfyRF6to;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFB7606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFB7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WfyRF6to
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94961ed97bcso134235185a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797014695; x=1797619495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMQ2FnPytoMNzFwPuV6ar5oTgSn8uG4mFLpMMvJ0Akw=;
        b=WfyRF6toEDiofSLJ6cagHFfPL8eXFd9t7Gd7+Ni+TrxtMuxtFpELlHEJQQfU8Krszu
         NGoSTlI9z21v8BLyfDrWHzP3Fj3KSHKyVgmypNHrjUvurhR1AWFwSpQRYd/MuW6KL/Be
         4PWC//uevUESwB80B3dhbI9NO20GYWGZSdAAFFLY/1J2ZNg7wGhByyZWGZN6ecOh+unh
         WcFA05/pjqskKhl0r26sKOWU15oUIHbks6bFnyJFmj2e2i7RVr11Aa906hswTW8yJw9C
         fND3BJY1au5bmOYsczol+3XSKNdZ36xKSd10nAvHdsmKlpWBowlPKkA8B5FTw7+mEtTL
         s9mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014695; x=1797619495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMQ2FnPytoMNzFwPuV6ar5oTgSn8uG4mFLpMMvJ0Akw=;
        b=HTDBvXwMIdkZjY0NyUJFsLezU4G+V0gvGHdcO30lEMVNkw0xORTEWGyHEisvT1ldsh
         nFs87x6G/I3qLhyNzqb41BJHTnF4eqpZicP3ckUd2/f8mJ7agNXvK9nTm5e0nhmZ/nun
         IMPy3SuUJFlvZANeirJHV6w05986S5+/49JZHtlGX0n+ngllT23lu/+iwx54lcJeEoBu
         X1sVYlVPqiSopUililGQByuuA4jibcC2O/0/3MElLvHzOIt05ocnzH24MuZ7NOI8MkZz
         tul3gC0gG5FL9nUvMuh5OTqrOqpRniv8u4LGh9Jiqmv0+HO7l3rTD+lZAgl/ZXF5j2Pv
         5H1w==
X-Forwarded-Encrypted: i=1; AL+hErGbJV/5VCukE+wHHpj+Rgj/3MPENweaTENB7YqqW2fpKOxZ+AXMj5izEfiNZcqL2zJd5iY5WNhbaZ8UAj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LBOo/0qhyxR8u2+TuEzlQyuuLrtWZDvd6pxqT5raLlOELMi9+
	T0eaONlClt46oVXau31FWd9sHfIBp5fuykUUstorxtPh0SB7FN6ffxZKGu7VcbVd9bw=
X-Gm-Gg: AZFdTZdlEJoIzpBhhkZtiPR7inKhCbUwFbY7/736W7k0/jGv517COYFG41HbzB7NWtA
	HO9jl+DYaH5CZiCvKmVqMnAFmbDVt1yVWSA/kt5lmxKZJ+CnO1Uz2QMohJU9sqYTlTh7febHDrV
	+gyVN8d58N9iRyzhR6trSFDL/3jn+qJhfQgWb2hqI2T9DfV+Fogv9OroJJh4gKnCbEm61D2QKHN
	BbxafVdnvGT7xg76pStkJ4eexCpCggcImNreM8fQUKrxUNl7Bu3le1oHY3JLJVMSxOj+j67MK5q
	9Av7/3GCoLbEiTg4BOI/4HV08N7FsoZmhvTPzwfbRX90HCEetm6Ltm03RjO/D9ytn3ewl33ARev
	tmdzo3adpq3Gdv7q/vAObbmPnkdwndNDeKys60ZgJTEsjIX3O6Ies2TQJJ/8DmJbR56I7ZKwhqs
	aq2vLd5raM5aHCgw73X6cbEUor6K9RzBAlEltd2IXz0jieLAfQUtcrai3so/+/T2Y5oRL09tZTu
	AJ7LcVdDNEz5PanHm/uoUizSevmd3S7iJ6DUOwJYiaJ44RGBpZktOQMunebediFhwzTySjgQ6JM
	kJrCTCCcshk44T9E5QleSvroWG3N4v7OYE2x+YK9z+eTASWIEhZyAiN3704Yr7fcSoJlk9d09GI
	IMBEnvQziaqlbMMhuqE6PeBPA
X-Received: by 2002:a05:620a:4624:b0:949:e399:dc04 with SMTP id af79cd13be357-94ae6cc19a5mr572011885a.27.1797014695458;
        Fri, 11 Dec 2026 10:44:55 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c16b13sm293796185a.29.2026.12.11.10.44.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 10:44:55 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: pci-epf: cap queue IDs to the allocated queues
Date: Fri, 11 Dec 2026 13:44:54 -0500
Message-ID: <20261211184454.74089-1-bugs@stellman-greene.com>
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

nvmet_pci_epf_create_ctrl() allocates min(max_qid + 1, max_nr_queues)
queues, but nvmet_check_sqid() and nvmet_check_io_cqid() accept IDs up
to max_qid. A host can then send a Create I/O SQ or CQ command that
indexes past ctrl->sq or ctrl->cq. Set max_qid to nr_queues - 1, which
also lowers the Number of Queues reported to the host to the number of
I/O queues allocated.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested in a userspace build of pci-epf.c (no hardware): creating CQ 4 on
a 4-queue controller overflowed under ASan before the fix, not after.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 4199fead04ff..9a834ada9b32 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -2084,6 +2084,7 @@ static int nvmet_pci_epf_create_ctrl(struct nvmet_pci_epf *nvme_epf,
 
 	/* Allocate our queues, up to the maximum number. */
 	ctrl->nr_queues = min(ctrl->tctrl->max_qid + 1, max_nr_queues);
+	ctrl->tctrl->max_qid = ctrl->nr_queues - 1;
 	ret = nvmet_pci_epf_alloc_queues(ctrl);
 	if (ret)
 		goto out_put_ctrl;
-- 
2.53.0
