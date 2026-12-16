Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388011;
	b=VciYPMyRBi4ad/dId98fEAThTxd4MNm7SLO4V7oelRJZxshAj/GhVruRESQEt85E2Gz0
	 ZkxETxFN8etlKziyqNt25hhplOb/kCawJlLVqbL31wTqO4pnIB28DTkOycS4htA29PQTN
	 B2TSJ3PUIhmYk3+AR3jRsdLCN+Ui2Y7mLCHbacz0xCCqvCA0jtMBXWHmzvxj3PcCeKktN
	 okmVK4wAtaDq3d2P7DGI589T80h7T15wQoWJAoi633jjtewcMyLVhRXkO0t26W+bOwxfO
	 kduu1ktui4n+DTZ4pVPJTRmUmTP/ZeALcTMq1cwwZMfB1V7LkcArRXzA9ionc935QnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0BUCM5GG3Uq0S0jAwSm08J9bnURjlfS83j2tLFOaUUY=;
	b=YhktM7MolUgoRnWAx/Dic45yVh2nv+Cj+p9VxzbL340Fcp+dLUrstZ8NdmM/iTcCu38W
	 mdVoiH5bdKcYkPWM3LVVEtQqym8dpE5NAhgiI7BbncGSb8pJuLuW5JG2AN7dHRt8+kW5T
	 dc87kf02JsyKVuZ519zTKB4zmULJZt6q7f8blx2Zqcal3eTPgvwJSt7ZkIRqsNIYsUm+f
	 napdC9Vgc0WVIw+A68XWWjzy9PTp71WviMnBiDw8L8ffuySlq+zm0fzmZbO3VdVrCdASN
	 QNR87S6h7tJPaAoQTtislxzoIb3JnQBTXxbLrFrsDYwXfXzkPtXRj4g+fr/wYTS+EwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JsQxkOfF;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC29606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC29606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JsQxkOfF
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-70059e4dab6so758793eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388010; x=1797992810; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0BUCM5GG3Uq0S0jAwSm08J9bnURjlfS83j2tLFOaUUY=;
        b=JsQxkOfFtXQezVlxJ6bct8JqouifZ/HUDCsDc7Ta4w2S4dX6naSYVgU7T1mT5cbcPi
         yQebg4CF2gbLPgIltPYgCHTYat3XRRm0kwqLXsHh69xb5mQgRzm/vsoVc2oucsaqMQJ0
         NeUYTAkG4z/gxZnJcH8IEJSgOD+3M4uLAwfDf9nC8pv5GkCdQcr88SlNqd5BJQ4WFCz9
         +T+ND2Mwa7aFO77ETuIGGnqJVIIpq5zyrVydz7YzqI2iXcecIzM6IQF5K1N5oxwhG2rS
         csAdDdWwODWclwGmqcO0z1oa5F5DeczvEh1AjSIZDNX89kRsOmeZbVBjdlFPZ57WaCG9
         41Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388010; x=1797992810;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0BUCM5GG3Uq0S0jAwSm08J9bnURjlfS83j2tLFOaUUY=;
        b=1YlclzFJh2pQMvMyZpQGLQg4tVZ8D4TMNrIOgDCyiX8PiZqA6V7H6H3lkt/oWEM5oc
         JPNh/m3YvgMoJyxOaKeJHwCbgLqa8DGpRUEmq4tFNJTHc5X0ZDwQwUrVwDrBzY4cIR3P
         6hqE6iSR0dP1hvX3DcUWS4w6EWxgRf3dUTumR+/UNKJdxawi0bQX2KiS4VWdbElX2YZa
         VxCPvuWj89Ee52CpYgzfKs2HDrEj+8kjCr/h16XdAzGiA6Q3IsWtW7r6sKHxZSg2Rhea
         /2swfEvi4JNoZREyPvqXbTZHM/k8sQLqAaDT/oFygEY8uf2gJllkf+A02sq4XnUS/SGu
         wR3g==
X-Forwarded-Encrypted: i=1; AL+hErFfYkqjfuXFhdAla6aPkZCvnH3RLVmIz2T4nLXplOQhrY9412bb0rEME20LGwDDtjVmjcPeDni9zHM5JEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwguv1fPoeP7tTOr8ZQTSAAT/tjVkwP/c7ihfDI2aixnOJb5Sa
	ANp33qroiOGDL8IHVDxtvn2u8s+bostIFr4PhDff2F/NH2R+4Fsoog48
X-Gm-Gg: AZFdTZfTRO1N7wgyngKOsE91+GCrtgS8lgqtwq/g3AQ6hh16zBV1OfSxejB4ZDnvEtn
	DE4FsKFutdDqZIlA7Iuk/BY41ZLuyR/H7C0oY0Da6Y3Dkl91M833WPuO09hDbUv95uKBBBJgtGw
	5BGNhupjPN9u34H6GCte12LEInnDcJV9oUJ7Uw/+HmQm8jAx/IN1T55D9F0UxLOW+fuP35w1kXN
	YGbL8vu64iQGwcgEgp6juC8l8kcPH7exitaCzh0rrtXRUT4tqn0ktccOGVuqKbBDTQ1loeTp+FE
	eHamDxO+fECoHdn2mhlA+oGQMUyASofS1rKJvkbBVRj7XCCtPUVW1rYcN0rqfMyv8rGRI+5GaDc
	InGrOIKC04zgGlWrZhSMcdyDjymQiUNjc+kDMAyDGcMCsu8N/r/ncbuGXpQDUas2p/E6ctEFEju
	WQXDBZ+5VyWNo4Fxyn0WOPLjnkYCxhjdImfP5r9pgRn9/QOZlIGMN14E9bur+Cv7eRFie643skp
	r7SSvWH8/wbOx4jHKX5PHmDuswK2/CNXv3WjEu49hsYifHulrEGEkI7qNSlf9q24vlepJ8UcLKg
	2i8Lke2V3iPhtxm2M6kEb3PgpjDmKudZ13NPylbh4fPht4Xnr0TLKdUbJb7+kRwy4SoXIsmBJr+
	LvtN38c0bzgxq3vLkfc03c99DYvxVq+lIY5UYoZQnJueq3nXPM/OwEoXj8Z3FKGuOn8FAwTl8cg
	pH3Hq2JTjBS4jnPUQS8PruQDW5lmW++aC4N93XppEMMRm9DOfMlUVcQ0/QY9n6U98/CkySKAhba
	VZl
X-Received: by 2002:a05:6820:1345:b0:71b:187f:21c3 with SMTP id 006d021491bc7-71f6abc2b87mr1218562eaf.42.1797388010431;
        Tue, 15 Dec 2026 18:26:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:39 -0700
Subject: [PATCH v2 02/16] serial: 8250: replace both divisor callbacks on
 registration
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-2-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

When a driver registers a UART over a matching slot, a baud rate
change can call the previous driver's divisor callbacks with the new
driver's private data.

__serial8250_register_8250_port() removes the old port directly with
uart_remove_one_port(), bypassing serial8250_unregister_port(). It
copies only non-NULL callbacks from the new port. A driver supplying
just a getter can therefore inherit an unrelated setter, or vice versa.

Copy each callback unconditionally so a missing operation selects the
generic implementation.

Fixes: 0238d2b4a4c7 ("serial: 8250: introduce get_divisor() and set_divisor() hook")
Cc: Jisheng Zhang <jszhang@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index a3bf906e4c4a..720906c65943 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -831,10 +831,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.get_mctrl = up->port.get_mctrl;
 	if (up->port.set_mctrl)
 		uart->port.set_mctrl = up->port.set_mctrl;
-	if (up->port.get_divisor)
-		uart->port.get_divisor = up->port.get_divisor;
-	if (up->port.set_divisor)
-		uart->port.set_divisor = up->port.set_divisor;
+	uart->port.get_divisor = up->port.get_divisor;
+	uart->port.set_divisor = up->port.set_divisor;
 	if (up->port.get_rxtrig)
 		uart->port.get_rxtrig = up->port.get_rxtrig;
 	if (up->port.set_rxtrig)

-- 
2.53.0

