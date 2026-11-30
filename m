Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017381;
	b=5qu8QLscShzITv5NnsOS4Oy/RVebEg/EfeGVboCO51kMbOhJZBQj2vwMBi+2heSS9key
	 7R+ZLTTQeZ6jNjjqtZueHa0LQCBQB15PHfINgzkIbUFgrKrMBEPCsJx2twXEB+hsOIRtY
	 UD54TIrQMZawYy2UstjeDJN5zisaCFvP8jsxS6opJtOIXA25Qt67Jz4tLSc7xJAB2k5dz
	 7hM22t0SsBy+g0VUyI2ChuJtM69PjYRVIYt+JLWZJU6MGEv0wpAIHHsDutHON4HBTbFTf
	 EZDN6Nw5S+bOUl13mjulD5kx8E0cCjxZGdsABB6yCu6pBXpUnDgst7O556LUkMnM/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pqKW5XlaBEQaOM/1jI70YDIl2C3/+NK+VuzqfWJd3Ok=;
	b=JT2f0kzdTRaIMiKYe+ek/MK7//lIEYvU8mQwDjG5Lqs52r6HV+qCC2xioDTMKcReQGRi
	 04SrNwpkibjZFM8lmkUw3OVGaI1TtR4mKrJi3/dZmGTe/kyYUM0dIBXUedR1z3XW00LwR
	 7AN7ANrimSedO/CaMHvrULl9P54oFztHWGsE/PXgLhDySSGVYhk/U86wpwqKsKbYeWM0v
	 KJg6BqYex0bXTNlG/cLcVXCvH8ehZV65/LId+7IsIA2pve19TOUSo7JleLIUzmQVm27TP
	 qDiCExP6qaBIOjwghi5NacDBvZeVOVB/9ig0dxMvsGpxSblvNnoTgAuHeWOpTZ4rtqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mflf3F+H;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53953606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53953606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mflf3F+H
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1141032a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017381; x=1796622181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pqKW5XlaBEQaOM/1jI70YDIl2C3/+NK+VuzqfWJd3Ok=;
        b=mflf3F+HFkK839g5Piff/j7rObT1tCUAzd1FYHTJsFwAVb3/6JJcnrMizjMwhIetz+
         iY26rNCWzpu1S43S0PoxykoNY91exSIqk9nPtfjnWpWJqvEbI5w1HoPwipDkddft3RX4
         /NLntCEanIzcQeKTIV/okkc5yDUKjaXjodlF55GGKjh8PPkWlqTwzsUlgVI9rvGaFWeJ
         hMJ217G4nTd1w+9GtEsNMB+o41Hscfks/DVhUC+kYtvuayUfabscuvDiXdEwclVk+pW2
         v2cdrUTLE7b3Dn0v6nSc68E9M/ouf0qXrtYH7nevDwawZsixeIeTqYgulON/zgSS5wuA
         P/Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017381; x=1796622181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pqKW5XlaBEQaOM/1jI70YDIl2C3/+NK+VuzqfWJd3Ok=;
        b=wY+zyyZu+JzuaCAmRK1P1Y6JMai/e0oLXKJCteCUzsngbt2Z0QBUdR+SIHYQ0VcN8N
         cLk6ahtASX7xW1534MQ7oJ68TG1/3uoSwTaIsj1+gR4evqDhEQ2EC5MtrxWJzKreXMe0
         eCasV3K0Hwkzj19stlGCvCkXMUeE+HqjMoOODqcJMEqZE3rmFhxzwqLqNFmXIPDPPU6X
         W4YclXgrouYGIWyZBRxLE4egGSkVvvOjqf395KyXiGs3zpFv2DhHN47NCMKTjo2qu2k0
         6ksZdun1wgZp08iPHML1mTFTQD5yLJ29XTbrElR60QIjDhx+i0/Odktp+jFTFesuoXut
         upfg==
X-Forwarded-Encrypted: i=1; AL+hErGrQ8wG7Os9JvHf3+tPgmNrETRYGH/r/oSBofS1jbIhlmhmFV2OEdSrn6caNUWOpcvFFCBL/L3a166hDF0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BKFoeM1+bSEH6PLs/DVtsyZ5FYv8bZaOc8vchVwBPclFtquJv
	AlXH4vFXfJAreIw364nUk6Ofrsy5UkPUF8dMpd6ZWhMqgyyq11WljOI9oaAJ4g==
X-Gm-Gg: AZFdTZcS8L5K5odMZiVqEXwFb5QKTaKOKzcyIWg6mE+kaDdZeUyDyfqcDSHCHL0KbBx
	y0/dNHhD/LBglVdid2FQatZahLgAOWr/d0xKSw4KngNaGYdvxO/dw5RuePL/Y5zqsjTfMIPzDRu
	lIizQ1yJCmXaAib3wvo79CDx3c5qvtH9L+zvEv9cOtNKK+dedQBsU/UHXaliVzc7sQIgtsgwwKG
	ITzshD9gl0vxq6XHL1kf8cObRr+BHjPOaCYKjt/r1S2iuoAIlwEu5vPq9DihSwGomznTh3/YZXx
	P4omWTyOYPA/oYxFABMyOHe5V6xdqgzWSDMyhrX2YognQ6abrrxqaswRWayhZAM3KEaza0IaLPq
	FxJHUp2M1a0+JPJIcrzQiwfdrQ8c7l+BDIPjzB7m1hFMB5k8jMrA7pMRGB96UUbe7oEuilm8cGQ
	ddLi1HKDrspZMzHZZHunFJgVWg+QycPOXTGDEdxCktQTMHO/0voGF1oGweA5EEG7CENHNcMszZ8
	qrmonRxz4r/irYHgoHJGpK8w9pnt+DDzuBbfD0WmKn4scNVQoUU2yXxpbbd9XOQ5YVopd1SIi/Y
	tByA2OnQ/IejoNQSOvPLZeJodLlhe7eWrrJdrXLo6ePAxneXilQWxxM60UkBResXcAYpCa4JOlH
	cvgUq7tMUvNqlqFGV
X-Received: by 2002:a17:90b:2f8c:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b41c93fac6mr21725738a91.30.1796017380549;
        Sun, 29 Nov 2026 21:43:00 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:43:00 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 8/8] Input: adi - clean up formatting
Date: Sun, 29 Nov 2026 21:42:45 -0800
Message-ID: <20261130054245.2215181-9-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
References: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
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

Wrap the static capability and hat-mapping tables within 80 columns,
add missing blank lines between declarations, move assignments out of
conditionals, split single-line statements and chained assignments onto
separate lines, balance braces and remove redundant void return
statements, and fix switch, conditional, and error-label indentation.

No functional changes intended.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 129 ++++++++++++++++++++++++-----------
 1 file changed, 90 insertions(+), 39 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 787af165db2a..9d461734a3d1 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -61,16 +61,46 @@ MODULE_LICENSE("GPL");
  * Names, buttons, axes ...
  */
 
-static const unsigned char adi_wmgpe_abs[] =	{ ABS_X, ABS_Y, ABS_HAT0X, ABS_HAT0Y };
-static const unsigned char adi_wmi_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
-static const unsigned char adi_wmed3d_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_RZ, ABS_HAT0X, ABS_HAT0Y };
-static const unsigned char adi_cm2_abs[] =	{ ABS_X, ABS_Y, ABS_Z, ABS_RX, ABS_RY, ABS_RZ };
-static const unsigned char adi_wmf_abs[] =	{ ABS_WHEEL, ABS_GAS, ABS_BRAKE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
+static const unsigned char adi_wmgpe_abs[] = {
+	ABS_X, ABS_Y, ABS_HAT0X, ABS_HAT0Y
+};
+
+static const unsigned char adi_wmi_abs[] = {
+	ABS_X, ABS_Y, ABS_THROTTLE,
+	ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y
+};
+
+static const unsigned char adi_wmed3d_abs[] = {
+	ABS_X, ABS_Y, ABS_THROTTLE, ABS_RZ, ABS_HAT0X, ABS_HAT0Y
+};
+
+static const unsigned char adi_cm2_abs[] = {
+	ABS_X, ABS_Y, ABS_Z, ABS_RX, ABS_RY, ABS_RZ
+};
 
-static const unsigned short adi_wmgpe_key[] =	{ BTN_A, BTN_B, BTN_C, BTN_X, BTN_Y, BTN_Z,  BTN_TL, BTN_TR, BTN_START, BTN_MODE, BTN_SELECT };
-static const unsigned short adi_wmi_key[] =	{ BTN_TRIGGER,  BTN_TOP, BTN_THUMB, BTN_TOP2, BTN_BASE, BTN_BASE2, BTN_BASE3, BTN_BASE4, BTN_EXTRA };
-static const unsigned short adi_wmed3d_key[] =	{ BTN_TRIGGER, BTN_THUMB, BTN_THUMB2, BTN_TOP, BTN_TOP2, BTN_BASE, BTN_BASE2 };
-static const unsigned short adi_cm2_key[] =	{ BTN_1, BTN_2, BTN_3, BTN_4, BTN_5, BTN_6, BTN_7, BTN_8 };
+static const unsigned char adi_wmf_abs[] = {
+	ABS_WHEEL, ABS_GAS, ABS_BRAKE,
+	ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y
+};
+
+static const unsigned short adi_wmgpe_key[] = {
+	BTN_A, BTN_B, BTN_C, BTN_X, BTN_Y, BTN_Z,
+	BTN_TL, BTN_TR, BTN_START, BTN_MODE, BTN_SELECT
+};
+
+static const unsigned short adi_wmi_key[] = {
+	BTN_TRIGGER, BTN_TOP, BTN_THUMB, BTN_TOP2,
+	BTN_BASE, BTN_BASE2, BTN_BASE3, BTN_BASE4, BTN_EXTRA
+};
+
+static const unsigned short adi_wmed3d_key[] = {
+	BTN_TRIGGER, BTN_THUMB, BTN_THUMB2, BTN_TOP, BTN_TOP2,
+	BTN_BASE, BTN_BASE2
+};
+
+static const unsigned short adi_cm2_key[] = {
+	BTN_1, BTN_2, BTN_3, BTN_4, BTN_5, BTN_6, BTN_7, BTN_8
+};
 
 struct adi_model {
 	const char *name;
@@ -109,7 +139,10 @@ static const struct adi_model adi_models[] = {
 static struct {
 	int x;
 	int y;
-} adi_hat_to_axis[] = {{ 0, 0}, { 0,-1}, { 1,-1}, { 1, 0}, { 1, 1}, { 0, 1}, {-1, 1}, {-1, 0}, {-1,-1}};
+} adi_hat_to_axis[] = {
+	{ 0, 0 }, { 0, -1 }, { 1, -1 }, { 1, 0 }, { 1, 1 },
+	{ 0, 1 }, { -1, 1 }, { -1, 0 }, { -1, -1 }
+};
 
 /*
  * Per-port information.
@@ -178,14 +211,16 @@ static void adi_read_packet(struct adi_port *port)
 				    adi[i].ret < ADI_MAX_LENGTH - 1 && t[i] > 0) {
 					adi[i].data[++adi[i].ret] = w;
 					t[i] = gameport_time(gameport, ADI_MAX_STROBE);
-				} else t[i] = 0;
-			} else if (!(x & ADI_STROBE_MASK)) s[i] = 1;
+				} else {
+					t[i] = 0;
+				}
+			} else if (!(x & ADI_STROBE_MASK)) {
+				s[i] = 1;
+			}
 		}
 	} while (t[0] > 0 || t[1] > 0);
 
 	local_irq_restore(flags);
-
-	return;
 }
 
 /*
@@ -195,13 +230,16 @@ static void adi_read_packet(struct adi_port *port)
 
 static void adi_move_bits(struct adi_port *port, int length)
 {
-	int i, offset;
 	struct adi *adi = port->adi;
+	int i, offset;
 
-	adi[0].idx = adi[1].idx = 0;
+	adi[0].idx = 0;
+	adi[1].idx = 0;
 
-	if (adi[0].ret <= 0 || adi[1].ret <= 0) return;
-	if (adi[0].data[0] & ADI_DATA_BIT || !(adi[1].data[0] & ADI_DATA_BIT)) return;
+	if (adi[0].ret <= 0 || adi[1].ret <= 0)
+		return;
+	if (adi[0].data[0] & ADI_DATA_BIT || !(adi[1].data[0] & ADI_DATA_BIT))
+		return;
 
 	if (length <= 0)
 		goto err_out;
@@ -231,7 +269,11 @@ static inline int adi_get_bits(struct adi *adi, int count)
 {
 	int bits = 0;
 	int i;
-	if ((adi->idx += count) > adi->ret) return 0;
+
+	adi->idx += count;
+	if (adi->idx > adi->ret)
+		return 0;
+
 	for (i = 0; i < count; i++)
 		bits |= !!(adi->data[adi->idx - i] & ADI_DATA_BIT) << i;
 	return bits;
@@ -248,7 +290,8 @@ static int adi_decode(struct adi *adi)
 	const unsigned short *key = adi->model->key;
 	int i, t;
 
-	if (adi->ret < adi->length || adi->id != (adi_get_bits(adi, 4) | (adi_get_bits(adi, 4) << 4)))
+	if (adi->ret < adi->length ||
+	    adi->id != (adi_get_bits(adi, 4) | (adi_get_bits(adi, 4) << 4)))
 		return -1;
 
 	for (i = 0; i < adi->axes10; i++)
@@ -267,7 +310,9 @@ static int adi_decode(struct adi *adi)
 	}
 
 	for (i = 0; i < adi->hats; i++) {
-		if ((t = adi_get_bits(adi, 4)) > 8) t = 0;
+		t = adi_get_bits(adi, 4);
+		if (t > 8)
+			t = 0;
 		input_report_abs(dev, *abs++, adi_hat_to_axis[t].x);
 		input_report_abs(dev, *abs++, adi_hat_to_axis[t].y);
 	}
@@ -294,7 +339,7 @@ static int adi_read(struct adi_port *port)
 
 	for (i = 0; i < 2; i++)
 		if (port->adi[i].length)
-			 result |= adi_decode(port->adi + i);
+			result |= adi_decode(port->adi + i);
 
 	return result;
 }
@@ -350,7 +395,7 @@ static void adi_init_digital(struct gameport *gameport)
 			msleep(seq[i]);
 		if (seq[i] < 0) {
 			mdelay(-seq[i]);
-			udelay(-seq[i]*14);	/* It looks like mdelay() is off by approx 1.4% */
+			udelay(-seq[i] * 14);	/* It looks like mdelay() is off by approx 1.4% */
 		}
 	}
 }
@@ -364,7 +409,8 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 	if (adi->ret < ADI_MIN_ID_LENGTH) /* Minimum ID packet length */
 		return;
 
-	if (adi->ret < (t = adi_get_bits(adi, 10))) {
+	t = adi_get_bits(adi, 10);
+	if (adi->ret < t) {
 		dev_warn(dev, "Short ID packet: reported: %d != read: %d\n",
 			 t, adi->ret);
 		return;
@@ -372,7 +418,9 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 
 	adi->id = adi_get_bits(adi, 4) | (adi_get_bits(adi, 4) << 4);
 
-	if ((t = adi_get_bits(adi, 4)) & ADI_FLAG_HAT) adi->hats++;
+	t = adi_get_bits(adi, 4);
+	if (t & ADI_FLAG_HAT)
+		adi->hats++;
 
 	adi->length = adi_get_bits(adi, 10);
 
@@ -422,15 +470,15 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 	}
 
 	switch (adi->id) {
-		case ADI_ID_TPD:
-			adi->pad = 4;
-			break;
-		case ADI_ID_WGP:
-			adi->pad = 0;
-			break;
-		default:
-			adi->pad = -1;
-			break;
+	case ADI_ID_TPD:
+		adi->pad = 4;
+		break;
+	case ADI_ID_WGP:
+		adi->pad = 0;
+		break;
+	default:
+		adi->pad = -1;
+		break;
 	}
 
 	if (adi->pad >= 0) {
@@ -461,9 +509,10 @@ static int adi_init_input(struct adi *adi, struct adi_port *port, int half)
 	struct input_dev *input_dev;
 	int i;
 
-	adi->dev = input_dev = input_allocate_device();
+	input_dev = input_allocate_device();
 	if (!input_dev)
 		return -ENOMEM;
+	adi->dev = input_dev;
 
 	if (adi->model->name)
 		scnprintf(adi->name, sizeof(adi->name),
@@ -506,7 +555,6 @@ static void adi_init_center(struct adi *adi)
 		return;
 
 	for (i = 0; i < adi_num_axes(adi); i++) {
-
 		t = adi->model->abs[i];
 		x = input_abs_get_val(adi->dev, t);
 
@@ -585,16 +633,19 @@ static int adi_connect(struct gameport *gameport, struct gameport_driver *drv)
 
 	return 0;
 
- fail3: while (--i >= 0) {
+fail3:
+	while (--i >= 0) {
 		if (port->adi[i].length > 0) {
 			input_unregister_device(port->adi[i].dev);
 			port->adi[i].dev = NULL;
 		}
 	}
- fail2:	for (i = 0; i < 2; i++)
+fail2:
+	for (i = 0; i < 2; i++)
 		input_free_device(port->adi[i].dev);
 	gameport_close(gameport);
- fail1:	gameport_set_drvdata(gameport, NULL);
+fail1:
+	gameport_set_drvdata(gameport, NULL);
 	kfree(port);
 	return err;
 }
-- 
2.56.1.839.g22a8290db9-goog

