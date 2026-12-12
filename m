Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109877;
	b=gmPDSSM+XxG92mgV49bmArheSp93vPLRf4vYlLdOCpxLp4Z5JcGN3zZ7+SBqJQvOh/BD
	 qng6w1HT4iM3WssHb4IoVMbDoTX+D+oe/NC+679x6/R/euwbi2aD6M5KiJdKF+VtXoQGT
	 +nHabtLjNCzb7SBQ4Dk1uelbEagcbXnBHS7tJdXXhwTgol7ExFN7zOz/lvaV6kb6xoiFZ
	 8e9/8BJTUGJuKruRFr2RSBOv5UEL/Tjq6L/P/KmIJ9JRcZAGFjsZKARKTmIqopc88X2H4
	 Cn+ABJl3OOM3fN0UfQnvpTLJ03270GbzHr0lwolfU4zSQ8v/AB20JJSL9piDNmTL1Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MdNEQd3HMvENh/IgqtG/m4Q49EYZFJFU3/CMoJoYVGM=;
	b=o4JtvZ9g7RY5fT/l9pueNsEMieUTi5Gd0ED/cIXbpOwh4bFlULKz6xHwhavBT7MLNvVp
	 yCZNei/bwy512h2S5RJq/wO1OScR6SheXzHQZEScC4BHVKadWX20gAbuwDkjoFKs8dhsa
	 pJWmtOJKHP0jbxe8Fvh1uMDdopAljC7rTUcij0NiLue7sx1AOMSpATSEgnAVbahheewmz
	 aortVW9FPdvzX93iNzOZL6YIa72CMnMSFVBJtOO/iL64JU6DiudZZEOIM4SE/o2C8v2lY
	 +qaHXmPt6Z5c3Ga+uIdOpn3TbH0o+GycWjMSsYelq+re93sgzCQ4YUXXc+ALSzIEetg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBLLc5Fj;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90704606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90704606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBLLc5Fj
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1044472f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797109875; x=1797714675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MdNEQd3HMvENh/IgqtG/m4Q49EYZFJFU3/CMoJoYVGM=;
        b=MBLLc5FjTz1bty6R24ciqxELgDhql2y2Ydcc1AO1ujGU5O0wr7pSSTBQmPVZy9YTLM
         nEmb/UJCMkePXUQ67O9OvzE5LzEAUDe4QyNV8OxcflARaeu+OC9ybBF9vcZBX15xpxF3
         kmnCmYpgzWzLT7gQSsXNR+qUPEw81i4EDuLprrAxdKexioT2lNxbUdG1gilNsFi/HoRL
         M0//vjKMltJLhLZyPhJMzaPaHzRHTq2ZiOcZAQOC/lpIPHjkLvR5toAqBP6EQ0n6gS7u
         GQxdeGEfgvWJYE5vQQRWcpOEyvhAXfczPUqXROU9rTwgcRcn10CuT4yJy4fTbVsogpK6
         FbdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109875; x=1797714675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MdNEQd3HMvENh/IgqtG/m4Q49EYZFJFU3/CMoJoYVGM=;
        b=IMLWjfF2p2dq8RIVYbwiIUMBJH3PWIzHddzBwFHiyl4JzHnIoqUU1w/uahOQjWKijZ
         JUrovRjZj1HQRaKqQolovTXaCmNyqf1KlBwhZ76USwHE5EH0xLYgafLXt9flleXOHgG+
         I2fTAzfqFExR73kaaHx/X6EgHubJvxP8qYqTEo8KP78T5hmpA9qLUi4U01K0qkmPI+7U
         1hsZYPbKab4MugXfWykEIMVeQoYYDD4fVSYaszx937/IzA2tauH8andLEULey2Qq17Lp
         +E1BZJELrIb6kctfYJikHxELp1u9mk3iLjEtZwjYbmwfWQZu9svxvOUB9odhjdvQKQlK
         524w==
X-Forwarded-Encrypted: i=1; AL+hErHvPj9f4VZYbnOmz/VAW8wK67Qi8jl2hcOTm+pIfAsxK2gciVscviXOHshu6lezOvYY43YefixfD47vrHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3mD+mQ8Hj4EimSIIn0VR83pByx4L3gxczbGfAW7JJ/VMRrxZa
	IW4W3GNbvo8wiORqMa7wcUpKTLLj0ctqaT8IuW6Jl9J1AVdCX5adBoIj
X-Gm-Gg: AZFdTZfOrCTU/ojYdcjanQXrseCtfu+wMVc2gIoVQ/zbPBDZi+Dc0Em9QCPEW7uypsY
	6Y7Xj1hIrIPeiV6U7iZtRBhrzLk7D92BgkChMUpbWZ3Q3Y59thIsuV0YnzvB/w2xCz1DC3k7997
	OX3fMCNw7f+SdA4R7ca7sgCCOs4xwA0ftKgY+95+zvKpISiDwZGKpGFpYL5Ivw1WdenHpd/cklL
	pULcTxZaYNUJddj9WqxkSxIegB6oTncKhQmRDY8WJCnO/O88gTbUK7F+NGf7wA0fqIIcditEQvQ
	DqdUsGgrK0mDrTmHkmVqNRiy2xEj4eeEKiw7S5wYMS4/ryKQ821PBnb4q8Sm6tKx9JnsnV9R5yJ
	aOrEk9iHdMZgBJN1gI9ffjv8reHXk6jAvyfuMhw115+jxO5kxKVRyGokYKgF8ZKf820oHyaikbr
	qRzFiMcZCpvNHoNVHfVlJWBscrlmjBSNKICiXDBhEGQhJZZdfRk0luC7/78ZGNwV/GUJkqgrjRx
	8sgDrvdMQlySuRoxtxcS/qEDFfM9sFwV44mLPRQjQTGxVhR9eK8kfT744Of5ZE4rPpE8RIZw2w3
	hHCuG/Aqef9lPizakgsHNTuWTavToxwxZPwfyHyGR7EEItA5Bj4LZJOSJZjolunhHBLgvabvDPs
	KCwscFGv3aG6yAXOuFNzYlNKwzlQf91Zg8ELcooRbnYU=
X-Received: by 2002:a05:6000:40ca:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4e4e723dd57mr5176776f8f.26.1797109874760;
        Sat, 12 Dec 2026 13:11:14 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61c362fbesm636117f8f.49.2026.12.12.13.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:11:14 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Josh Pozzolo <sweatshopking@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status after power-up
Date: Sat, 12 Dec 2026 21:10:59 +0000
Message-ID: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Since the retimer is powered off while nothing is connected, it gets its
final configuration right after power-up. On a Surface Pro 11, a USB 3
device plugged in with the reversed orientation is then not detected at
all. The normal orientation works.

Write a disconnected state and wait 10 ms before the real configuration.

sweatshopking reported the problem on the same machine and proposed a
similar fix.

Written with the help of an AI coding assistant (Claude).

Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Applies on top of Jens' "usb: typec: mux: ps883x: add VDDIO
    stabilizing delay on power-up". The tests below already had his delay:
    it does not fix the reversed case on its own.
    
    Changes in v2:
    - Rebased on top of Jens' patch.
    - Put the retimer back in reset if clearing fails (sashiko).
    - Added Jens' Tested-by.
    - v1: https://lore.kernel.org/all/20261212091405.4182165-1-ramonjesusmiranda@gmail.com/
    
    Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SSD
    at 10 Gbps, with the delay as a module parameter:
    - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 with
      10 ms, 1/1 with 1 ms
    - reversed, port 0: 0/1 without, 1/1 with
    - normal orientation: works with and without

 drivers/usb/typec/mux/ps883x.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 9c0a78e19546..988c7a6b259e 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -190,6 +190,7 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 			    int cfg1, int cfg2, bool reset)
 {
 	struct device *dev = &retimer->client->dev;
+	unsigned int reg;
 	int ret;
 
 	if (reset) {
@@ -204,6 +205,22 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 		ps883x_release_reset(retimer);
 
 		retimer->in_reset = false;
+
+		/*
+		 * Start from a disconnected state. Without it, a USB 3
+		 * device plugged in with the reversed orientation is not
+		 * detected.
+		 */
+		for (reg = REG_USB_PORT_CONN_STATUS_0; reg <= REG_USB_PORT_CONN_STATUS_2; reg++) {
+			ret = regmap_write(retimer->regmap, reg, 0);
+			if (ret) {
+				dev_err(dev, "failed to clear conn_status_%u: %d\n", reg, ret);
+				ps883x_reset(retimer);
+				return ret;
+			}
+		}
+
+		fsleep(10000);
 	}
 
 	ret = regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0, cfg0);
-- 
2.43.0

