Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925588;
	b=fNJqlu+6j51ocrSUxKl1laHIdNi7oY13f5W6uZUR4f7g0oJQ57fT69GdQ+qF8F6ZnUJV
	 co6J/NvwxyCPa5/CrBgqOWKzWON7F6sfp+X8uU0XO3eNuQbDTAhqzgVutn6HYGHMqlzO4
	 HxGpE6Az+NCK5QXxSsknY4k5+qOEH+rsPsA9MIO/uHkq8rUmQtwxmodpQP7bSUKMqUMZi
	 3SASqz78hU77eSy2Luw5KJFpzzNnrfiRx1VkHCgG8oHhAkFtLlhgOlr5Wtjiuqnt79Sbx
	 2cUHeMlIiCVjbbbcy7x8MIT9IzePW8VJE5zm1PDfc7/pprC+D3OISeH03zQOWS+AbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kdnVgn+ZAhpPzmjry/IMfsZPsVNkGa5FPGsGYhCw/LU=;
	b=v0o/v7afcxlpftvaCdY8+TgRdXH07ZQchp6f6b+eKNznDFY3Cds3T8TV8TqjRlq4q23N
	 8i8HkYbSFv7khyyW78AZweTioXuChpphqyL4r0kr0BV4Gztu9cY6ZnrmFx9MIVdCllXvN
	 22HFQd6qRx7FvEyISXSHY4dhatpijJp1tnbgxVysj3r8R1hfiVRkO9Y57PFEwY3dbOMIE
	 Oru8QoIC3B8cXd1GaKgW1zee0xQi04Wn/Y36rm0KGD2D57wlqokiZJW/KOP5g0m72u+v6
	 WexQsU7CE/6FGb16tU3GMQJZfU2BGLksMNZsQKCAjRUs1XMzswosAqm35wTHXGCr4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdLVJDx0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75527606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75527606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdLVJDx0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5034505e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925587; x=1798530387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdnVgn+ZAhpPzmjry/IMfsZPsVNkGa5FPGsGYhCw/LU=;
        b=FdLVJDx0ihsnUYKQi39X0BxzIvo0u98AEo1hEqqauZy7giK8HB68Y6dFnqryYgfOfT
         OiWqoZhgGTaalGRe4y+uTJF0DDOQrwNJgNOJQyAA59C7TA7HIHnCj5qGmiEvhIgaFPGr
         Ux95o52QHL2848Q50xF2hpPByIV5ZiDHmB7iiT3YnV6i29LNn944WQwrSkOhO7k9x2yq
         6CcdEriEGf6BOu/1lkYFlrL+FV8NxWOJWX0kDdD4uafcBI/yejuW5FCiE2smKNKbSF9H
         9yCih61/aBGF4NKrn1lNlk7FTlsCphDznZy2w4tXk4v07rI1lTTPloPy//DUQXIa5J04
         e2gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925587; x=1798530387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kdnVgn+ZAhpPzmjry/IMfsZPsVNkGa5FPGsGYhCw/LU=;
        b=dlNlg+gGp3UcfVzMZMyLCo7wNhqep1jB/GlHS9CDvM1YaImSGMXx7O8iZjPUYbr/w3
         8V2ih+627czwJh/nPrcA25VzVy/kZS/q8u6dqSSiUP5ogFvIeQDzaeMZn+su9xOiDL2a
         YdBoMreS3Ye2hPlaxp8pwLl4xl07oBUVJ1VH7vOEYIvoBJp4gHkr3+qQd9BqvxZCn6+g
         KXsDmWyWDnYCfH/Nls3AAAXlt+Ee48OeVCqJdeODCagVotSJVVT2hOoUel6uc7XVTaPF
         a6a6sKDQphQjosasLp7iFNtvkTGaYMsI7Vbw74TwZwCMUjcQfh641+AWpYz5V8l3W3nk
         wKdg==
X-Forwarded-Encrypted: i=1; AL+hErGoVCrEE5lckCmkpJcrO/+VcmHXAVIxkgidhtDLJORSpUMWmI3ABTjlicQvq8KreXTIY3uoFurmp4oVWo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLJMgxWhAtpYSs3GY9Vvy09LsyDurvxfAXabFFpdR0Xk/s4Dna
	BpoTTGgKWl821x054lmGTVDO/nBZPEKxZiL3InVXDTKWLYlED0sogX/L
X-Gm-Gg: AZFdTZdvUmUJq1TPiP/mUe4GKMXtk0B39ddY03F3QRvK+ZeZFm8oCVSsJToaeglLzS0
	p+h1Dc8y5746uTIbZ8i4aA+64x48VII95kc8pCNWlED+vws+MlwkxIx2PjtVviwS4rscZ754M97
	KmLYPeKZ5uKXTsdItg1HTp/qt81yozau2UBqw0H8Wr2n1DnXA65sIUTklJUqvGKGvpcvpCsbiXU
	5XYpPUcSoFOfgjwkG8z6h5ju9ueyZznTTxlFq/Q4WpmP797lT5j/03QlS5X5lHGQNuf9kFMG9R+
	PNqwPknl5r893S6Uiqnxas2uyft5Q4BqoeguaHdX39Znmbe8a3ZzjfTmCO2rUclQjydwd6R8mt2
	Q01KfP4aZJsI5/jnfGRzO1nyrjT4GHD+pEMQqZ68mzNxT8ETAPcaId7agjdcTRIEeS1zTyh5ztk
	QUw+opE0e4W8LTDikShbVT3lfhzhBBSZIjL2wP67RhDmmx0p0odE7F0iMsyUw/mtt036kUXuf76
	W/UyTHD7wVSXNRWsaJJI+yQR+GLCOw4Jk6DDeeWS9fdFUt35ZDhHoE7FaL4HiJwLv6h1+o5ONTa
	IZKeMkMyCcQE5QaUeC6nqyOtZzuOYQ1Je/qLWswQXqzrlNPPauxRHmKz0j5+h2HvMUU2ow8JD/2
	sAdqCKJ01bpqEvmgis1OrUTp4Rpo=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr21383225e9.13.1797925586813;
        Mon, 21 Dec 2026 23:46:26 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm217174045e9.15.2026.12.21.23.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:46:26 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	Victor Krawiec <victor.krawiec@arturia.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_midi: always set the interface string before binding
Date: Tue, 22 Dec 2026 11:46:19 +0400
Message-Id: <20261222074619.175142-1-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <N>
References: <N>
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

f_midi_bind() stores the configfs interface_string of the instance in
the global midi_string_defs table only when one is set, and
usb_gstrings_attach() copies that pointer for the gadget. The pointer
then stays in the global table after the instance is gone.

When a MIDI function with an interface_string is removed (or its
interface_string is changed) and another MIDI function without one is
bound later, the second function gets the stale pointer to the freed
string. The host reads it with the interface string descriptor:

  BUG: KASAN: slab-use-after-free in strlen+0xa0/0xa4
  Read of size 1 at addr ffff000001921e80 by task swapper/1/0
  Call trace:
   strlen+0xa0/0xa4
   usb_gadget_get_string+0xb4/0x2c4
   composite_setup+0x46c/0x6b60
   configfs_composite_setup+0xd0/0x11c
   dummy_timer+0x13d0/0x2b68

Even when the first instance still exists, the second function shows
the interface string of the first one instead of the default.

Set the string on every bind, using the default "MIDI function" when no
interface_string is configured.

This was found by code review with an AI assistant (Claude). The KASAN
report above is from a QEMU arm64 guest with dummy_hcd: bind a MIDI
function with an interface_string, unbind and remove it, then bind a
second MIDI function without one. With this patch KASAN stays quiet and
the host reads "MIDI function" for the second function.

Fixes: 1c93738177d3 ("usb: gadget: f_midi: allow customizing the USB MIDI interface string through configfs")
Cc: stable@vger.kernel.org
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
 drivers/usb/gadget/function/f_midi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_midi.c b/drivers/usb/gadget/function/f_midi.c
index 48cda3439..a24a0a88f 100644
--- a/drivers/usb/gadget/function/f_midi.c
+++ b/drivers/usb/gadget/function/f_midi.c
@@ -888,8 +888,8 @@ static int f_midi_bind(struct usb_configuration *c, struct usb_function *f)
 		goto fail_register;
 
 	opts = container_of(f->fi, struct f_midi_opts, func_inst);
-	if (opts->interface_string)
-		midi_string_defs[STRING_FUNC_IDX].s = opts->interface_string;
+	midi_string_defs[STRING_FUNC_IDX].s = opts->interface_string ?:
+					      "MIDI function";
 
 	/* maybe allocate device-global string ID */
 	us = usb_gstrings_attach(c->cdev, midi_strings,
-- 
2.39.5

