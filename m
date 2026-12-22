Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925654;
	b=TrdzL0Wo+fOyoi/oVQ0305rafmdmdRz1PuAg2HWODPAC610QJq3mYVYX8mY36HywHJPP
	 0coItxT+QqxA66bSDDBu+2ysBA6XZTE6i4+JdVvLEsDtL9SBAwpJSFPugv9OSdmKrqDAP
	 OuzwlvN7qAw1HdB25gqoTlC4iBmYvItZA+SGJpxtslCYsq18NaKkgR5/w2HCX2k3ksOGn
	 Q/YLYwjFNQxluEvHhaW6ngY/aptsSS6A1Mlqe0JjtU0tLKU/w2/eVVCnBrWJc0OAGDnY0
	 cfBS25h4gSddE5SGdIrVj2dyzIgvmWskUQMjPoncU9b0NcEV8e1u8emViwo4+oCh2zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N24A8FASe6y7bwVwZIFJNhS1ZPGPajCUqoZqCdhvX7c=;
	b=gyHOZ6+R3jNlJU7Th9nViI8uNks7STuPJWjzxJltjSPBybe2qAiX0n4NiETu1GjYzSFq
	 +NseNbIC3/5L9mcQ3UTpozdw0ZjPfJhW3DNRAarG9OA3yMFQQli7+9EZRu4WjXysBUC4A
	 QkFdKQpS5PimyYfRvewTbQc6K6Mk2Axu+yVALnYUFB9uc692j2zVLiWrNWv5he33fnLQ/
	 78oMmpODhQKGLIPIiX01vOIxlpVEoKfLcYCAcjDOnAJyaMmNuAForbq5OoSV6CdcCY15v
	 1T8f7cTDD3a6uS5recqJR3Eygxd3V8F9NbwKqGSQlyQZC46VeTcb5Gx4E9TZ1qcJlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdWRd2ua;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FB060A6F72
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FB060A6F72
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdWRd2ua
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso3558455e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925652; x=1798530452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N24A8FASe6y7bwVwZIFJNhS1ZPGPajCUqoZqCdhvX7c=;
        b=CdWRd2ua8jAam8WyCjMqbxtPEvwSk9uvv9i8A6jU53GbJxWfONkzHMZvJ/D4KHZphA
         sY66W17cF1AqQ74uvoSEiI7RQB3rFIxldVrzA2MS/PVddGf0KvYRHxLqJAe3f7YtMJD6
         OK3XQYDcIhC6XGQjXq9xDt/R03ISaD/7Swt+xhB9oeGKujeXtrkacq4OJgATspL6We2K
         YKL9Hw7BQ2m2rGB2oizSDHnxyYb7ZX/UsDnKyM8g43Y/dZiFJuwMh3IT7VlPMbp8U4Eb
         dV+Uf2Dq5+6JIZN/px2ySw2XeSCnSxFOp8loj+35iQ9RXtxDW3F4ExZ11vulDEhDp5ry
         XQ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925652; x=1798530452;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N24A8FASe6y7bwVwZIFJNhS1ZPGPajCUqoZqCdhvX7c=;
        b=DZwhC1i8rc/DRE8sRb2Fh+hK9ZSV5pBDu3myZQmD+R2G1qVbniEDYFk8i16nSPMRrG
         Ss+Cbx91FfcGls7UCn2xNPXHwI4Uu1QRdbnnaoKD32JM9bT/6QN3BRmN/F+q1HEReKVo
         UFHNPkfXL3UnYjnaKTV4N9X4lCcAuwMD/rsuR579if0fIo4bVsd1SnhhHKkb1L7aMX1N
         0SDSua/h4jqGCfbE9bjKTiX7gGV5pY/EvhwZUwXB0SpKsF3kGgFK51MMtsVk0Md5mOSM
         n/pKlLwe49QjW2a5yaWbFl//cbOr3N+rdy9bxDJ/FvDxrVxBgnuvDOaA8R0NaKKQNNMf
         txGQ==
X-Forwarded-Encrypted: i=1; AL+hErFuiw8ZfFu+lwyH2U1GF0jXD9PBqXtkv27j1LlOG4cX+2mpvP8J8jXhi5lW1lzfpRZbLUjPzWtGQwCUA7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0MpJuVIHavoGoeyMVpv0O6VB3QkBEhh23BwWMFF+gcSk5RJnO
	GWZEFoMEbB/D3BjmTo0/WPJ+BHT48TouYqtNkhxlv+OiR/sxg78VcHbt
X-Gm-Gg: AZFdTZfFeSArfMeQjeErx6UGeaM9Af+MLkOJrykcXkIlemMrxzvD+RU/UEpDSokFVKQ
	jTxpgTH839icChYKrnr9DesPF092Tc6Hx1O5HN5IVYuxNdJfoGgMJ/igaWQcOcqpcysQFDNyv/v
	9k9GdWggNZgzPEdRjZMRLdl2CdhPpeDawkTPxaREAuym8AyhUE9subNBuSjGldcvYUDJn2+LRVd
	yDeQDLjE5a/8xTSRqfcwD1exJqNg8vldofaRhYV0DLaI2t1joAPzl6goco0K0xnN/to+1yPysty
	RsBFEidMm30v/plDvE2yFkJ0F9nM/5ijLDJ+AG7TEZCqYZfWUSk+espthAXRRA7GM6knrRcYUM0
	PgI9j/7QHyG6GNEykNSTqQd1P994ZHJ0fv7oONoGVBVHlfklkU+Hrpysqw923vlG3EERG6ST1DN
	7EMwx4p9QEOipg+QH3l4j0r349I4UXCeUTuzKyjwwNCPX1c3Qw7QE3bDVbN8w50p2lJB9NDrl1n
	Owi/Ppic+qGJMAAY9g58BXT3y7P4+2EUmIkL38Zf3PbPog1p4sO4xq1dlxiG78pIuk5HXIpNWqw
	nf0cWejW5GGcbkFPWgpl7x+V9TCT3VuyGk9Ea76e+KtC9uMDW4d+OMdISpJxPS7Jv3cHx35beOO
	wGsuII/y8bZ6sXX238aAeO36hwV3b
X-Received: by 2002:a05:600c:1989:b0:4bd:972f:d342 with SMTP id 5b1f17b1804b1-4bdcf8c93eemr19164275e9.16.1797925651997;
        Mon, 21 Dec 2026 23:47:31 -0800 (PST)
Received: from directelite.dmsas.sda.sas.junta-andalucia.es ([159.147.189.77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm272886495e9.6.2026.12.21.23.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:47:31 -0800 (PST)
From: =?UTF-8?q?Pepe=20Garc=C3=ADa?= <jose.garcia.robles@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Pepe=20Garc=C3=ADa?= <jose.garcia.robles@gmail.com>
Subject: [PATCH] Input: usbtouchscreen - release Elo touch on untouch status
Date: Tue, 22 Dec 2026 08:47:23 +0100
Message-ID: <20261222074723.594658-1-jose.garcia.robles@gmail.com>
X-Mailer: git-send-email 2.47.3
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

elo_read_data() reports BTN_TOUCH only from the Z byte (pkt[6] > 0).
Some Elo 2700 IntelliTouch controllers (04e7:0020) send the untouch
packet with the last non-zero Z value. With these controllers
BTN_TOUCH is never released after the first touch: the pointer drags
instead of clicking, and libinput sees no new touches after that.

Packets read from such a controller with the driver unbound:

  54 82 d5 0d 1d 02 3a 00   touch begins
  54 81 f8 0d cd 02 14 00   finger down (sent while touching)
  54 84 f8 0d cd 02 14 00   finger lifted, Z = 0x14

The same panel works on Windows with the vendor driver.

Check the untouch bit (0x04) of the status byte and report the release
with zero pressure. Controllers that already send Z = 0 on untouch work
as before.

Tested on 6.18.19 with two 04e7:0020 controllers:
 - one sends Z > 0 on untouch. Before: BTN_TOUCH stuck at 1. After:
   one press/release pair per touch, and slow drags are not split.
 - one already worked. It behaves as before: one press/release pair
   per touch.
Build-tested on input/next with W=1 and no new warnings.

The problem was diagnosed, and this change and changelog written, with
the help of an AI coding assistant (Claude Code, claude-opus-5-5). It
read the raw USB packets from the controller with pyusb, captured the
evdev events, and compared both with the driver code. The tests were
run on real hardware.

Fixes: d2cc817a7697 ("Input: usbtouchscreen - add ELO IntelliTouch 2700 support")
Signed-off-by: Pepe García <jose.garcia.robles@gmail.com>
---
 drivers/input/touchscreen/usbtouchscreen.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/usbtouchscreen.c b/drivers/input/touchscreen/usbtouchscreen.c
index 0bbacb517c28..a275b4251d8a 100644
--- a/drivers/input/touchscreen/usbtouchscreen.c
+++ b/drivers/input/touchscreen/usbtouchscreen.c
@@ -1158,8 +1158,19 @@ static int elo_read_data(struct usbtouch_usb *dev, unsigned char *pkt)
 {
 	dev->x = (pkt[3] << 8) | pkt[2];
 	dev->y = (pkt[5] << 8) | pkt[4];
-	dev->touch = pkt[6] > 0;
-	dev->press = pkt[6];
+
+	/*
+	 * pkt[1] is the status byte; bit 2 is set in the untouch packet.
+	 * Some controllers send that packet with the last non-zero Z value,
+	 * so Z alone cannot be used to detect the release.
+	 */
+	if (pkt[1] & 0x04) {
+		dev->touch = 0;
+		dev->press = 0;
+	} else {
+		dev->touch = pkt[6] > 0;
+		dev->press = pkt[6];
+	}
 
 	return 1;
 }

base-commit: d23ce7cdbec182e4f6f4c80847b7e386c9caf587
-- 
2.47.3

