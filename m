Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624496;
	b=S1vqk5o1KewAN1+ResbOfw7f8he024GlZW68vk95PS42d3SXd6k1GqvEVRHevEOoujOn
	 E1QFzUCQs1qqfDFvIFAUeMGdfZeKfQHoN0D0lGbnV86a4hLtFot43ETfECF94rBk7ScFF
	 PRonxoMOToxk+hTlpV/fIAwM8/MX0MVs1Q+wbCD7+EGhyam9u8zPQghnRQ5fy1Ntw8HrJ
	 ifCL2a/Q7L77z6hvb48CGBQPFapcLUEo9wrxn0mTDBtJWQzSnOPZR/ZBn/EVzKekWaRkY
	 XFQYynZsoLqkSpKDBK+LCTGbysewv0068/Qua0LwYaEwO70tIyl/smkJ6r5yYDRVr7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
	b=SsYXu415KoGuApPhdLTD3HxgxsePSuL4zHB0MxxGXihksM5kRW9tPSTy4F/pEkjV7hq+
	 gOaFr9EOCcf4ChbVsjJJv7eiMwhxvUJb8fqCJrfERsT0Nhx7vgVrQjKb4ZeTSOzuMAd43
	 jgf1Lspqkk2E9/q1uVECxeL6enlFW/c6jWFGPu4htoH9ud4b1IhAwTkIk3h6TX5KK5M5i
	 dOCcYVeUB/muOvuFpey+qKUsxrlOaUT5JWlmWzmgYoysGRYpwMsMSjyDGnc3fSgr7l5Ki
	 +1ZIcvnRCYlvu9CLzBaMasg7kP1JYvXvD5xo9fQRZdBoc4hzw0AaYZf0T3Kh5x+M8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoVKPUoU;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C95C606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C95C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoVKPUoU
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1276380f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624495; x=1798229295; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
        b=xoVKPUoU0HvQs253TjOfheNWtCuW/113uqmt1AMfxKlPf86pKYk4oMcmJKr91QtVjv
         HRklstx4HLv7frlV8ETRbR0vp1z2yH9D6xrqN/evBk2akzyRXpBRCBNQ++9gDJUUCO56
         0wMjvvkd/YBSEbS843Mk7iRrTEbQoNPsHo2YJ0SW1lWl0kly3l4/eYJNmItvCIQOqzVM
         Dsc0Q+ujP1NdEE5haCoQgACccwKNZeSGN9nogXR9ZLtccFmnx/TYQs3dzwLq9ZG4Okbz
         Ku05JO1HgQsnjNUjQnNLGsigBs5SkBom9KbOKTa6ezMGrUqgLtdoAomCbR6vqj7yhJj/
         h+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624495; x=1798229295;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
        b=q7JlovDG6Pb0Ui/46THNs2swpN2Db/wpHodeT28P9pRzg+8S1yhcRUb9WJMumO3yMY
         0qtYMb3846t4odPsNPcwOsUhVQTHaG5EXy6fkHmJ+RRMGrBu+fpj4xZFMFDIif05KGzO
         l+ThsHoViD+nlJc5pKKVMYcuU+MYbSTcyJU0+x3Y/szxwXp5WUBA9dHFcJQi8VXgIc4k
         uwMCux9V0Qj1HUNDq9y99irM+ezXON8Fmlllt1dY8XWAHmvzylZou4gyYK1QHPBF0wI9
         sPCpAEeADF5RWDN9z6s95fF8N516n1wlmZB5WJURqjquYijs71h4CZtOt6OWquO2Ibao
         Ecvw==
X-Forwarded-Encrypted: i=1; AL+hErGiNZyypX6IKNZ0JDR/ZaaFwxC6I2w97qgvaERZ8vjwL58W5d78O5zUJ7bDeDe3LINdm0a9wYaO4O6bLPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKHNBeLDV7kU7vWHu21ea77GAMmgwVN5YfP7u3V1pmaIQOcJqx
	ygQyVeiyxQuqSUztEb6ln2uxH1QSc2DH8BPs3ofsfNsmN48SsmotEr+q
X-Gm-Gg: AZFdTZeRvjhnlT39+TJIGodkwyfK4YKsZ33Jz9g0sFP7rWSSMT907PCYHFdTC1DqTMT
	H1DPWF83uw3As2LaDRTos3eKdm7oNaDi3N67ZqaCX+2CcwfhLHdHFaVFjstMIxAUWqp/EkOg+uD
	1poFA4WovBZnNEj5y7Xjn7bOgIyx+MU3DKn4mjqxa2NAen1l5VvUNQIzy1r7PyKq6k6mFhYdl4X
	d4VeFQWtiKwff3lW/XzMX80BmtIv0JoF/AEwCB9b9g78viWN+e9xbebRdlFM12nilcFYJ9Uh7sm
	blu0Cn3AWxI8r/0vaRYZdZEVIxEVSuPZ/L+ykzMHla4jevHn6HYvtFa2vn80icUnjalf8RCY2we
	nmYlBRnHSfteQE8KvRU5UF0gtOUiseHFtp0P9VSZ5wtcjOc/yvfvS1D6iazkmT6aAkNfc4qmoBr
	VBsgiS02totzIEgr/Tk7pyPmnsEAT3mOXOzqcprpT8oY2h5O9I51z0xYlrHem4DUldNrKcOzTag
	6ZkfW+1BF9xKU7jb5dq8InubRX0UCAfUE8L8kAxJ47gRaADWTPoMXV+ynaIBRbekjsMbHZQ6AC9
	RGQkpumrpohJTj5i2h9n6VHXAb28HJLyq5Jtdlxs2QY8JXeWtzayr+3xEDCe812t0+V8goIumfn
	hFmkmDyZpPwU=
X-Received: by 2002:a05:6000:230c:b0:4ec:fa6:295b with SMTP id ffacd0b85a97d-4ec1f76f589mr11332255f8f.52.1797624494660;
        Fri, 18 Dec 2026 12:08:14 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:14 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:11 +0000
Subject: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config
 symbol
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
Message-Id: <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=1679;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=FNkrd+/wH+j+/nBJuShfO3KRzdgIaTjU+7GTMFuOax4=;
 b=1ZLNjdX8SKmDu86SHha8xqgj5x8pE4gW3rAz5NDOCa3W+rHgIkG0+RN1Z15K/EMU5xI9y8KYX
 u9VAOP+6evLA7nQstlJ6YYsvoBI0cytRmeCoZLFxSZhqGTpTtSs0RJy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
selected.

Introduce a hidden ARCH_RZT2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, so that other SoCs sharing
this IP (such as RZ/T2N) can reuse it.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0a0aae447005..0853fe4919aa 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -64,6 +64,12 @@ config ARCH_RZN1
 	select ARM_AMBA
 	select RZN1_IRQMUX if GPIO_DWAPB
 
+config ARCH_RZT2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZT2H_ICU
+
 config ARCH_RZV2H
 	bool
 	select PM
@@ -448,14 +454,14 @@ config ARCH_R9A09G057
 config ARCH_R9A09G077
 	bool "ARM64 Platform support for R9A09G077 (RZ/T2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/T2H SoC variants.
 
 config ARCH_R9A09G087
 	bool "ARM64 Platform support for R9A09G087 (RZ/N2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/N2H SoC variants.
 

-- 
2.43.0

