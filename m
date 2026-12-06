Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545915;
	b=thmmggrRFA+M0l5ufpbuYA8MWaUfhvt+nvTILjflMaxFgycWAtjJ7W3mAcYXRALqTMUM
	 ZlDn9ycikJN6DLl9iGWVmQjxWUfSl5nLqBVUIELEzJdcuVQbNmZVXeNvqkKVHs2LcsQST
	 WrE9/jDtHX0UNsIvWV9IkI1JM/268ePEOa5WJs/LzuTWEsQD19QKwrOBV3TLcGMlIf26w
	 F183eTcbf+Y4UDKaf1Z68DcbI/aCcBtFpdc50Ckq5/2s/inUhT3J8qS7bPv28oaCvVcZ3
	 ZQgxEpSMepagW6Fv07ednxSmA5z/KGoj/zpm0ppmxtipqtYuuUfeEWgZruQnwOXT+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+dsKu0y5RIfByeAorD2WY1Ny9xpIwG5gAM7SFV7RlbE=;
	b=s02939IfSefjo8wykglL+39gRe27QE+1DmCOi1oYlmAv/P5C1zLXhG1Y6RKR0TXoVguW
	 htOERgzWlM2INR26reSd+rSsHX7k0LUFA8m20gfpLbtRz2cju4m6pNxbzyrchY4QMD4TB
	 k9X+h/ZEsU4kyA2CxEA0LEXH6252y9ltX8J2AcTfRrJ70wO2AF0mN2DV9mlmyYcFLR6PO
	 ExvX8KyAAH6bKVg6JLUqOBi+1j6vjzYgYXMHm+8RWRupmihW3jR6FNykcsH+BhvsHFuz+
	 olKsCwJxyXek0qTdJdJ4CWsbo6KTT6/q2F7umhkv8mMdIel+oVjs7sCDrdGmxiAytNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDwQ52n1;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E034606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E034606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDwQ52n1
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c71feeeaso3011645eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545914; x=1797150714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dsKu0y5RIfByeAorD2WY1Ny9xpIwG5gAM7SFV7RlbE=;
        b=sDwQ52n1lAXoHCjoW0PcAazeJN7ho6bIXJCiifbnLzay87uKbEGyTfnMcxEnGL0Zno
         b+Z18I6VjdLwnwgTGl6IaNFNvqDEgsAwpiAo2baVv7PZwFYPuKbqaGhCy5+hse9tT6Sd
         m5oAU+Dn7eKxKg/GWb/Z6Tk6rBF8qMHuNL/bABGgO+uzGgJFh61qgmtrKfI2M9dtNGSp
         ik/B/o8Z9g1u0fY9QD/d7HGNBnCkhu3POm6owf2czOePQEVXJKOEGi+3QODzgJ2sQ2R7
         xCeYIoWa2rU2kSite8YYdEvqFNC7gTODHFvpNBwhYJR3iGPKpdLeCVAaEsci2Dbjm1J/
         ArXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545914; x=1797150714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dsKu0y5RIfByeAorD2WY1Ny9xpIwG5gAM7SFV7RlbE=;
        b=0Uht4sElurAtqQxcWEin/0AmAD1mmy8ZH5X5QEjB487hGtKDd5m5wWCjm0ulpr9TI/
         wx9UIxEAClJSbnveTB2j5hOhNu8egl6VI4w9ymDoR2ETvZzlJQ8WlgUOhG5TFhZQo963
         5uheIdM3sR4Fj2aulwBBwQi8hc+cSARsa/jGpTR3YHQzxOYDMhqNQ8XV3jFyDPcZQ38n
         wpKtYtnMyy72at9G8/WIh7qv4Ocr3qFG+FnLJYH547hcqTIbLdL6Hl843viP25xaun9m
         oKo/7nMQ4vKtpX2ufVg8KZ7ARidgMvWrfxEgeWfUpfJ0rsdv+gg/0dDuWJlFdQPd+9Bm
         lTNw==
X-Forwarded-Encrypted: i=1; AL+hErGCMpqj4URIM6oziiZN5LwGsHnugjlwucgZaPb6ydPuu2d1ePqnEDQsUjndTI/i7DEYhpunYCWRa7EEwBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKwrNiObNChwsYHt447HdmNP0vu0mZkvvKGguTbGDyDDo3GZ0V
	p49G1jzBpqd3ErH5OcEiN5+uhLhFOqEWMBjAmxxFFEbmUDefdqJEddzS
X-Gm-Gg: AZFdTZdLp1QFl70t2n/rraDZaWJjXNfsbrwWUKf7oXPZgOGFFq/EYwvmMOhCFCbDNMQ
	7wiZBKaZ0Vi4Nf/c2TWhFhm9eqJ4Wy94Oywgi485O+Dt48pF9RsODfgIlrCaZp97ct/uDbgQUHm
	8KJeJbvhY5Q57+amopjHtLf/87f3rVH5HFdQ8pPXrd22AwJAhNMmqi2D+l5ufGg7wff5EyKDIby
	JQqhiPh96k6mmW36vliXlfXJNA3h8TQVQEffJdnMvpGDVViz6bD5jlR7RXgeWMThevbYVmf2gkA
	sh3SMN5z3WIk5VPmLzIIEaZjPIYWhU7M8wCPdqzmuAquXjNyE3qvyTP/gS8rnNM+1DKBAzQVAhq
	k7FLdU5GQ6gblCIVS4qeXUOfqW7P+smNrnaMLQOLu/WiMSgvY77v6EWP6WBOJyaIfk9fq+4xDzf
	fqIfyzGJOdoTY+dmp61dLKhnAsEK3tijfnSILEtk0OORuqUdjL29ItN7BH4vwofIfY/DlLLxJa9
	Ksvz4HG8AkNp/bfubCWj6hGNOgnPdoygq4Xt/j377j4xlqeaxrSTp8/Ny/DupHZ0ePzTkfQ2w7p
	B70pBIz4yNVRMLNaIsDsQWf/3h0czpmEZTEh4xTRSrTaUvRlDSt/W1eTrJU=
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38751e4fc8fmr6831023eec.0.1796545914206;
        Sun, 06 Dec 2026 00:31:54 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm26304932eec.29.2026.12.06.00.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:53 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v2 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback
Date: Sun,  6 Dec 2026 05:31:33 -0300
Message-ID: <20261206083134.6503-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-1-muniquefeitoz4@gmail.com>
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

Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
timings and pixel clock already read by nvkm_head_func.state() to the
DRM client layer.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++++++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 ++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++++++++++++++
 4 files changed, 79 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/drm/nouveau/include/nvif/head.h
index 3ec36999e9560d..699ac6f6c316b4 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/head.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
@@ -18,6 +18,19 @@ nvif_head_id(struct nvif_head *head)
 	return head->object.handle;
 }
 
+struct nvif_head_state {
+	u32 hz;
+	u16 htotal;
+	u16 hsynce;
+	u16 hblanke;
+	u16 hblanks;
+	u16 vtotal;
+	u16 vsynce;
+	u16 vblanke;
+	u16 vblanks;
+};
+
+int nvif_head_state(struct nvif_head *head, struct nvif_head_state *state);
 int nvif_head_vblank_event_ctor(struct nvif_head *, const char *name, nvif_event_func, bool wait,
 				struct nvif_event *);
 #endif
diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
index 6756c7467ae4ef..892d2347cacddd 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
@@ -16,6 +16,7 @@ union nvif_head_event_args {
 };
 
 #define NVIF_HEAD_V0_SCANOUTPOS 0x00
+#define NVIF_HEAD_V0_STATE      0x01
 
 union nvif_head_scanoutpos_args {
 	struct nvif_head_scanoutpos_v0 {
@@ -32,4 +33,20 @@ union nvif_head_scanoutpos_args {
 		__u16 hline;
 	} v0;
 };
+
+union nvif_head_state_args {
+	struct nvif_head_state_v0 {
+		__u8  version;
+		__u8  pad01[3];
+		__u32 hz;
+		__u16 htotal;
+		__u16 hsynce;
+		__u16 hblanke;
+		__u16 hblanks;
+		__u16 vtotal;
+		__u16 vsynce;
+		__u16 vblanke;
+		__u16 vblanks;
+	} v0;
+};
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvif/head.c b/drivers/gpu/drm/nouveau/nvif/head.c
index f00e01d232db43..e751f73e56f2df 100644
--- a/drivers/gpu/drm/nouveau/nvif/head.c
+++ b/drivers/gpu/drm/nouveau/nvif/head.c
@@ -26,6 +26,30 @@
 #include <nvif/class.h>
 #include <nvif/if0013.h>
 
+int
+nvif_head_state(struct nvif_head *head, struct nvif_head_state *state)
+{
+	struct nvif_head_state_v0 args;
+	int ret;
+
+	args.version = 0;
+
+	ret = nvif_object_mthd(&head->object, NVIF_HEAD_V0_STATE, &args, sizeof(args));
+	if (ret)
+		return ret;
+
+	state->hz      = args.hz;
+	state->htotal  = args.htotal;
+	state->hsynce  = args.hsynce;
+	state->hblanke = args.hblanke;
+	state->hblanks = args.hblanks;
+	state->vtotal  = args.vtotal;
+	state->vsynce  = args.vsynce;
+	state->vblanke = args.vblanke;
+	state->vblanks = args.vblanks;
+	return 0;
+}
+
 int
 nvif_head_vblank_event_ctor(struct nvif_head *head, const char *name, nvif_event_func func,
 			    bool wait, struct nvif_event *event)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
index f072cec1604028..4181713fabb6f7 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
@@ -71,6 +71,30 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
 	return 0;
 }
 
+static int
+nvkm_uhead_mthd_state(struct nvkm_head *head, void *argv, u32 argc)
+{
+	union nvif_head_state_args *args = argv;
+
+	if (argc != sizeof(args->v0) || args->v0.version != 0)
+		return -ENOSYS;
+
+	if (!head->func->state)
+		return -EOPNOTSUPP;
+
+	head->func->state(head, &head->arm);
+	args->v0.hz      = head->arm.hz;
+	args->v0.htotal  = head->arm.htotal;
+	args->v0.hsynce  = head->arm.hsynce;
+	args->v0.hblanke = head->arm.hblanke;
+	args->v0.hblanks = head->arm.hblanks;
+	args->v0.vtotal  = head->arm.vtotal;
+	args->v0.vsynce  = head->arm.vsynce;
+	args->v0.vblanke = head->arm.vblanke;
+	args->v0.vblanks = head->arm.vblanks;
+	return 0;
+}
+
 static int
 nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 {
@@ -78,6 +102,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 
 	switch (mthd) {
 	case NVIF_HEAD_V0_SCANOUTPOS: return nvkm_uhead_mthd_scanoutpos(head, argv, argc);
+	case NVIF_HEAD_V0_STATE:      return nvkm_uhead_mthd_state(head, argv, argc);
 	default:
 		return -EINVAL;
 	}
-- 
2.56.1

