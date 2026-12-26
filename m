Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301559;
	b=JB1xhPPUf+gHFtFQoatwtDfYGEAQKZpD2J+qTOppQJQ3QuSWWK3/i/VTqnArXlO1E1Ms
	 KcDMaXfXZqqBF87LPLKR63coKXYRNGL4sfaK0T6eRm8bFNk/UOHF5UBj+NG16U4EQOIuT
	 /tH8UT9Dvs04KC9b1YgFhiO1MNMwj20Vknl6SOVw5IHHtStPdLofjy0Tggm+JtwLpMsc3
	 iDAEnxE+nO6eCuXnQzT9x4pGNtcXniHHzolUdAIQtqP003XgHN48iH1N/f7obuecADhE0
	 8Dvf8EWPlsPeuzsS8fkSVNyQtV5zPrCAD2EkxCXoIRFp4f89UT6diCW2yNfRM9DMnQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rajWtJVqZ3kK3EG+GpUPemfQOD7VglaL87RYtXeq+a8=;
	b=DjGHQ3eXyC1a5rZnscpwLV/iciMkrRm3JVpbDFrSUBmVxPdGgnfeDHODFD5461bGc0dF
	 cu4DcJAWX0jMtIL6osD7cs45vHYtwqs6diKuRBRRBysj8IWzbcKGsgcEA9upYKtgA7Cug
	 7cDbb7eLNbAZi+f64Fhor65NaO16/vmSJhbgfV9C7x3MVT3XLw1wJsuOWN4qLRlQERFZ+
	 RzEvnHVZP9n63BBAObKt0qbCSx7yhwHtHfASG7oMyUghscBYbTBlyIIF45/aIEzv9cg3n
	 dUdJgvPgs7EzCBYpPVwZoBjWTsNYPsWKh0904Nv5RHjWQ1y8XSaWmCAKQdRTeVIw2wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds0ehJIL;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28F7606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds0ehJIL
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so2673559eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301558; x=1798906358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rajWtJVqZ3kK3EG+GpUPemfQOD7VglaL87RYtXeq+a8=;
        b=Ds0ehJILbNuwP+Ha4kvSQ2IN9EK9vONdg5MFbw+71k5kIVItrw5lsgeVC0XGQNDDMO
         5MfkTIdbM39m/hsWlttQe37WhYS4l14xeZMWzTVHAO4+xe1vkK596bpxNUYfBNG6DoXC
         6cCC5UWN89mZK/v6EpqceWltVk8k8UFC+WzcZqNoj13dqq2kCblKwZM5wMpIF88fs6WO
         wxd65n/xF83MBBsUwF7FqnLu/+ccxO0KBTNbXRRyYAJHD64z/v8MTFavet4t8W88ev4E
         w1FrevZvMp+Yw+1Jgt3KI97YN2NT7kD1rjgfSd/7Os5V3u7sjTCVxoQZWGLSNWKuoY6Q
         e6WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301558; x=1798906358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rajWtJVqZ3kK3EG+GpUPemfQOD7VglaL87RYtXeq+a8=;
        b=Affq5toBPn58uhs2OQ2JVJvZCfCdI3vvTVnZbkbo7pNTIbPn1zPtbkEchJmSn+jrMX
         4Niq02HrPelCCB5eXYeshfzkG/lYw0ayWCv4iZxgiYyyQkfFNp0QNzxv0O1DHBULmX4A
         jRPmvXrgruION1e8t7abZ5evARY12B3iJN8DVoCkfFu+3kIqJ+i90Q27Ee6uef3HhpZ+
         DQGxzjUstkmq+nRYdYVsbkRO6H20GDZTm5YCAYnFPWI4rDubvhKsxPTphoK1LYR1lAGX
         +6TqtcWcrVBcFXc7fTGgFXrhAGA0xEuxNE9i1nO3vgoVi9cGUbWeGwlDHc3pUmHsxjbg
         j3xg==
X-Forwarded-Encrypted: i=1; AL+hErEmXajKfCpddmZWLtCe0K2VtPQnAegQwW++nhobEsItPcaXTaWu7o2mm5Y8bbAVW1m88g244Uf0sNhGX40=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn0AQXkgCf0ET4h3JM6W2igGRrzk6yrLNUD1FfH+Cp66ocxDiL
	M7Sn5zvcOXeYNiWlcBAMoZF7q6ZGJGFwAi8abx05QAMwVsjsV01zlUY2
X-Gm-Gg: AZFdTZfoGjCchA5kys6hquztJqTGFl4fpIn4scCnD9UqQA/jm71vyY/Wl0tYhV+L3Ud
	l1tTe5sfigeOqkvqud4U9Ni5Ngtp5Meu+KdgMp+zxJp8uYUHrAjPVzvHH9BwIpbrKfOKv0Z4PLE
	+xmDeAAWESKFveaOgCdZyI2a50WiukfGbypahEbBUpCr7645EbC87fUEBAWBwvJn9qVyVz1tVxq
	Ff4xxkDC9ILIPprso1awIe+4VbHKL4qPXPG1Ma70jXy2nURXREicrsOb6HEMR5ob6M71Z9EcJ/X
	xn6O/TwETfQyd6QIF8H4FsIdgSk/0+IsbneQ2k/u2n4WnojmRzrJSrSK7FHhfk6QZcGS0EAIUTB
	m6T4E6oeo2QDGOLKPxHam2Y8xYVF7zpzY+XDMJs8ZmS/xLRZA7WIHBVXUkhRcaTHVuTrE726GM9
	eEpYUupAcaaY6+5Pv/BAjN0bnxdUacKL0E7V1EP4o/P4xCEzP4BLFPvToQyYzje2IRz33BS0V5m
	aR7XX3ZfcRusLOwPpaGnx2eJ8tKMxcODjTlcWHMTQvfsOjoHtPDIIZmQSOTZgwFOEdO/cZyfxOr
	DKiWQVhCj8AyodizurqoA7Tkk+l0PUzGU+/OnP7P2oA3QQ==
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr22918887eec.3.1798301557530;
        Sat, 26 Dec 2026 08:12:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm87143755eec.24.2026.12.26.08.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:12:37 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: alps: validate report sizes in raw_event handlers
Date: Sat, 26 Dec 2026 23:12:31 +0700
Message-Id: <20261226161231.1243353-1-congnt264@gmail.com>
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
  size < offsetofend(struct t4_input_report, button).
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
Changes in v2:
- In t4_raw_event(), check offsetofend(struct t4_input_report, button)
  (28 bytes) instead of sizeof(*p_report) (52 bytes due to struct
  padding) so valid 51-byte T4 wire reports are not rejected.

 drivers/hid/hid-alps.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-alps.c b/drivers/hid/hid-alps.c
index 19e40d402aa8..e9945dfac9cc 100644
--- a/drivers/hid/hid-alps.c
+++ b/drivers/hid/hid-alps.c
@@ -322,7 +322,7 @@ static int t4_raw_event(struct alps_dev *hdata, u8 *data, int size)
 	int i;
 	struct t4_input_report *p_report = (struct t4_input_report *)data;
 
-	if (!data)
+	if (!data || size < (int)offsetofend(struct t4_input_report, button))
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

