Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287258;
	b=dRvLeMcTcFFgSoAyegVPjJXV86Jas4yB/vhazjApWI5vBhp3i9zRHvihquFWpsP5sdTx
	 0xzl3N24dRqpHjDBXyWlKtYi47gIhUFjdjDu5tyvp/INRu1D+UfFReuTEyMmtWTiRQU73
	 BsS6cHZNZDfSBM/g26UMx2yJoqElhbbjXJAh/Vsk57uuMOiCX3qV5r+658Spwb1m9XWXw
	 OUhdLbGdnl5ZosY6lK0nNmaczVbqpkya24EqyR98Okd3T37V0RhR8I3297Fq6lISntK/E
	 ywtrOpiCbZ/oR+R0oY/TpZY7/IjwLTxZFwpDevtTeU+Q0S18spln5dTXDpf80vomr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=TKHhCVeTSWj23+jLd5Y2yY5lHdvqLGESOz8eWyBoDEI=;
	b=kmHWPYELC4m9lrPhfkPdgMwPBpybphRvYkxlNpKlRA4Nhjt1HNYvreoIDoSmWJ8jtaPn
	 8dcTNVEc6FcCeBhd7xe/bvsjJ3qQCJfIGp30ULY62P3MdWjXLHPpRcnQPWToTtgxCKr7B
	 gOY3tORH9QllPsRC4lWa/mnzK/lso25UlRG20krD3H/9dlcqFKQUF+oqpYEkw2w8Pf6TD
	 Y2QN2xQoTcXfcIubUpIHermUsJLLrD/5NwFFmBXLvZvRdJIe4EiiQneW6uyN5w4zZOI5L
	 qi2guILe4mDMsahHjCnYg+CYE3yeaXKzIo7p/SChS3K22/RRPtJsyMTwSmsLU+4MASA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JScbdntv;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E545B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E545B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JScbdntv
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4a41f46d629so122938b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287257; x=1797892057; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TKHhCVeTSWj23+jLd5Y2yY5lHdvqLGESOz8eWyBoDEI=;
        b=JScbdntvgBOzEx4rAiGKYr1lmSIFz5qwTD7BQDRKsUX+PEaZ8esk8/AEkcLJb2HyaM
         UXoGwFxN0PTpCwqfKraVYZOA3aLYKuTXxcUbJNLgm+P0+zz9MYr3KMQrSlCBhIcyL/CJ
         76/3Ozt+mddoLlDe7zGaKxtVlNqlAMRlspGSNDxaS/lcJ3fdkYWXnGuZC4K4hvLdLBGa
         LY/CAx02WJoW+rWYocnwkNKTiVap9c34OQ5kOB6UvFFjO0dypE4CtZA9vefxJOvTgwMu
         Ozi/Ix0rVNSPlgTFNq/4f70Yu66iRS2ordfYu7Y0cRzhXbSWd2hTRoZlHFDyCWXJwMQF
         6aYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287257; x=1797892057;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKHhCVeTSWj23+jLd5Y2yY5lHdvqLGESOz8eWyBoDEI=;
        b=FiaG3+hz7fhgoDHot5EaDNCJEROK3Qlq0IRzWjdy2mk9DLHC9Grwxc1rIpn/O+EZXl
         gj354TRdE87QMU/HRivWtyg+VUfURaW17RJ67ipYQCLvRMj3QYuknw7Jpz558KECJgv6
         f8i83oySiraxJoSvRL1gfByyOwdBXwyG5e+T/n8TrIIzsBwgcJrJFZM7pOZF9itTeAjc
         ESlTGwYLS2FfJmaEjldRZHNdRIBgnlvH4bX4wv03h6L9YB48zrlMrol19UqKSa29V5BJ
         7QhMJVa2D3vwKCw1dOH0Vr7iL3+FRafT2yKNSI5Nox22ozK3AjF9HpEN6r0Fq+8LH4HZ
         fCYQ==
X-Forwarded-Encrypted: i=1; AL+hErE4YqoEqxNM2nDvJqYfAbWhNfgcyyfk4TKCJAd36FI9H+H9nzFFB3ZEkjzWPvXlgpzInjrCyztt+WOeV9o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+p1EE16VLKr7afdhfLM9Wa3FBEO1+Li2YWvfArJwvtuNIRHAK2
	YZxddOlhIb22kW6mBptIBw5+XeU5zZjcffFmJUJaKBlDU+em0F1EWuIb+yrD6M/c/xVNBm0vnyf
	zaA==
X-Received: from oacdb25-n1.prod.google.com ([2002:a05:6871:cc19:10b0:4a2:ac48:4d59])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1985:b0:56a:bf02:e4aa
 with SMTP id 5614622812f47-57fedb97babmr8842564b6e.23.1797287256662; Mon, 14
 Dec 2026 14:27:36 -0800 (PST)
Date: Mon, 14 Dec 2026 22:27:34 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222734.2474195-1-elkin@google.com>
Subject: [PATCH v2] drm/xe: clear backup ERR_PTR before retrying in xe_bo_evict_pinned()
From: Elkin Cruz <elkin@google.com>
To: Matthew Brost <matthew.brost@intel.com>, 
	"=?UTF-8?q?Thomas=20Hellstr=C3=B6m?=" <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

In xe_bo_evict_pinned(), backup is initialized to bo->backup_obj (NULL)
outside xe_validation_guard(). When xe_bo_init_locked() returns an
ERR_PTR on lock contention (-EDEADLK) or OOM (-ENOMEM),
drm_exec_retry_on_contention(&exec) or
xe_validation_retry_on_oom(&ctx, &ret) restarts the loop while backup
still holds the ERR_PTR. On the retried iteration, "if (!backup)" is
false, passing the ERR_PTR directly to xe_bo_evict_pinned_copy().

Extract ret = PTR_ERR(backup) and reset backup to NULL before
retrying.

Fixes: 844150c255c9 ("drm/xe: Convert pinned suspend eviction for exhaustive eviction")
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Rebased onto drm-xe-next (7f95ee3475af) to resolve Intel CI ParentTagMismatch; no code changes.

v1: https://lore.kernel.org/r/20261120192050.2868566-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/gpu/drm/xe/xe_bo.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..35d9df978522 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1768,8 +1768,9 @@ int xe_bo_evict_pinned(struct xe_bo *bo)
 						   XE_BO_FLAG_SYSTEM | XE_BO_FLAG_NEEDS_CPU_ACCESS |
 						   XE_BO_FLAG_PINNED, NULL, &exec);
 			if (IS_ERR(backup)) {
-				drm_exec_retry_on_contention(&exec);
 				ret = PTR_ERR(backup);
+				backup = NULL;
+				drm_exec_retry_on_contention(&exec);
 				xe_validation_retry_on_oom(&ctx, &ret);
 				break;
 			}
-- 
2.56.1.987.g2ec0ab4260-goog

