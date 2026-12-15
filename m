Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374440;
	b=gBYG/EeLOSj6EHJwyF8BJpQ2xUIu2tFRgi1m0Tkpe2TqhlnPPgtOkmj4Ck22ePBU8/23
	 z4gj0K3jYmXYeXa6wzVmElL4vzg49U0qkyT7qDibzWYjWgP8IWP04ZgB/9L9HB1rau32q
	 hRUaBS0USRonuxbyFUUEbQOoM9OyOG0qMFjDBX5o20GxudQXJgpi3oNMRSGQ3DViAw6uG
	 X9oHiluGU1Ol0CQxaeam4uLUT0nGp5rvnicPyp3InFwpOPZgrkn/wZVFLLOfEIX7yNYpy
	 ITsYNhBO4mWhL1FwR0F9IyNeK91PakM9aZkwBTDIwS1DlSArPdbMO3+wGiX5pX4REPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6XJGc7hzDWSKPbEyZlcWLwFA9aUAfbHnS2UHDbAAN/k=;
	b=fuISAtZ0gleGv3x/WVx7PaIazWKV5JOMZafK5Q9aazJtkfNWRjIFX0QK7qigsg+e6giF
	 WAKl5d8SKTTyN0OcbY0gkCodcSwCWS3eJ9Jsa3vYUZCRMnig3Wosr2CuitE9g2vaWSrmj
	 A2hGZ5DI6B+bVjG7hWK5IXh4wkK+s4YxiVhmCP9OFQs94jByNzGbv4CWnNL9bRREnQGlM
	 AMwZoG4h+p7XUvhG2M/cOIcj2qQjCtYUdx5g5asWIFVhbNhznRYlclurqAutjhYAcDgFm
	 AuP7wKr0RTDksEGvFfHqWTmzNKfkWg1cGy/o7zKVCPJ9iEDhyZX3D79kPXdWn0YBLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nhEuwi1Q;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4F9606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4F9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nhEuwi1Q
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b608b74904so1160254c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374439; x=1797979239; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6XJGc7hzDWSKPbEyZlcWLwFA9aUAfbHnS2UHDbAAN/k=;
        b=nhEuwi1QE99cDilDZ96T/c633Qas6XmyLsZkuc6a7StoVdQNGi1EzJ1ssWqrBLnhb7
         V4kZicBT2VbDyORs1K142/N5w/kIxIyl/rd6+L0cWi0yxP4NqYWyEgxGSpMq3mPo8IJM
         ekVp5kV9vKGy6/hY8htXUocJpi90HojXWrJgV4KebuCT01k/mo6U7ryoIt5t9QJhB6mW
         /zXGpltHnZ7YQwQicj/ZPTP9lr1wei8Tc6WX/I3CCa1nhWevF3AK7DAzry4aHsKEBFgp
         wJEjxhopVALcN8SSdUEM2wRVwKb4N5HkiLdunljCOsBzZLNtKLTiP1uvPIBTQNxC1Pc2
         yRkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374439; x=1797979239;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6XJGc7hzDWSKPbEyZlcWLwFA9aUAfbHnS2UHDbAAN/k=;
        b=bH+6BZL+wOyDa5sUNstLX+GvjWVxeHZzbKc5ypHEU090dzr8niy5R/NhbqEPhHFj0N
         KFgJtVcCG/++Sl5hkTrqd7E/sYC32kaPYgiztXwaFaVR/Q6eU97Cw2M29KMCu0q5+YcN
         xu4W4i3GbFXAdMyV6gm6FUXogrAtIP74dVL1dnqatjZPYVutSSa1kO0D/STcOI2KmmGn
         dSqlnIQ9rbvFWlUHTwQKo3GynHYb0K3aP/bkBphR4x5nJzhtZ5oNAFqcaLQiVZDzyVVH
         4VJv1eBI7MfRRodBttaJbg3UzydWARXK6Wf1/rf1393OvUcNIowdYRLcjOKmlfhJ3UHU
         PQYA==
X-Forwarded-Encrypted: i=1; AL+hErGN5XY+8hEDDKIx6qke0wilbKwVdpcpjjcvwos6wX7ntMLv3ZhIu53z/G4EgAhzldxEKC1MONQ7TncIEYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFJq+gXq9bhNXnICIEYvsasHXn8eP2PMM+hRXZwLUptiFG6+o3
	dE91fIVHk+8/uesFAF/b174sKWSCLCF4Ut7qYD1zW7E/Ci4zkcftpRyN2d6x56GpF5izo1Uea/k
	21fTf9Za9xg==
X-Received: from dycoi10.prod.google.com ([2002:a05:7301:da8a:b0:386:ad03:ac2c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8b2b:b0:387:13e7:d0bf
 with SMTP id 5a478bee46e88-38a576588d4mr103059eec.12.1797374439065; Tue, 15
 Dec 2026 14:40:39 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:33 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224033.2178227-1-irogers@google.com>
Subject: [PATCH] can: peak_pcmcia: Set .owner = THIS_MODULE in pcan_driver
From: Ian Rogers <irogers@google.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	"=?UTF-8?q?St=C3=A9phane=20Grosjean?=" <s.grosjean@peak-system.fr>
Cc: PEAK-System Linux support <socketcan@peak-system.fr>, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Dominik Brodowski <linux@dominikbrodowski.net>, linux-can@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pcmcia_register_driver() copies driver->owner to driver->drv.owner, and
pcmcia_device_probe() calls try_module_get(p_drv->owner) to pin the
driver module while a PCMCIA card is bound. Because pcan_driver omits
.owner, try_module_get(NULL) succeeds without taking a module
reference, allowing peak_pcmcia to be unloaded while a card is bound
and omitting the driver's sysfs module symlink.

Set .owner = THIS_MODULE in pcan_driver to match other PCMCIA drivers.

Fixes: 2b61972b7421 ("can: sja1000: add support for PEAK-System PCMCIA card")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/net/can/sja1000/peak_pcmcia.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/sja1000/peak_pcmcia.c b/drivers/net/can/sja1000/peak_pcmcia.c
index c3c2aa21da47..a672efecc829 100644
--- a/drivers/net/can/sja1000/peak_pcmcia.c
+++ b/drivers/net/can/sja1000/peak_pcmcia.c
@@ -725,6 +725,7 @@ static void pcan_remove(struct pcmcia_device *pdev)
 }
 
 static struct pcmcia_driver pcan_driver = {
+	.owner = THIS_MODULE,
 	.name = PCC_NAME,
 	.probe = pcan_probe,
 	.remove = pcan_remove,

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

