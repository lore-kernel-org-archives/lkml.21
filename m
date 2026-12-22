Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976311;
	b=uH0oQ3qn4QOcSHkU7ukLIiMzT6tjfR0yJIozaEYadbQZ5fFGXfhFyAqDIJSTFFvLfpSw
	 vtMhEBljNGiid+VVGFybp7LfbXKA2Nf8Fz/sHYl5Tz2lcruuPWWDt0EbxoLVDl9gEsqe8
	 aDaTgXzOXjudgUh40lQm7iqjw31V2KSBM6FRrCjNjoYeSrRICXasyddifsqf7lauwLQwQ
	 JGxIIRWyFiQe6SD8tPz1w6trt35tv6uG5k7M8M6iC/E/7BxFYFlDMNaZWc1Z2qOXiSrqC
	 84BeWBez7hTbdFshl7iU7ZFJUwmFEUNd9xbjdRKI72oPBqWzN97urXU1vJJqsGyo91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yCPlcgiP62VIwwvsly/iCGna9VjN3N/0OjQo0bKgLD8=;
	b=M5vAIJxmFtP8CFNcC3njSrs3Q0BJtCR6J+GIkf1T7Iovmw7DERolAJpBzbFtFh+nfD0e
	 P1ZppkZgT49r5zQA3ZAwEJCjoIIwNz3/6Ei+DlGIdiNBhu+aYZ20AYe2pm2KAn61Wg+gc
	 ybuzB7gaEIYhIr27fIIpaOlM+x55QvdIJ7Rpndw+Fi9N/zJ2kdV4WxGh/rG4aWky8UU5x
	 I/SB/4VyX+WyVjxTyMZnDslk+Bi0OYgPXy3BgOXS3k3Of0ZNw6dMDZ7sS94lUUwcsUO9P
	 Dp8tKHxkof91ogo9C8Rn8X7zQsxRlvwF76XMYss4L0Y6zI/We5YcMxNTazFdTDVTDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kb0/fYTf";
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24E4606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24E4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kb0/fYTf
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-7321702c4f9so747911eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976310; x=1798581110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yCPlcgiP62VIwwvsly/iCGna9VjN3N/0OjQo0bKgLD8=;
        b=kb0/fYTfFBnBh9YASljkWtjDgVJ7NuR9bugUiYBe1Xf5vl4/SiEizyRFWi8jZcY4Yl
         YP2CVNuCEmLc2zCKTYUQ1+LP6+QqEZLr+krFANblawpWiAP4GqhEFRLTHVCtGyy6Wkz1
         21t0sJsHEV+US56UAR4A6fMwAqz3ua0StF03bzQg/vEJworqGzvpPR+Q49NuqCoNbjgz
         Mypv0N1iw9ExoLZAJTxNZoRnXC23GGEyQ8dtIjD+Eg2dDMh2004/4pgpTmvDywwhj+YI
         N3uAToWI6mAKFq12/7aQFKDIpcQjOKlSeFVXVbwmqUBRbgxuYYeyZkURiENrVmxBhZ4V
         PrJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976310; x=1798581110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yCPlcgiP62VIwwvsly/iCGna9VjN3N/0OjQo0bKgLD8=;
        b=eHirDkjzeC225220V4KMKDPGpJomhHA+2Qgs6YswzJ0tWLnZtagkeEeA1rHtbGn7b9
         jGHWm0J8Om1Gb2CWEHelZoEC40P7+wmXSTb+J53L1TC/6hMABF0usTLDfanIDIs7xZg6
         AUDL4qDRcqHpnnuhA6fuATI/8ZdIyrTquV2jbAUk93ZLBHXkDj8vBofRxLTOlCUvCJT2
         ts39YJnPaDL0vVJ5UkGo4/N9Zkuv1kIx9XNyY9COrGcU0mmMcRjV5rUHKSPv0YeqFfJ/
         ZBBXyS4p0SaANBDWMRGHDRkQV6kOLHtffv8rF1bco0Ce9YEcdNIUGuLzEvwyJnhsnP2W
         C9Pw==
X-Forwarded-Encrypted: i=1; AL+hErGmZMsq5NPpHyg7P20ENaMqeLJJAmoTZiC8djrz+uTE2JF6BmNAmGxObaEBKWC08k5sPPgRMcpOHYyerYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSj4BODxhizT9ZmN+P+UGEtXzu6H0T7Wsn3lTqbcafWlkeuRB1
	3/SoET8RJhBT2wz0sM+hgxg9BXIcKwPiIkadtsAVrrjrRqiPJjlCl72+
X-Gm-Gg: AZFdTZfL52s70tKn3UvwAUn/ThU3fP5eAK3qyrETJglSTLDJ7xrFk5IWA0GY6I3VD4r
	AkCbs5Gs1o4tszuTKEgUrF9B8RoiH/2MHuzYjpuymG+xAj1uEwJh0FuwzlUQHPcOvq5MXclC+Xy
	la2eyGHBwcfoM+Xh3BZMTXdJPaH6QaaA5RryuydkCnUFgD1eqczaZ+WzjxoA2sPyijaU7exId48
	hO5wATRAJgIa6z3xa7i72OF/AOzU5h6vrj6YbdIo8fJgFbgN7SEfZSwlvKlWO8H1iOUeClnwA/o
	Ap1eUfQXj0WpMJtyDe3AZ1lFs6kJLZr++29bOE9JtxhsRjx5CMRoEfcfnSfDDAAn4Z7xpnXiJ/K
	Mj0ChJm5v20UGpLy24eBz4cbibYDLCjmH96atojndMGDalu5wBS9LmfyeRzaeoN6csNy74/s/DG
	vwl70Dk9Jo4AKXTQ5VNZR8zzeZjrU5erbjLzcgsNYbecd95AwwOLrbW99wawMFFjkXH75CAt4XV
	MMD9dn1N2mAw1Hiz79fwIIJnI6OMXGfaKwsA+RwOUVvaX9zRupT5cHthCYVraqIa+IPBcDPKEiC
	VowzAbJokA9Zoy/Fzf7qhOqluu1ZfevGc8qbnFeC7L+ZaE3v0p2kjzBTl1HnkU1dO1jFMQbJXXh
	UaxAQe6X26jqRRumG6JO3byECjwe6iCHAM3zfQ0U=
X-Received: by 2002:a05:6820:2221:b0:722:d915:6e61 with SMTP id 006d021491bc7-73ac524a3ebmr2056542eaf.25.1797976309727;
        Tue, 22 Dec 2026 13:51:49 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm12340904a34.6.2026.12.22.13.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:49 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Mustafa Ismail <mustafa.ismail@intel.com>,
	Shiraz Saleem <shiraz.saleem@intel.com>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RDMA/irdma: Also close the failed HMC object type on create error
Date: Tue, 22 Dec 2026 21:51:45 +0000
Message-ID: <20261222215145.2691323-1-bailuyao1997@gmail.com>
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

irdma_sc_create_hmc_obj() allocates the backing pages for every new SD
of an object type, marks the SDs valid and then programs them through
the CQP. If that last step fails (no CQP WQE, or the CQP poll times out
or reports an error), the error is returned with the pages still
allocated and the SDs still valid.

irdma_create_hmc_objs() then unwinds with "while (i) { i--; ... }",
which closes only the types before the failing index i, never type i
itself. The error goes up to irdma_ctrl_init_hw(), which never reaches
HMC_OBJS_CREATED, so irdma_ctrl_deinit_hw() skips
irdma_del_hmc_objects() and irdma_del_init_mem() frees the SD table but
not the pages its entries point to. The DMA-coherent backing pages of
the failed type are leaked on every such probe failure.

Close the failed type as well in the unwind loop, so
irdma_sc_del_hmc_obj() releases the SDs it set up.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU without an adapter: a test module calls
irdma_ctrl_init_hw() for a GEN_1 function against a software model of
the CQP registers and makes one "update SDs" command fail. Without this
patch each of 12 failed initialisations leaves between one and nine 2
MiB backing pages allocated, 39 in total. With it none is left.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definitions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/infiniband/hw/irdma/hw.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

irdma_create_hmc_objs() also returns the result of
irdma_sc_static_hmc_pages_allocated() directly, without closing the
object types it created. That exit is not changed by this patch; I can
send a follow-up for it if that is wanted.

diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index 1d57b3c9f490..13ec7ac3676b 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -965,14 +965,13 @@ static int irdma_create_hmc_objs(struct irdma_pci_f *rf, bool privileged,
 		return irdma_sc_static_hmc_pages_allocated(dev->cqp, 0, dev->hmc_fn_id,
 							   true, true);
 
-	while (i) {
-		i--;
-		/* destroy the hmc objects of a given type */
+	/* destroy the hmc objects of the failed type and all earlier ones */
+	do {
 		if (dev->hmc_info->hmc_obj[iw_hmc_obj_types[i]].cnt)
 			irdma_close_hmc_objects_type(dev, iw_hmc_obj_types[i],
 						     dev->hmc_info, privileged,
 						     false);
-	}
+	} while (i--);
 
 	return status;
 }

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

