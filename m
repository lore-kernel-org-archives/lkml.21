Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744533;
	b=ldMznbF0oFnaKbUdoWguENZxggIDJEBQOD2CXBA1gs7/M8zuRsWcBs41vLrFEys2NF+4
	 9tP6d2o5GKnmvt+FwRLCPaXMOgdRdehzZQd42LPnYc89nBI1x4p1n7XdFq5fJhhl8l34Q
	 DvNppvn5YKnjjRJU8jgGbKh9K1lpUujx8NvHXDVdfkpOgEysU4QZLZ/UXYeu0+zTSaO5/
	 NOnrkenAuZ0bQGFCJ2R44TelE6mwmytU2O05rAVcGoay+w+yfys1HW4Z7ih8kvzozmdDi
	 HPS9ZX3TKOFiIqDjgEEtP44zeWc/icBevm619PqrNmxP1krVB9EvemVpJh6hsxecW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgrgEoqeKnwJLvMrgMVmMcDrmgm9cNoFoVJjEmuy9fA=;
	b=CqDc96dlX7ANIxBZW6neEQfJkKteJLgoBaVxXuMWAJvORmy+cY+EI4OqtF5YIKjsJbul
	 aTABIPufM/6YTlU6xDHHa3aT7j934r+VeYjlZPIbx15gfqHNolLnm/VT/sV5GTrw7DkhK
	 e0ancurWUDxLsEeSznaWXouB2qgw0y7W2dYZNIorv0ZjU4j3WrFLSt1h2en1VJMQNCIfq
	 NtOg2/jmQtBtkYRaqjd0+xpmKsaRP4JizIP8nnsaY1A5G3aAIBAEujoCuGP5YshUbpi2o
	 ANpRkx4BBs1cnNXNAx2TdaAjhX9Qd2693E4J4gEfcIMxBYkKfeRFnB3ZzjP4FSFrdFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1LKfahW;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F939606A690
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F939606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1LKfahW
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so42491a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744532; x=1797349332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgrgEoqeKnwJLvMrgMVmMcDrmgm9cNoFoVJjEmuy9fA=;
        b=T1LKfahWg57szuo4DAYx+PE4AzulHuEBiPWe5/mmcQsBkKUpZXmGLl/XdVo7mJkGFQ
         6Zk8KYoilMp6hQXgm75Dt3Yv/ukC0E48Kt51HuQBykybFjZI1eZn2Ju9RazTtC2yu44c
         7PxyIovUnQGBvM14d3kc7eiB5/c/OY96JGKYRXUkaR/BhD9Z5CS7YzN5WKfcSkCsNQZE
         AKpisIF/4LVafmJYDCV2ihRl2IoBm9GT2VaMox8/jQrFzj2pVOPrM2rrexwq3uowX+9E
         JffyDhVR23mx+WdxtuES5mdWQcXZ4LGX9yAff5RLy5Yr67x2OSEETBZSVE6CV2cmBxRj
         4S4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744532; x=1797349332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgrgEoqeKnwJLvMrgMVmMcDrmgm9cNoFoVJjEmuy9fA=;
        b=OnC8WCXr/1N9JCdAyVD/NMRHchCCn2fTYHhtp7NXtgIt5YqSB0nk98JP/WZuQ7H9z4
         Mi5D8ssCnPi/tNdsL/rdpaTqFi8u7RXgyRCvot+CIefK7Ox4zMtv1lfoSE94pRk/AIc/
         s1WPs+OlpGYaQ9lyo8u7swIVMooVz4wFayQXOyxEnFc2REJYPAX/bueLOWx2ZGKVL3CX
         DtnmtrWri1UXRxeBp9hRl36nabU+HjMmkPM3FNZWP71DupR7USlMALCbQeRHe61bhSx9
         eoNni7KobMX9nxQzLIcWSlFEuTIKfcPsD7ECrM4gAaHepkJpSzrfSnllPfwxWOH+W0Xn
         pHVg==
X-Forwarded-Encrypted: i=1; AL+hErFdWCclzvD89zMNGiA5UHzcljnk40KONmu7QjrPsgRkHFWI3YZ19n2stJ5x2DqSJjeSZUuSuUbqV3Y1LAM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uVsZUKsCosPrqqyTOzWG0oPPw3wanj3jUt0tlMIVyBEncFzqQ
	alFfyolpyyd6t2Sxa1pHTOxdrixJMhWcrNYww/eBCzRQgpkO7IcQMRLM
X-Gm-Gg: AZFdTZf/gYYArZYS21TGl7/WHLiv0tO07HxBNYKKdJiCerqm4gQRT6mBrfVlT5xkqee
	lmibDd+FSMmH77N/tBeqgM32WJjLT1UN/WwNZKqKNrZB55NNR4a8oERg7mxFMQsdTlr6aCCq9sI
	M9PGLFXTf/JLSydUzvZUIaR+fQNVWUUkV7b2CcAHwkrrwsFToJLpcPdSXcI5CoQKhempjBlYS1s
	BVTHGH3Q3QDq+WjdmN8ru6oDyq6lgSd4b02uRpSLaLeoh6z85O5gF+nMDO88WrD33T+nS9alhqa
	lSpDAIqHmi13tb8i4k0XdIDbR75C1t2/pTvOw14+p+XIGGRwJ5yLwI2rt67vxeDG1UlRtI3keSL
	xZgR2OvpsxWKpc6G6tE4HCDdWwgd5vC+vk1wupG6E/UBWy8hsuTYGUlE5etDmDO8nCkFatssDyy
	YQc8zWh/f7yIaQrx7lrrLrb47DdyoSRdlVoh/4B1kR47YCiSvEpYMzGTd2bJeiI3Jrv8iZKzvsc
	6F0ygGqSSZdqWHcFT9NaohV46Oi8SiJAQ9t7O41dLU9wcui0jrUfC2oSSlenpnQ4RUExGOLqNcF
	r1SadoiqkLfwOp7phNT/DYCqvLA7XTP+reosHL9zE6uf0a6l7Glf6G/C5pkmYz7SfjMagg==
X-Received: by 2002:a05:6a20:10c7:b0:41c:291a:befb with SMTP id adf61e73a8af0-41c291ad002mr165372637.14.1796744531939;
        Tue, 08 Dec 2026 07:42:11 -0800 (PST)
Received: from archlinux.taildb3d7b.ts.net ([188.75.205.146])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce15ab37929sm3044624a12.25.2026.12.08.07.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:42:11 -0800 (PST)
From: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matvey Poloskov <matvey.poloskov.dev@gmail.com>
Subject: [PATCH] docs: sound: fix typo in utimers.rst
Date: Wed,  9 Dec 2026 00:42:02 +0900
Message-ID: <20261208154202.48812-1-matvey.poloskov.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fix a grammatical typo ('binded' -> 'bound') in the code comment example.

Signed-off-by: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
---
 Documentation/sound/utimers.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
index ec21567d3f72..c9280e972f6f 100644
--- a/Documentation/sound/utimers.rst
+++ b/Documentation/sound/utimers.rst
@@ -79,7 +79,7 @@ So, the example code for creating and triggering the timer would be:
 
     /*
      * Now we want to trigger the timer. Callbacks of all of the
-     * timer instances binded to this timer will be executed after
+     * timer instances bound to this timer will be executed after
      * this call.
      */
     ioctl(utimer_info.fd, SNDRV_TIMER_IOCTL_TRIGGER, NULL);
-- 
2.56.1

