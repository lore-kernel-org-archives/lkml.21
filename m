Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112346;
	b=FZtFwVJVnmYb+MPdVmI5LrKSaHI86v9z0Ng0J8HyD/g55urMMH7AOLY7tXt9oBypa7Cd
	 g0XcxMP9FyMUl0hWPhYdk7tFKfZP/EBACBe9vefc+gIPQHo+vCbbMLNy80JBsQpYzAkQh
	 xsYU3H2MfzwTfuIXhlRanUbl70b40QEzCJM1OvT/vke3GcuO7wk30mtfpEZr0tmPKjB2i
	 8tH1n7yvLi2tzTLyA1DCwf9rOrM8wmjQvJ62c/LKhq94cczHQufY/CrubgCus/fIyg1W5
	 QXQthn9qo/p+cLzTBmUhQ4BvPzW8EUAz6c4b/grAfHqf9Sm6ZtydUUdfpP0kVpgA5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=MFtve3th1bLdMzWhMualJPSTAJatOMlkGFx34iEDwOc=;
	b=W2692s+od6th42M0WkyiT5VTRfIueX7M8Oh3v3ICHBMiULr3xqBxBLJv+s8wLQLrr0UF
	 4S2lQYYKmoEYjmiqPHAnWLMRNR9YjUVkHXGhhQeICTq9drVgLnUYO61315e+iLFKuz+Yg
	 CTDwaDh2lhwZLoCYoJEFA4C6v3RAH+bwCIsESqcn9Ve3r1+bReQVa9EXmmhZKTRpTeO6d
	 jX8NTu/T3tNy8k2kzi8k1QISolkHRGacD7S3/ljIdJeK5lEVYUaJZxO1xjCCkiMNAR3SM
	 aqv1yWKWmTUJ3bxY/oeFxQM1X1s8zFzE+Hsrn92ucvQDGRH35ahDKpRBbv7h0q6Y9kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3cF1xCX;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB60A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB60A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3cF1xCX
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f29820c39fso123753b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112345; x=1798717145; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFtve3th1bLdMzWhMualJPSTAJatOMlkGFx34iEDwOc=;
        b=A3cF1xCXVVuFDPMzrMJrY8VNAbK7dZZ5N3wXTq5VRsgn1f/eDDpkBlbi8gNweyKe6u
         zL3T3/9os9GHggMSwbyLIs812uzVSYP/pN3efWqveMn9vdOvhJu+KTYt2UVsKsiSQmqq
         M8SibM8sfwBrPqGXdlpAVihxovd57015bACYtW6PUXvCogl2kqn2C+Hh+UB07xH9AMkZ
         M4PCHCG6i9GaxtdVM+1IdCABEF9heWUBxcLXbXEo7h82r9/oysWzuxdmCR1HeYGKhFkD
         PLkRjPYOCuzhVk9TMG/UJWn3R7a7Y34MMIgKf+1Bt30HiFG9t0BYa4ieaCKjEkrwE/Ri
         WEjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112345; x=1798717145;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFtve3th1bLdMzWhMualJPSTAJatOMlkGFx34iEDwOc=;
        b=UotF0//LaBVkUmgQ4lr/o5+PKHZ42I6jeeD83KlQzlfCdjKZBOVm3+AFCLeqQP7mcb
         FqkSYc16ER+Gtpz+lbuN2JIF4ru+VvPWkctULPA/lOkb77xU8KC+KFGXOeQrfgah1FOa
         lx5haP4yQPqiURkFUD/3E9CzwTsXofA+uRojHsgt0od0XWqEYpctytdv0vC68InJy/A0
         ySP8JWzu9xLPHMeoM0wXUUfhC68ix7zjdf71o/eMhR4iP/m5QHy1hDdlgRXEa4t1XAqE
         jPvERQvRCYSQDEWjgBZeZbVy470Zhmvw34tG8Bq/WuQkOa1GJgpmJ3BV7onxgeKkGHjA
         BvTg==
X-Forwarded-Encrypted: i=1; AL+hErHlgqTbOFxz2CqhYVOqEOqBb0umM+Ke6SnC4teMU9aQCf4nOHkUBjepPXlWRDZq/j4nBe6WffVp5cTb6MA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH292uDYhLeKqmIkJ2/N3mu9qSEBD35FVwx8POJC7oSLkMuWEPn
	M3PBSfxxbupPEODxptvxCLFvdeN2WKoL+GLwNWot/M1brwnyZsgPd67b
X-Gm-Gg: AZFdTZccd9DlaF492/V0tE+1hgDFfsRg/ZOp9spyXCOS4i5JcyUdrWzbpNUPPUsb9rx
	2sf/L0cfjIueXamjktdQLwjQclEF/phB3ZW9n5wyQ2Ff7227ZmjgQaqTTZVGXxebE7Bx3IuvrZ+
	qtmZb02d4uMY1LpUUe1Q+ji9AuuQZrXv0VXGF4exQFND4FLp+LkzM3ECUghC8m54vDYrQa1klaV
	kbZZmU++SgTdTchKyhK90IiWL7CyhNWqheHE25H+qec3KbQic/cMM7+xwZcXBoCZGixy3ozAfsI
	4Zn1NRDb86untmEnPfSPFbFIW+NKVG/sYU8RRQPgVOFAT9CukxPTsinUrePCw7C/eFRUxGxtGt4
	vvAhzpKwYTmUdmEy7z04YSjYjB4TKAtwZGEf0GjMCxdzab0z008IDryqUei1WZCnEFVOvnJiOpK
	1V41xaJcxfWF5m0m8r1S7t9BdSl5WpBSvVPJsruE78n5Az0EnJoXy+M655CpaTSFL3bcsM9Y1gw
	vWj/+EzUtYdDfdIgZDEvg6VcnMNT3iwGVuz7+CQsm2BAViywB2rf7bpPqEFBnzBt8s3DBpijWbh
	WlesfKGogvh8HJMjKrW0cg7p6pmKrilC63iu+Cj5FkYwzaa2/ZNee2JjYoZ6Kg==
X-Received: by 2002:a05:6a00:4396:b0:8e0:3da7:811c with SMTP id d2e1a72fcca58-8f274c64e8fmr7366444b3a.11.1798112345127;
        Thu, 24 Dec 2026 03:39:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm13015994b3a.30.2026.12.24.03.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:39:04 -0800 (PST)
Subject: [PATCH] i2c: stm32f4: stop the transfer on timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>, Andi Shyti <andi.shyti@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-i2c@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:39:00 +0000
Message-ID: <179811234022.3894394.12417291015487664109@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

When wait_for_completion_timeout() in stm32f4_i2c_xfer_msg() expires,
the driver only returns -ETIMEDOUT. The event and error interrupts
enabled for the message stay enabled and no STOP condition is generated,
so the controller is left in the middle of the transfer.

This happens when a slave stretches SCL longer than the adapter timeout
or otherwise stops responding; the I2C v1 block has no hardware timeout
of its own. The next transfer then fails in stm32f4_i2c_wait_free_bus()
while the bus stays busy, and a late event interrupt can still act on
the message of the transfer that already returned, reading into or
writing from its buffer.

On timeout, disable the interrupts and request a STOP, as the interrupt
handler does when it terminates a transfer
(stm32f4_i2c_terminate_xfer()).

Fixes: 62817fc8d282 ("i2c: stm32f4: add driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc i2c: ocores: generate stop condition after timeout in polling mode
      (timeout path returned without generating STOP)
    - rk3x driver, drivers/i2c/busses/i2c-rk3x.c:1109-1119: on timeout it
      clears the interrupt enable register and forces a STOP; same handling
      as this patch.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-stm32f4.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-stm32f4.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-stm32f4.c b/drivers/i2c/busses/i2c-stm32f4.c
index 48c95e09e86e..5a9bdecf97b9 100644
--- a/drivers/i2c/busses/i2c-stm32f4.c
+++ b/drivers/i2c/busses/i2c-stm32f4.c
@@ -706,8 +706,12 @@ static int stm32f4_i2c_xfer_msg(struct stm32f4_i2c_dev *i2c_dev,
 						i2c_dev->adap.timeout);
 	ret = f4_msg->result;
 
-	if (!time_left)
+	if (!time_left) {
+		/* Stop the interrupt-driven transfer and release the bus */
+		stm32f4_i2c_disable_irq(i2c_dev);
+		stm32f4_i2c_set_bits(reg, STM32F4_I2C_CR1_STOP);
 		ret = -ETIMEDOUT;
+	}
 
 	return ret;
 }
-- 
2.43.0

