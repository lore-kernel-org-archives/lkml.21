Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017377;
	b=ymG0YwjlmV9tktPj1E2pxJYdNsMjba95ROZYRXBphjUsXwITF0cEUjsQFmXLRE/H9iG7
	 Qo0Z/6vs2B0S1fEHsjqMJOtipIXwPdJ4Ys+HUizRbjShv7FYhW3mzNybBTsnZ1pWAEpeV
	 N0uDLWyLHtogLNzacNHawm7wi+2d8DASnvSOzpOQPkG1bFqDi8hwF+0dyAv5d3RtYXX8o
	 thWyuZbhH9k8h0J1Bc58Cun80h1HH/PydZ5U/jvnIA3fa+9vIowEa6XsvTVqOEA/XsSa8
	 BM87Zm28LgTYVvl3+ElGnubiKSITKuuooLlzWn55vJ1DFo0Jt5HPuHLkLFWev6R0PCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vXF5figWq2/rO+mgcPgeAFmxm898AUfYm/INW+XhJ2s=;
	b=OUK+/weq0Qr3SiV204gZqOFZYLqcqSyVz8mKvhYFQ9cP2G3uHk3bGvEFSR+4mzQD8U4G
	 wgAJNpp0SmJLTJF2GEzj5ubFl62DAEfMw3jSSqQD5cUBkVizolPSuQIOKulORE/Ji1XIL
	 O9nNeh/enYo7JJCij9+Y8gZu5qsdl+uCfw1fULEHGNZJj1jOC3wFgLB2eYZtipp1LWFBW
	 zdkmf6HJzcFAyFu/3i9U108E9a8BcCUpXKzT20LrwN+TeYsVhfbzLlNiF2T1GDzT+Ogab
	 3jAXNxtoUkhrBrSsRhAxBYqtA1eV2z/U4yjtUKXxwixozVC6SfIao9kuuShDu8fLZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrYYfvv6;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5202606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5202606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrYYfvv6
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413997581so6980801a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017376; x=1796622176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXF5figWq2/rO+mgcPgeAFmxm898AUfYm/INW+XhJ2s=;
        b=QrYYfvv6SKDAKvHGoT0N4w/dhdYBl+BAtr+KrDPT5jS3bdvdJZo6RwWdt+xt2Mw2uk
         sMcT9yFBpOIqXgo4Kn1C159+wG0Uh1zU4YvDZ8ginmK4HN5LGPEm8gLWIxepv2BOWdnx
         qa+39/MUl3byFo+4xzUFJNfJQvEDs6PRMDP8b9Aw1AL8QwFtZ2M9AiE1lnfIy7nc1a/D
         SI3E/I8vwGvp8duqYkBU5Rus16x7ds7Ham78pK9Dlbwcm8XtOKyuZB7seobDA92pyjM5
         D56uJsPBjUS087yntedaPXgb6VYHXH6GsTtp3uWHKnm+TeJpTvlB7PBuouqeGoTBIBdC
         3sRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017376; x=1796622176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXF5figWq2/rO+mgcPgeAFmxm898AUfYm/INW+XhJ2s=;
        b=qR+WllKdJ2vFYb+kh63g9P7Zll+mLRd5TP/68emCUjkT35l3YjfmglJx21toOGTnPh
         /IDPaBZGPClw2oZUuZUYX/eetBg+2RT9cnP86UH72vFecKort03l5fSbOaZSsDnw1Cck
         KdToC31pDhjcZbjcIWjGXVnDwkfeVMqzPzKHepn/BHmrqYiyqQLw1boaH1LE4Hda6vPd
         jU4rGBgbvUhz4oEiwXtBIq9DtrykmSwgS82Um3tB+KqnG4I50TBEia6NAe5zsaiYAwfr
         wE7waaY0pEqsQCsEVrwpYS59xOWgVudQ36bHy2HGLE915c9XDaY2CDd9wBcGwV026lLy
         vaUA==
X-Forwarded-Encrypted: i=1; AL+hErEOYjty3/qL+U0Ai4epvF47DEUINOpYgvUVTVo/ZaD2yKqqAOxqrU7MLeXZfSO2Itwy0TSOAj5LC+kof/I=@vger.kernel.org
X-Gm-Message-State: APuU4Z97CAy9oJrNUNsZeZfTvdpz51ubz8cmoZFgJNEMghThmipRVsrN
	5QjeSThg53XW/wyijxRWONu2i3qwpCNhQyEt9ZC+TJPhljjoyo0fMMul/mz9XQ==
X-Gm-Gg: AZFdTZeTbDSOQPSpIZvZjP59XqRw67vFqSZoMnjVbbHi8f4K2ilxYojAmCHUcpB3mfG
	x6Suednl83zXqKwFzSPTP2Nrm2qa9CCCcTWJ5cnMOUfTYMluy/GQu3QUu+y7V1V2sl2dO3YGDNZ
	zRV/1U3Qvi35qi2CA4woc2h85Wav0CuQBGzhwlgbZQM9TerOQWqE+34pc4uZu4qnzZE6SxeCvQ2
	qkIl47XFPUBZ0HHyrRbJzMhTUQ5YD8KEthU/3YP7gzw9QmQQVFB736W1DB3r3QJkwUg936dRMBV
	rKYxK7RXccHH95g5ajtuqU2SI3EIHyPfCf6cjwexXOZlo99TqRKuTp+Um3Gs8dEdldsYUjK4lYR
	UO9rMIMu5J8lKodG37eMuQM15CeCWNNdgb010QqyrEFOuWSXWgoRTaK+w6+0bAcMLe3TJwNPWT3
	Ncc0QSG2PVI03sHLjsJkWnSbMwXelhQZ0tmIeH6poUTDDUgp4lCW051LpL3PsrEZ1N27sfAzirN
	IWHD4bx5YkYiQYI58wLPdIFcr+3vLe1c7SL8ZoxiS2XMknEwNDGy5qspBmpouGk/8n21Tu43GPe
	9jvb/mx05qoaE/VIZcVNE25AooaSUOBCjncZXKyVOOPg6uyPbOGaHbXnPIbsUW9ZB5aEa8pVU59
	GKRHZHoqHq5S2VIFSHqIyvlUysxt3AGE5FEIX1A==
X-Received: by 2002:a17:90b:2c87:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b41c911819mr30554263a91.25.1796017376091;
        Sun, 29 Nov 2026 21:42:56 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:55 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/8] Input: adi - simplify device name formatting
Date: Sun, 29 Nov 2026 21:42:42 -0800
Message-ID: <20261130054245.2215181-6-dmitry.torokhov@gmail.com>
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

Currently adi_init_input() formats the device name in two steps through
a temporary stack buffer, passing the model name string as a non-literal
format argument and mistakenly bounding that buffer with the physical
path length constant instead of the buffer's own size.

Set the unknown-model entry's name to NULL and format directly into the
device name buffer using literal format strings based on whether a
model name is present, removing the intermediate stack buffer while
preserving the resulting device names.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index a016a73cca27..34febfc54ae3 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -96,7 +96,7 @@ static const struct adi_model adi_models[] = {
 	[ADI_ID_WMED3D] = ADI_MODEL("WingMan Extreme Digital 3D", adi_wmed3d_abs, adi_wmed3d_key),
 	[ADI_ID_WGPE] = ADI_MODEL("WingMan GamePad Extreme", adi_wmgpe_abs, adi_wmgpe_key),
 	[ADI_ID_WGP_USB] = ADI_MODEL("WingMan GamePad USB", adi_wmgpe_abs, adi_wmgpe_key),
-	[ADI_ID_MAX] = ADI_MODEL("Unknown Device %#x", adi_wmi_abs, adi_wmi_key),
+	[ADI_ID_MAX] = ADI_MODEL(NULL, adi_wmi_abs, adi_wmi_key),
 };
 
 /*
@@ -454,15 +454,19 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 static int adi_init_input(struct adi *adi, struct adi_port *port, int half)
 {
 	struct input_dev *input_dev;
-	char buf[ADI_MAX_NAME_LENGTH];
 	int i;
 
 	adi->dev = input_dev = input_allocate_device();
 	if (!input_dev)
 		return -ENOMEM;
 
-	snprintf(buf, ADI_MAX_PHYS_LENGTH, adi->model->name, adi->id);
-	scnprintf(adi->name, ADI_MAX_NAME_LENGTH, "Logitech %s [%s]", buf, adi->cname);
+	if (adi->model->name)
+		scnprintf(adi->name, sizeof(adi->name),
+			  "Logitech %s [%s]", adi->model->name, adi->cname);
+	else
+		scnprintf(adi->name, sizeof(adi->name),
+			  "Logitech Unknown Device %#x [%s]",
+			  adi->id, adi->cname);
 	snprintf(adi->phys, ADI_MAX_PHYS_LENGTH, "%s/input%d", port->gameport->phys, half);
 
 	input_dev->name = adi->name;
-- 
2.56.1.839.g22a8290db9-goog

