Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563905;
	b=BjtNOExKWcxaESnm9Np0ggNgIllnZTbWcC31un0ZiEBLLl4NsyY3wJMmJIJLz92GMBCO
	 Q9gWbpPQt4tLY6TDj+AtJfBLQK9oG4esnVxBVAAffYCG43+IAxsM9TjDgal0Ha/fdoeEc
	 n+X4KLRzxBau5Iwm0c2fjNNk76UBzC943idR7kzuTGwJ7s+/6q1Dlvg0avDclRb9tn9Pu
	 hlJEkPHEnii9S4by698JoqjOjVt68tD7cJMRpIjB0ePtjTIM0MdFE05tdSqYqkTLy6yNh
	 xkG7TMrqetH3mlcIYN4xlyI+9NiStBRKoUEVmxg7G4Vuys3w9TACqVzmdJuiBOsCLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ObSyPndw8tNSh6IYsmBnVee12ipLWdn9k+6DLy6abw=;
	b=tGMb6tgtASSdb8ARxFHJrSErLAyNd6xjQwKRY0oQYub9vesZm37qPm3l4e1LrMOP1Kpp
	 +47yD+VO6lOxHqjJTPR/EMaze4jzzEm4u0ff2EqxuLg0dQ70E4kz7Z0vMoOekFSNBHqm2
	 yZgdcwQkMACXb2Y3nId5fE7LT1OsjVLofXuxOYcc/TMwkUN1v6gBhmKv3+Ixaj46V+fJs
	 G0pYgytuKlTHu46TY1nRt4z8tc7SXwYt3igiqfVVP/rUMbl/WReVid8Ok2VjT7HiBDF7U
	 xMeCDqfSfh9PdoHeeKto4XLilEQx99nbuCoJGNPMpeRdMaRTiB0yIG/r+y1PiRrKyoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+aiXPvh;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319CD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+aiXPvh
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so10292001eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563904; x=1799168704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ObSyPndw8tNSh6IYsmBnVee12ipLWdn9k+6DLy6abw=;
        b=M+aiXPvhN0zWK0ljvv1zYrjgeQSOUqejmkeUNov0AJdGQkZQVbG9WCopS3IAPbcWj0
         VGKXJGu7g76U86DcdhJb+51062mw7T47xt9JcuQ6UkBB6qYNqyT71jkJzr+4K+r2Gi7H
         JH9TirxXjV5brqa2AOIcPFuSpP3tWbcDwPCa6TAhvs8KZzRNvuH7yYYyLzDpI7QHc6k3
         j75stgnKeODng0W61WNkaTA9AjA4SlGqLylCsKlR+MVB0Utyvqu4/x/KLN8U0Kx5JU/p
         enFySaXgOEXg3QfQYX9rRGeiXRxdxm4VXPyMbWNgljgedAsxBw6ZWHubiZvUgpMMr9/T
         uG4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563904; x=1799168704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ObSyPndw8tNSh6IYsmBnVee12ipLWdn9k+6DLy6abw=;
        b=FbMGr8+w0UZH8PDEEywY3dw9ug/AGdvLIvXvbWaU/zoFSyl8sFAJpeLrDJXXzr75s6
         rYLehYXzOBiurZJCGqxxuQOhtbnVMzJuAkhXuZWgYTrUA7ZoJHiBmxCECAR0w1xbpDv+
         Rz6/rnS92ckn/JLFyxEc4PfK3AWZehSQgNUb8O1b3xl6YH8IE5Z164ZBEfS5HUw8o+BL
         0i7bk72hxDB16pdtW6dUiJqEjUCPVXHc+eEfP+J3n/ZIusYRrBWCre4aLui1BLXIohkb
         iwzK8o9xuI0H9vG+d3pJPP0BTGQJSYF4PkE75Jo/hGECikBYDT6ehOTQo/fPJ6tXq0/m
         PVYw==
X-Forwarded-Encrypted: i=1; AL+hErGxRjVMWNEq1vGqD+vlj6Baoy59lTXkdK85Xw0674wphVtfEkTiy+xbU4vyYaiZ/ig8zTa+nnQO9S6cLf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfCV7VF2Aw4PDn51lsiIDOaqwtkXpfEmVYh7LruoLaqfZIP47m
	4kpNEStAFVWsf7byrhDiR6ZoEpfRIDZ3BRjTZtzqGc9XcygQwlZUGobt
X-Gm-Gg: AZFdTZcytgDq5dRkeTKW/y/ooNSikRTabtpDNOBe7Yck2mu6+R/DLwbGKRpsWXGMsz1
	kncQKCXpnPCRBEn2aTVkLNjJU5EVutdbhWOmD/4KsC+6XIUXpM8ML6lPkw3D6XeuSV9GjB3tiyq
	CTrJoH6aBTGfEcWJApPXECzCCUCHI3ctyTjetat1YxMQ3l0OEy7qmaEvQjpKZ9UAPkpW0iVej+c
	WrTkPBYtwCNCGryS/0EyXMURn30Hgz0P8XpVlOkuAvqjtSIcv3yP2LzP9jPTjlN4QlXBfMrKpeG
	g0Pq0qNPtKifSckZMBWs9mXZ9nvMx6cQ2WnWADyQvCVzCZfnEnvIi1KiACrxsmW1NNg+QMI77Sk
	ywN0aGyRG0H7pUwniAtSY01jjlKUjSke8+RaiIfdbAITqojMv71S8zYhkM0tz/k+kpZFOwH50ox
	W+ZjjeXOWK0jDwnYIwCUJz7TiGcy+4cAJfMNAMQZHQXjoR8W+8TNtOptWPuJereBrMNNJAI0K4o
	2e4dNnm4r5W27oGSzlALJR/09uzaJToe2t9yDzeep6g1+/h1Mej6eSsIuEJpKhCt2AARD51DRMY
	Cwn0hRmcpVjPIytHogRJgr1CljKRp9owV8KwDww3f8DdlCgCT4/bY9bBkGwAvD4PgtiQq5IDBb4
	7jrhtJj0rHrngMPH1ufzCxVCq58f7jKifL7FcmksJLc5iZK0JtFk=
X-Received: by 2002:a05:7301:1e48:b0:389:9cff:a14 with SMTP id 5a478bee46e88-38b145b4d1bmr36708755eec.0.1798563904077;
        Tue, 29 Dec 2026 09:05:04 -0800 (PST)
Received: from tofu.lan ([2407:8700:0:53bd:c472:f81a:227:d632])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm76977172eec.3.2026.12.29.09.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:05:03 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
Date: Tue, 29 Dec 2026 22:34:42 +0530
Message-ID: <20261229170442.621087-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
is a different part with its own firmware. It uses the VID and PID of the
genuine board (2341:0043).

Its firmware passes data from the host on only after a short packet or
after 1024 bytes. A write whose length is a multiple of 64 bytes gets
stuck until a shorter one follows.

Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
genuine firmware.

This does not help with another bug of the chip: it stops accepting data
when a single write is longer than 1024 bytes by a full packet or more.

Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
writes to the Uno bootloader get 32 of 32 replies in three runs, and none
without this change until a shorter write follows.

Link: https://github.com/iwtga/uno-r3-fake-16u2
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
Changes in v3:
- add a blank line after the entry
Changes in v2:
- fix the indentation
- move the entry next to the other SEND_ZERO_PACKET devices

 drivers/usb/class/cdc-acm.c | 4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2071,6 +2071,10 @@
 	.driver_info = IGNORE_DEVICE,
 	},
 
+	/* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevice 0.01) */
+	{ USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
+	  .driver_info = SEND_ZERO_PACKET, },
+
 	{ USB_DEVICE(0x1bc7, 0x0021), /* Telit 3G ACM only composition */
 	.driver_info = SEND_ZERO_PACKET,
 	},
