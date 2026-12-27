Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338643;
	b=XEE0d8wA49Oug4v9gKbeuTgeTGxJJ5DTCtzWmMcd4OPoUYmcerkZi/3BRIVUaKwvpJBV
	 /YR/wlUg4vEsw24lL2xauOmJ6so8PE4Wntfp0KrMpOI8EG1pMKsrs+lallKw/pxMzgU2C
	 g4ytPP5tHhAq4AbH/edHDPDgbqOcj2ViLnZgCtAPGXsL9p4zxu0psVzIFuzAjzlnbXABO
	 Q+W7wxYZrKJ/9FxSDptJdnxKMUE8XH9L5LWvwpbndLd74V7GF1XFjPfJuXqXArJ4IHroj
	 7euyyNPxSfgetA1va1MFEbSLa1cNQq990r5dlk9rvvzpgSxKxYthZCPuUqSWRt7f+Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FUHvo8iwluVxAR1T0vi8ZA9VZced4Iqe2kvAREr5qRc=;
	b=SKxF1qxCbpZibp3750Nrbr304ovoThfmQM/CwOHsXjfMiPnZyIqfJ6vyE2XLjI8rO6iq
	 Z2FEZ4r32+n4RYqHqT4PGnoqcyesYfSx66MFHgJlBCjFNRMSa47Qie7yoJTUmjBXQN/qs
	 aO8R0SUbKMVyokBpwo+4uZvJSOGQiPncEsyYT77xGrC1qFBO7OeFf2a2xYxWnvk78HG1a
	 Sa54NV7YK3VNNJ3g+0UsgNVYqWj+yF+uaZBY5NR/u7LeMJypbvF8ylnBUR1jQYIZXRSzC
	 I6SYBZPTaCURczoxTcSPMug3cWGWMSphkHZsR0tADZW7VG9+sl1oF5PNXXdC6Pyn33Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mi3/MuBm";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC9F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi3/MuBm
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so7130124eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798338642; x=1798943442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUHvo8iwluVxAR1T0vi8ZA9VZced4Iqe2kvAREr5qRc=;
        b=Mi3/MuBmDZzuEjRFR/1DjolHW9yUGj24JHz9HWbXe2cpA2SSx6GuImIBULtAJop81c
         g31dGzzfKro0MEt3uK7kO1Uom6oKlwwfaBMKsU8IcYbmk9Nl16NGlxjucLvpvbCYIOrC
         sZPLHsNyEpApt7bE2JDS4+UWVi0XwKqzfUG3F0kUoZA9iZsTAnTZ+1YhsKTnh2r1LCIp
         pYIGrt4CHPbGprxjXRx25QlFviiNwoC8nw4oFMLdWQMm0TBEEBYKJFaVefjKRzsQV35+
         Y1qlcQ6RNQKM+IchJ5ZGhgIyrrhMNG6vvppIH28i3UCec1ER6uuiSSqkPblrnII8cRmZ
         Nomg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798338642; x=1798943442;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUHvo8iwluVxAR1T0vi8ZA9VZced4Iqe2kvAREr5qRc=;
        b=jymzxk0Zwnced83RXdi672c7TMo8vLFj7y3o5Qbx8GwIGTt+S8uPZ+6UYhrFi3yG4Q
         19gQbSiPUZwATodte60iypDdgNcpm47wEGtp0enNftO9+qrbcvCGAs5KQos/WafGstlU
         e4nYAC/fEaXQr5Fexk+plKVlBpY0k5tDfHRFT0muYzz32KeYILknFtSqfZPCZDBMVmbD
         YKZWDt81JoJgDMr8vutdoTcOMjLJ8xJiqiPfqXRp3Tizt30vga4LS3yY/eY+6969KMsa
         ZKobvlOLULtPLtT97o/cYyiCSIG7QcU5WT48fIHyO2qVrWfo8WWfmjls6nazavzsyzW9
         P3pA==
X-Forwarded-Encrypted: i=1; AL+hErHWrB8ymhKyWMnhOBHJLiqrXzdvC2DsHgz5An7a+ewSCDRqmRt/91Lkw/xfEGmXkn0qMitO9SWs4JRr7/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD4SNLez5bc1k3ZD3NMGmVFLl8RGTyMu/jnxc4cJoKQR4WcGz8
	qa6grC7Z3cjWDSFMcfMHaKJR1yeAncsm80ILGOmKhVNbYqk54RhvkzQuDDdatSnnlMKZgg==
X-Gm-Gg: AZFdTZcQ4T2uy1/rMHM/P4v+Oq6PXIg143pk+C1yekKYsnNCJtObvs4xtwNqW6tteHN
	99O9XeDbKfH9OZhjBp/++x8rvBd+AHbDCEAYWw5tzhKZoxthbCV5A0HiYohxktqdw6pNOHnpL2X
	5KeqKbHHjTkM4tzMh78S5nnMAphPcLxNeHiPqzL024T3q2o05dCNK8KAVWFhiyz+wrsEtBls+8H
	dtMbtZvH2n7OrpesxEs/ctPWJjLSE8DrE8ot08jjxoxtb6T8BA/yoy8JcSENM7sgKWS+f/DP212
	LFq+iVacxU3KrDTmixb9avbgyG5ckAy3UHkjf7JHsrd5TBV//iZQ24gazchSxCzlmY14twV8xQi
	9q65xpdNo8lMl6OIdQ3/i6zAjfkBuHqTAsxNSPj5faNtLGF5tUMzCWYqAWmYEINHcxwzspZEjry
	cFPLtTzDhXoYNQH6PnHZSXYTEvDBqT0As6i9mU4F9WtJiLz6I6C8xw1pc5Bz7Xs1lZtxaHdVoJe
	inTiIZjTQqUNXE0FwQbekyDvRDGYwXc41us7RohLpm11MM/kWZcpPkb5NEh/Moq5Cv6Ty+Agnql
	wFZV5xxPVlz6hpdzfmgwcNdIMQ1HvpsDNPwWjgGpOiZVFKlG0Z57MzwaMgXNhlPaSQgAn926mnO
	XmewkuvVOXST/CIcZFisA47Eznm+TsMkC3Q/WWXzAvyRHw1CPpDjdc3+kPCwgsExJgzb6Cwju9t
	yhZkYV91vKb3aGtwYwILyiA/3/XXwLHNPffaY/GzrdJWlv1Km6Tnb+42LEyLAXW5sGoHH7kqdv3
	V3LEBYC/Irn6sXZcM7KRzYwY4qXy102a3URXIRSq5JI8jglQh2wIDC9qPJz80WunA==
X-Received: by 2002:a05:693c:2281:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38b181eb94bmr24706212eec.1.1798338642042;
        Sat, 26 Dec 2026 18:30:42 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm39312375eec.25.2026.12.26.18.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:30:41 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: xpad - stop output URB on probe error path
Date: Sat, 26 Dec 2026 23:30:30 -0300
Message-ID: <20261227023030.263389-1-murilo.v.scolari@gmail.com>
X-Mailer: git-send-email 2.98.0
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

If xpad_init_input() fails after xpad_led_probe() has run (for instance,
when input_register_device() or xpad_start_input() fails),
xpad_led_probe() and xpad_led_disconnect() may have submitted
xpad->irq_out to configure or turn off the controller LED.

However, the err_deinit_output error path in xpad_probe() jumps directly
to xpad_deinit_output() without calling xpad_stop_output() first, freeing
xpad->irq_out, xpad->odata, and xpad while the output URB can still be in
flight.

Call xpad_stop_output(xpad) before xpad_deinit_output(xpad) in
xpad_probe()'s error path, matching xpad_disconnect().

Fixes: 4220f7db1e42 ("Input: xpad - workaround dead irq_out after suspend/ resume")
Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
 drivers/input/joystick/xpad.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5..9d16c36 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -2229,6 +2229,7 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	return 0;
 
 err_deinit_output:
+	xpad_stop_output(xpad);
 	xpad_deinit_output(xpad);
 err_free_in_urb:
 	usb_free_urb(xpad->irq_in);
-- 
2.98.0

