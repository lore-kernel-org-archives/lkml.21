Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391749;
	b=JeFSyRD1uuSa0RAXHsMlteLCVbRWtkdObrUY+7ojUejI/4RS0PkWXZ2hy/ixCyThYa3o
	 9QVUcbf/8LgPZs1auDOb0uNsVjSa7XfzWE8pfor5hw3+sB0ceuEQyjGVctp2gfzzsKnNT
	 NlFKAKHk0K2yA+vkt/COaAbdRRHZatLxbNsn8TcvFsMxllwfbz1KEL3SnXjWf5hZNsU2U
	 3ewVSZQyT0dNWhlTNAqbNFEOzt6tdiBHhQUMfGCNmrOfhHEDug0UmqdhmMlOtS9UqhlEr
	 qkOWQ/UWYhpPCPHwBAE3uzSK8+y483+gcef4knW01d3tYCsL1zUXxjA3sUz/E5iRuVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
	b=oPKv6En1N85fSUyQg4v0xe0WxLHalHWlCYLBWq3A0MhG7gF6NPZPdfhGRRiJIwJBhKVH
	 NX+ePs0RCiFZ9IyUQS5RKeW8z96J/3PntuMSyVTMhAyZ9aYNvQROy1wNMX176sDwkZeZb
	 JTj0ALsCbHur3Ku6AkjMlXwJpNgb4eUbJgwYshdLYvW77lj0TZ0eLGOtQr4Xf7qWztSsg
	 R46pTKPkM66gww4HtCegDXE5HJDhayXAzoqsnPyHWcjXR1paxlA4XT+6L4S+vHwHRTKNu
	 g5bJpmK2/Ny/aYn/CMavLuo8yswtRlRAsP/Qg/EmJjaKWDRq0LVAvtHJwxohss8kWaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edLVVV4D;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE0F606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE0F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edLVVV4D
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86579a5c818so998582a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391748; x=1797996548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=edLVVV4DSw/uiqBsT/iQhzuOewNUmgwh3tvqAY7CwxNIkbYhgAAG3kvukeTVgyp6SA
         AHGVX+gh1jTbs7VfKnFcdZUv9kqP4wXHT8EMIOUTabgPIwPpGMrJP6fEZhsOnPW+p1lR
         RN3c0uPUmEwY1EVvauY3WbaxPeIz3sDL8vDNxDPWsyY1yTEDZnmbbF8fkGYpBUt/s0q5
         hlwm84Bvgf2QZitYpOWJxlVfvAqNLm5+Ls8WtQ08MAhnHKIEAoPuVhY9laOY16X2c9pW
         2sTqzFJWHWNKMvynA0K0wS1cXw0z8VPoamIc/qfPztjbj8JEj7YwXlAJwINTJhwuUxZ4
         TNUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391748; x=1797996548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=NIqchoWP1z9XnlRTDjETlo9WTSvpZ+l+LfINccoav0VycW0yKip3kgSZtDLW0sl3re
         aXDdxTXrzRfmrXX6ewF9HJmlJOzwHP/FJJnLTLjU0J9c1wTsFLQyZg/b4yczUlGEHVcc
         wTDFFgLQzc6/4ZSsdlMSTlAmTEhf6GTcqADR42u+SRW1ODhR+dJpdeljPPm+xJZd1V96
         AcorpbEfnYES4+9D8I0kzTwyBT7F0LBs+XA+75233BfXMw5fR/p0fggJDK2OkQy4qwuc
         A6AMlHNK7g6EcsUoUzCDjBoYrV67i+ApeyJoGNm2I+kTMU+verySwJX3ax8WK+1C/E6d
         vvpw==
X-Forwarded-Encrypted: i=1; AL+hErH1fO9CI25d2eiauiIbi0PVnBN05I+RiibzOolA578XjKEnoN4AIbfqw9IwxWHN3OEtRyw3GhfUu8uwx78=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0t5YJdaOxrz5jRA1DvSFH6gCn+xiqrWJW3dM5CklK/8fMslOQ
	9TTS+dhSqwGwAID9eJggpKLmlevQiCgq+BpGFiCSyUTdXKYynQBtP4dk
X-Gm-Gg: AZFdTZdOLRSwPtnHXjyg2Eznib2gHYTdL0kke+ZuTVkhXE/r2GP0VcTFEfROioJeKiV
	zNliYlapiKOiZHB2S/7w3YAW1XUFcGwxDzgc4K7RUQXJCncs3EvXonohly7I9ZBIQMvpCzBAiaD
	gtAqRuNmU0I1gGF622CyYpjLl99qa9EN6a9oSI8I9MgPldhZXn2sM/dokcQ4XTNz5IvHYkypbZz
	8Ymr9A6nU/ntptv8aggLOtk9UidXkPT+/N7iGn03EofgqpelXvyHksv6cDjoVXJIhaZ4wl+IXhN
	mFzDl7bumhHiI0t8kZip1HxetgypiLPgJrlj6NyCIX1aA1nbqye4Qv0qOkCjtvd+gQQ1Rmo+nUc
	xxsu31pwD3Bv32xh8rZf9tgMZvLrXp7tUr+hrWODVKXDuovOZp9A/QUUwSYsqFuqvrFVanewdY1
	Y+esDMCZfReI1BggpVHt1UFd/4Nd1WGxcOGStfAV+4Iust9XuCPXOIzTpnj7slGkvoDaGdM3I/a
	VRxRoggxcv+Chzq6faaagIwt0SV1tLDhZRsGMz004euFEBG79eDMwkJ6HPcquUoCGOBxvf4ye8R
	G0P7HwHIHfgjQfe/zGWAOzq4jDqbUoTRjL2AGAIVt8wv/1gM+ioMZjunWksPP+UiIXV/ay/cCZY
	UP0snACV/Wt0bYOFmI/IwTTLd1JSW9lQTc7djke/f8mxktWxpaAscUx3k+A7YuzjuIgCyFzCybw
	G0AKcLu7HDKDgPCwq1D95cvS9VHffqwUXbCGBPSigI1tLo1XMRq0vjT6+hNDAVETWuUxfQ6XcK8
	Ss=
X-Received: by 2002:a05:6830:2b0a:b0:862:b4c2:d179 with SMTP id 46e09a7af769-8661ccd8387mr752184a34.30.1797391747975;
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:58 -0700
Subject: [PATCH v14 01/13] serial: 8250: stop at the first unused RX
 trigger entry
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-1-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Writing 4 or more to rx_trig_bytes on an Airoha AN7581 HSUART
succeeds, but reading the value back returns -EOPNOTSUPP.

The HSUART table defines only the 1-byte and 4-byte thresholds. The
search skips over the two trailing zero entries and falls back to
UART_FCR_R_TRIG_11. The getter rejects this encoding because its
table entry is zero.

Stop the search at the first zero entry so requests for 4 bytes or
more select UART_FCR_R_TRIG_01, the 4-byte trigger.

Fixes: 92a8133c44de ("serial: 8250: Add Airoha SoC UART and HSUART support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..0d7ffdedf339 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,7 +2993,8 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (!conf_type->rxtrig_bytes[i] ||
+		    bytes < conf_type->rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}

-- 
2.53.0

