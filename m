Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426187;
	b=srIcWx6aBxHf9kMRHxIpe776mny4okXgUzFuxj6ihPZjlVXUB0K0XcwiFXiuEZBbG2q9
	 DS3mKpn1ntLjMZBAvDvZ2CVIGJogR7muVvwmtTkSrvKg/Ns3qlsINql1p3DMzTeKIMYxu
	 DiSX28Xqp68e5iqaihKzNgQ0xV8P32mPAt7X15tRI56A6ZEx9LpubpgWtQoafT2tcMaQ6
	 jhf3qyvKQe69QYrk38y+PW61itHNWdXv2/6C7ZB68y4lf8aj9k1rLmmGcrWTshENXFCb/
	 obX+1aajd1L0UN27LWwduWKQ7kTJGpl7UEqZed3tA+yQUpO/jLDvN7SsRESKyDVBPdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UlBBbDteGskB8VPcza3jxR0D/8gEABvcwG9XWFAwSyA=;
	b=SINwDqy4MgtlTVK+fFE8lUmgJF7uZoxggFkv48okqPF8LXbziGf1/uP8BEKNorc3t28v
	 mB6vYJ7Da0shAJrznQgg++2aFnNA2D+2uFALsyP3WNg9bdKXBk/Y/6owLEIi54soLVPEy
	 F8+tdoFK+xXh4/iu++zzQxvns3P/VmJW1YUDbmy8C2Lp15IAt3X+4y5z2u63flOZR3OUw
	 P93xr2FJFrINMeZz1ZH7NECp8I41ZNjml6ALNbi1SWAvio5pnNh7X3+fAGlgbfe4RpOUS
	 qIwGKPyy1jx2fwTIrCozxIQLYq+yn0yvS62CaZvqgeAdKwrH5MD+g1SNz4ccOFA+rDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=beyondclick.com.br;
	spf=none smtp.mailfrom=beyondclick.com.br;
	dkim=pass header.d=beyondclick-com-br.20260707.gappssmtp.com header.i=@beyondclick-com-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WnSXHfWj;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D022606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D022606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=beyondclick.com.br
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=beyondclick.com.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beyondclick-com-br.20260707.gappssmtp.com header.i=@beyondclick-com-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WnSXHfWj
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b7839816d1so5696176c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beyondclick-com-br.20260707.gappssmtp.com; s=20260707; t=1798426185; x=1799030985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlBBbDteGskB8VPcza3jxR0D/8gEABvcwG9XWFAwSyA=;
        b=WnSXHfWjXcyBs3bwCBd4YgR3dlJ7frVngTYtdJUL2I+0hQroSGuG/H9xkykAgYv/wk
         SRfG1d4znDMlbCNYeaSGVv2oaZLp/vwe+R2bLjOE/5+DK5aUF7GVw2oFNE8owOyyw9KV
         ScFAcSP8kjVdoFTNokATvjtSM5dXqB5AQaiCSJnHCwIWc3cDhmrjbrsJU0eFC7CqkYwp
         CNhfV2nq6GfoZ8NBWXiWC16n5t1eF/zCYaJwoDT1v/Ku0w2UVjLQ7A9+uAG0bf5G+QwD
         Y8ldTIwq4Nyyg/kJvh1uov1pm5x+uqm6ZglywteUOmBGSUiUaSbBRJdjP6EfgkdbMb9i
         kl1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426185; x=1799030985;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UlBBbDteGskB8VPcza3jxR0D/8gEABvcwG9XWFAwSyA=;
        b=sgGm+6AuduVl7PbQSOnu2Dh/8V3pRINwbhvEtYY1lZySBl/LD+mvMN5uWRczPXAbcD
         Kr4EgbmFZSMNHj8E6ZRRxlK5Z3CNlumoUeL576Q460+yEQpG6On2i2Ru4rq2NBS4vdfr
         4JjcvunOAWMItUVvrwLAqi3ns2j3xyH0jszLTqX+Jl1hNPpZH/Y0+C0VblMN83lBBZRw
         3/E7Mw4HlLr+ITePUaHiMmViZn+IR7QSKNRQJ6H2FesaTeVyktxerpJbPlpD25sNxdgc
         EZpLCA88jxCPmCFp8K4HUbgUjH08zou+lKeW2j7Bmj71sOtgTJIlw56v6gOCEv2FXSfJ
         eKwg==
X-Forwarded-Encrypted: i=1; AL+hErGUwdvR9oXF1sB5aBaLN6EIsdFXI8p9FmgZhiE+xJEG0j3V3PjNnpLtDvuRAPlBxUjQfJ8yDyXsMAhSuVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAlHHyn/wIkcEQiZn59Zs76V4l9H7DhD2mSLBLCMudGLAh5ZF0
	yJL28qZzdsAhLEofB5IDUnM1fiDRnZG5NSS7BYD+19UaCUc4sKSPAtVFApHK4zMtfA0=
X-Gm-Gg: AZFdTZdd2yH74Ph1KJETyVBZ3WAnoamHMVRtmpDZ1KWZyhCJCYuG8AYqdhHi/lX7CT7
	hDULLfLkh0L+hrmlx9G0v1ZgrB83+v2o/1xqyTdWNvT4RobcIjRssMi3oNNrZalPunJvNCyWBD3
	3VGlIsGRVcNhDlz42Hw0vvsOSTs2XFzrydr6b4bfvIKtqmmOLZvpHovMqbTHlz44YoiGPoklWTW
	HSC6GCo/RQFgXq7LMqlyMo5IEiRvDLBVRNZeg4ntjiDFnQMIb84D3yNuRT6r+PQR9f8iHSQN9iy
	JkwKwUxjFw4T/7ryNIxyQQoWzHrdMePr4+gFY/gQiFb3oBdGTpgqBHusR4ABg0E8tb4pbzTplM6
	F2LYJ+V1o4ZC5QEfbgvQzXaodut76SOqaQ6n/FPxvisPtPD45p9aJe2M/ME1e6N57vnfjl+iDv2
	rXqLYrIAOOhzegJ6CdVA52QQOTYJNeAZkIWJy2FYBE9o3VIt09isWlJAJpQmq1eqnwEdLZebr3K
	JOce1NeDMSkpZjAG8xBVYOcAaXV5r27mP/mZnlwx+cLGdXxhr1BRdZ4CKcqtliSqzdllRGSWwPd
	hOBAmFgqHVC7Z8UfuUV2q0PxomlHsA6YB1UbuT5LfHAsE/hnzFTp9qhqCHA=
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr28478474eec.20.1798426184851;
        Sun, 27 Dec 2026 18:49:44 -0800 (PST)
Received: from HAL9003 ([2804:14d:5c7c:306b:1a50:81bb:ff87:68fa])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm77050037c88.9.2026.12.27.18.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:49:44 -0800 (PST)
From: =?UTF-8?q?Antonio=20Carlos=20da=20Gra=C3=A7a=20Mota=20Dur=C3=A3o=20de=20Souza?= <acdesouza@beyondclick.com.br>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Werner Sembach <wse@tuxedocomputers.com>,
	=?UTF-8?q?Antonio=20Carlos=20da=20Gra=C3=A7a=20Mota=20Dur=C3=A3o=20d?= =?UTF-8?q?e=20Souza?= <acdesouza@beyondclick.com.br>,
	stable@vger.kernel.org
Subject: [PATCH] HID: multitouch: Keep latency normal on close for PixArt 0x1336
Date: Sun, 27 Dec 2026 23:48:32 -0300
Message-ID: <20261228024832.39838-1-acdesouza@beyondclick.com.br>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uniwill touchpads have a built-in gesture to deactivate and reactivate
them by double tapping the upper left corner. Commit ec3070f01fa3
("HID: multitouch: Keep latency normal on deactivate for reactivation
gesture") keeps the latency normal on close for the PixArt 0x0255 and
0x0274 touchpads, because the gesture stops working when the latency
is set to high.

The PixArt 0x1336 touchpad (ACPI UNIW0001) in the Avell A60 MUV, a
Uniwill design, has the same gesture: the firmware consumes the taps,
sends Super+Ctrl+F24 and lights its "touchpad off" LED while the
Surface Switch is off. Once userspace closes the device to disable
it, the driver switches it to high latency, and the double tap that
should reactivate it is mostly missed.

Add the device to MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE.

Tested on an Avell A60 MUV running 7.3.11, over 10 deactivate and
reactivate cycles each, with both of the touchpad's evdev nodes
closed while deactivated:

  - unpatched: the reactivation double tap never worked on the first
    try, took 6 tries on average when it worked, and failed all of
    10 tries in 4 of the 10 cycles;
  - with this entry: it worked on the first try in 8 of 10 cycles and
    within 3 tries in all 10, about as often as the deactivating
    double tap.

The investigation (HID descriptor and feature report probing, evdev
capture) and this change were done with the help of Claude Code
(claude-opus-5-5). I reviewed the change and tested it on the
hardware myself.

Cc: stable@vger.kernel.org
Signed-off-by: Antonio Carlos da Graça Mota Durão de Souza <acdesouza@beyondclick.com.br>
---
 drivers/hid/hid-multitouch.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index 9587465c1..5041d7be3 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -2680,6 +2680,9 @@ static const struct hid_device_id mt_devices[] = {
 	{ .driver_data = MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE,
 		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8,
 			USB_VENDOR_ID_PIXART, 0x0274) },
+	{ .driver_data = MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE,
+		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8,
+			USB_VENDOR_ID_PIXART, 0x1336) },
 
 	/* VTL panels */
 	{ .driver_data = MT_CLS_VTL,
-- 
2.56.1

