Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026859;
	b=MJDlDRmJAAAAV/g6CS+OEzcvOsxBG0TEmaPTuGtUb1ej1Cyp/O5A71hjihsqrLZEbxaR
	 OtWe/2SEc65mVmOe69ta3OjtBOGaZJNRQjxpYgzSzJEpJrkYUkQLqat1fiIdsucSgu2d3
	 P0fGLmiiwOBv5fzXdHF1f8CEUOBOQIUcTzm/sizQK77saqJIRDSKofvBHN6ndLaeMBdFH
	 +ZTOCb2TwaQzR1GuDad+GUmTTQocuZ0rYEH96GyviIqKniXTBTE+MLPL+hMvHOj9JA7zw
	 c6hNXdEazcj+kHXhqV7c7x5nKW/N5ow/IqQK0MrKcRPCGz+1bP6oVM4/d2f9TctLaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XKMDMQq0PHSuvQHv0/CsPMPHxtI9HQw6lQXAd83QUFI=;
	b=pvVBbOP/vbTWf9tKwBazfvU6tswsXWra+3w7x69tDuSU2zsS959azkrtIWXoNZOcu1Mi
	 /bihgt2VPcDvr4nnka+9IoNoihrsT8BIR7KKIKMesJ5SDZLc47AaJzOIzVhaBs+fi4OGs
	 MMm8m+/AdC2KDzNyn4EN0vqOAa0DQJReCSeYR3wCfeq2r/ObMkEM/92BZe30/Fb2uuS+b
	 1Ma4/8iId/sQ1EqUx5JU45lGGmQUTcfZj0c23i52Q5fHFqoYcl7fpg35z0E0qtppZ0LXB
	 KVOFqB8xGf8WHnRZOMkEkhfn7cKmCwhni86csXaqU9B4cKEH6A/s5QuLFyePMh+6+uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SG23hzu1;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B92606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B92606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SG23hzu1
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8470d7d430fso723493a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026857; x=1797631657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKMDMQq0PHSuvQHv0/CsPMPHxtI9HQw6lQXAd83QUFI=;
        b=SG23hzu1TekpFeF8pTVdWQ5ccXRt5mMuOa89zC80syo2XiubnxZwUlefhEod/RpuIc
         KrqdGknF1/lxyJB4txfjJW0WVXkvaW1AUd6xvB+2a8MoBoEU5N/JwtUYQR7dDtt4mk9m
         75ezUA78DzN9drnji9sSe66YmxB5+qNhC1038feYjTDJoNSessb7LhXnmD/UgHctSzAs
         Hy1ecJXijlYUc9PT8im54jrlCfqggTRmauH8wsSlWY8WSDgzxGtoWmA3F59xsK60CTkV
         0owY0jYZH9t1YczgRTQbTf90v2jl5/VcNx2IA3qeJbCXFyFzGmGhe5mjChEWqmr45Zm1
         0fmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026857; x=1797631657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKMDMQq0PHSuvQHv0/CsPMPHxtI9HQw6lQXAd83QUFI=;
        b=r4YsouqGDyl0KCoUaSvqDNLfNE80roz2hV9wm5BSz4NAQeNFJXwz+j30WLeQ5RYn3p
         Oy3SMXqn8IuRd9Lb/lsBrFgEn2iZe51Upm0mWk6Yg/15J6W3IJnm2u9zFb70nhiiYrQU
         JiKA0wrnha7tknssZ2xkvjp5uXRZg4hXzQ+R92lScdEACASxsgdpeu3VqVCcNMkh23xf
         +vV26EcQxkLnfzedEQXwjhYUtQnTN9bdGE8hudk2tZPUEr1MigdSCyvNKrC5+KAu5lpv
         p+LV4J6GViHsfpt3jsiJce9hJ8g9u47CLkQHttas+bE0NDgQqOHfNTb7bpQLafwT8BRN
         hEDw==
X-Forwarded-Encrypted: i=1; AL+hErHKKL29HGpkirWm8TZjWzu8vI0v2xiTK+Jw0ZKUP+nT9igiG/cLI4t7+pjlJDIZNhExg6u0iP2moKMKeuM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fqf6JQ61YM+T/fqmtgUyiRuRTV+kF89UZTKmr5cou9JyYDDQC
	jm2QvTPjlR7BnAXFP5TuCbUM6ucj48M1QsUorHYrz6IKnN1FHz2/hczQ
X-Gm-Gg: AZFdTZeJ12//vFmZt2xSlWw9yNeFhSOQb1xxPPsi3Z6eR3akLQ3wTyH3Gu2bJdYh7Rn
	eOWCyD3x1tZXvchZ7WUeTzkHjgPsVWl6zViWSYoHDIeVuU0QfRrugUhIIzaBZEpaxHDUealJizY
	XlMVjp7XFfr153+TDa2erghxGczt9GcKKAz6NPpOSHauri2w/9Y/DJjw2jEzHeDcSNf5WQiBKFp
	Lec7emVhMwtfcj8jJ5VSWOKslCuUjUKXsqyCbiyJTJeC7ru6SkxWmNh5UokiUZFK2+pFEEEHgLP
	EWY5l9WjnNcOwUhS+6EH2XtratSj0SGfDEtp7cKBi38v1bSjWUKCrLafMSJ8eRsSWehW6tdc2fw
	JhasY7qL7E5SR+Xb4TySSofHg6pMldjdbCONLdnLmMuR3y0szTWq81ktVhCGPAb1sPh9Xu/97wJ
	OQ92aLVJnPt24LatHaLds/TvAk7mdY7+5SvuXYyMwJFYx4KPmmayaZ3P1Kt2Z01sfHa/jcaMbjy
	Rwx5zt/CFlQmHG+pwX9MtGSNln1g4fq92cyiGl+radO2afLJoBIbuh0VHgi5KiD1EGV7r0kjR8P
	6Cm91x2jn/tfNgdyjBdarK7RkhJstzuJR07cq3k3vr2ZKhracl3SRiddK08veav+1afH6NqxNZf
	mR5ocDpczLszruTzUKPPqPS5WX/DoW9L4GONU0ZEOcEO7ZboDszs0OikcF9nBy5Emi/I=
X-Received: by 2002:a05:6830:6764:b0:85a:e0c5:dc9c with SMTP id 46e09a7af769-8645bfa641bmr4201086a34.29.1797026857224;
        Fri, 11 Dec 2026 14:07:37 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bfc2893sm368817a34.19.2026.12.11.14.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:07:36 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] rpmsg: virtio: Reset device before deleting virtqueues on probe failure
Date: Fri, 11 Dec 2026 22:07:20 +0000
Message-ID: <20261211220733.705932-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When rpmsg_probe() fails after finding the virtqueues, it deletes them
without resetting the device, and the virtio core does not reset it
after a failed probe either. On virtio-pci modern the queues then stay
enabled, so every later probe of the device fails in setup_vq() with
-ENOENT. Reset the device before deleting the virtqueues, as
rpmsg_remove() does.

Fixes: bcabbccabffe ("rpmsg: add virtio-based remote processor messaging bus")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run the reproduction test.

Tested on rpmsg-next e4a3ce840f78 in a QEMU/KVM guest with a local,
test-only virtio-pci device with ID 7 (QEMU has none). A test-only
module parameter made rpmsg_probe() fail once, after virtio_find_vqs()
or after posting the RX buffers; then the device was bound again
through sysfs. Without this patch every bind failed (3/3 runs each):

  virtio_rpmsg_bus virtio0: probe with driver virtio_rpmsg_bus failed with error -2

With it the first bind succeeded each time. remoteproc's transport
does not check for enabled queues, so it is not affected.

 drivers/rpmsg/virtio_rpmsg_bus.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rpmsg/virtio_rpmsg_bus.c b/drivers/rpmsg/virtio_rpmsg_bus.c
index ab960057ab30..2a967aa17825 100644
--- a/drivers/rpmsg/virtio_rpmsg_bus.c
+++ b/drivers/rpmsg/virtio_rpmsg_bus.c
@@ -1018,6 +1018,7 @@ static int rpmsg_probe(struct virtio_device *vdev)
 	dma_free_coherent(vdev->dev.parent, total_buf_space,
 			  bufs_va, vrp->bufs_dma);
 vqs_del:
+	virtio_reset_device(vdev);
 	vdev->config->del_vqs(vrp->vdev);
 free_vrp:
 	kfree(vrp);

base-commit: e4a3ce840f78363d281bf1ff4da1961b63b58bd1
-- 
2.56.1

