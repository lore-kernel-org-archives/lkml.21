Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388017;
	b=2gDnoAckstQlYFuhkvg38X9ZY4jwCDPFUFfidSo+jV0rxaOFJXpdSEE3OVDZY1sKNwjq
	 sRgA7jpaG3mWV87XAqI1TQZgZHl2xPdptm9M2nNUvJYHYQZ+wpwCuU6rs9w/a02XarlZM
	 pgbCKyh+xqE4IwB2iZ/MhP+noxiLN53U4hdm1+UAqq5VNOf8xOO3Mzje8qZOV8czGB0k6
	 qCkA4LdULiA0x4Ty7jzch8zKcHY7L4s6QeLxPFWiW5xONkKOfyUTu72YiiFfa/3h9CPhW
	 wFpI7NSd5DqGONuAoaEnghpjJo8hpUmp72roTdhI4y2RLlSd/H2TTEW6pDVH+I1+w5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2xzmGvzfck8vAVawO/l7V5mNieVMeowA0EKb1SgFVcU=;
	b=mtcof+eVHpYOJbYz3/aCWRrry/2kJljBpyv2tv8aGhu6RAZ2NIe6Wx7ry7uKvJecJnmM
	 aRmwaDYwh5SnmYJimDd8hTlq2oDXrRYfPBGXXRQIJgf9nHp7oRWkRvG1gdZBq4eJF7upE
	 +YB0zRGApKhMj15bd9Zj/kpUi7dB+EY1VG2h1aZ80vmos3sVvlnB9eMJyLMsbljroZ15U
	 rMkHETS2DtOWlSRt80Z6RBq3X6hAALb3T+6iS6NznZmUnICXQeakg99cuaRWLQ1V/G1qc
	 c9E0YJDX8kctA+Eh80LmUQ2kGT6auk1Yv2vUJLSH+kNHs1buuFIgeZa3TKhjAxNMjOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WsoOycM;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D070B606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D070B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WsoOycM
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-702fd86d674so1094097eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388016; x=1797992816; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2xzmGvzfck8vAVawO/l7V5mNieVMeowA0EKb1SgFVcU=;
        b=0WsoOycM8qdAiWHo853iSchJp6yLUqPwf7ZGCC7CWpabVXA+nVu78cudtY89XwkBfX
         jjTUCIkArHdHBVmgd9H6+S8b/fgh6sFLA8G3r/rk6/SCDv2Oog6XErsx3pH004dPkpA5
         7/HMzEwa51pjmQJeZa1mpeZhNCYQLyp9vB9OZ7Z/v1uoSPYcD9ZoA5nHDAoJHRxAjUgI
         zfajwDygpgvOeTwM0gQFEut7AmNtrkfNgJRfg4AaVmKoZZZCoLT7JOl245gBI30CrQA1
         Yr/TOgKPS0O8KBogliJMEwKcU+I5mAwxFg1E5M4cqLee71Dp4mkVbv9QVnNxiR0HPhQU
         56Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388016; x=1797992816;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xzmGvzfck8vAVawO/l7V5mNieVMeowA0EKb1SgFVcU=;
        b=MbAuq66NDTlimdaulcTt/33DSJYvidabWYJ2vcBNjrE/rt9fcAu/LMpeUAzWIwxGNL
         dfWUMhJB2IU1ifkw9eKQyTq1WfKfsUxEX00unxasKTxLNtsCg9pAMDzMdZxt8OvQH0tD
         Ej0aycWsTcj0F/25qgfzNF7V91WODLFkti0i2X39vEDZHI0kxEW17eDjr8h/wH+UvEUb
         ShyACoizbdDbgzlqbncxIe6R0Cz+ihTJxwB1zREKIlA/ha55gFWfbxiaggsg9fNH2VPV
         LUEdgKqUn3gvdXvEPElp4ttEyzoRhEAt8g0nsV/fUlUYQHQP/ejs4wDAWwhJWTYB16YA
         wpqA==
X-Forwarded-Encrypted: i=1; AL+hErHkwODlsx2yTuqO/wu9Vl1XL9YcFanb5+YC2UrKYFUsfbtpTHaJ8CXNsBnh82LdTyNnD+oXz1TRbfjTsfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBZW55/02bllf6nISJDMW22FbmLY3la1Ec+BpPMa33gs/OM7I0
	HUUlRW6rqybDq3P8N5BP2Ii8HZCHTPACoo7Nug1hz602GUpKg5Gp/Lny
X-Gm-Gg: AZFdTZeMVYSaB85ecIsZ+TaYIMPRBuigy9EL0azPhZ9CVSFWdB047UWCcOSA8YIpN6Z
	iW7x9KYdpjhTjtIWTD3tkJ/nZqo9TIx/zCAJsBwE+u7DgXTdAgFSiUuBbksew3J0vMWo0BL6/P0
	IxU8p+rQq/icH0bkSicbf21vcYgiaR46ISx6hFgkwQR35QRbhIze2brqlsH8g2XRK5CZYwI9+5D
	/YFjvwbZNTPMfyO9WF4TIOXL/HRI5E5XsmON3FPnSKDevLMxwPkwVel9RTqIqK3ttQaedY2CqQG
	QftBlsCKr3H2xZCX/THAhtYoYZsqf3I5SguY88a3QICXqViBDgYk9HNmNS1+C9CwwhEozRU9uFw
	9t/HMFarV/eOklLtn45PfANoWVpndHz5rO2vzQZmkJK1dDhm/2L2oWLb0l3W1X5oJRN7Vh1kYJP
	t/ijdTgc8ccwAQqT5HKPKxmUFeKMao6o3zMv6cq9dnh/uDuTkFCS2rwcs0BGIj5NuNpifmAaVBl
	3tZD++OYgSuoq517VCmmWCMXtGsRMLDzJcJzkLet+yGvUs71lpwptQMXxDTD2/nfK8gYGkAEhY9
	qOr66vbFe2PxpZJNCiI7+8md5+cLHIiOFNUUcv7w3pZ1Ude/v5mYhOJXZzotB187z2C3v6A68kG
	8Kospu+qzTHO2eFAV4EHUSZkzXNNoWnw7rYbUjwQLzid7jcM6d1Ee8RCb9X+EUK1NsxVSVVqDeW
	ZuhQU7xy8QpDA2Ef90g/xvaTuthM3moLX+XWfXNiR3hTYdU74mfYW5DvFbumjRFhmyQb4gMdetN
	3A=
X-Received: by 2002:a05:6820:8183:b0:71e:ae57:8d23 with SMTP id 006d021491bc7-71fedf8d448mr592039eaf.24.1797388015885;
        Tue, 15 Dec 2026 18:26:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:45 -0700
Subject: [PATCH v2 08/16] serial: 8250: check DMA channel configuration
 errors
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-8-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

serial8250_request_dma() checks channel capabilities but ignores the
result of configuring either channel. Those checks do not establish
that the provider accepted the requested slave configuration. If it
rejects the configuration, startup still selects DMA and later attempts
transfers on a channel that was not configured successfully.

Return the configuration error after releasing the channels acquired so
far. Both the common and OMAP startup paths already fall back to PIO when
requesting DMA fails. Check configuration before allocating the receive
buffer or mapping the transmit buffer, using the existing unwind paths.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index a0d4dfd19aaf..ac2b430320e5 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -262,7 +262,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto release_rx;
 	}
 
-	dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	ret = dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	if (ret)
+		goto release_rx;
 
 	/* Get a channel for TX */
 	dma->txchan = dma_request_slave_channel_compat(mask,
@@ -283,7 +285,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	dmaengine_slave_config(dma->txchan, &dma->txconf);
+	ret = dmaengine_slave_config(dma->txchan, &dma->txconf);
+	if (ret)
+		goto err;
 
 	rx_dev = dmaengine_get_dma_device(dma->rxchan);
 	tx_dev = dmaengine_get_dma_device(dma->txchan);

-- 
2.53.0

