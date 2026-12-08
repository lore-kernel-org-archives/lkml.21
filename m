Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754249;
	b=gEF67dtM0udS8DqQJqySGN7LuSTsYXR2sn/cZWk+T5a5lLvI9/MiLnFL47T59TJV05Rx
	 aNkWXrtu5WkrkZPobEjxwVEcwC86LtRpoZXyrOcZ3zNkFzam0cnFNZCGZ9v8zEVkV58dz
	 Mk4QG96H6cV1owiEhyWEe+Tt7/uWI0adyj/lRU4d01pChU2vAJkruinvmgXhYw/BvCmvi
	 D3JT4muKWMdLIxhyOWa2YM16Zb5yZb7rIiivmXZBwaZhDhBbm7THpro/RemLcA8mzJu8t
	 GARr8azWPO5hJeLBuqLE0GulM96SYhbMSybRtiOgDvHMsFLkE5xnknGtIgyOZLCalEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
	b=CKrdmx1xFrXwlz18K2ttm+wEYnIZ5FwPhIJIFvS++wy2PgjYcMilX8SB0h8lcQTfaxJb
	 LkhaPyAwi2G9RfZYMX8RkPDzWhnqp0jb/td3il3ZW0YoAhXeTQn6PDdyD/afunGw4eh+f
	 wtBrws8j0XdDHy0/uO+dmLxSyYSu6m+QySRsJmhKvVM9SxQr92g6DYHe/ZoIcOnrX7dLp
	 p9X98nCo/g1uRIz0KdO2wbcUuSwp/v2b3jwcxUjQakfCl3JYhSe+/yVViPbFbePhOqpE1
	 fWUVWt6xHDSZyKqkSfY/cZ3+moQASD5Dw0rVw5sDWw4TNy0RpcpFwOArdNQm1EFAsbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DqQgoqWP;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF49606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF49606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DqQgoqWP
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so54781b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754248; x=1797359048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
        b=DqQgoqWPBxmJrCpE4aK7ze8ZPMes/PfGSUXQmHw6d74ttpVUiEJLvUEFQ6ViWM0/8N
         fd8VFn3GCtS+0bNUgLvDFFkZCNEsY0UeNYcrVjhYh5AjLXEgdzfLUH3zLLn8ckTi3Wcl
         BBLyT4gfcJriHuttjfJIwAO+vgmPKt2FMh4Y5RiWQNUWu9Wnr3aAh4Z+8oA6yI4VW/Gn
         9xQzFQG9H6MAozpS37lSk/zf/nd2cQx7dmYWf8a375dYzIl2VZX+h3ocIkZ0VUY/qTqe
         3rDY6eAJ8xi1/pK1u1NvqxoN1s/4i+W48dFDU+OXAD+Yte+Ois0kefgtxrh0f9qmAvAG
         M1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754248; x=1797359048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
        b=O/R3dpZw43ubOEqmowiroXgK1Z+xiTlw0L4ziWgW3um/W3RfEDIzWnFHkfafwuQY3d
         O7qqQNumo1wVqK4LkBCVpS9ESMkBHYxc2mkFVoRX7bPnUxYQZg8Ix7dsi7qd29k1qJjS
         EivOb3Aji0kJXyzukptd7pbbNMg2s8lWRhzbREXh6hHrFQQz/Hl4XD4O0+4Xkf8svjqi
         IjY/HgNhVX+AAFeRm9a08mpiLemW2N7hncH1mgJoRp7EpiBDrkl8UZG6VwaSMMTtojyk
         9y1E/5cOCJhZLwfPnGIWdJ//Jmd0v6lLTFhfT59kOEFlvAoiRELyHu67Kp2nhVw1Le1Q
         oCqw==
X-Forwarded-Encrypted: i=1; AL+hErEyhxE/up1sz4jlrvET+y9Rb55O4b0OMcESUfjUnE2FKlsRKLKgnhHcV5p49f3CQgc0X8Uk5kE6PwrjrXo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wsV5ngfvwuxbUlW9yFDNrKPUM7uu+xeWDCJBetBv5KYiyQoMF
	Xe4Ng+ej05C2LB2Mhu+yDb/TiDgGDBNIvMANmFj2kSi5716w1IGTbf7Xzi298CMqxPs=
X-Gm-Gg: AZFdTZdEk5SKum8TbAcR4PS5tz6uikADexgbYuyJ1I1nB/7lvzSD1l7XkKjxjCQ9CXa
	uy8G/Y0ItnVFN7qqVPKecTBg5bFazuEJ9LcQuTnuNJOAmVmk4mpWIhEgwkcBTzvVhzR5u3NgTCL
	O7RTT8hNK0G/A3GwuBJu8QNm7nqzaUldaJv671Mf4nW6XPLijUr6h06Zmc5sLaL+1+Ho2yGZV66
	nobhUkGNdhNgpMFXKZAgYkr8KqTFatkXymtH6Az4Hk+YwaqoxR8nrIghMiEDZQVogPhqeWRL1ZP
	Hxp4a6ZU5CJXeABuHtnTFLzoWAoYiLkL1mxcdgQcvGaJG+5VHLd/fHeq8PAiis3n7BtKYze9jni
	0cSPpwb+h5UrvMTicCRn7hZrXqjTipO6v5+hkhGiOnOrvxmWYH6nUHCxI1xYEZ384F3JXB6Aof6
	JMGsnAWNW1d1hnBqcMjXiABwU0k0Ep0dcNK8WUYao5eDW5r8abL9IqqSSwyVVdHWapIJcpa4BA5
	g6RHzx5K+98nLLkdmxq9V/1CI2g06bEFi9SXdGSwiBYzYMQt6vZc/JAo2HbZS0l3U5xcFX3qXlg
	3Ms7CPr4/jLp0jyD1lroOl87vKnPKoCtdcJBw8PCShiw17PJVqdj65YFYsxSBFc/jbTSw3nJoZq
	1FQ24gWrq6oEn6w==
X-Received: by 2002:a05:6a00:8d0:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e4ff5e0759mr418243b3a.33.1796754248080;
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 2/5] ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
Date: Tue,  8 Dec 2026 18:24:01 +0000
Message-ID: <f6512e14e94a72eabdac31ae5399d06f8eeb2416.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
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

If a client driver's add_device() callback fails in kcs_bmc_add_device(),
kcs_bmc remains linked on kcs_bmc_devices and any previously registered
client drivers keep references to it. The calling platform driver then
fails probe() and devres frees the backing kcs_bmc structure, leaving
dangling list entries and client references.

Unwind previously registered client drivers in reverse order, unlink
kcs_bmc->entry, and stop iterating on the first add_device() failure.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index c821b1979..93c0086d5 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -123,7 +123,11 @@ int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 
 		dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d",
 			kcs_bmc->channel, rc);
+		list_for_each_entry_continue_reverse(drv, &kcs_bmc_drivers, entry)
+			drv->ops->remove_device(kcs_bmc);
+		list_del(&kcs_bmc->entry);
 		error = rc;
+		break;
 	}
 	mutex_unlock(&kcs_bmc_lock);
 
-- 
2.56.1.987.g2ec0ab4260-goog

