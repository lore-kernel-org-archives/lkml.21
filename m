Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962260;
	b=BoZAM5Bawgp8YL4XjnEZKF72jbyI/k4K7f8jAOGFttsY4Y/EKmMdQxYB/ck3hetOEY8l
	 Jq5cQws6KSOoORatougPDgiodq1SthBTFAAgtwJsU+C6r3b/VGafD/xeYxa/eoboPlyAH
	 GTNbE+zfV8LCI/urFiHyocpPKOFrayiJGEo01pQRSjA9kcAjhtX1x8vjwkFTfB9aTfWGz
	 8IcjsacxLT+RaTpO59v77oae/GAHWt5S8jY+dNkyb5AzrTJ13SWnkehWA+RPh+debcd5f
	 Gc05FpMpvZcnP2bVyBeUzHLi+HtCBiA7akxLm/NmbcvQbeAQWY6qUwit5aRP7RUJpdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aLhGXR7I4tO5ZlMcl7oojaEVgfj7Hly93YfM3PlUztc=;
	b=3ph7/S4HWycrtnsLgXvknd3HAf6ZfJm5sXbHw+cJUWUReqPApeDqWexunaFp9tAu8iiU
	 RrMg5IBIBCao5YbH4kCgIuiA2qGxeka7AJkflu2SHFhJRSOmadobFvyeffD069myab71+
	 YckAPO096PUEyvhFlDOeixh0RYdBnjHRdsvt6KfQ1A08D+cqJblIMoS94sKW93ICgUD48
	 u/1N+JeB3apTd4F9lJ9tY3x0dyK4RyNyfSuKHCFUDhtFWLKyDb38mkGjIorZXRC5lF4Aa
	 au0T8fRokHkUf7iDFn5hpCE9FCKRnk2XGap2yG4DzT3rFup/mn/k+qsiERWBkYfiWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWgDihMP;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AF6606A69B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3AF6606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWgDihMP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so10043245e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962258; x=1798567058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLhGXR7I4tO5ZlMcl7oojaEVgfj7Hly93YfM3PlUztc=;
        b=dWgDihMPcnDchMGpJyojE5bYJdI7PoBbdJtYuwvm/TJER2dAWIp+wr8nMb/2peSaSF
         vH1CcMZYCD2QDKLMsfoTfTS7xWwPwF/UI+9FYM3h2vJ/h4s7gIBiIfrXRiZynpHuWBs3
         B/MhZSgLO1hMl2pEFFnwMyzVIimvdiFUpzopceOr212Ods+FPfStaNeLxMU2ht1uZ+oT
         doGITF9EtxLottB32oZSwoi/fsmThwSNgltCIbg38vWuNUHY06bRI6WPqhVURbdLHjRQ
         /DfPour5OlVgh+6HKlxn2v8ulbnfmrqBxQPMctqkcRdxCDnp/q8wwHUmGRko86/6U0Pd
         v3dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962258; x=1798567058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aLhGXR7I4tO5ZlMcl7oojaEVgfj7Hly93YfM3PlUztc=;
        b=cDzkjO5q9zYLZ4Lpn2GDpdaOWOnKx4iPvkIj9woJc6osGgoibVR71jXbxFvZs2YQKx
         w2WFJvw32QUIymOHCffswJznwgtQcZee+CEKOc3ibnwgXxXyBXT5FdmB9EdBv9xr5YWl
         oBgG3H0nGOnjPSyZ8GHX294eknXziwNkgNyStFL/h6Wduw0Ei5XAfTrutcirX4u99lhH
         6PECEiPBzXdp4udWR32P6enIYg0smBxNP+GZs1Ar7YBqMFgt9edxz0uv3g+TxHfQdTRQ
         sNQeqCjJ/+FQdxXBT0Xc/uu3P5Khp0ORamdxqNEMc3Rhre9SeK1y/xGzoh2t6DCUCHw+
         Ro+w==
X-Forwarded-Encrypted: i=1; AL+hErHBgF5EjP1hEclF+Xne8p3wUEfP/9XJqNZuousgWV/HYJ2L4SO4jalBLGeQHlZ6n1ajsVwBa9tRpBPsh/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpbpzOGktpKnPL8+Fw/wZfAWD7ljk7Mlue//5heLezmHOH0Gxt
	UnLRsBBhfR87yVsoTPywNAH2BHHzh6Mrk6xiVNLPb0tAlIODX76CHVYI
X-Gm-Gg: AZFdTZeUCtFru0mzpYNUGtZK7i2mhNDrg6VfZfufNGh2DCi7WkeNal6IQ4nvMMK1I0K
	Rn7cU/hVsz7VOAKoY7kLmHe2lR1ONgnQLMaHtxpAd7KARv3bM1cjaoX2FT2o65mtBSUNBJau9U2
	FIPUULCcu7Ydf1W/h194LKBkCkAmU461DVVvNTxsPPRdmPqMsUa9ydDei4ag1HDI59gK9RjUCpX
	AGtbM2HqmFZejH1MlXKgLpxTlObjSIsuL2yvA9oICe/IsOSUDU3lVSlaizae19KpSQt1Vq5+/59
	IevxWF9cIT9Zii9qiBMkeTHqD0KBXoX1vactSoUVIaOpvPBdxaGTmefxhlWTP1YhAP5bn2nsv+K
	io8t03rhqLoOZkeSZ1/kHeEONWyPvJ8Wtqy9wUq2co4IZ26g9+XwqaDsTALQiqpXQGcqp0nppK+
	ianurlwYxIWlDxUlxK04BtCm5/sRhcnx8QaLCm++lR+zAA2O6rBrkKdsj1PJO5hix+mDtfF6m65
	JGshqed+qz4U9o0MbbpCCzsMJo5PVjcci9COapaDjtP858HMH4BGpcH/SMt0hPfPdONzfCdOh5w
	eQvgVTHm/UrZUHiqRttPWPnmXTY9nI4RDisRV+jy5Qw5t6a7zhBxANDQf4bFEZJYV93xQXEgCGy
	wGiFP4JS2l5+TwqugQn7lo6/JiMJiHZjBNsWiyxZWwjZyJXycuns77A3St3ELNIQscb/fTfp6oU
	bcaWDhQJq22PURi7aQ2UaXr/7qLao08loZbaCh0Nj8xHFUi0DvsIu7uAUE5LqU
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr38919665e9.18.1797962258329;
        Tue, 22 Dec 2026 09:57:38 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:38 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 4/7] USB: serial: kill and poison the read urbs together
Date: Tue, 22 Dec 2026 18:57:29 +0100
Message-ID: <20261222175732.58496-5-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

The read urbs are killed one at a time when a port is closed or
submitting them fails, and poisoned one at a time when the device is
suspended or disconnected. usb_kill_urb() and usb_poison_urb() wait for
the host controller driver to give back each urb before the next one is
cancelled. That hardly matters with two read urbs, but the following
patches let drivers use up to 32.

Use usb_kill_urbs() and usb_poison_urbs() so that all unlinks can be
handled together. usb_serial_generic_submit_read_urb() does not log the
-EPERM returned for a blocked urb.

Time in ms for a CH340 with the default two read urbs and with 32 (as
ch341 will use) stopped one at a time and together, median and maximum.
Close is the time spent in usb_serial_generic_close() over 60 closes on
xHCI and 30 or 60 on OHCI, idle or while receiving continuously at
921600 baud, and suspend that of usb_dev_suspend() for the device over
10 suspends (s2idle, pm_print_times) while receiving:

                         2 urbs        32, one by one  32, together
  close, xHCI (Intel)    0.36  0.50    2.8   3.9       0.26  0.38
  close, receiving       0.18  0.27    2.0   2.5       0.16  0.25
  close, OHCI (A20)      2.0   2.0     32    32        1.1   1.2
  close, receiving       1.9   1.9     32    34        1.1   1.1
  suspend, xHCI          0.19  0.49    3.5   4.3       0.25  0.51

On xHCI the close was traced with function_graph and only the measured
function in set_ftrace_filter, and for the idle closes the ESP32 behind
the CH340 was held in its ROM download mode, which sends nothing. On
OHCI it was timed with ktime in usbserial, and the ESP32 kept sending
at 921600 baud during the idle closes, to the port at 9600 baud; that
makes little difference there, as unlinked urbs are given back only at
the next 1 ms frame.

The "32, together" column was measured with an earlier version of
these helpers, which unlinked the urbs in array order with
usb_unlink_urb(). As usbcore is built in on these machines, the
helpers were copied into the usbserial module.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/generic.c    | 9 +++------
 drivers/usb/serial/usb-serial.c | 3 +--
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/serial/generic.c b/drivers/usb/serial/generic.c
index ba78635b0..9237de398 100644
--- a/drivers/usb/serial/generic.c
+++ b/drivers/usb/serial/generic.c
@@ -127,10 +127,8 @@ void usb_serial_generic_close(struct usb_serial_port *port)
 		kfifo_reset_out(&port->write_fifo);
 		spin_unlock_irqrestore(&port->lock, flags);
 	}
-	if (port->bulk_in_size) {
-		for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-			usb_kill_urb(port->read_urbs[i]);
-	}
+	if (port->bulk_in_size)
+		usb_kill_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 }
 EXPORT_SYMBOL_GPL(usb_serial_generic_close);
 
@@ -346,8 +344,7 @@ int usb_serial_generic_submit_read_urbs(struct usb_serial_port *port,
 
 	return 0;
 err:
-	for (; i >= 0; --i)
-		usb_kill_urb(port->read_urbs[i]);
+	usb_kill_urbs(port->read_urbs, i + 1);
 
 	return res;
 }
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f0..60da5fc83 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -687,8 +687,7 @@ static void usb_serial_port_poison_urbs(struct usb_serial_port *port)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-		usb_poison_urb(port->read_urbs[i]);
+	usb_poison_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 	for (i = 0; i < ARRAY_SIZE(port->write_urbs); ++i)
 		usb_poison_urb(port->write_urbs[i]);
 
-- 
2.54.0 (Apple Git-157)

