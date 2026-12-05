Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463499;
	b=f0XJnNuW4zxctfYYroTF3COopCqo4RQSXlSY6v7PxgGfAzHuxbwH/M/TUh291y01NBHt
	 E/GrNrzzd2KdTgGbsjHh0Lgdd/A7cMpGSYw/bXqQ44WwOBQ0hc+i7tFuy2UHp6HnxrglB
	 rbfZKIbCiwB3xSUZxe5Yc1x6OWybowq89PgHIcbQ+u7cH+FzNEfN8QVGCtZoHZNenGRao
	 D7pdWXM9a39s64ZIV8+Y9utRadTTIq31NR91AxexcdjbFwWJn4TPpi+niX5VoR7D9qjgb
	 qeeg5dZ088UEH+Iv9Q1XlgJy6dJD9+1kD9BGAKvVdcPPBqF0slHRFZta3T4mLluKO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yeuBeBcRTOOTOmZUfspdPCb1uST+O1xqJumUAtEYq+E=;
	b=xU/rX70ZBvUbqSxMjQA0A7yYLTQBKCnUTPHjq5WRA03+ttr4+payicB99LCP9vwot6Ir
	 J56AQtrrx5iQw+4sFqPqAQov7zPkciCW4Fx4CNa1eiNMOyAk4brSj3fYSt7NBbS11pYB7
	 mAeD1bkYW01YDbjva1p0+Uudo7Z6Rs6xnS+W/exKI5pyja+Se84TXy9Wr5+iGlo9l1LdR
	 tnTvO8ASkaCvsmmiHKKLA3SoWmnX8EoALFzZ5qKQphHp6hBRNta1CPn6yTxCzvrfbHU6p
	 4AUTOXCDEuFKioLGq1fL934LFhLO5rFMXmrBDzWPoHtNdTHZe9jObJWbV9cE0L/TJbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqcaLymH;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8491A606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8491A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqcaLymH
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so4148558eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 01:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796463498; x=1797068298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yeuBeBcRTOOTOmZUfspdPCb1uST+O1xqJumUAtEYq+E=;
        b=JqcaLymHtfC+cYct/UajaEPFBLpdBuaiM9RdonumOHaeQqtYY2gB7nvyyb1pqNKzmi
         SrO/9UdPeQaP4DLHIP+5XkhYhOJ4IjF7ytwzTTbvO6t+8j/D0wwA/FlonFPabTxnnMvj
         BSDQtbcJbGBDfYvR91tNNLVxYIFRifY792aswQtBAIqdYgKRwBkx8iDmrvXiFr/g8fB9
         sFmLOWuoRlomrLkFeBl2BNGkM9Bio9NDUVsD8BA2JZBxpbCWvswr2G6m+gIzYt7Myxn6
         CPD49B3DLFlFZB0bFqvEYLuebf2juEPLe+TFiuagOmHSqwDlcMz4SGaQ8C1v/68JpoYE
         fhag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463498; x=1797068298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yeuBeBcRTOOTOmZUfspdPCb1uST+O1xqJumUAtEYq+E=;
        b=ynN626uZke56bDIylphSiczqQ11Eu6RwufzBLqZelRbDhs8wPfTtmMfdBceOmFbeaR
         84JI7PzdGUkAxA2eZ6EyF7pUWzVNA9deSIW0a2/8nGx+NZqAMsDedaFtuj/vPtCy3wMp
         pu26OFNeHBD0zu9n/xNq6iq3ZH5KTOYh2x+oiEWPsqJOwdpjCOveqOVLrQcDqQbaZ3FC
         Hjvap7cKPev1iafT9Z0fr2weplR1AdDgqM5mFou0duGIo5+RUZKyLg7xNKPRqnywqGPg
         F2pP4ywJpiODEhU3qSylQkxHsNW10iIkb4JlowCaR1gtCIooLOE7ho9JI/Bt9omEr9Ds
         bNYQ==
X-Forwarded-Encrypted: i=1; AL+hErFEjT66q3lNjRoH250HUH1bg6yl3f2NSPhJmVHQlGAJ8nFEUSzQfOrxggkiOCtR3PTEl42S0DAuLoJ2b9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8jEvvD6ftFKnhi47yWmteaNFi+89CoBqaC5sShD6IuGv5zCcc
	/mHW/GDmcOnDBFho7qsbbo8R44bDTGitprrsLaKo9eJ/1CmqRrbfysNPaTqD8g==
X-Gm-Gg: AZFdTZfRnxqZ8ZfeMoET5fw1JLAME9A+fPufhE9Uaa61JJpxI+/JcLCkRnD2lUN6IuE
	8ipJu0Ts3pzTpOr/NM7eKhRULhr4e9KP9OjfM1h9cBz/BRnH9ssQSDVNx2dPdbU2MEv5b+NqeW/
	a0ernkgugUyjJ2EA0opS2deYg9feya429C99r36eZHQ1AxJOunwQCaFjdWkZhYYHHSrrtXcuM2P
	48kHIgiSah3jADzdDXrvNV9r7qjAvyn6jrhSZVq0CvPkZihOEYBqiG7pNPVByr6wIIZ6p+rc2Md
	rYFKXa+6MZXuu8Ke1ohDLDTCi3WwT1dUqsEpYVNSGSKCK6/C/84KGz+B0OQuML2IiEPyUi++mZ7
	dWEjuufON0ySk76FtQ9mmOYVUsarurbuy7s/aRcKlw83i7PFiW+ibN/u6vYzIsk//fu26lMAElS
	8vO7l93NlYJFegnNIMAAFaUZm/6xHg2GIvVjeLRMXJQ5Tds+HswhhzneSY8n7y9gNKtP6AK1MB4
	SeZv1igXxiVsHhBHgF3yUAhsD3s6iUW4MsxklIbYZ9AF4FLLBfTgFLSmk97QK3HkK8nC0c+lkfP
	dCB99DlcJQcfJgmWb6dSIMU/V2GcAXc2RJbMzZRUzlmRXXhUh1c=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr7178015eec.33.1796463498444;
        Sat, 05 Dec 2026 01:38:18 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16146640eec.9.2026.12.05.01.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:38:18 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Validate codec address in get_response
Date: Sat,  5 Dec 2026 09:37:29 +0000
Message-ID: <20261205093729.3271-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

snd_hdac_bus_get_response() uses the codec address to access
the response array in the PIO and RIRB paths.

An invalid codec address can cause an out-of-bounds array
access. Add a check using snd_BUG_ON() and return -EINVAL
when the address is greater than or equal to HDA_MAX_CODECS.

This protects against invalid addresses passed by existing
callers as well as future callers, preventing access outside
the response array.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/controller.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/hda/core/controller.c b/sound/hda/core/controller.c
index 3929dd195018..6f2baf3616ec 100644
--- a/sound/hda/core/controller.c
+++ b/sound/hda/core/controller.c
@@ -389,6 +389,10 @@ EXPORT_SYMBOL_GPL(snd_hdac_bus_send_cmd);
 int snd_hdac_bus_get_response(struct hdac_bus *bus, unsigned int addr,
 			      unsigned int *res)
 {
+
+	if (snd_BUG_ON(addr >= HDA_MAX_CODECS))
+		return -EINVAL;
+
 	if (bus->use_pio_for_commands)
 		return snd_hdac_bus_get_response_pio(bus, addr, res);
 
-- 
2.55.0

