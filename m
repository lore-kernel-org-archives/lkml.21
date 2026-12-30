Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612121;
	b=ZB7JQqs/8H8sUsaHjirfPQ2iW5lXyRrrR6qVarOixJgtC9+RkQaDNk2leu/V39kPGgUi
	 /KmFOXxV+OdZb1eQQf50A935UnySKVy58GaRlSXw7naQSfoeXetmi4Yxm67ZGvDHjo1dw
	 SAhHvtlVD/Mvw0QUfjOC+jhjaCtKXdtsq7HOT+iH/MPhl3sbxzvi5OrG1X07rDcGPj5EY
	 UglMPYPr9hvrHAoSB3N+1tlOo7kLKSubSqKcb712Hm1NbCB3ZPWFh1zATOXRRZklQ/J8Z
	 PgyxDrXNhtbkOJASZ2sJEtY0tiP87aB2sdH1kznaN9b2t6mCldalDrP4VwC+cGUL+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g3coiQqBFYIrOMw1AasdT3MiJ8nWiKgh4uuUdeDh1HM=;
	b=pS1/JQ6YQ1CT8d10X279XTTrayTBz+AGlk4Yhyn2zw0Q8k2iD+8giu87bNab0LqppVvo
	 r/odQW2XNVihMrRqjeAcKkEKhzbGXnWGiemkI3XLA7rkryEs6QiAPE6UA5Y0JAZQFbIVR
	 GrSWh2YgD4P0TDvwICwn8Z5Pv8ENqhixBSv1WE1Vop7dx6KWyETCUNzyu61Hk0oe4aYZK
	 GMsru25Z+uZ2gc+w2zYtUXldv4nzip3LpR3USJQFjSlV30JPDP2cEuRifGd45qT9HYzvZ
	 HTNsIqvwfhKby7GZtQ/F0PzcW10Vit3lyTPSziUvS9yV9Uwvbluo8yOo5GHyV1j5qAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUr+6m6t;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25D1606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25D1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUr+6m6t
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so56339105e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612119; x=1799216919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3coiQqBFYIrOMw1AasdT3MiJ8nWiKgh4uuUdeDh1HM=;
        b=oUr+6m6tjlsEb5Nw6WT3n1U9wvyLoN//oek9QZ8MhvT0xipXx9AYC05Qcd7JTCSR3Y
         /4eFUACW2uyDB8cxhcE8fJCJyP1O9aHdqFmHUxdSQNQgE2KsbbII5LH4+FTmf+c3IV2y
         BW9FJOAEW17w64g410AReyDBn4hfps9wQMgeLd8IKSGNo1pQi3Y9oD7lqYvph6QvxNYY
         w0hEswAWHC6yTXj5Pmir1CSPHM6Y6F+qcy6xiv4ex6uOr/f36oqiEY6aZfzFTq05kpNv
         +Xv9f3zK8t+1oK3zrjUhuRxyG4KoeR+7rnVTp8iOq/8vaOj3T0/FXgA0iW3as8DTfO51
         QhvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612119; x=1799216919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3coiQqBFYIrOMw1AasdT3MiJ8nWiKgh4uuUdeDh1HM=;
        b=xXnswmoXsJ4CMeOgDMTBnu/JvU96/ZFlp+uBHXwdPedcw8DzfwHckpExVzgBFuXYDS
         hlQf5G+6hjsS+Atv5vTjabE/fKCtk2r0Xzl+T3vS4EwJAvWPTG7jx2TUYfwD0eD4xQZq
         5ri3cPXTlRGLeknhqh7leL77t2OWmxBmeVi04awJHjWzHWp09cXz1bZoDMIneCxCVost
         pHiU0PF0HPdLuZL0YO33oYVHHeohJuVBz7l8EyAXrMf+gYVI2G3/DG13Y3PYYHUwOLvi
         gLsvVgjNHZFE/hZ3wY1s/82Ovj3znhYApmyF6GN0Sx0nVx0M+RLVpoX9oizZ5uOR8NWA
         7Afw==
X-Forwarded-Encrypted: i=1; AL+hErHTkYS+9tUiuYyHciY1RLgv2jUnpl4Du7kxN8Vl71TUON23W3sMG4CloTPC0zCOp3ProTdjsam8wgSPOaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfDubWgKdQ7rfyTENbn+NF3frYhl5dom48cukPMlwvArS6OoI9
	LW6TRLtzH0AtG45BsA04XXsZSJnv0DpcWv/PCWaoMoexa4ZROxpaOJZx
X-Gm-Gg: AZFdTZdSIwZH0w3wpibdome3uM3NyVP7vD+ukan9pKf6MjFG9C8EJNIcDiH7AO5gsRS
	8xchxnBAI2eFERhCPwDORDzs8eT8mN0KXLw6vl8d3+He3UFdpI7QD0iUAzj9mhaubagdoPEl1IO
	LlGNAhH23Z5loXszPNAO6e/zIV3Yb5pFCaPolg2lMoSVIC4htd2AqzgamQjtcR9I4h2RZMMKG1G
	gHFbXL8T0q2WVNugqBd4YT7+r+MkWItd7zQoDAr63QO3auL82sYuI8lJevz5IgGQ8zyxuCYj+k6
	dA41XtJfmaY+9Hs51OQDGhCkzk4t6/9ssVYccZoNebQEOVdTbunPx+MFtFh4ejrP1qIWJKo/lgQ
	OUHBFqFr45ufSmIKbeMr+Bims8HX64xlEFvKMFjJ1qXxSssiBgUJJdhzfLfBnKVLppinvPX3wyC
	4N8lJWCxzbddYWjA16q901P0+1HU/OU7i2bkglnst9qYdu8KSYqVHvqE7ItzspV6Z22IA4z9f2n
	H/1u6aDaWP4RKgcrMR4JzBnHHm1+cGYdZxUemOZki0IYv9XsriG2ORPm6by3v09lHN3PlzIbWCG
	rgzzD+zssu0HqubmdxKfiE2ZpI8M8iibDbtxpDdMSxC4YZSFZjSHcQcQS2uFLQAXYdWdqZtQf8O
	XeVRx5HsQXbJiVLis0MvDsl4y
X-Received: by 2002:a05:600c:4e0b:b0:4bd:9a29:3cee with SMTP id 5b1f17b1804b1-4bdcf8f1f22mr387494255e9.34.1798612118845;
        Tue, 29 Dec 2026 22:28:38 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm46299367f8f.18.2026.12.29.22.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:28:38 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jizon S Arakka <asjizon@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: gadget: f_midi: build the interface string table on the stack
Date: Wed, 30 Dec 2026 10:28:29 +0400
Message-Id: <20261230062829.46062-1-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222074619.175142-1-asjizon@gmail.com>
References: <20261222074619.175142-1-asjizon@gmail.com>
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

f_midi_bind() stores the per-instance configfs interface_string into the
file-global midi_string_defs[] table and passes that table to
usb_gstrings_attach(), which copies the string pointer into the gadget's
cdev->gstrings. The pointer is left in the global table after the instance
is gone, and the global table is shared by every f_midi function.

Two problems follow.

1. Stale pointer. When a MIDI function with an interface_string is removed
   (or the string is changed) and another MIDI function without one binds
   later, the second function gets the stale pointer to the freed string.
   The host reads it with the interface string descriptor:

     BUG: KASAN: slab-use-after-free in strlen+0xa0/0xa4
     Read of size 1 at addr ffff000001921e80 by task swapper/1/0
     Call trace:
      strlen+0xa0/0xa4
      usb_gadget_get_string+0xb4/0x2c4
      composite_setup+0x46c/0x6b60
      configfs_composite_setup+0xd0/0x11c
      dummy_timer+0x13d0/0x2b68

2. Shared-table race. gadget_bind_driver() drops udc_lock before calling
   the gadget driver's bind(), so two gadgets binding on separate UDCs run
   f_midi_bind() concurrently. Both write the one global table before
   usb_gstrings_attach() copies it, so a function can advertise the other
   one's string: a function with no interface_string shows a custom string,
   or a configured function shows the default.

f_midi2 already avoids this by building the string table on the stack in
its bind function. Do the same here: drop the file-global midi_string_defs,
midi_stringtab and midi_strings, and build equivalent tables as automatic
variables in f_midi_bind() from this instance's interface_string (or the
"MIDI function" default). usb_gstrings_attach() copies them, so they do not
need to outlive the call. No shared state is mutated, which closes both the
stale pointer and the race.

This supersedes the previous fix that set the global pointer on every bind;
that closed the stale-pointer case but still mutated the shared table.

This was found by code review with an AI assistant (Claude). Both symptoms
were reproduced in a QEMU arm64 guest with dummy_hcd (CONFIG_KASAN,
dummy_hcd.num=2): the KASAN splat above from the stale pointer, and the
cross-function string mix-up from two gadgets binding at once. With this
patch each function always shows its own string and KASAN stays quiet.

Fixes: 1c93738177d3 ("usb: gadget: f_midi: allow customizing the USB MIDI interface string through configfs")
Cc: stable@vger.kernel.org
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
v2:
 - Rebuild the string table on the stack instead of writing the global
   midi_string_defs pointer, so concurrent binds on separate UDCs no longer
   share a table (raised by an automated review of v1).
 - v1: https://lore.kernel.org/all/20261222074619.175142-1-asjizon@gmail.com/
 drivers/usb/gadget/function/f_midi.c | 37 +++++++++++-----------------
 1 file changed, 15 insertions(+), 22 deletions(-)

diff --git a/drivers/usb/gadget/function/f_midi.c b/drivers/usb/gadget/function/f_midi.c
index 48cda3439..4dbb6f9c6 100644
--- a/drivers/usb/gadget/function/f_midi.c
+++ b/drivers/usb/gadget/function/f_midi.c
@@ -210,21 +210,6 @@ static struct usb_ms_endpoint_descriptor_16 ms_in_desc = {
 
 #define STRING_FUNC_IDX			0
 
-static struct usb_string midi_string_defs[] = {
-	[STRING_FUNC_IDX].s = "MIDI function",
-	{  } /* end of list */
-};
-
-static struct usb_gadget_strings midi_stringtab = {
-	.language	= 0x0409,	/* en-us */
-	.strings	= midi_string_defs,
-};
-
-static struct usb_gadget_strings *midi_strings[] = {
-	&midi_stringtab,
-	NULL,
-};
-
 static inline struct usb_request *midi_alloc_ep_req(struct usb_ep *ep,
 						    unsigned length)
 {
@@ -878,8 +863,21 @@ static int f_midi_bind(struct usb_configuration *c, struct usb_function *f)
 	struct usb_midi_out_jack_descriptor_1 jack_out_emb_desc[MAX_PORTS];
 	struct usb_composite_dev *cdev = c->cdev;
 	struct f_midi *midi = func_to_midi(f);
+	struct f_midi_opts *opts = container_of(f->fi, struct f_midi_opts,
+						func_inst);
+	struct usb_string string_defs[] = {
+		[STRING_FUNC_IDX].s = opts->interface_string ?: "MIDI function",
+		{  } /* end of list */
+	};
+	struct usb_gadget_strings stringtab = {
+		.language	= 0x0409,	/* en-us */
+		.strings	= string_defs,
+	};
+	struct usb_gadget_strings *strings[] = {
+		&stringtab,
+		NULL,
+	};
 	struct usb_string *us;
-	struct f_midi_opts *opts;
 	int status, n, jack = 1, i = 0, endpoint_descriptor_index = 0;
 
 	midi->gadget = cdev->gadget;
@@ -887,13 +885,8 @@ static int f_midi_bind(struct usb_configuration *c, struct usb_function *f)
 	if (status < 0)
 		goto fail_register;
 
-	opts = container_of(f->fi, struct f_midi_opts, func_inst);
-	if (opts->interface_string)
-		midi_string_defs[STRING_FUNC_IDX].s = opts->interface_string;
-
 	/* maybe allocate device-global string ID */
-	us = usb_gstrings_attach(c->cdev, midi_strings,
-				 ARRAY_SIZE(midi_string_defs));
+	us = usb_gstrings_attach(c->cdev, strings, ARRAY_SIZE(string_defs));
 	if (IS_ERR(us)) {
 		status = PTR_ERR(us);
 		goto fail;
-- 
2.39.5

