Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919305;
	b=OR8TwomvjGYufmlTTzfZYotLYxCAQJrWQ+tiwV3QxHDLnYk7xAJnz6MreuV5RFXOWFpv
	 gyGNRwI/Ke9FRLD7N7OvzzX5oiqCezaMC7OpxcJowFm1VAddDR3yJ/c0a2XVv7wYBhLm9
	 z7q9w3E4vrl2tTPBuoLB7Q/O49u8fVkobE+dUVhhazVVUOYOd2LCw0w0YexfL709WhOWO
	 1FEBHxG2DMfBejZXQQqi3fZdRC5HVhtDWn5NbgSvXPoaBkDifWdlVgeHEJcToJS5UXbEy
	 r0XDbcroNrynjaDZotqojGfQR9pO303dgEaFv1TPuUzMcUZQ9RohEfByO0NZdRYYXng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
	b=fXLHX0rjj9fLLXRqo9xUcxJPI7zNCj9mBxalzRDx/1dfF9kNHaGBmzyJPb7AbYZG36Ju
	 AoNnO+DjjlFgvrGDcM89emxfmsFrikSsuFKuDB9dGkPKexfzo4wP05FuYGKAdOd5gRD56
	 LbP46jhttfJQJlIfX5/EOIABjeXI94yERsIIF8dHMbDMcXNrn+68p4diCGO5DgxuRIuE5
	 GZlAhpc6evnAtb4UuTjvWV+IXiArg5MHrApHx6MI/SZCEvelv2C+Ig1CZ9foHJLLhz4Rc
	 e01fTbfHwjFYNREsihQDZrbbUIfrWUvd7PaS1YV0olNXMHmvDhmA3O1fownF/VkovkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=PDFT63d+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B30606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B30606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=PDFT63d+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16258395e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919304; x=1797524104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
        b=PDFT63d+yG+9/oIM9TNyuvQPCMdCXck1ORhy3IwsHjSl1C1FT201Z5EKoCgjxYYTQn
         Op65U20aMOEoWklH57QYp5zmzpdTDBqojGUDaYMdete1/UTpH8+Fssxw6SY4OKKGAUb1
         NFJ0WldsZtrCuWKwADQlPE80PTH9jkV+u8s7s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919304; x=1797524104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
        b=T++NpcX6kZWRbSqmUqDdgCo+GRyRcqaykMJv0cHmXwmhcyFEPWui8RPV7c/98RP9n8
         nWmuqXXq5+g/rOMpvUeYSB7gxxQh08SoGFjAOjBd0igstvZOl02UI5vQHBKSwhI8SyEg
         G5hEVHPGrfZMKtdJgvIErmXWWX14gPicZilP8+IRtXJjr5C9KqCAxQIyoVbH0B0Kf8Qh
         dQN3DSwKBjVV71gRpuuz6hWEq1v4VipZ+Lq/uQhnmj4B6drAABInC6afnEhTeU6/p9Jz
         JyzAUoMp0jkjBtiSWwEZhZAVJSFBy5z9kFOqrEgRPbmHHzJGOQZL4vi07htXyLhuIn+C
         xtiw==
X-Forwarded-Encrypted: i=1; AL+hErGyYiXaZsj/dEh2YFSfDplYYv1Hl0Y1O9tnt0pxFsDMBkXnNNtADeAvnDaeOd767KEnFyl8mfJH2gWqSXE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/V9uenPsMm2FA2EZFjR5VCXqfYleVvWAuPGoSLAsnLKy+nMjF
	e50FRbwbG8HIiyfBJf9HejSa41jrQN1aFt+Zy3Oc6umZV7T25hHsxpx/WFLSjvp4Dmc=
X-Gm-Gg: AZFdTZeb55GDuD8ouMCzqD7ROCAg/AwAecKJOHUiMfFp1MT33LqhUzx+g5MVqFa+SRA
	9FffSY6ETNU5ffzgUBEAhL+9pw6oZOmXdqfBT7feNjEfqJbtsuQge8aGjy1RZtzOzDpRMg2wRxp
	vJ7YJaIa9Kj8vB/qGVN7ReyueGtGoBQ4Pfko3PjnbRiYECgq2wehd1Al0iH0onf5Zsl7JW2XGz8
	0m+V6oTn10Uzux3jmNPaYW2JIFoquk4e9XC6v0C6ak11R5gCHOVMNGKsnGXEy54Fuml2PdR98nx
	SCLSXbPhFYnMuomFR4MhFcxhxqm8W+Y0j/c/h2S6HOymnx7a4U451qzQe1QTR83Todt4bM6keru
	tzQrjGECs5CFBEmWvcl57YFznFASUvbjjAJuO7Dh35VEGyHFw/3km7EXIz4n94jCVdDzPQ+VubD
	Qkt9o1amrpxMcAdo42Ogu4DtzMiJF4/841A4MGkKTTCOU+JFT19Hl2/Afa8tM0/Vxp8hB80Rb7J
	yr5UrleRMghBzX8cW+fQBhU4stBhYQ9bd4WisHl/xNWfDnE2zvkSh1t/zm4jKHjbCzlA1QL58N7
	WYKysrOHSR904l7Q7+SnwAy/vobGDWloNRMXjBRxSucF9HFG/15epztY/fE+LC4=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr18894755e9.5.1796919303754;
        Thu, 10 Dec 2026 08:15:03 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:03 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Thu, 10 Dec 2026 17:14:56 +0100
Message-ID: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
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

From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
from each slot. Right now hw_params turns down a 32-bit width with
-EINVAL, so these hosts get no audio at all.

Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
widest word length the chip has.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index c3af88e14f8b..cc76000c0888 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *dev, void *data,
 		wl = AUDIO_W_LEN_20_20MAX;
 		break;
 	case 24:
+	case 32:
 		wl = AUDIO_W_LEN_24_24MAX;
 		break;
 	default:
-- 
2.56.1

