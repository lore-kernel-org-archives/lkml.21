Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437755;
	b=RwS7BpBTQbpRHwG0g6/9kxpBTdg3dWIm9H9+VMOhtwSwq4yAN9Z80aSAllfj3ju0hToj
	 GFI1DhirHCRb/eVrjxBq/FfIF2QKM2R8we5MZ9CVEPHxN2VyHxFkDub0fmaBcnU7gJD+B
	 cnGHkVjmEZ+4J7Huawt3xKiOvnbWZpDLPUiBx0QaDvj8pDLMBls7iP7evpma/IQnDXUxC
	 DyTDJj5jxyrksFgycKCp8Q4/RB25TMBV1HiNmru63rc7EcVV6NzeqUVX8xCRtzvcw7ORX
	 PnfQuwyRwBzBW1dX7/kdXzK0GIsPqQDhyfLVZnWsj7PHDSnw+zczQIbF3SwvDKfvnHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
	b=pqOM78BDE7QgEiaVG9NMjYDau2uFyUtUC1M6Gi0/dpTMGX3AqDQ62mPm0C+uymuZvSO0
	 KIU/tAzoFM8qg3K0uZuCf0ZS1U+1OmKrgUQXU/TiXa5nQ5ByZ/wxNWDG9cX4dWJAJBDsB
	 AKJQ7KgS5deymn8ZgX/nGr1bQSdje48frp/RtRL8IcxUfNixiqZoY04rAHlWOjEewlFRg
	 6fKJGVmXWq0H5DLMOL/RqaAwKS+uzjhQ9oljoqW7Wq0ZdgQOoQ1DeqRFfgI7il0Cv55Oe
	 CLpGa5xZdGnUrPdtvuxZXpfypSpItJeY+EWvBw5SanPgQ/mgzx8gVwzWy05nAFtYw2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=gVsuxMZo;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64718606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64718606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=gVsuxMZo
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso2100125e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797437754; x=1798042554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
        b=gVsuxMZoTUMGsYmbj245WB6z/xg9BDDxjWTrluMSoF6KqKVMv72VFxQ+0Nkt4NHYGF
         poMgQXyMX9UdMSPnTVm+ZbkQ0dX+PP2dxfBgrSuxVJs1UPcS9KkoZvlzl8wUxC8SmtMg
         WFGuw1BweOeqZJ8kCSff6RhrUojINRZXev70t2xRRdgl8tfvCYXk8Dm6xdtWXjHa13LL
         4fSlEe492FdRiaKDDFb4DVeGi+CuLdJpVfrdSSaGr+JmIGJ8TF1YcQmsNLtIoXXQJtqQ
         LY+tCzeTkNxgtr6TPNkFE9YQEIdfjMb7heLOHnwadPbhIMwsQdH9TLhPfMkCqdrBKVK9
         1H1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437754; x=1798042554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
        b=ApOUzsnm6H9CyfGf/kg1HhpG4S8GK5J6NgT/PvUk5rXmYs8mbBwmQHpBk3psDKd/zi
         Gy73a/y+MDb4jSS6nnDLF8p5u/TAH01wdie31y9IUY0qd3Wb4rpgKvRcYdFZyDovFhq9
         SlGLYGTd/UtmCebTB+r9fXf7gALFX1erdjgrBdLG8CN7LI4UeOpvEGz2eg5YeE5c2WsT
         WDOwF02PvwvFPWDh35ee7GJXklv/XpfklPQzh6Ip+gt6QZB4c2JeVMruxDi5emx8eIeg
         0w0jgGl1y0pKh4owYAle39jjXs3K9nLkIwpKxf3FKTi6RN5kP8NrxysM9dWXKgn5QEd6
         MhiQ==
X-Forwarded-Encrypted: i=1; AL+hErH8LJiz84hK3hTrOLse/N3q2rzraQPqjGNW/RLOs8zeWorA4VM4XrSWlPP1c0phsQZ2q2pQgXI8F9GkOgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd9v6H1ToynLGB3fw39E1EBrkOxcWGuudVAT6OTBQS2e5uYuP5
	4nV1eCZ0htOdre4AO36B6YxnAKSX2+yZcpw13w1fN/1CEeoWDZSWm43fSrJjBeGDsXE=
X-Gm-Gg: AZFdTZdkCLbotv5N+moUz7yKEDAURflsjr8JOu/aXtDD7AhMmo2K5084YEEZ8B1FWqI
	QNAzfvrXBOVC9mMGuO5c+i499MDbnWNH7bFnMscxCq6k3JraACAZgsfUP5UtTRV/dSdeQ4TmP8a
	8dpXuZNYOxiqGi7R1LY9D0/w4v8wNsN3qqzrrvrPTRpcXgULmCurR9bWmEQLtNW/zqjl1XdQ3Jd
	f69e5pfUZ2W+VFdSRTFrafYcjIXXmh2ONHIHROoVqHRN26k9FLbBuh5OgTRPYxGxf3MszWwtxZJ
	c1gaANu0mmrTcO+KSRahXpdPsNmanzlKFhXSTYB/GhxVgn3Qz35g6sZHK2zU924KTJaITnVN6+U
	3Fl8KSXupJFx6b9AG8YsTZrbDIIi34MEpGCHLJUDh2ajPWHHQ1al8jN7SbEXHeobMfccAbwsfpX
	lfZu3Wje3HW/Y93yclEmbu14uqobtTboQWJubM6qeFCWTWPmfcTAPSR7yT0nKpyGBGL8maPuGhn
	7Ijm9ATzzYW8R7Ywkn9hcGckb2g3taDaGhotEmMLk4NHF81GIoHqPHlmMIKXGQ1Lior310WD9jW
	XMEErM2jVupJ6bX8d0nDcFWMQlTkF+AFnX8vx7Xp688aFa/7oW1NybvA+TpM/rYUPbKmatzF3A=
	=
X-Received: by 2002:a05:600c:848c:b0:4bd:9905:f065 with SMTP id 5b1f17b1804b1-4bd9905f0b6mr9627775e9.0.1797437753663;
        Wed, 16 Dec 2026 08:15:53 -0800 (PST)
Received: from box-zli (78-199-60-143.subs.proxad.net. [78.199.60.143])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm1466995e9.1.2026.12.16.08.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:53 -0800 (PST)
From: Zixun LI <admin@hifiphile.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vt: keyboard: only set the LEDs of the keyboard being started
Date: Wed, 16 Dec 2026 17:15:51 +0100
Message-ID: <20261216161551.1120431-2-admin@hifiphile.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161551.1120431-1-admin@hifiphile.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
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

kbd_start() is called by the input core when a keyboard is connected,
uninhibited, or released by a process that grabbed it, to set that
keyboard's LEDs to the VT state. Before commit 5235552273e6
("tty/vt/keyboard: define LED triggers for VT LED states") it did so for
that keyboard only. Since that commit, with CONFIG_INPUT_LEDS and
CONFIG_LEDS_TRIGGERS, kbd_update_leds_helper() ignores its handle and
fires the kbd-* LED triggers, so the LEDs of every keyboard are set to
the VT state.

This breaks the LEDs under a display server (X.org or a Wayland
compositor), which drives the LEDs itself. When its lock state differs
from the VT's, typically NumLock on in the session and off on the VT,
connecting a keyboard or ending a grab on one turns the NumLock LED of
every other keyboard off while NumLock stays on. The display server does
not write the LEDs again until its own state changes.

Set only the LEDs whose class device belongs to the started input
device, walking the triggers' LED lists as led_trigger_event() does.
kbd_led_trigger_activate() still sets a keyboard's LEDs when they attach
to a trigger, and kbd_propagate_led_state() still updates every keyboard
when the VT state changes.

Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")
Cc: stable@vger.kernel.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>
Signed-off-by: Zixun LI <admin@hifiphile.com>
---
Tested on the base commit below in QEMU, with uinput keyboards A, B and
C, the VT NumLock off and on, and A's NumLock LED set to the opposite of
the VT's (test program in the reply to the bug report):

                          before          after
  grab release on B       A rewritten     A kept, B = VT
  keyboard C connected    A rewritten     A kept, C = VT
  VT NumLock toggled      A, C follow     A, C follow

Also tested with Xorg 21.1.26 (xf86-input-libinput) driving A.

 drivers/tty/vt/keyboard.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
index 51d6d4251..d3a847d22 100644
--- a/drivers/tty/vt/keyboard.c
+++ b/drivers/tty/vt/keyboard.c
@@ -1133,12 +1133,36 @@ static void kbd_propagate_led_state(unsigned int old_state,
 	}
 }
 
+/*
+ * Set the LEDs of the keyboard behind @handle, and only those: the LEDs of
+ * the other keyboards may be driven by someone else (a display server) and
+ * must not be reset to the VT state when this one is started.
+ */
 static int kbd_update_leds_helper(struct input_handle *handle, void *data)
 {
 	unsigned int led_state = *(unsigned int *)data;
+	struct kbd_led_trigger *trigger;
+	struct led_classdev *led_cdev;
+	int i;
 
-	if (test_bit(EV_LED, handle->dev->evbit))
-		kbd_propagate_led_state(~led_state, led_state);
+	if (!test_bit(EV_LED, handle->dev->evbit))
+		return 0;
+
+	rcu_read_lock();
+	for (i = 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
+		trigger = &kbd_led_triggers[i];
+
+		list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
+					trig_list) {
+			if (led_cdev->dev->parent != &handle->dev->dev)
+				continue;
+
+			led_set_brightness(led_cdev,
+					   led_state & trigger->mask ?
+						LED_FULL : LED_OFF);
+		}
+	}
+	rcu_read_unlock();
 
 	return 0;
 }

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.56.1

