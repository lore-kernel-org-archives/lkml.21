Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458861;
	b=CSupfUJDqJ/aWGIAE9JRvi/HqILNiT7/5kY5vm0KZzTx5TTUlw2Gt6CtzcmHvgHf5M/P
	 HFo9bkTIVHDce6e/R6INYqa69YIuy5eOD3QMhc7yH35+hgI7eOiUmhxTzn8N2GJFeZjOX
	 eH5/g7fRIDIjyY90OxZEKXaKxJiCp0HjWz+akkwOvG2R+4PhnEcB/GxzkqgJhB4cUzw9/
	 ctNeh/rpVQkYaYzQKlTlVnJ+UjifsR5MfG1JDGrp9dUmFTOndGZdxe7HP0U7phk+3THbP
	 zBY0T8YzFlg1h0q5H5MVSs72+em0vLBxyfv6UJc0ktSqRnU/yAa2hnTtl0wF+CPumlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CzG68Sb58SDh0GwpxiywuEtuGlg3lnnifkpY8obNSQI=;
	b=YiS+zCusZGCpybzTwqguK412KBE1zTVcLca5IhmnI7EAsFZj7lxHBO90BrU2KjQRKdVT
	 E/7sdyUgRAI+z9IIJFeVcfyjrnc5Y39iPFICUUgcvDfIDm78ogH5SW5Mg/GSuCsSn61TS
	 qIAK2zNFdGuTER7iWP0yL0AHqbJlf1brN7m48dtNzGQLAIZiYskrOLLdM+eibnOiC4JIF
	 eUGYZJ1i7DiD79mf3Ee8hpdAYOlweZwWSeAiYzdQOPZ+Gz9VZE34q6XA3bu751rM4bKi0
	 Fz2hnU8gnjh9asTKbGeVKugIr331ll9Fe2bMnUnVU2tBfina0p2kv8O7jZWh3AgQ2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJEsZ0Ld;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18B5606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJEsZ0Ld
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5adf7eacdso74078c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458860; x=1797063660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzG68Sb58SDh0GwpxiywuEtuGlg3lnnifkpY8obNSQI=;
        b=BJEsZ0LdyQnXgmJnUKkt0S2het5c0H9OeKooKUt93NEuKhXZgYOFZ8B5DCv134LjgQ
         RvduRpD4L6GWOX6OYIHgNIzN8lCooj7I27cMZ2ba+afh5oJ9CuVhRADjd8BaZwTXrblb
         B9w+5dEmXPYQbols1OdEWuj2HRpsaK2puk63nXyWcbb99P0ZUjdLPVFr1yYdh+3JDLSU
         YQEPn3YdWYnzoq6ZgE/B6NC74p0hEZeurUhg7q4Rv5zlQ0icIUDLx+IenGuIdK4kKIeH
         2I0IfCFtvL3LZ1Tk81pMnEI84zMu9oJjFjR40P3lcdnrJAaOb8as6RzgUTqW3msyfFtv
         xYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458860; x=1797063660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzG68Sb58SDh0GwpxiywuEtuGlg3lnnifkpY8obNSQI=;
        b=OjPw5PegyKGrzJ+SedFfVkyJ6HtrbaZNf9SMFfPr5mF14DpnFKpWBYH4EwqqMIJvMY
         F8tAD5tuqDBYYzVLaETIdkJbeQaiqGNTgvnlf29pZjztmM0byfNE4LZw3PnA9W7KCFDR
         C5ub4kga1oNDHKx2l7YRxjcOm76Ny0kDEmN8s9RX3Pykh2qrmoeWZmf6yGTdLmWaaVCJ
         AOTM3Mt4pq9Kv35lnlVKezme37DUndMNRRZ/XDhJRi4Jkt1OlpV+I4kktMOhi5m2fGgn
         Vm6hQjaiK87w7pinETDZOvHjm0mx4vOVH4jH2TTkwQdsJABqzvFkPRDC4w0XNtHpWwxu
         MoKg==
X-Forwarded-Encrypted: i=1; AL+hErGl7ylsVS4mjN9dCVnuP+zhUILWQ80+1WEOBfjh0Z0i6oaFJw98sgJIWtD6JG2iQ/1AE9lcdlvk6zlbkWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+isvS3dvbtS+Qg/NQUWWcNLXktO0u7WhHdlE2LI/vm0IqpBZti
	cDCibBt+jSGwz+Uaf2953J9d6dQLIlMe2Eyw+Th1RHr+X2VNHSnsWuju
X-Gm-Gg: AZFdTZfxkDLct/5T3FF45PFJkXRPKp3IUrCYiYXTFpVwBOz7aYNnCHQx6NgB4gZaD97
	AUtkfpz7UHWTEOUGOVKzze82LS+NW+ArCrn4hZvN6ehgYoxz/u85ba1FNQ+sJssGCgQPqKaOd10
	UdCsj5zch23394WsMAp8vy0LxWzqVSPCjgVuFjetymdLWQeOSInGq4IGAWSc5K8p3xQZ4QoMZgw
	l6Xm8eqNfH2+oVF8JKFXQ6SIcC/aAODs9TBCKuqbHAPtCi3W8oONXfl2Hr5T2ydem58uVFO5ltu
	I2SxbmRtTDsaaj4YDRFbQLC4eFiTkZ8C6Oua7fQhRdfvv406RgG4rHcBsMvjPSGYulijUxVVHOW
	2WmKs0k6yPR6dGljsy+aSxM2FUNiUHU9zRUAKOAs4193JRSLZ0tLOVYfOR8rpX0h+QWax3q8wEA
	8jorTRiVilLUfmHRu9I2ZWeSQx5ULrhuPCVcg2WOVVEFbHZtduxclbQvOCIA054wbM6630LJIeY
	BTpgbWAjooiZNLrNAL0/eYYF1L2rkxRGjPtneTyT2SlsKFDCJlmZqOzGls+pWp15s7Hs2oFKxXt
	hcOq/cy6/+gq7IP1hOqlX8BIiv3Rm/tWL2LGoQtw0lj5CBTjBiGXzIyd/PZdCFRnf9A=
X-Received: by 2002:a05:7022:2398:b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b5d72397afmr6421737c88.40.1796458859921;
        Sat, 05 Dec 2026 00:20:59 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm14487603c88.9.2026.12.05.00.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:59 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Richard Genoud <richard.genoud@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 3/4] tty: atmel_serial: take the port lock in console write
Date: Sat,  5 Dec 2026 00:20:57 -0800
Message-Id: <20261205082057.2597000-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251173@kernel.org>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <20261205063536.2519566-4-praneethb2002@gmail.com> <sashiko-outbox-251173@kernel.org>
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

On Sat, 05 Dec 2026 06:59:02 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Critical]
> Does taking port->lock here self-deadlock whenever atmel_serial logs while
> holding port->lock?
[...]
> [Severity: High]
> Can this self-deadlock against atmel_tasklet_rx_func() and
> atmel_tasklet_tx_func() when a hardirq calls printk()?
[...]
> [Severity: High]
> Does this introduce an ABBA deadlock between port->lock and
> console_owner on SMP?

These are right, so please drop this patch.

uart_set_iso7816_config() holds the port lock across
atmel_config_iso7816(), which can call dev_err(). The RX and TX tasklets
take the port lock with plain uart_port_lock(), so a hard interrupt that
prints can spin on it. The SysRq path prints under the port lock too.
With this patch the console write takes the same lock in all three
cases.

The race the patch was meant to close is still there. Fixing it needs
more than taking the lock in the console write: no printing under the
port lock, irq-safe locking in the tasklets, and SysRq handled after the
unlock. Moving the driver to the nbcon console callbacks, as amba-pl011
does, may be the cleaner way. v2 of this series will not include the
patch.
