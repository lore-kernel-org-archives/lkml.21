Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017375;
	b=sunPUNLuKnYFMbwWw5+tiZ2hwGjApi+ux26PuDCcOidnZggRfduT82NiqMcBBqNSBNPB
	 S0oGVcVQ/EYXB2jfc5LlufgM+k7SqK6CAcw7e9WTsUrp8Co6SbgG53MhQ87ufc0/fdQwG
	 Fa7UHs+v3SNFwS7KeaG7Jxb9D4OPfHBoz4jeJbIsoGP5k3I9QKHYMFV6DtMZjWgr63pc7
	 7zSNFUSsfoCwA1iATsmt3BT4y514QygweqQrp0jayDPYw2J0ZkIkHBTj5BFh1reRYsfUi
	 ZCGpw3rFF+MoKdP3J8G7gbaJ0zm6CvPu4N98BRNBkCcgI8Z1sa4x6iiwDcOZRXBo4iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a2L12XnAui6wX6jWK0CN6ND8Vd1qQzJZb4qemTE8W9A=;
	b=p7cTu2p7UOdfOo1s35mUdfd/vJjCJruLh+oOtuUEMfK2F+i7qB1pO2a3py3nj8W6d3XB
	 96A6IVCOXMh9dcS5Q/z0yKLgX9BX8u5bX/l8OkdVPdBzU+1foPrrJ61K1p5S8FhIjZ5Sh
	 Fqwcd5B94KJ4rCTkuq0C61hxP6A4eUVp5eP6GJm4zT8eht5jYoTnhH500lfoHPJBJB3no
	 tx8RdI0Vuh3nBVjTqaZZpyWeIkFM/NT63EZpRmBXvf50dPShRApSWx0B7it0cma64ZDJI
	 yqfZi4NqNJIUr3XYwLtXLnPXUX2AxOGJrw2K9kBbrColX4+EzBDCZHT+Lxtzdvqf3+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhQq33XY;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE37606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE37606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhQq33XY
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded697ba49so976307a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017375; x=1796622175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a2L12XnAui6wX6jWK0CN6ND8Vd1qQzJZb4qemTE8W9A=;
        b=BhQq33XYj4D1CWwAJE8cUEi6rUd5mLHoCQT7eKo3BynA5UbSpimdEUSUgyMDZdb0LX
         JGVq0wild8yept4M0NJUGRp2S0rsYDWvhEzNmlpbGRrKccdKeTMo5bJpyfBbvuB33rj0
         ozKo/foe0uC7omhr8c3cIvQPhSqfHhof5FPZcqHqvDML7c2NXzOdAXbHc+DkB7qr//UG
         eoSA2ptL4mcBnwR3PYZXOZb3TdUB4pxhldrErer95Bn1a26DV1vBsW0ieZBHblyyCB9n
         +qKdkEnsQ/POtogW2EvtKs9VnzO2ynYgjCe6h6kM16WasPeyCehGo6KdwGypsmedPn9F
         kEtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017375; x=1796622175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a2L12XnAui6wX6jWK0CN6ND8Vd1qQzJZb4qemTE8W9A=;
        b=27KfXZRlLq0W69h9Ie4rmVv2JRC6Lvl9keZS2zztD7LW0dcz5jIuAAdEEwbS9wsJiM
         8F9a7+rOjRQzFbdsYFwDuEA6RhigE+wDf80PrdvD6CqkTuOq5t0feXqt/jOKU4G3NYsS
         9beVi13dw6yPA9DcW7067jRbw29+lQXuBDaGu8xIJZplOGkS9gH+QrNWrLi6DhfStdyY
         ycRt5J9e+HL9f/bH4xl+78CED4VSB0q6yiYwSURticyL4U/6YAa6TPU9U5Q6D2ySzDIT
         w9ZPTiaDk+rcTjd1CZvVjvZg5LoXshHyQ9JoG5JwVgjlWsD3yhmHmth7aCL4eSMtRvfi
         jgeA==
X-Forwarded-Encrypted: i=1; AL+hErF40GrAie+3UFAcLnr4puir7+CSx9fsJRHEzFPbn3P0oplUWQKRZDUH01iPz8LGMdiJAmIdMdaDuNEzFz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z/yFao1rvbpzUKVxW10/y4atsrgwo1f6Xb+HZRTzppwQgNMAM
	hmWauH0ZS15FhY9EMcEN9i1axwNYEgvhb/xCAz/+dm2r8lSSq1up4LDz
X-Gm-Gg: AZFdTZcsioH9WjO73CX6lFvdFBjQZnS9yfq3w461G9pxQB3ec/A2cHsKpcWSay9qodh
	fmJeEcsc5lwSehI5Rnu8lDK3s8+0vD9vn6nnRvm5p5ec4nrREb2OohGDi4ZKw6ZY5ZIXy+dZ+pM
	CmR9Z6pDeMZr/6KWJQeGawVMOcSWA8zyXPyFNld73xUKswzYKgNOs7Ty4ITiVL/ItM5Qxq0day7
	R6hXL/jpUS1RaehFSAYlTO5SHEtXBDssllIOdKM4NFU7/8WppeBshio7eZiGg4nJVxD7STzKz3R
	taDVQDzDp1ytcKdxXFvbGUKO4jMGUJ8IU0GKVl1WTUmeaztm0pizXsDIINZlCeqPy8pZITuyuXs
	f6DvOEyv6wJa5UDoke0pgBuxm8HZAqzlQmk13zgfymQcajh5gyJFAG7uwhV10+dxtl1kYCzLTx8
	9ukL4y5XKSznkLyxro+1NRLS0F+kYCLcJVpSL+HnlW0z0DqBT4kMEQu2+aaadJr+1KCwJYmPtUM
	a3RRg8y5QH2pIj3Itak+TL49kIq3la4xIhbPsHkubTgeqjfyNy5R2+IkPZQl63bAqqKcnfNzHmf
	KYnobKCGWb+nLyI82s+EcJRK+fmJNzEC25h5YgQdJyutbL6WgQcK8uYo+hBvS8FsGhwl7LFAyDv
	ReWPTnl56laXra/Hp
X-Received: by 2002:a17:90b:4ec5:b0:3ac:7e3a:1033 with SMTP id 98e67ed59e1d1-3b41c96182bmr31481015a91.59.1796017374849;
        Sun, 29 Nov 2026 21:42:54 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:54 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/8] Input: adi - use explicit fixed-width types and const tables
Date: Sun, 29 Nov 2026 21:42:41 -0800
Message-ID: <20261130054245.2215181-5-dmitry.torokhov@gmail.com>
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

Use explicit fixed-width u8/s8 types for the wire-decoded fields and
packet buffer in struct adi so signedness does not depend on
architecture or compiler flags. Qualify the static input code tables
as const and use unsigned char and unsigned short for the tables and
corresponding model pointers.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 40 ++++++++++++++++++------------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 7eb193ca5390..a016a73cca27 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -58,21 +58,21 @@ MODULE_LICENSE("GPL");
  * Names, buttons, axes ...
  */
 
-static char adi_wmgpe_abs[] =	{ ABS_X, ABS_Y, ABS_HAT0X, ABS_HAT0Y };
-static char adi_wmi_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
-static char adi_wmed3d_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_RZ, ABS_HAT0X, ABS_HAT0Y };
-static char adi_cm2_abs[] =	{ ABS_X, ABS_Y, ABS_Z, ABS_RX, ABS_RY, ABS_RZ };
-static char adi_wmf_abs[] =	{ ABS_WHEEL, ABS_GAS, ABS_BRAKE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
+static const unsigned char adi_wmgpe_abs[] =	{ ABS_X, ABS_Y, ABS_HAT0X, ABS_HAT0Y };
+static const unsigned char adi_wmi_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
+static const unsigned char adi_wmed3d_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_RZ, ABS_HAT0X, ABS_HAT0Y };
+static const unsigned char adi_cm2_abs[] =	{ ABS_X, ABS_Y, ABS_Z, ABS_RX, ABS_RY, ABS_RZ };
+static const unsigned char adi_wmf_abs[] =	{ ABS_WHEEL, ABS_GAS, ABS_BRAKE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
 
-static short adi_wmgpe_key[] =	{ BTN_A, BTN_B, BTN_C, BTN_X, BTN_Y, BTN_Z,  BTN_TL, BTN_TR, BTN_START, BTN_MODE, BTN_SELECT };
-static short adi_wmi_key[] =	{ BTN_TRIGGER,  BTN_TOP, BTN_THUMB, BTN_TOP2, BTN_BASE, BTN_BASE2, BTN_BASE3, BTN_BASE4, BTN_EXTRA };
-static short adi_wmed3d_key[] =	{ BTN_TRIGGER, BTN_THUMB, BTN_THUMB2, BTN_TOP, BTN_TOP2, BTN_BASE, BTN_BASE2 };
-static short adi_cm2_key[] =	{ BTN_1, BTN_2, BTN_3, BTN_4, BTN_5, BTN_6, BTN_7, BTN_8 };
+static const unsigned short adi_wmgpe_key[] =	{ BTN_A, BTN_B, BTN_C, BTN_X, BTN_Y, BTN_Z,  BTN_TL, BTN_TR, BTN_START, BTN_MODE, BTN_SELECT };
+static const unsigned short adi_wmi_key[] =	{ BTN_TRIGGER,  BTN_TOP, BTN_THUMB, BTN_TOP2, BTN_BASE, BTN_BASE2, BTN_BASE3, BTN_BASE4, BTN_EXTRA };
+static const unsigned short adi_wmed3d_key[] =	{ BTN_TRIGGER, BTN_THUMB, BTN_THUMB2, BTN_TOP, BTN_TOP2, BTN_BASE, BTN_BASE2 };
+static const unsigned short adi_cm2_key[] =	{ BTN_1, BTN_2, BTN_3, BTN_4, BTN_5, BTN_6, BTN_7, BTN_8 };
 
 struct adi_model {
 	const char *name;
-	const char *abs;
-	const short *key;
+	const unsigned char *abs;
+	const unsigned short *key;
 	unsigned char num_abs;
 	unsigned char num_key;
 };
@@ -117,17 +117,17 @@ struct adi {
 	int length;
 	int ret;
 	int idx;
-	unsigned char id;
-	char buttons;
-	char axes10;
-	char axes8;
-	signed char pad;
-	char hats;
+	u8 id;
+	u8 buttons;
+	u8 axes10;
+	u8 axes8;
+	s8 pad;
+	u8 hats;
 	const struct adi_model *model;
 	char name[ADI_MAX_NAME_LENGTH];
 	char cname[ADI_MAX_CNAME_LENGTH];
 	char phys[ADI_MAX_PHYS_LENGTH];
-	unsigned char data[ADI_MAX_LENGTH];
+	u8 data[ADI_MAX_LENGTH];
 };
 
 struct adi_port {
@@ -241,8 +241,8 @@ static inline int adi_get_bits(struct adi *adi, int count)
 static int adi_decode(struct adi *adi)
 {
 	struct input_dev *dev = adi->dev;
-	const char *abs = adi->model->abs;
-	const short *key = adi->model->key;
+	const unsigned char *abs = adi->model->abs;
+	const unsigned short *key = adi->model->key;
 	int i, t;
 
 	if (adi->ret < adi->length || adi->id != (adi_get_bits(adi, 4) | (adi_get_bits(adi, 4) << 4)))
-- 
2.56.1.839.g22a8290db9-goog

