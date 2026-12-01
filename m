Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098910;
	b=P6+u6g1wqPQswdJvwVxyYYWzHkll9ilQc8aKuKq0mP7sXwNDmpqVnxnYwemY9P4KWo0e
	 oqapNU8Su+pTpjc8kTKEMF81AmZFUvSV1brm03cmGiKAG4shxROemfc3Vn+VZGSv/uDbi
	 sVGvZ4uIMjvYwpj7rvkxlaZJsq9WTxuXQF6RgPNahv7BEcELix9c6VClgENTIii5ptbnJ
	 yEFLooHxKoVXZZsiMjA5xJuIZa/Vw53psf81M3NXBaEWrtJUwPR6XRt0jrT0YfEiuZG7k
	 Pwe6xFAjj8ozYnmQnUD4PPVoPF/3m9JWIrR8V3TnyIk3jUfiYZuHHzcg8UGTWpvo3kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3R73qVzR4aojaoyQgaiMdjmwqnde6QveCkLH1D9qllk=;
	b=JNWHrT/K7fNTptfusStpYfJ4Mzewd/T7dDJ+IDIhAvyJDOmg02Wuel0tHok7x+I3/M7+
	 i1Nzu7biJKkezQaFKHTBWhsWAEFRFulsb5bK0UZcNOgeXZtUWtEE9+r6MOCzVbata8iek
	 DoptzlwcSJrDZ6HPdpcNDcw8z54tOO2kDhOXNjqh1S5jgFzYZ+tb0Nevh8bEuUMJp1k4F
	 SGQiLUmkFCtjb+urnZYukEApSyNNSCEdJNt2lSmXRCUxyg1frolmdSEVCIdcufqz6vyUI
	 iHfmdFZuGBWr5wGAkT9+RZSA92qdNdVocEocUwOMyf4DNH6pwgbhm7x/nzLurM5qzow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YP+A08/3";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C03606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C03606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YP+A08/3
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so21296410eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098909; x=1796703709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3R73qVzR4aojaoyQgaiMdjmwqnde6QveCkLH1D9qllk=;
        b=YP+A08/3uEvmF0vFO4jXrb4fTyZgtyyToYpVa5HdD24X/ds4Y3NgOR0p8r0J7PHMjT
         6ifexba5Fd4hE6K8zBCKKxi6Y9rgs1WcKKoBA7qk7+wS27Kqamsprif4vYi2FgH/XXzt
         gzoIukbLtZxVzcL9X7rXCLkjLxDeMJJoDoA6sDJJzYnVgLylQZNoVbTPcze0UrPTokl9
         zxVxYrMcDGkU1uM9stBeMsU0lpPwKY8pbNOL+uyEqA4CDBr/6L23R/jJtuf82KGWlPGY
         gWX4tLE0Vu8GmgUdTVWODIWVn3Ojzd79CU9PLUeyfJ2oWhLUd8NItjx6dIBBkKQfp6xW
         e+Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098909; x=1796703709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3R73qVzR4aojaoyQgaiMdjmwqnde6QveCkLH1D9qllk=;
        b=LbbjJykUtVdZbrbXNQTPZWPO9pGT16IOj+ejbLG9eGDJZ+zuOgCmyPnIfmXHgNdiMz
         NPzwb3pV83Zn3eQno6psr0ufVqXO5GD1xyxUzJvyCAN38pGPlhgnaCY+Y+QupQv8IRA9
         MVEwRe31FE6r/Uakf8QVISewo4hUCxNu8NG40TyusTy+rMUJOTXsfztlynNC9trAsmhd
         pXbmkoptYZflIyYbxCpP4GQXHZoQBloI4vE4IgW8wh4zGrELMi3HMj1b7Nu1nMVCItxb
         2wwsHxO1CzVG3mdmPhuVCnL2HOim0A1ZOq5jI/sN5XaAQWz+NF+/OUmQORsLmgfUwLvv
         laLw==
X-Forwarded-Encrypted: i=1; AL+hErGbU41QFPKTn7N1KjVokRwMMiMW1sAtjtlu1+zooTZS5d3bbF5exuz4hyq0T/SSwfdxbCcpiOWd6i6Uwrg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zFsEzMHBij/FSVQB01n96gwv/EEDyqMWEu7pS+WLz6oVEvXgF
	hGGK0VI3OsP/nQNy7ARHyevI4jBbzwQMB34epV39g7OLBMfturOi+gUypn8y8w==
X-Gm-Gg: AZFdTZdw0qO5/62jTBniuxfRoru07MWFvZ+b3aHzLzjaUBI+/NKGptm5rehFzfAmdc8
	voPOwVxlTg2hKV+gdaf1SuTCCJmkVRx14tBUgnfwdZ+U8qMWvSaBNMRDQnhuiWmI7kBA0RG8qgf
	E+zGLOkOfFgYRVRgTZ+iUZYQsC3+K0o5ql5Py9klaeC/eyTr/4Uj231aWu0SRi71PrNZ8l2wwaS
	7DbcU2kAHKcve8ajHBN+VvRjVnE39AepAyZEa0AHTYQyMQSokfrvzniuu1xor+UlwR8u6Rgl0W0
	GSPzgrn5RF6+6yjWQVfa2CivyjHUdWJH0Ty1p8nrqihEOe7Dv1rCSwnQ+hr87XWx7MkFoXpxIPI
	um6orI+8xPifNJQNAD6jHu4abnyYd52jpWJ0fbae8AWyDZIBolQ8mg324TL/DWhJMv8SSlAeP0T
	UjVgfD4HrbI1yvOEekBROho2PiHwRPCNtoRBsY54qJNG0XncZkbWeMx/bTcV1na3sn/PA4oc9c5
	L9fPvejs/qZKdwd8SYUHN4vshTm9UqeRxrRyjTvPUOXtTOdE3bVEzeJLPYpzk/2l5ShapT5e4OG
	clkUVGg0s91GO223avDI8P+hFSdH6bhd9sbysy5aVP3vkskApWFKyBGDrENZWVb+/ehn
X-Received: by 2002:a05:7300:bf10:b0:376:b957:bfb with SMTP id 5a478bee46e88-3856f7563b1mr42769866eec.17.1796098908913;
        Mon, 30 Nov 2026 20:21:48 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm35295618eec.4.2026.11.30.20.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:21:48 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: typec: tipd: do not fail probe on a connect() error in polling mode
Date: Tue,  1 Dec 2026 11:21:42 +0700
Message-Id: <20261201042142.3169367-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

In polling mode tps6598x_probe() queues wq_poll and then tests ret,
which still holds the error from the connect() callback. Probe fails
with the poll work queued, and nothing cancels it before the
devm-allocated tps is freed.

In IRQ mode a failed connect() is only logged, because
devm_request_threaded_irq() overwrites ret. Test ret only for the IRQ
request, so polling mode behaves the same and never fails probe after
queueing the work.

Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Do not cancel the poll work in the error path. Test ret only for the
  IRQ request, so a failed connect() is not fatal in polling mode, as in
  IRQ mode (Sashiko review of v1).

 drivers/usb/typec/tipd/core.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
index 02539378ffed..9b0a50076507 100644
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -1906,6 +1906,8 @@ static int tps6598x_probe(struct i2c_client *client)
 						tps->data->irq_handler,
 						IRQF_SHARED | IRQF_ONESHOT,
 						dev_name(&client->dev), tps);
+		if (ret)
+			goto err_disconnect;
 	} else {
 		dev_dbg(tps->dev, "no IRQ specified, using polling mode\n");
 		INIT_DELAYED_WORK(&tps->wq_poll, tps6598x_poll_work);
@@ -1913,9 +1915,6 @@ static int tps6598x_probe(struct i2c_client *client)
 				   msecs_to_jiffies(POLL_INTERVAL));
 	}
 
-	if (ret)
-		goto err_disconnect;
-
 	i2c_set_clientdata(client, tps);
 	fwnode_handle_put(fwnode);
 
-- 
2.25.1

