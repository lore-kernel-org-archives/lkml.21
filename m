Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811871;
	b=ZzzcsF3IA3qiaWyDaa3DYCCY1ay+kxI7owxtG977t5jmgeuxnvEubO6zmgTbzPfJo3hY
	 K1mrE/lOeOqqr/tmbB9Oqr7nP5/s+d1P71UYALR5Oux8mICQmmGJfBvDi78vKNr5VjtMv
	 h0vGRmZozNgL00EhjgweH73ANfvtNYmQMmOOU4B8qK8kZAHFk1v5dbpy2mDaZCAA5D8i3
	 GJdVSJ6rLRiHe/bD6ZsciYVD2kGEG+hcKTLvRN2JYuZP8AvvfT5aWqK7eWDqdVsautUdx
	 S51NCPhnxCHNWqk6jRYRBFy2dlvio5p7W8gGLyX3jR/Dq4pqu2DOcVcCqavBYYYk1Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
	b=OjxpfLReKWGvvwx0mL/fUGBUXJAlMiwy0yf5dfAAQsGptw14pG2M5xCPJ8++jwgHAi4c
	 nxeWqOsrS32APKGTWe2w/ugXsblp2MJwjNIbgFZX8xZSxafe6XvprcY8rGSpqVdLF09C4
	 6OcQgDxDs58KcufvdUtBqm1ZEA8n0xvQvocclukQAsietnV5VduFbANteNnoGICW2o55u
	 NLTLGwnigCuc115zC/W7AUD15D6PuxPP5fdNMN242dTvZYxeaGaYkatqo0aDKpFSSiEG6
	 U4xKLNA5yaaNsldxkeNgxrXKIbCyxLv/yCJtAkryIvXyynXBzI0mxsHxMrz2HyGFDZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1B360A2628
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1B360A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so542073f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811869; x=1797416669; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=Cy0tv9VlkCBt5pIqw3wjmV22Ik9zSp2WZYXVImb9jvKIthrXjLOuZsx+N39yDTP9kF
         ZgAAtEJy7qQ9uY3Q/VDpUvF7wOF81BDaPLpudNZ1yCCsaCeo/PgiwnBxsthvI4ESDUHl
         a4wOlosgTXKnrSaWbYKRnvKCjxz6J6WkXdCRUfUG7kcLcJxC4D47GZS+FpEFlWlmY3fQ
         J/yhxQGqDOtL8PLM/mjyapxbSo6LLa1iP61p23HBMPtWIVVo8+tY4dTNaXBpCZ2SvVvN
         YNQexVQEgKeNz+LqPdBq+d5JxWCboyr+PljajY6qQYFOz55TOrTMb1UTChQyQEmHXoY6
         acDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811869; x=1797416669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=zLPBVOarxyNTeXb9qEKBVuukj5SJAQ0LrHZfHcDcA3fheRjAq1vI+RiucKYbPgwz92
         A6QcTw5v35DS80gWvd0Af6z6/t+vnygWM1Vo8eV7aHf0hOIb9fU0sI8dLOAm5NEtWA7o
         JgTlwZPpl4Fa1j0a4UarstvW31mbktPZREMfjVWh3Ew+EaMN3D5hLlf0FFMzQG5F+5PK
         lQvQ448106lKUKHM8tyVRvsTe3O1dcO4HuDtUiikBg57ySFlBqfw94VrjkYjebRzvfh1
         hwq6Q1xb/VDkCCSppu5v5F30DqtucGiIsnZ0h4gfu/yXAmsE3cjcZgdMjxpMT6wLLC6r
         lytw==
X-Forwarded-Encrypted: i=1; AL+hErHi1cGoM6CjsnMDAZWJdNJ9YLQIPlRbSLhA62RFR8l+H34QqHUQKJjP/GmJhEaRKpP3tVHYfw8SVfkt6wY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaUKhpSBbLFll6Tn9US1n9JxRlaWy86Io7lSkUaLfH3bx37X1V
	Agv7wrWFovLAG3URYAA+b7ogUmqxOCB2M+UDhAudIHK5qDiWe7hpzF5y
X-Gm-Gg: AZFdTZecsCULJgqkRqRiFsYfDWNCX0zoIxZ5GhRYmF11SjlSBiAC5EHr402WfLrNquf
	I2CfgpW0Klbo92rj7QkDkO5xHEJZ/2VixBJmhY+CJcHIEluOYHsVlhqecCZBiPmuvnDzl+9NVTG
	+/Uugtwh+pGJ6pfaO14MntFumnNkuO2Tl1hWH1JKk0MEna3w+HdCtPQVGiuuOCyk+ar2IoJwi0J
	ZZA+jpLUgKdQ/pb497IrFHCZdhiEcq12G6LEedfHV3sMqwMgkAOzfIUck1DYlhOVUTrvNyAR+zP
	cB9+iERvM1VyPAA+VZFj/0pSD23u3RojaSAl5jo6xNenET4Mcgtp1XLEOuyitNErQZOia+JMz0D
	AU+BxOF/ShvS1i90wxLWeHYMHODOj1L8NKr5MgryDDzWmqAvXjTgLE3+EYM+BnHlIeHQF8Do6FV
	nG+9XWfmji4apGUJCY4q1+u5W8ZAqw23/1ICe9N1S5fkwbapXR47Dp2E8KVHeDt9DKyLnk6dIZn
	CuaQdPoLKjTG5n2/ukT9jYz/JUiC+8Hg3MvS05DMkdYNfT/Xq068Hn81uppuhKRy4TYsScYTt3H
	WQRFj2hyDzMbZU2+LaWYxm2SS2HWoXE65X03gOGFwSgh5sg63OyOG0a6vFIxcK38oqcSCia3xJF
	lv4ZyqcUuWRHT1tPPcG0Is5Xxpa0r+r5K9EM=
X-Received: by 2002:adf:e8c8:0:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4e04b2b637fmr3064164f8f.48.1796811869162;
        Wed, 09 Dec 2026 02:24:29 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:28 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:22 +0100
Subject: [PATCH v4 7/8] of: property: fw_devlink: Follow clock nexus maps
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-7-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Clock consumers use of_parse_phandle_with_args_map() to resolve
specifiers through clock-map properties. fw_devlink instead parses the
clocks property as a direct phandle reference, so it records the nexus
node as the supplier rather than the mapped clock provider.

A nexus is a translation node, not the clock provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for clocks so fw_devlink resolves the same
provider as the clock consumer API. Direct clock references continue to
work because the map-aware parser returns the original provider when no
clock-map property is present.

Fixes: aacc54c67869 ("clk: Add support for clock nexus dt bindings")
Link: https://lore.kernel.org/all/20260807-schneider-v7-2-rc1-eip201-upstream-v5-0-8785f9531cf0@bootlin.com/
Cc: stable@vger.kernel.org
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Use DEFINE_SIMPLE_MAP_PROP() (Saravana)
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 7b1bbc04ec1c..ce7c914a8344 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1422,7 +1422,7 @@ struct supplier_bindings {
 	u8 fwlink_flags;
 };
 
-DEFINE_SIMPLE_PROP(clocks, "clocks", "#clock-cells")
+DEFINE_SIMPLE_MAP_PROP(clocks, "clocks", "clock")
 DEFINE_SIMPLE_PROP(interconnects, "interconnects", "#interconnect-cells")
 DEFINE_SIMPLE_PROP(iommus, "iommus", "#iommu-cells")
 DEFINE_SIMPLE_PROP(mboxes, "mboxes", "#mbox-cells")

-- 
2.43.0

