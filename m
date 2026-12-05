Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452550;
	b=ZCc3VRcaccH9h7D381RykHf/ExCzPs/FKa7w63eH7TF4jK+S/MFwlV9kXo+trfrMADmI
	 +t3UBTR7LnKefzSnV+Ds9WmHxhb4ZJjY+usxG1jS9fUdSgYREVv0PbbuHjGbcc9R2Zkm4
	 QSPUOOKWR/gltS4GEZFVnrQ3K+Ys9d0Gu9jVW96A/Tf0mXA/sjb0pLXsEF+U6+h8het34
	 /Rxe8OBnJDwtncu+mVT0aKyfpvTD2JGmiCTWy2MHIVuteJ+LO4N4svLqAkRgSJwCy2wcm
	 As47B0umErGZOWZ9g+XFonVxxOdJHQadn4j/i+ZD3TK5g+jEv25asefMDAEtL3sIAsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lZUlYd7YyiD/wKS4w368ZIa5X+NqIyKMXH1K2QF1Hhg=;
	b=1P457Y6tpqwqVK6p7I7pfzcH6EM8ly3h9PtZpF1Yq5BM/csQwlkWM7uxDBA+5fe0xhK8
	 vsFtFy4LlbtWUbaV7WYsZDwxUX9V+xfLKBfcfKLnhlT1lOeQmDF+LAoAP68lhJfzYZM5k
	 9P21Mk7LuXvcQ5Po1zbHEhzoL5SXT4qxXH4A1G8B3Wand8Kz/3GjxeNF+yV87odB2n46M
	 AtqzyMGcBtSjna9sh0InfDQJS1kl8WxenPBfStPecwCLF5z32Jq/63xTXTU8fUBvztBTh
	 /cJ+cl9X1H5kZSkzHAEIUBdEUxhnREzFPH6ExIY+3RDMRG7EzFmLrNNr3bIRzS8iuVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDknOfx4;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B06606A338
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B06606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDknOfx4
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so2351657eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452549; x=1797057349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lZUlYd7YyiD/wKS4w368ZIa5X+NqIyKMXH1K2QF1Hhg=;
        b=IDknOfx4y9GiBFrMg/If0ODkCuMRyTifVD9oF/NDSOGoL9XqLkypFScwak4R0zm60d
         3cy4y01iShuYLR0MeBlLB+kXNPN+WeWai3l8thEKjDVyfPhTcKRqsizLjUraQl8SIgJB
         aq7+gX3lEtq2XqeuWP8HytIJmYCQxHffC3kAjmYRkQsW3IU4CVPj/HjRJYH7REJd09vk
         fN7e9GrAWqDk2gMe62c2yzoNfj9+CgL2AjEFnUyRk6QymzWzVJaGc03YL4hK0Hc/yH6Y
         dXtVgPSulJixiY8AWiZUEeFyXZ7oGkR5C+Bgl01DbpkL7ZEw1k5ULkuFs3oxOicqSd/R
         V79Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452549; x=1797057349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZUlYd7YyiD/wKS4w368ZIa5X+NqIyKMXH1K2QF1Hhg=;
        b=G6j2E6XAKZLxGdM3NjDkqu/CgyAh5OFqOg5xTikJeZCJyHvIEH8cUFqnmHB9ihW4av
         Fdfl7b0fh2Hr8FstTotMIHRjgpMxYufvGtQcaFPKygitB8sgX/SaYRvas6z7g1Fih2DM
         4gfXYVudioDHJDZSRE3woU6C5XHqakJTl17aCdxCAWkgC5DoNTo+9VUNX4QVJz47JG+r
         NuHgPLAanre9fFDcx0XcPKnnfE/cvzQ1KCZX9YFF2oe+8js6CrpZY1Y9ufXHjrb30dPM
         XouDQXoEjSbsDpAdHoe+vKfShR1PLPytbL8lrb1EQHRYwGCH+L3UgLq1PHIdqLF+s7sY
         D33Q==
X-Forwarded-Encrypted: i=1; AL+hErGeIDDV/V2TA0nAXObkhtqCFziyoMPMOJT7KhKq+DdhwlumI9Ldr7sXq8aPLT1xUIp3+k3cOmYQLLiVjOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhwZjWVZxsCvPmaQUx5MKskljYMojTWH+7pdzLMleaVq0DeEYd
	2sml39AdLSTJmVwTAuiYGcgZZmu5i6iGF9ydQTF9HI11NjyI0SwZOwnB
X-Gm-Gg: AZFdTZcd+0XlzhbzDCJo4pm2n65fLlMrU74VknuG1C5NnucCahM6AbjbtWa5IK79Xrt
	2zLxh5W4Rv4IO7MQaxDH7KHdReFSz7oiaHT3yRJ0aQyV91JoE38dHTkFhc8H1riQ4oVzx6OOBIO
	ccb8+RTWvcs+ftnrldNXranlLjIRBcuinxB3BTYrHUjNbFm4QH5oltF0aab/AHl4Ueg23//RkJA
	9QSTy2j5apcNFKeTmbupFixIrt1FzjXGgEdygIFxFmxm5ENth0mC0od7+EdfYMFOAnntN5wjhT0
	YKEljK73gRKeD9WoBpwSKr/YVrIysyqbdYRoXtvmbRdmZT87ZmIEf0Yw72gsFD4+gtFF1M0o/vr
	TZDnsaYIF64m8A//DAL3ZT5lIk0zbAtWemMV1G3EBfD+KRbp3pCWDoG8TGxtkdSHZRzufLpIu+c
	DlKOa7A4hA2Ej7kNBkmqfuY9ol1hRvoF7Sr8XLJjOkEcUlMHIP/EZlHtQB8H53Gv2bF6O2sFa02
	mR1rTcxIqM+pXsNLU6HHFFqOOhnRB2F/12XpaOACSS4f7oIKTiYgEletSK37ZXXpxL7qOjBFG12
	a2jkGsOo3r3eAH/V8Nxp+GHpaGzrlh086YuJ21Lw90e3HXHBc/BURcReuW5nfvBkYVE=
X-Received: by 2002:a05:7301:d196:b0:386:b526:251e with SMTP id 5a478bee46e88-387520ee565mr3869950eec.10.1796452548647;
        Fri, 04 Dec 2026 22:35:48 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:48 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 2/4] serial: men_z135_uart: do not release an unrequested memory region
Date: Fri,  4 Dec 2026 22:35:34 -0800
Message-Id: <20261205063536.2519566-3-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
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

men_z135_config_port() sets the port type and ignores the return value
of men_z135_request_port(). The port type is also set in probe. So the
port stays registered even when the memory request fails, for example
when mcb_request_mem() returns -EBUSY because the region is already
claimed.

serial core calls release_port for any port with a known type. After
a failed request uart->mem is still NULL, and men_z135_release_port()
passes it to mcb_release_mem(), which dereferences it. When ioremap()
fails instead, men_z135_request_port() releases the region itself but
leaves uart->mem set. A later release_port then releases the same
region a second time.

Set uart->mem only once the region is requested and mapped. In
men_z135_release_port(), release the region only if uart->mem is set,
and clear it afterwards.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 37f0679964fa ("tty: serial: men_z135_uart.c: use mcb memory region size instead of hardcoded one")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.

 drivers/tty/serial/men_z135_uart.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/men_z135_uart.c b/drivers/tty/serial/men_z135_uart.c
index 861b783cec3d..2eddac1da37e 100644
--- a/drivers/tty/serial/men_z135_uart.c
+++ b/drivers/tty/serial/men_z135_uart.c
@@ -726,7 +726,10 @@ static void men_z135_release_port(struct uart_port *port)
 	iounmap(port->membase);
 	port->membase = NULL;
 
-	mcb_release_mem(uart->mem);
+	if (uart->mem) {
+		mcb_release_mem(uart->mem);
+		uart->mem = NULL;
+	}
 }
 
 static int men_z135_request_port(struct uart_port *port)
@@ -740,13 +743,13 @@ static int men_z135_request_port(struct uart_port *port)
 		return PTR_ERR(mem);
 
 	port->mapbase = mem->start;
-	uart->mem = mem;
 
 	port->membase = ioremap(mem->start, resource_size(mem));
 	if (port->membase == NULL) {
 		mcb_release_mem(mem);
 		return -ENOMEM;
 	}
+	uart->mem = mem;
 
 	return 0;
 }
-- 
2.25.1

