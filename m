Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374452;
	b=4Th3yQ6gLlkKYr7ojElVn9psNZnn9hEGt+3TONpwSul9QPUNZDFA8dP9QGt+nWRATdON
	 SpyZYUogwQ4Eoi15tYu7DTQvAsA835uWI4zEPcAticAMFi8iFuZmCl8Gacb8/dP+UZ5Mr
	 BTS5LLvyinMgCwnEbboXo4c2w84MJsnxXllbX8XTgFdAeGXLqy2Tq3wkrH4rokGq2NzZ7
	 4v68+NSW1W54lSGYYHhvlL9SKv6dJSTwnUT1xKQoU3TS5LWq8ZkOC98jWBFSWu+hcIp4Q
	 vkG1oCsQfsj8tYNvmJKX959BN8156J4Vrq2sQlOlfwxqvGunN9ijJmH4eGqoCetwAew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xIKZd/qATcH3nrHqnB09YugMCVmTSe6vyrdlQY/A2UI=;
	b=e8ML8gNFvchbJL3zMscNTmmcOZsJH6pnYxurPMiQeEzx6FQ2A7ocC0TKcatLxxtOaZzb
	 4GoGaFJ+8/W353VYw83nHqcsiPF+HorAdqXnj54Hn2Bf/KlMSBRNggJnsLP2+6JEBnGHm
	 wlId3luVnVxQz4fXdwacUk2tPqzP4DvGeHiCB3T8zvtqEED4cx0erD7mV1wosm2pLRoLb
	 EGLlvmb2iQv5iNP0oWQutSblSgVKI2dzphfojB8Y7qAg33YLL0IdrunW/PgY7hK4AKhk+
	 FBpQamJVxxDJme4Fn8lWqKzscmLmGQpyC1LSDaSfBx1Zx3qS9RTaq2JJVhiniQy9NSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1EoTFhn;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4145606A682
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4145606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1EoTFhn
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so976931c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374451; x=1797979251; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIKZd/qATcH3nrHqnB09YugMCVmTSe6vyrdlQY/A2UI=;
        b=j1EoTFhnCOwv5+aUBRE44Y7UqcRZ5FeFGDWEZM9Zej3L/qVTjgtkRD3/F0BVcYhd6b
         a3IOfex5arJPyoUFm4wA5fdzVdwolvyYOalvi7MAcpVx/BAipvW6dhFvMgsw23rMsMIK
         ZUGCoioA5YdVN2dUhNiyKiED6Hf31X2109a9u6pgcXKbvliF3xu9XRbp+yxa9jq9i1Ae
         jp1tzrdYO5ma2ZPb9QTPZM7g85yd+O3e3ssxJYCaTzakPCE5VD+tXQhrd5gIqyKRd2er
         H9+pAyPs3UMcHeEusx4jxiXhH/LqjtYy145b0GsqkTqJ+T5MTn/3VYljuDHMIy32QjbE
         WxKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374451; x=1797979251;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIKZd/qATcH3nrHqnB09YugMCVmTSe6vyrdlQY/A2UI=;
        b=TNGq+sAaFGAShwSONb5AJx/uTBdlpnNECuSaIEMkgW/YeCk44bJNNBP0sR9iq4nfjS
         RlNqQM0dAri3tSM/7tukLkzN+ZIfLADEY2G3ZXrk0Szb6+gEF9YxyyZHINjtoa0eTTW+
         34yw+Y3jDl+s//VuXx+lpMD6JSVI+XAIDD6HE6Bn2bfP3u0ki59CArjZz4kduTR8mvyr
         W8R6zf3pHFh6YbFMNKKIqAGbc6Ir5tCJHnmnNS96kLFszbKLu5UUJcEKi4Buh3qdMDfv
         hayzjCkJlbIGy9EFb0ppuJlkvtusFHi2e1s9depvj+daC/0T/5+e/8N+ZamP5gDQN6T6
         Pi3Q==
X-Forwarded-Encrypted: i=1; AL+hErEXQAviVp1mQxgIy+kbnjNGsRLOeP26xcUPwfRMhcLYqKs03eb7ZSgJBefk9ZCOSWhkdczq2S3wBpvJbJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXvQ1jdRsbed9FLV8nzJ7mOvfKV0j8oJOWLIfdEQPhRvg1wIzO
	+Xw7ZoXNWt9GlYq8EsLegUZHRD+d3+qLGY0GWq8ayq4/d6sN+IixHLONhydc3Wyc5+MnqOEzyhv
	vLu/MsFwUPw==
X-Received: from dled11-n2.prod.google.com ([2002:a05:701b:42cb:20b0:1b7:7295:9234])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:221c:b0:1b3:af3a:e78f
 with SMTP id a92af1059eb24-1b85a57795cmr876172c88.27.1797374450642; Tue, 15
 Dec 2026 14:40:50 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:39 -0800
In-Reply-To: <20261215224040.2178750-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215224040.2178750-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224040.2178750-3-irogers@google.com>
Subject: [PATCH 2/2] media: ddbridge: Set .owner = THIS_MODULE in dvb_ca_en50221
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Jasmin Jessich <jasmin@anw.at>, Ralph Metzler <rjkm@metzlerbros.de>, 
	Oliver Endriss <o.endriss@gmx.de>, Daniel Scheller <d.scheller@gmx.net>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

dvb_ca_en50221_io_open() calls try_module_get(ca->pub->owner) to pin
the CA driver module while the /dev/dvb/adapterX/caY character device
is open. Because en_templ and en_xo2_templ omit .owner,
try_module_get(NULL) succeeds without taking a reference on
ddbridge.ko, allowing the module to be unloaded while userspace holds
the CA device open.

Set .owner = THIS_MODULE in both en_templ and en_xo2_templ to match
other dvb_ca_en50221 drivers.

Fixes: 22e743898dcd ("media: ddbridge: bump ddbridge code to version 0.9.29")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/pci/ddbridge/ddbridge-ci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/pci/ddbridge/ddbridge-ci.c b/drivers/media/pci/ddbridge/ddbridge-ci.c
index e1d1f277fa9d..657c1d98308c 100644
--- a/drivers/media/pci/ddbridge/ddbridge-ci.c
+++ b/drivers/media/pci/ddbridge/ddbridge-ci.c
@@ -141,6 +141,7 @@ static int poll_slot_status(struct dvb_ca_en50221 *ca, int slot, int open)
 }
 
 static struct dvb_ca_en50221 en_templ = {
+	.owner               = THIS_MODULE,
 	.read_attribute_mem  = read_attribute_mem,
 	.write_attribute_mem = write_attribute_mem,
 	.read_cam_control    = read_cam_control,
@@ -274,6 +275,7 @@ static int poll_slot_status_xo2(struct dvb_ca_en50221 *ca, int slot, int open)
 }
 
 static struct dvb_ca_en50221 en_xo2_templ = {
+	.owner               = THIS_MODULE,
 	.read_attribute_mem  = read_attribute_mem_xo2,
 	.write_attribute_mem = write_attribute_mem_xo2,
 	.read_cam_control    = read_cam_control_xo2,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

