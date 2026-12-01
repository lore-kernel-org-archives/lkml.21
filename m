Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130756;
	b=L7rlUIWOuSeaf84EHwbk6GXVmrEFrjF2P73YRyzGzGY3JiHhm2RvTwN8RLvRMmFaJL8t
	 5ea4LIWBiqQri8d1zt/mOwYsK59vi/MbZMLoBflhQyNdtXWbBU+r8+n4tsTuffwn+gAnI
	 SVmO0yuINRaGSIsQrr0e6FWuHewoU5oMtb8MUvh9O3G4bOB+MjTK9NKMN97UtUc4iIX4d
	 5CX3wclX3LQj5Z9OYYA3OVgk5SLIpq+3G7xhu//GslMqbk4SY9w5Hp7F1uRi2KNm7eTVu
	 W3D+W9BCj+bL2KScyZPX5o+hAl9ojkN/U3R+w4jILYgmdNwyQMFGVN4ahSbf6T7rsfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
	b=XFPrgUMbv3D1qje+z6kE+vnXMZw6t58zM/j8N5/aAnQa1Q+/TrPWTzRUyAA2Y9Yb4mIG
	 NimG39tPXwUF4N2jmA1n4hjrtmGzQj5+5mvv47UOz4nvPOi+rUhfKlpBU68kSFZa00yyy
	 ByMJn0e7Vt48cr3WlI7oNpO25OpdrWPxd3bF0K4tdWqyuSjKP/Uw65wxO1+nIhgtSeC0p
	 lsGR2Po1uM/TYuFXbOo3yXfKs7sJ8b9U00sjQ6FYcgvwVTtF1dGytkiAWwqmQ8yTjXUU5
	 fKJ3Y8rujJONuFfUdt6cC0qRyH0NVPYKHLC5MncvAmebZDO1Zw98iTtgj7hvA0sfy4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VuqJah1x;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36F0606A335
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A36F0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VuqJah1x
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so9933358f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130754; x=1796735554; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
        b=VuqJah1xvoH2hty0yFsVds9DCdsouxICTF12rc6puc/nYyn3xZh3ZsJTsZQx8nySeT
         emOVS8+RWbAG//Kgo4OIsUeDJVFJ6jZS0VrG1BC7gImbsx6x8xZx353jtUcS0150mvPd
         3+avCWpO+v7jvG+ry2R1iVIbMUp9RYP9f3WrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130754; x=1796735554;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
        b=NhZfvbapsIPEPKyOy4zpVUAlNS9V9772x3lC08BKd0zvZVsFSRpYfKm9A0Py4RU5Te
         7KInLELrvGM21aNQqNJ9Wq5Yd1HarMHJGFdgfGyZ443/faaaZzUaHzJsWDDoexxqiBrU
         eLygK3sbk5pxcHlYyBdmr8RfnrFxsfdnPV7g+w4jCqkRi3kDAPtTBhHDtFjiT8DqHOV9
         ub2bKBZG0RsZFTNI8CsFgCwB2v1gVkIZINxJsWZJs3i6EmKjEEhJtxLBwkyvJaCW3Cen
         pp6NsJJpAIdsl2hgiyvD6WhiutvixoEurs9nsNZj1wgiyCaDw63mq3H90fxB5XpHR4Ds
         O7aw==
X-Forwarded-Encrypted: i=1; AL+hErEVoPhMtDmnZx4jdThPXaR0VD8JuXWAAZG8PQsJWCP1wAMXCJU7XSQhkbE2hIIEjTOJSozW3fflBLmiPNs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D6+CP0xVOAHMqIv3/XlQeufi8PgyDMFxCh7HTQwt8a5KaWtzM
	iELDgh8Yz2K8TDqHs/UjmgzDFXnHmMrJ69KV9M1XeGoXhGUvPv81r66EDS3tLcNXF1V7rlHqPYQ
	6nuGYE2MweRcwHyTqUi1if/uXAd2EVsEkwFdwTBOhUdVz1xxiRBsuJarPauo=
X-Gm-Gg: AZFdTZdFbNH1AUM0Pc4to4pFPDAwnmJGiJ6mdnaMmMjKput7TE8QWLdeqSsWQfBG/Rw
	bp7wXYqgdn0lwCYi69yd+KMIBbmfG6Hu9eMDgHYg8vBBsFLLeT9DFtyhR+V8oMKJvXRt9TI+jmW
	86q35SpsLvhTnZA95hf88Rd37t5IAWznbUXGempNPCDG/0zyNm/h5kaDlTrY43ARhBQ4bdr3eyY
	mey8IxZoMQ2aFsTSannE6XTqG127yXR3dfNYUW7Ja36dCIJ0ZhSSoIuzEvsWXkpZYfGI86paaWU
	S3epQDawSu7xHBcIC5TpsW5kFbOyabzXELq1ql/PLazKrAPvRLl+VWg9b6iJktcsqsKft/iHYCK
	jR11pNFX/gvFL748Za/3VDGJaCDrgbNIJpUsUOj5SmL19OYGBpAx13g8cSk6l41WL+WEttqN/Ls
	b6Fozbf+Kb47yv8G2HjieYCAeV5c2qav9Q3mQimYfv9Leg+Z+ZxWH8F48wNP6WzNSY+OwsMniQQ
	fgLOikZzt/fPcSvYxs55KE16/6oIhScbl2xZjtSWqxQhakgDueABIkqF33x6t67qWOU6hrdPxcb
	t10YPn+F94u8cPX7Q7pHnHf2iCfAWVVM8INnwRbpyv4Eg5t8BEfBSP/NXmUoKA==
X-Received: by 2002:a5d:64cc:0:b0:4b6:28a0:2b2c with SMTP id ffacd0b85a97d-4b628a02b39mr48960651f8f.21.1796130753945;
        Tue, 01 Dec 2026 05:12:33 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:33 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 5/6] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Tue,  1 Dec 2026 14:12:08 +0100
Message-ID: <20261201131212.161224-6-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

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


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
