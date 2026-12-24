Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112491;
	b=HdmzMKWcIGeovePSC7/UjXJ7iQDEo4i9ltTVFx6hqaX2LsFPQoabbrYhZr/BdZynhJmK
	 3to6Q7x+RSijW9tEyoEFL37S4H56qfi31Vfp/iCXIGSp1aCqEejAeOCM6VLHiv8UEbc5r
	 VFkMUovaSAifXVSQwtiPzNaHjQS4onFKsCdwfpiUPfjrG72VpDuce2b6Pqd/8jfI4R+pK
	 P0NGt0kYK/FRlGTyVjuY1CpKE+jvS1N2L5vZdw3l8RXMW/61UYoFd57UMTOxqIj7q6WHZ
	 f1CfZQ1PiBBwt0OPgRpN31zDajrFsVX5kR72RSA/E/x8jFO8eQlOvVjL1IwFx7eAsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
	b=OBFHC64Lc0v9iDB+npfsynAcZaPE1bzSekYqDQgAtQW2JDIYcpNIA2chHvITFuHMRnY+
	 XeqOjW27m1OSt9XtUJgQnsMeWQylePN7rrOZhVIDjJYHNhzjQbjJzMjeA7lZnoHHUal9z
	 tbMMmqSiGdyBfdYgYJTyOFMi154/Ga/LROwtVAhbrA8LwV83R0NpdE24Up03CqwfmSJ7i
	 HyB/hpb2iCjzu97Xu9I8KeG5bY/EwqnvJLMTjfbnEuc7FxV+0pXrV1zLgHmM9EUQiQ7sZ
	 4DiDe44VeNdBgYdGBNgpgnMkEi0Y8Jij10TUolBy9HhdRhUX8BslZubbwReYzS/sfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfdgjzbX;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7601606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7601606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfdgjzbX
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso1303166a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112490; x=1798717290; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=HfdgjzbXGkkn6Vd+4CiZyaALgyAHApI6MQFMw9Ky/sMSsyho3isxJvgYdY7kyPPiya
         5P3j5IwBlm5pq4dWK9VFY19SzyA9GcrJWFfonQe6PbqwSNzFJYlJ7PLEaaOLp/vguaee
         nGhdvX07Rh35rNw7yEiilD2PlwK4gTa2rsXJ/Sur5k/vbiah0YWtQ9DLTqoCUs2+rxkT
         4jRvk5ZkHI5EE4G50wZGtBMqFa0croEaZ+vT6H8Z/5/UxH+iBYbajxX2rG5BRFS+FM/H
         dtJOLx36wSok/WmxJUHRQ49/kFHejxZPjE6nlBoZHimRuvmLuSNq/V0F0vlg76GQJRCo
         ksow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112490; x=1798717290;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=l97xxuPPSGzYrgdaPGNGWBuGmvDy3FKPUHhgWG9H8BL339e87i4Xrn4DwlZdiKxtwi
         wkuhpeLteVfKs026BJLUk6Q4aklTZ/7VEVli9vVTjcWt8a75u3w7Oa/ybHD6uNxX4+/Z
         u7DJKQQYFwIRbPzD6Chh104QNtQlicyK7VBbK+Sv2AKDoRLRqpDEgJs6RluZ5i0ZTolw
         bYySqYLWq6HG1vzrJ7fasiBDIxrd6JEDNlboQBfYm2V6QbB/1O6Isrvi2kxExLDU3S39
         3HOFA4G9iuu6WuXJWkD4Xhp2h2oRsNdQYvW1lq2Uzmnwhlktb7ASmsL/9sm/AAw7a5zX
         Igaw==
X-Forwarded-Encrypted: i=1; AL+hErEUxrJaS/gI60AenV8o3knAiSInRlP3XNr3AEpiQP42tWy0LPyXXHJ/FNdOp2XkuzUEoAytcVYAtTAbTno=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5bXTLa3f7lHqQYNxIJIVZueErWLx9nMMYQkDVT26vkzLWkAiM
	Tk9UC+LZoLi6wDtGbdqtiM5Bj6oicoAoriroXXL3eA+anXRWUpFY/aQq
X-Gm-Gg: AZFdTZePi7s8lPCJwQ08R3+vtmUxrwVcIUL0PESzv44OCPgTlyDmixCfm7/8JVmw4Mc
	AJqxRROWiph72Ov1NuuFOKkYBSXkqVa2DoG9Fj9LWF/qyp3iPCgSxWhHjwgppjPw+fhzeleDy8b
	7PznDUbM82a4SvxWxuTpjPRx9SGE4dAhjTgJhM7lPdZUp574YPUW3+SaTK2Yaf0Z6eM70nQtr6z
	LH3Y9sntxhX5oz+tS58WymznD/JVcxcU6eGtt0godDkoDSXkVFr7kIdeJdaB4AKMoxPShWrOkQE
	5fTQsRcrh9CXsSYPzFubRVfC3LZaGNzAgQtU3cms5hcHgXyhXamFAP2x8jaYf82gNlZkEN+3IN4
	Lb0MKu7aLNSrw1F58Gt1kONBueMjBd9npTb/6ef0cmpI5+fYrJ3RdcTKa/qDiIGzYUuN81LYe8G
	OUx/ndyqXYoKz3BpInpIqb/aZE1JkykEOhI+8rWHdPXiXHqKQRnmSkvgCGEzQlFSX5o6sGrlPzM
	Jr/GxSFDYNQRjNri8bQoZBYuuPMceia+0O9uxQYy2+vqsEaS1jueE2FRzN5AqEOMC2z0luCgh5h
	IFPH1Ae+uWav6SJJwFGzsbFvJgQhL+Xk8kDaHKZ0CTSELaqtxnaK4QnvUGco3g==
X-Received: by 2002:a17:90b:1a8b:b0:3b9:bf5e:470 with SMTP id 98e67ed59e1d1-3bbbb48d10fmr7318212a91.27.1798112489946;
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm10151791a91.2.2026.12.24.03.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Subject: [PATCH] pinctrl: aspeed: g5: Fix device node leak in
 aspeed_g5_acquire_regmap()
From: Alex Guo <alexguo1023@gmail.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Linus Walleij <linusw@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-aspeed@lists.ozlabs.org, openbmc@lists.ozlabs.org,
 linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:41:24 +0000
Message-ID: <179811248406.3895808.14618665885184965502@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

In the ASPEED_IP_LPC branch of aspeed_g5_acquire_regmap(), np is obtained
with of_parse_phandle(), which takes a reference on the node. When the
parent of np is not compatible with "aspeed,ast2500-lpc-v2", the function
returns -ENODEV without dropping that reference. The of_node_put() further
down is only reached when the check passes.

This happens when the device tree places the LPC host controller node
under a parent that is not an AST2500 LPC v2 node, for example an old or
wrong device tree. Every attempt to acquire the LPC regmap then leaks one
node reference.

Drop the reference before returning on the mismatch, as the GFX branch of
the same function already does for its node.

Fixes: eaffd32bea0c ("pinctrl: aspeed-g5: Adapt to new LPC device tree layout")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
      353353309b0f pinctrl: single: fix refcount leak in pcs_add_gpio_func()  (of_node_put() added on an early-return path after of_parse_phandle())
      e825c79ef914 pinctrl: renesas: rzt2h: Fix device node leak in rzt2h_gpio_register()  (same missing of_node_put() after a phandle lookup)
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
index b0cba0f3e17e..9fe328c2e121 100644
--- a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
+++ b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
@@ -2652,8 +2652,10 @@ static struct regmap *aspeed_g5_acquire_regmap(struct aspeed_pinmux_data *ctx,
 		np = of_parse_phandle(ctx->dev->of_node,
 					"aspeed,external-nodes", 1);
 		if (np) {
-			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2"))
+			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2")) {
+				of_node_put(np);
 				return ERR_PTR(-ENODEV);
+			}
 
 			map = syscon_node_to_regmap(np->parent);
 			of_node_put(np);
-- 
2.43.0

