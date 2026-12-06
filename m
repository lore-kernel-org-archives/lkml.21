Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553405;
	b=T58NZSAT5xdI7SEiBHAMJ7jLmjidauKDZt912fGhuPxMU1dgRZbCVJMTagEcWk8S8Gks
	 o7TH5v0/8ZseNumowPqLF1ZETRSPjnNvhjm1t1jca0T69ETrIlNqHajfJdbvEiwhTQVGM
	 8z3TjQ9q4NA2vjsfVkNq7V8Zgsqvrx8F4P5cUkBAv101ScRlTa33Wj3GEigrYqX/EEGZF
	 3ehhhzkCFalfJklG0eBWlDCxS6X4bRhGrD8oM7TmHdNDq2jwhF9bCLDHwjHnx+HtHN5AW
	 dDs/WHUMJSRYgR+KRLM/bn+h44lg15/NQsojRne+LzsQjV6GvqGE7mcQQoTTuyVpbNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ru0gYYc8ZTKtQ04a9/GiKfhzo1l4Q3pmXxziNw9X0U=;
	b=U50wOIIPR92QBM2JXu8CV7G1G/Qi0QKx16uTXazaHrU3ceCpJjVAwqHVtSjgSnyj1Rnx
	 jATXgQjTIMFqzBJF3NWzHMZMQW89Xj2FNUlf0jfyGMgiMMArKTvA3olg4Y2d3L44I/Ag7
	 Jftz+T/8/m6XZCnffvmst8e1B92uAuctystkqgP5n65t1ZbzOyZk8diHSSIYnKF0Xt/3J
	 3DU4gIaCRaxHDxITMO12rbua6MbqA85Kq8pzaqHRGUgUcdj5CR2IT6eBMEXtidq1ateGx
	 sEPKL5T4tbhOT74NMje8/GEvXkC2AQ8VWvfLlGgWx26uCFD3c1bjzU4QX7FuHDPWwBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jz+u9uR0;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA01606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA01606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jz+u9uR0
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4039963c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796553404; x=1797158204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ru0gYYc8ZTKtQ04a9/GiKfhzo1l4Q3pmXxziNw9X0U=;
        b=jz+u9uR0voIXN70GA6OXprJO+LVbJlaMax9r6ebcmI3IxtUlHE5223z+8AmGHAwTfL
         DQ+8U5i42EWkq0u/qccMvGphLC0DRDPgj9jDvzr7iSvOoWLWHhN7SuKeSgkJvlTQBgjj
         wUp6km3pfRtJhwEKJi8HuAP4vYfBuiIrf5bYvbZUkUT7MSvu+Pxt6V9ESnF529eOHlk/
         4IXKqG2zClEMD3R6YAVDf0skKnzeMdTAVIYSRGrftqRhlWq5+vQwtQsG5mgcWZqjspLm
         VIGz98iz8FbeVmMFACU1Vg9TilLqlON7Z+3eFbdGQy7Z8MD5wt5oSI0izdQ3ZD7cFbmT
         IqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796553404; x=1797158204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ru0gYYc8ZTKtQ04a9/GiKfhzo1l4Q3pmXxziNw9X0U=;
        b=KRdLUdIS0ju0BtEgBe82tMJhnMDiadlyoObRkNlAtFqE8hOIk0funOggCC9R9GggVE
         KpUEFFvxF2842nwh00xr7hKWjslA7z8F7xv/ryd7+EJEcOOC2jTeX2dF7/V4MnrxwZ05
         gf2mhaMD1J8Wqg9r+c/J1S+rbqYqIDOfd4Q4/v7VhNvJ9v7elm5wWBSUGN7R0RH0QewH
         GOWPzMZzXr3gR4R8MQvuORoHJjyhGw5R1Weg0BsepW4oBFDNSld4PbWBPlJjwqS3huu8
         fKhtQAb3jUzAnFgQtosVQyjnXUXwbikJ16KEx6DH/F4BJqcoytN7+baWiI46HC9qBrDo
         wU2w==
X-Gm-Message-State: AB4q+uE6eeQFxIQMBLHHRwWSs5RlSSqa6ub3jLl3ATEXVjOIgoSe8Em9
	e8XgfRwV+fDFqD9cuGidtrL1jgSoKQf7uHP43/RClc0aZfZAmvFNfGYQ
X-Gm-Gg: AZFdTZfHyJSAmZYMlNyHvlOIx/OlW7C0AQdqfzf5tnjxtIdz8QtiEQ4T6HLpDNC2md3
	F57URtveqnuUOxkWbaEWBQRYMluSTGmjhEKlTmg4/uoKQHrGxHLLjwngyKHB8feY+YQWCXlFBqR
	VMYQlE+NwN1in+JLo9k330/bRpCc/UCiQ8G4Hb6a8G+YAmsNCR7EpdwLKCybv8wiX2+rI+ACSDh
	6oqkaRMnK3c0Oo+xUxO4Uamn6fJ8HWBZgLEyUjRCMW3lf+ivmmvtD5l4JDwPNBwTugbDdlbrtL+
	Tpo3xw3Vtj4Xo7l4ZlvXxOtVpF5Ps8AbqgGLjxQkURTGLkenG6Y2HNk8J3TRjD46ZT1NocdYu2X
	nHFA3MSXbb65VztJFtOVudIbyt6vVJ1oR98FehECeIu8dpqynvWSzX4tv/zMXlGcul5cwYKSCyl
	9VdBxLo3Pa0GJaCrkco+2+qdnrXttohaO0AX81QqxgF3IrNFrOGc6RrrDWWd0rJyMo0QoTndclt
	inzia2xEPCNnxc4/YrMql1UY5YI03iWmHU+Wk7ax1eS/esfpRzz7WTky2YkwnZ2e9MnNRK1iB9L
	Agvhd8qj2wZD7iWv0yUjbCu1jk1V6+N7zT1TwaPtle0s3OYpmA==
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr7668303eec.41.1796553403911;
        Sun, 06 Dec 2026 02:36:43 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm32498862eec.11.2026.12.06.02.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:36:43 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: Use readl() to read PPCTL register
Date: Sun,  6 Dec 2026 10:35:49 +0000
Message-ID: <20261206103549.3322-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206101500.2818-1-sreekuttan2156239@gmail.com>
References: <20261206101500.2818-1-sreekuttan2156239@gmail.com>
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

The PPCTL register is a 32-bit register, but
snd_hdac_ext_stream_decouple_locked() currently uses readw()
to read it.

This reads only the lower 16 bits of the register. As a
result, PROCEN bits above bit 15 cannot be detected, causing
the function to incorrectly determine the stream decoupling
state on hardware that implements these bits.

Use readl() instead of readw() to read the full 32-bit
PPCTL register. This allows the function to correctly check
all implemented PROCEN bits across supported hardware
generations.

Fixes: 09a8bf812c66 ("ALSA: hda: check stream decoupled register state")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes trailer.

 sound/hda/core/ext/stream.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/core/ext/stream.c b/sound/hda/core/ext/stream.c
index 1f96e0484660..23fe9291c04d 100644
--- a/sound/hda/core/ext/stream.c
+++ b/sound/hda/core/ext/stream.c
@@ -143,7 +143,7 @@ void snd_hdac_ext_stream_decouple_locked(struct hdac_bus *bus,
 	u32 val;
 	int mask = AZX_PPCTL_PROCEN(hstream->index);
 
-	val = readw(bus->ppcap + AZX_REG_PP_PPCTL) & mask;
+	val = readl(bus->ppcap + AZX_REG_PP_PPCTL) & mask;
 
 	if (decouple && !val)
 		snd_hdac_updatel(bus->ppcap, AZX_REG_PP_PPCTL, mask, mask);
-- 
2.55.0

