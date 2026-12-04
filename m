Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377960;
	b=SNIntea87GB1LYNybuw30egvhGeOrezCQguIGgxrj0mrcRMh7bPAXBH5f/QVNVwfcnv5
	 9E2FERWoorzRHoljK9EAwu1bk1DsvANFIlfWZN2UZcVZnbOcBw9djCnrPoVRJV85LEpzN
	 iWMRM96l+u0wpKU92jarJ64BCHPeKa9RRssearjPQQkUfW/O4rscN137w6pLsuQx80Hqi
	 x62sTlHRlP2GKHni3M4bhSiv42bNGAStH3HfON1j1A0QsD8QJnQs0AUsIK4ksyZ2x6asP
	 3+68LUhMOwprprEYSjlmLTvxhskqdYGAPcty9/nG4fgio1dSNUcnby+Hy+SDIbXF20g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=TQv+Vpnb6180RySOMr5oQQb4UWLH9emnpD4XnUl56kE=;
	b=Pgt4pXuRpD+I+T7yGroWhyVOSQR5K33R2xjK50e4e9y2t4SxsrHae8SUPiqQ+eqLcaMu
	 wDAgAcqo1OxPS9WhAkor13o/J2DumQrF+lpliCctwzEow0jxdU6PGrI8WFlRvQFpuySZY
	 OWv6sz/fl+Qsl13CqAPkXz1ioPDqaaAmzMDBaUoRjyEAZA+GOb9JIzud8l+GwZ1GGOIp8
	 /pn80QJKVlnguSPCPgeEOdzCZv7H8gSxiY/7XR078aUVaImPAofarZ8yG+EXLyRDZ1IGK
	 DFX3BSjxrxzvl+ZT96OHGm9w/ACrMLp1Gt7N2eFhVBF3vz+yVWyhkHkRDoBU95v5B0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOmaXFtC;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C78606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C78606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOmaXFtC
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6d68de53053so393429eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377959; x=1796982759; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TQv+Vpnb6180RySOMr5oQQb4UWLH9emnpD4XnUl56kE=;
        b=UOmaXFtCM4Lb9WotL6rh0U81RtQWlweQnANGwX7xOMyKJ2WBOZ92tY4xraD7wP+git
         ajv33OmuvAxyOTi5Md7GHby2JaIL70q1kJbjhocJJYX68AmnervMQUNsNftA3+aQCAJB
         BEfmBgSXuA7elp2EZRqlcEpyTTDUYpTnzTghHRauabvtdVN7d+fGKeCXCWOnfHv/V8Qm
         r6ZzCNkGxq38NenPk0ILr80d5f98ZVVlWXUeSidkqD/Dlw9MKLcsY7MER6sqmKTu1Q3j
         CJX3Y3DsiZJ9VksIaFH8sKfwLodhzNLQlF7rD9ZtoQJwk7+LmM2+5Ee+fFU1l8oQfEgp
         7ZBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377959; x=1796982759;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TQv+Vpnb6180RySOMr5oQQb4UWLH9emnpD4XnUl56kE=;
        b=UzaXQSDW4RXW62tiw1T7J0gvf0sDbXe0eQ4/6xkVOTp7magkcKEaZi9n9fJo/GzwT5
         tYJ+XRmINfC/EWNvokauPvBQcHg2OuqINwurItYas4VJX3lnIzYajDLoFfD69c6BnzlS
         5AZDl+DBcquDGW55OVhstd5fGX5432HWvLdMsnBCUPBCXcOR7fvE+vWm/NRytxm2LBNO
         AsnQQC9t2pAFtyoIUWefb41uCNJOXcnLocJ5fJd9e/MREJtCwh4XHA37ZrQFaWuBGbKU
         8DzSUxprSarRoFMrh7ji4zXx+DdZa7oVY1e9LoOUEKjKl4dN+OWxlsm9rho4DwfqqvOa
         VnvQ==
X-Gm-Message-State: APuU4Z8nKC7C/WaRnbMjprkeBH5JTLcAIhJsMfA++eQA2LsllJubRQTJ
	iyzK9IwymD/vucZu+oa+3WAr4c4AZCqF98jvPQYK3VMmkjS1HWlm1Ezs
X-Gm-Gg: AZFdTZdp6dCYOP08eZLZWuPFnOwbd3cY8NveCBGiiCoH9r0PLH2rmEbJrkusHzKfrkQ
	1/c6McMJe91a2nLmsjvwAY1IqZbGqFMki5ykB63qziOOLOVO0AgfULFSi6+F4/KHhsnI8p4hd6Y
	Okkbc5gBG3KC5If46wKeONQnfo60umOWEzG4RnzKZMNQ+ZJ6PTeoHEO4msxXQqq9yUhLncS2WYb
	xEiTgMPWMBV3Kvmh+zyDISWwmBdSuBgCXYzV14LYA2Tq3Cvn/6PYgQySMYsCyovNKmldaW/I3pL
	08Kg3vi810pKm1r0jRcRkX08BlI5H0YiahGkiGgXzg1uzJLnGuKf9KhzVc28FMpyWGhSctnZI6D
	AMj0d9cC9cYLDqwevrgSabvcPP1+c48y6SqVS1Nvcc32cFYViwg7D8xlj2CrgTyHnrCXjNrgMMG
	kSUBbtSDuHJegLUrG9jU+IC7iaYOmG4JkTfBNu5KeXbupcnx1Eryf7lV55/ajI+On3welIsv07J
	0zXVBQaLlaHJQ0pNBVCxuVnDPj2AVs6ORaWyGVKwfgmP9XuPbiKWInfffgJZ1+Ad9epotl8yBho
	pN6ZPgf2KAGqdRk6FP72/42ZXnk3Xg6xnkHIVXhIpuFNPCVEcnsYjL0+Zw4by8PQGSw8UhUO29K
	4sBC/cSZi4yLd1qg90xSQ2F9M5KZmcK+5mM2b+hglkYlG72/cuj3bkidBE/NYUZguMlbue4NzzU
	v+ZEqxqxyZQ/1LmRiMcz6gMnFuhBUQSdLOIsA2V7+qw4ac0QtAtdapy/FJvs1B9lhWAa5w3rKuG
	M8NJg==
X-Received: by 2002:a05:6820:c752:b0:71b:50a:711e with SMTP id 006d021491bc7-71bf209fd43mr898964eaf.44.1796377959135;
        Fri, 04 Dec 2026 01:52:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e67dbsm1724462a34.7.2026.12.04.01.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:52:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:52:30 -0700
Subject: [PATCH v2] serial: 8250: check DMA channel configuration errors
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
Message-Id: <20261204-submit-serial-8250-dma-config-errors-v1-v2-1-fbfbd59a41bc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQTY6EIBCFr2JYD/LT0e5x1feYuEAskWkFp0Bjp
 +PdB9pk9pPA4lUVr77HiwRAC4E0xYsgbDZY75KQHwXRo3IGqO2TJpLLWnApaFi72Uaan6mJ3mT
 FaT8rqr0brKGA6DHQTdC+utT1hQ9cf/YkuS0Ig93fm77aUyerb9Ax2+eJTgWgHSqnx1yK8cnSp
 Q72mNujDdHj8026iWzzf6h0BNW8vla3ay9gkHczKzuV2s+kPU4qhJ81fUM8UU+qiABNMca4hIY
 xY2P5AHQwlR4NW9aOBT2zybp1Z2cjzzCDYB5jDlEmWfyFaY/jF26OBDl4AQAA
X-Change-ID: 20261021-submit-serial-8250-dma-config-errors-v1-d536630f0c9d
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-config-errors-v1-v1-1-c067587d1ef2@gmail.com
---
 drivers/tty/serial/8250/8250_dma.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..d6cda9a121c2 100644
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
@@ -282,7 +284,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	dmaengine_slave_config(dma->txchan, &dma->txconf);
+	ret = dmaengine_slave_config(dma->txchan, &dma->txconf);
+	if (ret)
+		goto err;
 
 	rx_dev = dmaengine_get_dma_device(dma->rxchan);
 	tx_dev = dmaengine_get_dma_device(dma->txchan);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261021-submit-serial-8250-dma-config-errors-v1-d536630f0c9d

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

