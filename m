Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299678;
	b=o7fai222iRje0OOvhfls3ym9PfQUVgR+zWDPo/hPrAsm3S/aOODBDJ2ALRo41IZS+Oep
	 57rd6TWZh0kIrRkjpp/mQAFraM9+zwLi5IWnGP6ZOJzmdBCVyVo1sgF06pYRp6J4QXPdi
	 HvF1wnzd68KDzxU2xYSQR3fKZQ36Ydmm0SeUiMIKTUlNUG78Hbd/bKBG63QBevvGfj+9Y
	 vIrjapax+hRCdEbM9uBn2iYHtpSZmDIxIIS81xcLuwMyz+MUIyrgZIEQZkpMoRt0CQsjD
	 npXBnWAnj1nhTKf1mLKIOT4rvgIVrLE+tlOav+Qit5ZhVd2111RRv0TFajCeIVyRKtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mos+k1p4YMgGKiX+6EV7g0tbiHHpfCnx1Uq8eOpizCA=;
	b=Y6hfSIq8hweQnkVDtkA2SQHaf2RNZuKmHH637aDSYE4BOo8rDiD89sGcO3TnyzWI/nwT
	 p8U5/AFmBhRRfswQYzqBXMzCvTNdwLCDW8GcAm3msnTGrcjnfDmoLOSbZorSBon9hZebT
	 0G62NrK1dBJC6x5ANvquwPv0eNwt5fk+v6dsZ+Q2ubLXrtPh5girqhSrx4fvK9KzkT7Ld
	 FNHVe5p/BvdtKyTgWlpArCUerzJPln2CMdOLC24PpkVweiN9N58e160RnA7pp8Sl4XKEU
	 B2ezAC1589zVmLQGTpIgYl3q/kbf3yaCdSelbK+IWcmnEStcDGc4gK0VaG5sLpzVS9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vF/7Qu65";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8774A606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8774A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vF/7Qu65
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d387cb0a3so615192eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798299676; x=1798904476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mos+k1p4YMgGKiX+6EV7g0tbiHHpfCnx1Uq8eOpizCA=;
        b=vF/7Qu65jk6N/lNArRiEONQQHeyECRfzpMscliYy69TfRYIB1jXeXDTJsSHxQtDkDQ
         LAJngU0vaZZ2UiAs7BAL5mJxsqIdS6pzufftkhq8QP2UCjmk/9PmxgBl8ZnK4DFqNNZy
         H52XFmAlHwuALfFJdnh8iPJCPbXmyRfVP5Vm8N+wUey1suuIEUTMq0f2D8LhjNk89KFT
         ir5Or61VfZsl7Md11jRnRFhdz+1P06UkyaXmAYYNuOqVLHjgr6lYZKzDpLJZWhqSq5W2
         XYgpPY6vKGQ9aoQhxdelJslfEBx8+JIZhBn8ZTAicGp6M5CCr3lsLtBH+UUWwrm2rDPK
         erbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798299676; x=1798904476;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mos+k1p4YMgGKiX+6EV7g0tbiHHpfCnx1Uq8eOpizCA=;
        b=ErRYlbr3qJdNpeUyNTT8uuTtE0R/6kpQCsOykN0xG9tvhYdZgCnJ1gINUk1U6GF9fr
         H3kqKTxc1K79lS8Y8CW9KcwpZRYtzL2KondtswnsefN3izGGwxSiuFnBtalOaFQeuW4T
         CJeSIJVpHubiHCJULq1ROonZSrIL+lQeq5EHy7IKVGl889HLJTo+ctreC3udUkmdu26w
         QiAgMWHsE9f20cPVx1vXhE/efQYxc+W5OxxwWbSC65eWbhLgOm8EXjUBOFrJM+js/Uj/
         PQ1zmcOsBfh6cy2ie6lzqUoIyWp23I1rp6tAQsbuXbXeYj4ICNl+jFR6zx3FRASxFnwF
         EKHA==
X-Forwarded-Encrypted: i=1; AL+hErEPDtdYTvvWssh/tP53hZ6BqwOYNqY2p3dMuuOlL9Q2n/CcDxDTz+ULOV3ngq7KCe35omOqd/zsuGjBU6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx1LUzP1oLpxx6mkwUGrePvsf0UacUwq86kqksCE2UFoJeClHw
	BswJiR2jm47CWwk6jvA9QiunfGXkO1zEvOYAPV33Qign7XJ+VFRaPV1r
X-Gm-Gg: AZFdTZd1yo8puiHS59PMUj62f4WqHhVOR+hFwMC2lYmzuFoNn3JmM3L3AXPuBcGhgGs
	42I7A3rFTbhTL9k9mYiwgn8NOfmWuKbZBv0DJsp5zveVv1ZFqGPY7C6tjc8TjzZZsv6ERlvg8/E
	DjNISDyhufeHpV/I2yeC2b3t7AscSTkQIC8jCYZei74ZN6z22tA14TkpfwESa6KnKgYoMyoG4q3
	vErDW0QdnEk1dDGuqhgXuDjRZYnFbkEdXXA4v6yL6I/rfp8wjh64cehdbHTQ91lsW/1XrqN65vn
	5jeT4i9Jx4VaZ14Hdg5v/4D401M0xvI3YIr0mPM0K5hOEoSyLVtMi6Ojr5Jd8J20lmXx61rGTgJ
	PUEtpMCqpa5UPiMQ4P2gVpiJDcTEA0BhaqekGaoCNMw76yLCpUNiafD6WLegNVGpak83LAzR6E4
	r/wXZDm/lJus1qxxIOy+lJ2K4h1TERGLEOm90P59TttZQfBBwlS5UuRmplL5TphIRJ06cdSdEme
	DPN1qub9z0EC7zIMXhLhTqt8TXECTWofssDBy5bKlsuENEH0Yj6x8G13/bqAoQxU4k26PPTLRCD
	NfyQ5lHaEAxRsHCocQPOsdzHneJsDV2hQZSpGRK+dQqlyA==
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id 5a478bee46e88-38b278dc188mr23324678eec.6.1798299676286;
        Sat, 26 Dec 2026 07:41:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm18711548eec.13.2026.12.26.07.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:41:15 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: alps: validate report sizes in raw_event handlers
Date: Sat, 26 Dec 2026 22:41:10 +0700
Message-Id: <20261226154110.1168615-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

t4_raw_event() and u1_raw_event() ignore the size parameter and read
fixed offsets from data[], causing out-of-bounds reads on short HID
reports:

- t4_raw_event() casts data to struct t4_input_report and reads
  contact[0..max_fingers-1] and button without checking
  size < sizeof(*p_report).
- u1_raw_event() indexes data[0] without checking size < 1, reads up
  to data[max_fingers * 5 + 2] for U1_ABSOLUTE_REPORT_ID /
  U1_ABSOLUTE_REPORT_ID_SECD without checking
  size < hdata->max_fingers * 5 + 3, and reads data[1..5] for
  U1_SP_ABSOLUTE_REPORT_ID without checking size < 6.

Validate size before accessing data[] in both handlers.

Verified in QEMU via /dev/uhid (ALPS U1 044E:1215): before the patch, a
1-byte U1_ABSOLUTE_REPORT_ID report read past size and emitted 31 bogus
input events; after the patch, the 1-byte report emits 0 events while a
valid 28-byte report still works normally.

Fixes: 2562756dde55 ("HID: add Alps I2C HID Touchpad-Stick support")
Fixes: 73196ebe134d ("HID: alps: add support for Alps T4 Touchpad device")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/hid-alps.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-alps.c b/drivers/hid/hid-alps.c
index 19e40d402aa8..48cdc149d7f3 100644
--- a/drivers/hid/hid-alps.c
+++ b/drivers/hid/hid-alps.c
@@ -322,7 +322,7 @@ static int t4_raw_event(struct alps_dev *hdata, u8 *data, int size)
 	int i;
 	struct t4_input_report *p_report = (struct t4_input_report *)data;
 
-	if (!data)
+	if (!data || size < sizeof(*p_report))
 		return 0;
 	for (i = 0; i < hdata->max_fingers; i++) {
 		x = p_report->contact[i].x_hi << 8 | p_report->contact[i].x_lo;
@@ -361,7 +361,7 @@ static int u1_raw_event(struct alps_dev *hdata, u8 *data, int size)
 	int i;
 	short sp_x, sp_y;
 
-	if (!data)
+	if (!data || size < 1)
 		return 0;
 	switch (data[0]) {
 	case U1_MOUSE_REPORT_ID:
@@ -370,6 +370,8 @@ static int u1_raw_event(struct alps_dev *hdata, u8 *data, int size)
 		break;
 	case U1_ABSOLUTE_REPORT_ID:
 	case U1_ABSOLUTE_REPORT_ID_SECD:
+		if (size < hdata->max_fingers * 5 + 3)
+			return 0;
 		for (i = 0; i < hdata->max_fingers; i++) {
 			u8 *contact = &data[i * 5];
 
@@ -407,7 +409,7 @@ static int u1_raw_event(struct alps_dev *hdata, u8 *data, int size)
 		return 1;
 
 	case U1_SP_ABSOLUTE_REPORT_ID:
-		if (!hdata->input2)
+		if (!hdata->input2 || size < 6)
 			return 0;
 		sp_x = get_unaligned_le16(data+2);
 		sp_y = get_unaligned_le16(data+4);
-- 
2.25.1

