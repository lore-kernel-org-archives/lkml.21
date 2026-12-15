Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341117;
	b=RtaG73kNcbf5WBuvl9Cdofvh/nO/EmmvGheICIYr4ZYFfBMNsYfc2Tzle7kHmXYlkCbc
	 HSZLezHlitiLfi7kfg2KC/wSk6Ur2M432+A0dTmY0xxeC0thR1j5hTEJdOey/ONB/Gp9a
	 Wg2wK+EWYtNgT8+CsD51aajrT4ZTQH9GDQYTaWwEIpDW3y/s0nIKtHKvHljU3OlalPw8w
	 hqKt+IoxiPRz91TRQhHKx9r6wX+3dt4eFiHO38lYXodE1LY2R50gkXjrZSp8iMZLWWQSU
	 0ov91Mr7AFezcU+xAFary8aK+d0txpkbRA3PNzQdZ9LJqnTtaRtPRzwpuDli4fJ6DRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341117;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asPuktblQg2FN2HCSxthX04hA8uVEor75UPg8s0htIw=;
	b=UAFaBMqodd9N8oNaZn/1H78OPuHKHgTKQ5MzurPMyBLhumc7UzTOhMnWUcwRmtnsAdVo
	 6WDeT/3NIQruf9qiqmSDi4AT61d+PNIlcFKCzi/FM7mQUuINE5C/ttDeCHd0RixS7g8wv
	 lN9WuBCu19tTfAYVJjueQAnMn4cSyeG53Y15dP8OZhjd5lmtv3CqnfsW5EvMLcGr0+tXz
	 VyI7qvYccIHP5wys1h4+eQ8Zo8OM5+6gx/cKRmPpjw4n4NPElsR/Bk9q/UymGoUveidpm
	 GAinBZMt0/eGUFol/J1mlw9HEC/0LD0hMi7JFHs1WENUKe+bCQQKrafJSBjICyDq93Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.com;
	spf=pass smtp.mailfrom=yandex.com;
	dkim=pass header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=svUcmIap;
	arc=none smtp.remote-ip=51.250.124.101
Received: from forward105a.mail.yandex.net (forward105a.mail.yandex.net [51.250.124.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F17606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=svUcmIap
Received: from mail-nwsmtp-smtp-production-main-84 (unknown)
	by forward105a.mail.yandex.net (postfix) with ESMTPS id 75C13147E11;
	Tue, 15 Dec 2026 16:25:06 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id tOYI4BGXK4Y0-wcXGaqu1;
	Tue, 15 Dec 2026 16:25:05 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1797341105; bh=asPuktblQg2FN2HCSxthX04hA8uVEor75UPg8s0htIw=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=svUcmIapXp2TrDNff6NXacCjgYolkr+yhlMbv4uSwjmkcSgcw3BzoN2aRF775Wkr2
	 M8iz9I7OMMuK6fvseVlkVpjRwp32pDVP+l3OicA6G22E+meJX7FcWQy51mbycT9iwN
	 WtVEDEvm+aniap/Qhdalbckp494MK817i/Fql2cI=
Authentication-Results: mail-nwsmtp-smtp-production-main-84; dkim=pass header.i=@yandex.com
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Francesco Magazzu <postadelmaga@gmail.com>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	xnderv@yandex.com
Subject: [PATCH 1/2] drm/nouveau/pmu: propagate errors sending MEMX_MSG_EXEC
Date: Tue, 15 Dec 2026 16:24:54 +0300
Message-ID: <20261215132447.5f503a90-1-xnderv@yandex.com>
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

If the PMU command FIFO stays full, gt215_pmu_send() returns -EBUSY
without queuing the request or filling in the reply. nvkm_memx_fini()
ignores the error, may log uninitialized reply data and returns success.

Check the send result before using the reply. Free the script on all
paths and return the error to the caller. Discarding a script without
executing it still returns zero.

Fixes: ff4b42c7532e ("drm/nouveau/pwr: initial implementation")
Signed-off-by: Alex <xnderv@yandex.com>
---
OpenAI Codex helped trace the error and prepare the change and a
standalone C test. The test injected -EBUSY at the PMU send call
with hardware access stubbed out. No GPU fault was induced.

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c
index cdbadb5b71d7..f9a9a5954107 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c
@@ -76,6 +76,7 @@ nvkm_memx_fini(struct nvkm_memx **pmemx, bool exec)
 	struct nvkm_subdev *subdev = &pmu->subdev;
 	struct nvkm_device *device = subdev->device;
 	u32 finish, reply[2];
+	int ret = 0;
 
 	/* flush the cache... */
 	memx_out(memx);
@@ -86,14 +87,18 @@ nvkm_memx_fini(struct nvkm_memx **pmemx, bool exec)
 
 	/* call MEMX process to execute the script, and wait for reply */
 	if (exec) {
-		nvkm_pmu_send(pmu, reply, PROC_MEMX, MEMX_MSG_EXEC,
-			      memx->base, finish);
+		ret = nvkm_pmu_send(pmu, reply, PROC_MEMX, MEMX_MSG_EXEC,
+				    memx->base, finish);
+		if (ret)
+			goto out_free;
+
 		nvkm_debug(subdev, "Exec took %uns, PMU_IN %08x\n",
 			   reply[0], reply[1]);
 	}
 
+out_free:
 	kfree(memx);
-	return 0;
+	return ret;
 }
 
 void
