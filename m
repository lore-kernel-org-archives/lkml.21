Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792856;
	b=Q78lUEHQWv3W3C4YJ/wAzSSSxFQknFaX4NhvncgUcQ7Y9upAn6bym6a0cDgkIg+2yXaF
	 ymY6klONtWj1XJz7EQq0VqrNK1YVkD1Z0yXwcyMsTYmGoLszUIXQnPeLUhTPD2uFRfkzU
	 uguXXXH2HeuCVTmjlpv6wG/cPLGsiE8VJ9tJUtkgGWNrG48SHwbqB9hCnp7f4LWsEo4dH
	 EvwiIdToGWQHh6bsK29MMT9aEiwWpZ0LQCKM9fy89DXjGnnyf1rsUF1Yh6VLxTavDS0v7
	 PrP38j7dhaBZe9GuDvPPlbSclqSTkWsNE1ztmJA+0yFlAWiSgz8IBY5MQ8IaSXyRwBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5fUZp7aLArAUyevC3FRFfF/2XkfjunU4/KriwZrNMc8=;
	b=mcOflrOsqCDzRLoGb9OKrrJ22NOa1/Ay5a9texhDtzSCxS+yiBWIEklOHWtbq1BbZF5g
	 S0GKU8xhoLQhRugc98U1areIZSRFmt8EcujUchJ9fOEFH3bqbGNFl5OTeFZs2M7/1GvSt
	 bR1dq6Y9a12teGE13O4Bnk6hf3s3IGSxqJWpg4qVEQWGZQWRdKe38WHaLsINByNHhH3Am
	 pkmWx3B+LrNlPuYWdz/TjO0vGIoVMHEsABE3cz74AeoBpyXQ6l0sL0ZoYmNHk/RWmAVAc
	 7tg9scX6mU4++2VYhDstjrJXQ9BUj6F0hcToxLWq5HmWAIrc39P8tjNpudHHnkkmlLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMJod2WR;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291D6606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291D6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMJod2WR
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-48ed0b68895so2551229fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792855; x=1798397655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fUZp7aLArAUyevC3FRFfF/2XkfjunU4/KriwZrNMc8=;
        b=RMJod2WRvA/2+BqrJWxzt5U0tw5m1BpniNXLz1RGtUcXN1b96oaFGWxGxx6p4m6MLU
         3RijUgvNJsknZhuCaXu1MU/IiiHC7UVsc+V1whEZemDVf0z2T0dSK1fnWvL34TRFJffR
         cOGCCMT9D2tRUJG+Ce+eEkfRgy28NGk/kEnRCl/WyGt4wBpcTDiTpSwxqk71lKPI9shp
         8UfmJuJi7nUtDNxHcHv6rbTjQ81Ii6B8e/eH6trXAr7uEXwEsJngriwmBtUFz/tV63R7
         7VY9H5PjmuAW4J2L7ye570jyG1B3suAPvdvgP1MfIeZspL4N7/ozs9urGojd/HWVrgJt
         M2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792855; x=1798397655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fUZp7aLArAUyevC3FRFfF/2XkfjunU4/KriwZrNMc8=;
        b=beuSC/nMMvkVVB5z2qb1VgnnkZG6Oj0ztv5EmTK8uCO81JSrfiuba7BxTjFGM8yHBw
         O7w1VtVsxi/4uLGww/F9GYdOhaD34HN1tOpzt7jmRSnx47q7XhXmdorpQWAF7n/LKzrB
         t/x0GdUYDyDp/f09xB7bmiuy4d4A/OP0fYxqWnxcdQ8+iqVu+Sc7tDae0WvoFfzSQkgK
         ERpLEYFQNEr6lHyASfe2eMCSbluP3PqyJs8SVdeJmwDCMgo05t6A7tEpSGV+YQD52oGW
         1eMU1L2L/xX/Gd/Y1FXXy+rW3Fzp6c2kVfyYt1ckJcKLfi7fUwl+KI1QIYzNxyCfXZda
         QLYw==
X-Forwarded-Encrypted: i=1; AL+hErH93YfkzjJNP1i0rxEiCiIOO7UcQBN6Bjd6aTtsNRTpStISOKBSZ1vZZ4Ku/ebNf2MFPVrxj2yStHRpgKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKYUDg4j8ictn8b7gbDX9B4cLWk2WRRMq8xdvfd07BBWCziUSr
	s+j0LXa0w8QEpXjeJ7q9hk8ARY16zmRnyjqG+ybvMAVSYjbAF0MLzYSG
X-Gm-Gg: AZFdTZe+1XIfH46Qna6BJMK6mGoJyd80Og1bHGiWxOD4mf3senl5evyS0cDtYg8kFsc
	gx88TKRjgLXsgOqeXEuY65bNpujSMB2YJODxAUwYTagO7oltl49nnHWh3EWmFZ3OTyKsC3roKGc
	eXTW1kWoqn1xaiu0zF2pL8x/7yZskl4wUVQ902SXJ0CmAh+ggwls8d3WSDHNQSPLteTU6WDARg3
	R/qRfwy+G+vD+RNXg5trxICP47hndL73fcCrPIt0/jyuw4tV46grjhlaCFg/ofe6k+Za7Fw5/Aa
	KSRm6VTARpFkC3hzLq9xcK8rKlMht8y+7vT5Rry3SFLVlCRdO+jOiqFNqIe0HaKkqkFYqH1pqss
	Y00gAcvTMN6yatRwuI9F965Fzohmq0KgRNEQ3I5tyHXOAI4cbSHTxP00TBLqEi7IxlaS7K63pxM
	g0CCj3FICQdpL1JSJmZHV64rjQdmiqrzZV0b08nzwF+W6xP5L5Faed9Ap3PdMnZtFxiQwiEoIOJ
	n19uEw2UjWo8EOkmlcLrbPmH90UJL734y7YA9IdIHkcBjpevK7TWy2LnnUeAe26cFA2bfABYR7H
	sLdY4q/VQNSm+ACcpF0/VFBzqQmJ1vYwL8m3Pct9bhQeJg9MBIYyOtcJaLn4P7/7H/wfjVhW52r
	W3aWUIjgOja/7u9tzog4hEG2VVWZp0yAjfXnHMVc=
X-Received: by 2002:a05:6870:21f0:b0:49e:691c:1bdb with SMTP id 586e51a60fabf-5121e80bef6mr4081365fac.32.1797792855015;
        Sun, 20 Dec 2026 10:54:15 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm5326183fac.3.2026.12.20.10.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:54:14 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Yuho Choi <oss.patchbox@gmail.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] bus: mhi: ep: Fix slab cache destroy order on registration failure
Date: Sun, 20 Dec 2026 18:54:09 +0000
Message-ID: <20261220185409.3912428-1-bailuyao1997@gmail.com>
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

mhi_ep_register_controller() creates ev_ring_el_cache, then
tre_buf_cache, then ring_item_cache, but the error labels release them
as ring_item_cache, ev_ring_el_cache, tre_buf_cache.

When creating ring_item_cache fails, the code jumps to
err_destroy_tre_buf_cache, which only destroys tre_buf_cache, so
ev_ring_el_cache is leaked. When creating tre_buf_cache fails, the code
jumps to err_destroy_ev_ring_el_cache and then also calls
kmem_cache_destroy() on the NULL tre_buf_cache, which is harmless but
shows the order is wrong.

Swap the two labels so the caches are destroyed in the reverse order of
creation.

This was found with an experimental script that looks for error labels
whose order does not mirror the order in which the function acquires
things. We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I have no MHI endpoint hardware. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, booted with slab_nomerge, with a test module
that fills a struct mhi_ep_cntrl with stub callbacks and calls
mhi_ep_register_controller() with the N-th allocation made to fail
(fail-nth), for N = 1..151. Without this patch, each of the 4
registrations that fail while creating the third cache leaves one
mhi_ep_event_ring_el cache in /proc/slabinfo. With this patch, 6
registrations fail at that step and no cache is left. Not tested with a
real endpoint controller.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 62210a26cd4f ("bus: mhi: ep: Use slab allocator where applicable")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bus/mhi/ep/main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/bus/mhi/ep/main.c b/drivers/bus/mhi/ep/main.c
index 4be20c368536..f84e409e75e0 100644
--- a/drivers/bus/mhi/ep/main.c
+++ b/drivers/bus/mhi/ep/main.c
@@ -1587,10 +1587,10 @@ int mhi_ep_register_controller(struct mhi_ep_cntrl *mhi_cntrl,
 	destroy_workqueue(mhi_cntrl->wq);
 err_destroy_ring_item_cache:
 	kmem_cache_destroy(mhi_cntrl->ring_item_cache);
-err_destroy_ev_ring_el_cache:
-	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
 err_destroy_tre_buf_cache:
 	kmem_cache_destroy(mhi_cntrl->tre_buf_cache);
+err_destroy_ev_ring_el_cache:
+	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
 err_free_cmd:
 	kfree(mhi_cntrl->mhi_cmd);
 err_free_ch:

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

