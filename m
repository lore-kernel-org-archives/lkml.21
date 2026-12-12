Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045872;
	b=gNdSQUf4M2/DlvQzmKfKW/lDDURw7Kx9DMvsBHsciGt8NXTNE54gV+Xzvxgy8VXDFWvf
	 kswIDGa0YRM3LW+v/EqKHKfV0RbZCXn842FCdjYCdQUH3OPK8LuxVimsawodtSuJMinDd
	 dQDYVKt/jx/d9z1fi3i9MkmGb0wBOVnYbscQ8cLaLsDScRlv4QEcQz079KuD9pacl6HLL
	 GKa8y4iOMMczJPNyX9hIRB1l+pTJ0pKdClFWYC7ehDy4iFqF/ga4L9S29bLMsVB+ObQ8k
	 RDC52xcpCgYuwwW18pgc28aKVfszX37FWLL1q77Vtj+Pz//B5yJYyT5NB5BMmdgpIBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I1Rz8s3YF64jDeRlhQWXu7BRCHZ7PhmFeax3qQ3ZQXM=;
	b=es9rNxIDR9adNkMtqZh3WvVCgFTOWUkaNsLGHDTk2OYzX0vZFT2ThK32HYNpCuOgkILy
	 meINjvUAwo5NrE/mWPWjXzGHTBiwJDG8s/8L2WSSZI3vrWUPNvv2fUgPah7D9Mkr1e/uu
	 o+4e9JwYrCtc0aIYbrb1cTAI3AeFGT5zIJ2z0ipko9kl3cSl+4jsiXVVP6BEMRimUTyfJ
	 DPkNNXwaY88ocFtXXyYQUStgNtEMOolPulqHUP+ji2HrkhMUSkw15ukBsYw2yeWMItMX1
	 r0tKgjVRW4vY+VL8uvPZF8WW0zizKg+ENwf0lpKmmEEGqbozc82S1L16QNWtwFDeDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jV+HFNkc;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8EC606A335
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8EC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jV+HFNkc
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5365f9a04c5so18986371cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045871; x=1797650671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I1Rz8s3YF64jDeRlhQWXu7BRCHZ7PhmFeax3qQ3ZQXM=;
        b=jV+HFNkceuBby8/J+a6A/v3ftP5mgcAnaOZ9WjqZTR50NrBXRp29oVDSkqBZJopksv
         SLSToD1sz2uJGMICNX60y1BsScw1MWLVcgzLVpNiW/X86+Kp4rXmnMs9/0VNT70YNRFO
         GBLhB4rC5LC5gjxdNLYJL/w9kX7nm9UE0xAlAcWrgMpwInLV8BtnytvtinT7AJzQMV1P
         lI4z2QttwtZz4zhhJeZTZhEge4wSUIdQOg92GH5mUCwguZ4F2dSnYMXTvVZpEdeXYvYI
         lxP5lP3qkM+rhaSrmk88oExceor91bIRey4fU3D00nGCoWFIMvQgQxAdGmuPwArog20s
         o2gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045871; x=1797650671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I1Rz8s3YF64jDeRlhQWXu7BRCHZ7PhmFeax3qQ3ZQXM=;
        b=ttoIosdse7QUEEVSL98DAiCmfBGn42jbApzXSObhGG/PHF5GNmqbx++iFRie/yoRwX
         AbuLL6fcy7cXk/cbU/lvUoGOxctiLzwCR7Ew/atvlnuWJCMJbuTuARAFGNqU6/hnLCqY
         /13NvsRQ0FgcaLTeSe2wddj1v0GfbQtmmUk7HkkodUc0nRj5O4AqQTAi5MWY6oxvIgN9
         7qHHFy+0XcdaDIUXNhp+SZpfCnpgoj8t+/kp/iEUtVwU3fpv/PUPERrHu+Q8DgCJUNr5
         UlY5ebG8nmRsgwa38JJu8kNQLCLPxLTw3/3rxwKLDyxQ29R8qf8hpb6muhHxFamq8026
         A/0w==
X-Forwarded-Encrypted: i=1; AL+hErEdxX9N+JZidxiZH4UrCZuue1Mn1NPp/Vwp+QIAkIfrmWPhck26PYnB6uAO0QI3JloQm2beK8C0XuVjAZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cvMY7eU0/ZzHMU0uTF3xDFOP+v2jzAstmbT0eVo4fJpu/h3+W
	XW7mYulfcN3XrlumYCe5cEcbFXxnpyZkj1eZPNaTvUxEtKkGoiNiZ8gmLd2G0PmCd4k=
X-Gm-Gg: AZFdTZe+IM0iiTM45sovFcK8mDLWg63VZBMpL+80GMjKvFLNS4G0mbdqdICBwX6yss4
	ZeOgO/GJJgAec94dQngma7F5J9C65hfuU9SUfnMZk3T3DhfZA4z76KidBdadB9uLD/0/qf5Qw+1
	0sOCFjCSzTyA/ICzzCedHWxJJ6KfxiVFTrUNoVteJuDeKbUqHk7G1rj9cbwnUMJHTdPmRbB/mO5
	iBIG5lzfvORZmi9werKVvkoVq83+cVC+sKonehtxdYgpxw/zBWYPtq4/R7IMUdQu/VDJ+CoLC0a
	tSia081sPJAk7tRK+nLFiewaVWy/717lS/weVKCMI6yCiqtKhU2mDRHKlZVpQU96dqWgKc3z8WL
	JA4iWRyDi7TmA5b2ZSgeSq0qVmej7NDrZGXArEm7ELhRtiEoy+6YuFOVvIpV45VQnB55cxSLN5i
	YwNoCxXY5tqcueXdty8OqlVuFMF+NRXNZux9LElrV5mYsts2wTLx+fZlTAGIINO5Abo2KEFttn6
	6/drdDQm9SdzKBM3wUbLeLLX3ayXYJ2RwxdRTVYes7b5aA82027gi5r/QWUVMpQMvInOl/4ozgu
	BQJpbO+HrN9uv04aOYpiDK7wj5eLN+LqtnpTFj1VbY8MTUJ2K5+K9COZ62k28KGmrfGozHxZCvX
	dWA==
X-Received: by 2002:ac8:5fc3:0:b0:55d:2caf:ae85 with SMTP id d75a77b69052e-55e990e1409mr77959551cf.18.1797045871213;
        Fri, 11 Dec 2026 19:24:31 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761db9sm30146141cf.11.2026.12.11.19.24.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:30 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-auth: reject a reply whose C2 equals C1
Date: Fri, 11 Dec 2026 22:24:30 -0500
Message-ID: <20261212032430.8917-1-bugs@stellman-greene.com>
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

The DH-HMAC-CHAP spec requires the controller to fail authentication if
the host sends back the same challenge it received from the controller.
nvmet_auth_reply() doesn't check for this. Compare C2 with C1 and return
NVME_AUTH_DHCHAP_FAILURE_FAILED if they match.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: a test-only
host change sent C2 equal to C1, accepted before and rejected after.

A reproducer is available on request.

 drivers/nvme/target/fabrics-cmd-auth.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..7f9f42592788 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -216,6 +216,10 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
 			 __func__, ctrl->cntlid, req->sq->qid);
 		return NVME_AUTH_DHCHAP_FAILURE_FAILED;
 	}
+	if (data->cvalid && req->sq->dhchap_c1 &&
+	    !crypto_memneq(data->rval + data->hl, req->sq->dhchap_c1,
+			   data->hl))
+		return NVME_AUTH_DHCHAP_FAILURE_FAILED;
 	req->sq->dhchap_s2 = le32_to_cpu(data->seqnum);
 	if (data->cvalid) {
 		req->sq->dhchap_c2 = kmemdup(data->rval + data->hl, data->hl,
-- 
2.53.0

