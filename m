Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142528;
	b=OHUG7UdNylP+Sl8wg6q2+I5VPps5g+SQ76w+ju3w5b+6zu3piVZe1OsYL7LM4mdar2kC
	 5Wt1dcve50cSTNPDTgR6S+9sP4s0JnyguE4COQ1ZyAB/DuY+Btsk5bs1exNuTIUvhg3kx
	 2w0OQcof7GS5hBIhM6xubuyLq6duY4N2TluHrkoZYU6ewwd7vK8qEQdWDQnaniIGRDMeF
	 DN6l8UQI7bR0ASSE/rcpslKSKwJIO7v0fShqILA5hP/1x1Mpi+/6EFSw0a8bDQ2dDEi1k
	 i4mrSFjl5l9YJ4Ta5z+OB0/lTnbp9ZCffqmlPzvtGxsglc1RO2imDHNmi9CXQBBvSqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ePFLwvk7/smjtXqWmnL7Gf1teWTYixTlReuBt0tDOAE=;
	b=uXZ4k+h2jZ8tiQ1njNFZ4IsIU2HdtDvLbg6W201W1TU/RjZas5sls0OBLZZGHENgCEXW
	 lVkft8+DD6ldOKhD2ddrnQtajNIPvrr0rzHPdIsr6Da1U6CiqcTCaglJOCpQTaJSUcv72
	 WGZUEK7bR1CwoKQ8jFxJiJ2JUFVI1weZXItP8xiKYlcnTQg1xk5W9v+yae9J5Bxeg5zlu
	 wwNzNi5fGMz4DWyb4r9inW6fsEvxaceunx7azG2fRi++L5Ao6NffVsi86BbjrR6nNDOhh
	 7CiwRCWOevxWpkbota4n/nfFktyx7ebYrSGPa1yIlwAjMbl3h9tgDKFggjYBno+FqBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y5jz/fLN";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE0E606A330
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE0E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5jz/fLN
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so5294461eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142527; x=1797747327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ePFLwvk7/smjtXqWmnL7Gf1teWTYixTlReuBt0tDOAE=;
        b=Y5jz/fLNGqioTieSeZERmQCSECFdIQn8T3kJr4CoWb0qoWVlIfTplk7g3j7cGqZeTX
         yeWbIHFfWYEMYSnN2gTpr5yN6555FNpjhderI7xdsreLdIEi6/Vu2e3mB4KNPbBk5ro4
         OCxabsrNGPMbqfC/95abR1Yf51SV73VtcUw6CJ74xaP2YdGPuhn0KQzZubEMZsW9Y8ys
         ajtk3pJLBrEOFeIKejXM+AYHeTOnMbQXPKDsk6KmIvTPBjkgzqkxvnrWRgYA7wMouFqC
         aN0328STWUf6Jl9b9EA4T1n41jYI/HMZatXkxEu/sA82lEbPKkthTtDm/PVBvd6wzi7N
         6jaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142527; x=1797747327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePFLwvk7/smjtXqWmnL7Gf1teWTYixTlReuBt0tDOAE=;
        b=KuUN170zHMp2zQtW0xm/zEjY94oR6oL1mFlPx8gergUsSf4zl2JBgaf1VHn1eGEkXl
         Lsio+6DEBbsVUwx34VEPBkfmrEcF+TM3YgcNO8ZiyL6lRWkRMI6DtjKN/MPv+dNEKep2
         vqn61j1dlI6Zty6H0F0NFVrzZeJRtQZGhhwTWpuBFXY74Yn3GkZ/9pmHhbpzTZuBGorA
         2855D0+gjBlXNcMAtLAHuq231b/17JVS3QVoK+00P6qn/9aEs2AnkcC/Ty5lHSLrvmA5
         R7Vn4QC/fVN+PRxarg8gjglXYQl8ry+UPD+w5NjAA3+hFZrg9I4M64H7CD+LWwcoyYH0
         nSRg==
X-Forwarded-Encrypted: i=1; AL+hErHIZRqeF/F7hARbMCrf64UkvT4CSEpOXRdmZDTM7y97sS2lIxTNk9VNFaMs3VDYIBdyi1jjClPIc/eIPsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDOorQyvb2Rf5PP4CokTXChoE0Dj3jvJgbSqQlZDFJWIIcfDqu
	GRkUdfRubg8q1kIvT/F8r1XnYYCLbxajK/JLK/FGiz2uukNvhxxqQ1U8
X-Gm-Gg: AZFdTZf7Vwjn/uuqLK1vrcahg6F4UZXwLxQYd+zac95kWFZWCeowFtl3TOJmVCsiZBh
	1sShkbjrl2yQgxfYGukU/4IIDwlAcl8fsDUM/wud+yF7O5SsQgP9Fq+76q6lOrHuzPdiCvb2BBR
	pZnHT8sAnt168GW0GZTEce3m7mx8gaLHI0W1YbdLxXzmkvexY6MutXzCTQj2w4ZsXbiv+jfMYGz
	CozWgLwqsGMZ/A81bh0U0R2fSoAQ6t31u530/n7lVtE8Yn6oMbmAWA0eq0QmKB4aR2h93cRkGsU
	zbnv2MZRM8d9AM5Qs4bhZrK3j1rD5Hohc0vnH7yGSv9afFvZkDol/4USyW/smVHPlqYyTffdQWD
	FBXQeeljKrviMAKqBtJIzWHWqvmobMnNONOkheq/3CIGXqP5gxd37VyXUJEhvUiPVAywuy6qhz6
	yUzN3yCjcWcRVo+oEiriExsa5QVNhkLAxdJxgDVV9cS2mWRKbJSfAeHmDOoojj2A3Qt1BjSHUek
	YK6bD953jFEKf9Y58uj8lIdmylUgkK0OSPZtAV/tcyXOGJuxgq48K8H1iiI8tzVn/JqcoGJLMBB
	4gvViUclPOGMhUUuBm/Q4KVBk/TTCF6TbBc2B5Jh466HGWAX0dwd27vx3r6qBJONbaM7gWuV+5I
	0u8hEmALP/ZDEsNMvHoM=
X-Received: by 2002:a05:7300:1349:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-389fc97db3fmr3055812eec.34.1797142527106;
        Sat, 12 Dec 2026 22:15:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:58 -0800
Subject: [PATCH v2 9/9] pinctrl: ep93xx: Pass parent fwnode via
 pinctrl_desc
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-9-f5c24be62f67@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

ep93xx_pmx_probe() calls device_set_node() to copy the parent device's
firmware node onto the auxiliary device so
get_pinctrl_dev_from_fwnode() can match it.

Drop device_set_node() and supply the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
auxiliary device during probe.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-ep93xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-ep93xx.c b/drivers/pinctrl/pinctrl-ep93xx.c
index abafbbb8fd6a..187c1e500b23 100644
--- a/drivers/pinctrl/pinctrl-ep93xx.c
+++ b/drivers/pinctrl/pinctrl-ep93xx.c
@@ -1401,8 +1401,8 @@ static int ep93xx_pmx_probe(struct auxiliary_device *adev,
 		return dev_err_probe(dev, -EINVAL, "unknown pin control model: %u\n", pmx->model);
 	}
 
-	/* using parent of_node to match in get_pinctrl_dev_from_of_node() */
-	device_set_node(dev, dev_fwnode(adev->dev.parent));
+	/* Use parent fwnode to match in get_pinctrl_dev_from_fwnode() */
+	ep93xx_pmx_desc.fwnode = dev_fwnode(dev->parent);
 	pmx->pctl = devm_pinctrl_register(dev, &ep93xx_pmx_desc, pmx);
 	if (IS_ERR(pmx->pctl))
 		return dev_err_probe(dev, PTR_ERR(pmx->pctl), "could not register pinmux driver\n");

-- 
2.56.1.987.g2ec0ab4260-goog

