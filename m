Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717121;
	b=GZdilozv79CicyBC4Fw0ELVYTUFgR0SOtL+8iOKvMvAjs4vrUOlm6vOLUENczA+xv4jO
	 hKGAxdLKZmMK+ra4EL/5KQKuWpzXP1En5SkIxDPaG5YlOFc3mgkxRCTNEM8UO2FMuEND1
	 lmg0aTe8XwkDs4pEnNxPVB3KJe5RbpMba6Ixb76vW4wA+0q5CnAsqSL8sus6MhGtpLndF
	 gyu03mrf5TgcWF73z9IK1zlwULieE3X1LECcgyO1sBsJ2I/Vz5N0Z+sFyJXkqPLxE/UIL
	 QBVmsX2dyuYDubi1Dc3l4iGzLSdbpfA7ghHTTwjPLXQRTSvQyfgpv5ViOGXYGsZ3nzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rODFSdZNw5TfcXI0lcw7NrjD44u66n6TGMpf1BRF71I=;
	b=cXxNE4jAByEIk1A0NHoPWhhIzceNfDzKvWdQ5LNlqWTGKQJF07FfwVV1jk9ZZapXqhJ8
	 JFI87UPXKodKOFVb8D19vTBG0CRdAirZ01izVAHD9vPX/qD4kB4mZ1zchYsRwIz47BJQ2
	 HfXX/AjcaIOm72Ry+SOQZfHA37bkVne9BYEuKPsmJzLem12/edLSm28Jm2ldqBNvRvvnV
	 dVkxg0K9OHcPqPjl/okybc/AKjyr6ANcwuftTgHRkMGjXrj0OO71zdAgaX8SIoLUfFOyz
	 lwMVN+HlWqN6ubh2DvnnJ8qo7JeUPSVS8fteXcp6eNWLoyrem5QYnCMDfe5XVvYDjjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKwcNqQi;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537E9606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537E9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKwcNqQi
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so979851e0c.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717119; x=1798321919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rODFSdZNw5TfcXI0lcw7NrjD44u66n6TGMpf1BRF71I=;
        b=kKwcNqQihFF404BuVsMRx9Gszgw/g87sbn7NFfLDZozDKp0f8m+wJ+xBabw5qddoIo
         /8BWYi4vCh6lnfyW8quNp3S/9Ra63GSXM04A8HSDtFjH5YtS5I1RJM49wz6xT+ot6nCU
         My6qn5TrggHMZhGxb9PSs37L5uAbdRUmRdL1a+7OhcmNh06bW6+cRd4y6t3MDJiFXksN
         uj5TnZmaZlb8hZhyfrVKOYNcDMCUmjeleB+qVtYzdO4i5KzDf8yU4bIP50ps20vtYxyW
         Re4XYHxtt05v5MdfJgaPsE8NZ1QA/gsloNV0XvvlA2XBt2NlQtdWhhA7YMAeFU8U4EvZ
         MtYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717119; x=1798321919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rODFSdZNw5TfcXI0lcw7NrjD44u66n6TGMpf1BRF71I=;
        b=kKtWLS/lLjN4eKI//rIZudU8SDPu5odLW9JA+ZAJyjTJhwEvZKTMcVg740yvFiZqGb
         vsP92nlCAi2xdoFidgA3R5XxCFitIEcNaayN8XKK/RloYI3P+4zooKwmy91YnLV4snQ0
         2QYcB+WkavUpmhRvfShvD7zBms5A3EIrEmr2SkCtYvu+3q14WcdZQgZFJ6wj0uoLYvnt
         oSSbcaljAVtPyK5ZOm0PM4jKO4U8L28zMT+RY+yMUmwvvQnHS5VJIi7jcP3Oh3mI5PmF
         lG8+h9YRXArMzGzBkDMekdny70LR5+Y8T2oAsEx1DMO7Smt9nTaiD8BJN30xSC7uxfcB
         QW8A==
X-Forwarded-Encrypted: i=1; AL+hErEPLmUcF8fPqa/rDB8h0PfAJ4+Pom7j8XvYbbsBwidVgqhleeRl5MN5XxngpY0Rl5Mzutg+46ZNxKFSpbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcKLttRZqvwf/PvkwR0AUXEhc1i5K4d2hxCICc3C6rp/SqYUcc
	gws4X5hkM/mPs/0TShIzssys7SBALNv5cdJjybhtEHVJfpfTH7tO86iQ
X-Gm-Gg: AZFdTZe5/FuLCdqLsailS5rp6BhtcVPttEH0bWwCaAQOG+R/wTrJR3meuYShYtHw/dl
	zcs2Wxl2V0Gog/P1vDoZ0x3Q4m7PBbganh2q/YjH43ekiAxdvJo86Ub/DMFo70pDrCC9mLc5jqq
	RhtVuc6P2burQ7w5Mtjks/7IP34AoUMlCF0ieCz7Hl6B5YtKff/x6K5Iz//luRaRho/SsaDhYiu
	J4LR1Z9UxekqQwHjd/2V7v3lp/L9WHNK+sMhDcZrMaeDo39xcvJrMdKghjZIlVVT/nW813ysNQF
	mgaViQ2fntCAzXPPfVpVaof8WQGi8w3B44Y27VhucyIb69KzfZ921eBz/MigIqsT1BozFmc29h5
	aVXpUp2EBxW/kLePorKVEIf4OLNRtWWLJcmK/piP1oFaC9AKvvmJOL4jJt7wy04CkeDhR7Jpabl
	39zQxpSaghm6BAFMbgMl+HnKdtarSVWqZeKKVuQjQH3TmdqB89uzj0JrHVNcoJGFMDeFDzUNVdx
	hvddIQLu/RIljKyyZMGTtHls4zDCCA2AZt/u6Ao9Sh8MgCYguJlbbAQ5kAxB2KRu8URU29MXKXF
	efpssLqW3gjG3YRLN6dN6A+BcXa/LHQgzos9njKtYpoHre/h0NIMFE1dN9SPK9AjcPdWMtY11DJ
	UGTLsxFaaovP0hVmFgLjqjSFnae+r6glryGl739gsVGgdVs1qf3ze6zuCCIIPK7GDaxmX3UrV66
	4UWQ==
X-Received: by 2002:a05:6122:180a:b0:5f1:b9f1:44ed with SMTP id 71dfb90a1353d-5f1d9cb59c0mr644489e0c.11.1797717119186;
        Sat, 19 Dec 2026 13:51:59 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903cea6sm664897e0c.14.2026.12.19.13.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:51:58 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] serial: pic32: avoid freeing unregistered IRQs on startup error
Date: Sat, 19 Dec 2026 21:51:46 +0000
Message-ID: <20261219215146.23577-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219213105.21991-1-davemadmaxxx@gmail.com>
References: <20261219213105.21991-1-davemadmaxxx@gmail.com>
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

In pic32_uart_startup(), if any of the three request_irq() calls fails,
the error path jumps to a label that calls free_irq() on the IRQ whose
registration just failed (e.g., request_irq(sport->irq_fault) failing
jumps to out_f and calls free_irq(sport->irq_fault, port)), triggering
a WARN for freeing an already-free IRQ.

Add separate labels for freeing the kasprintf()-allocated IRQ name
buffers so that request_irq() failures only free the name buffer and
previously registered IRQs, while kasprintf() failures still unwind
all previously registered IRQs.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

 drivers/tty/serial/pic32_uart.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646..e3bf6bae 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -498,7 +498,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_fault, ret,
 			pic32_uart_type(port));
-		goto out_f;
+		goto out_free_fault_name;
 	}
 
 	sport->irq_rx_name = kasprintf(GFP_KERNEL, "%s%d-rx",
@@ -516,7 +516,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
 			pic32_uart_type(port));
-		goto out_r;
+		goto out_free_rx_name;
 	}
 
 	sport->irq_tx_name = kasprintf(GFP_KERNEL, "%s%d-tx",
@@ -534,7 +534,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_tx, ret,
 			pic32_uart_type(port));
-		goto out_t;
+		goto out_free_tx_name;
 	}
 
 	local_irq_save(flags);
@@ -556,14 +556,15 @@ static int pic32_uart_startup(struct uart_port *port)
 
 	return 0;
 
-out_t:
-	free_irq(sport->irq_tx, port);
+out_free_tx_name:
 	kfree(sport->irq_tx_name);
 out_r:
 	free_irq(sport->irq_rx, port);
+out_free_rx_name:
 	kfree(sport->irq_rx_name);
 out_f:
 	free_irq(sport->irq_fault, port);
+out_free_fault_name:
 	kfree(sport->irq_fault_name);
 out_disable_clk:
 	clk_disable_unprepare(sport->clk);
-- 
2.39.5
