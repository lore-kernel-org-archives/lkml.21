Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025632;
	b=cJqcCuoguAtkMKGeG1GkDYYL+jw09RTBY5bzxjiSRBMgNLFTLj4sUwHbjre+MSGR4kd1
	 Io4c1Ye04QVWtltbL/n1zfshun9HPaeKq9stWs8T3fhJI950R7rr07Uaqoev+ZL66GfCm
	 Wy3HhMzfajrv+8GJeYaqJwp7uOM3Hz6FnklagFARgxac9AawrvpOPUeA24qydjT5/7sdZ
	 dveUlGliKkGhq02qujJpguHLnB80r9Jkt30vRUdxIUqafhWEqhtDmnSQ8wd1vU7qDmPVs
	 veHBXd6pgA+TjsskuoEpbT5hwZDKGysqUqXlm6dsl5lIAm6wX5FMhnHuNnffnDEO5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4urTcdtMIlMsCOEBZjPw6E7COHMS1IU0sTF+y4S9z0Q=;
	b=0j72GV949CWpAqu33lGRRa+M4weBdS6yBab08sz3kEEEK3Q8ncLjal5qd1a2Hn5CHONK
	 zQvltBGhFRs/iJeoymhq3GxgbHyeayVt+jjfM3jwT4MxFnl4AaPsW/CZ2hm+ErR7aBGji
	 rCUyb/dXmQFdsGh0TZqgMBB3YZlpek9LouYXfdXKlB60OBHU7r33GssgRQ0i8HNSMKhTM
	 9/A93WXAXk+DAzwgpVGiYHjkTyWla91+rWSwG+x9vWCU6xs4LiwYNXWzoOmUQL2MsM1vD
	 8i7DMwUd70npniXHbiA9mTP9co81vU04eagjFliXoeMAerGxVgQZYfTQKZQUzqf0frw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqKHQCGZ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EE1606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EE1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqKHQCGZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3863db981d4so14229296eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025631; x=1796630431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4urTcdtMIlMsCOEBZjPw6E7COHMS1IU0sTF+y4S9z0Q=;
        b=JqKHQCGZzc/4dtX5Z362uDUWxyo5Q23siFKYLVsPWY9a09YLnyJg9z1go2jbIyyArH
         B8IhOk4dZo5V9Ad0HYCr5xprXkf/PKJFItAUYbXSAqhgNKzPO17f/7o4mymt524xtChy
         tE6EPMyg1m+Mw6/vr1rMwdYRz8rj9+7eW5dzGlftVz7WU+r53TCY1KnOjNhBwFwSq9YZ
         BeKT2+vrglEZGKBKLtwCoSTLJZtgFOrqwMpjDUIMyWQDRR9ZIQjN4Q9zGPvig3WOVNqf
         KY4PwgLdj0JwPbfDyY/jbh2OXntitY9IW073h0BMHGGtwBeVU6CyHSZifUDEkulpHCuc
         OYPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025631; x=1796630431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4urTcdtMIlMsCOEBZjPw6E7COHMS1IU0sTF+y4S9z0Q=;
        b=kaVDshdeMcfJX3/1mO3C0G+9Ql6i9qqTECHDW8Ie2vQa0R0DouhiiyfI2kF8pUQfOx
         SqtX6cSBSMwfNcWPhXZiILZ4J7iEdHIastBI39nd1fEc7rE+quicVw93Zk5necT9Ck5P
         N43/BMjuOJ//HMrBgUw3nNHJ97P4kgZeofEFTulpl+/bmNgLlJkWSLr8pDv+JW5d8GRV
         aO5LyRTvNPbVV4Fb1miMGN3rn+5dI/WcK0tiZzGtHh6Nlvwo9btLBc+4zTdCRilat6CA
         4Nz5a+b5xRZ2MwgX7frPFncayWBvUN3mo/JlKd7lOcq3PKO83ymjNbXQ1tsvOsmSAHkB
         bpWw==
X-Forwarded-Encrypted: i=1; AL+hErEumLOTH7g4A5Hf/Dxrxm+c7eoHLZRqecaeIw/ejcDsCYoSXvTHdpYIkNuQ2soZWM6xXz98+eyOzs/0OVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BQC1tZiLj/yxD2Pto/yM82c17X6K3jTU+DetABfo986XzZsxX
	ZQU3TA7jYRfKaaivRmbIgl8fxjURvo15mTbZrMmBYyw0bUZ3z/BY9zmw
X-Gm-Gg: AZFdTZeLSHJEayRd3TPTECU9tIGqBUQWjOYaIIWi+A5HSRtw5oNmnhcNXYX91TLL914
	0lX+b0p7S4IsyuBU+B85MS88FIGrzRaHzlmm0qUILna/YAcEGsqWY397tmnbIStln8ZL1QpZSCM
	zgEdtnWyozdrWjVbDLKlOx/50rYO4SVJBissN6X19NETauowx/TQVaX3Ftfpmugvsd2xDXCPJJu
	zUY55MoLDaVb4FdB81asktHVKBAn9Emuekea1qVGyJIwAtlJGZHmbZV9mowWFQ9n6ec8MKFD5b2
	IWVIhP5lf+EmmprnitRU1BLzKGBWgFt0817fSrLVBBwtc+/oKNJOn1r3NDZmtX4xC/ptecevJbf
	XgT6h5FrvlEBISKLftwbh/HzF7UcNz19elAYMcO+/0eQuRHxnw8yFS9nhgw/uYLgc4l311Pf7wD
	s+7HepyalS0eFWMpIR/wdGycQOIaVRMaAWIVWJcza1SOsjaovBW3lC9kj+idUKqMtl2LwIhaJQ1
	tvtdUKrv8i3XA2Gs//6mljJL4H/4KHiKvnbXtaBqdNcaOlKfRPif6OaT5+6kGowKY0mrlRJ+RuQ
	ZXSa1Fgaqb6B8c2jMYicBl1C04xiXMnHPAzVrBY=
X-Received: by 2002:a05:693c:41c3:10b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-386acf5b7c7mr22813339eec.23.1796025630645;
        Mon, 30 Nov 2026 00:00:30 -0800 (PST)
Received: from amd.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm57568534eec.17.2026.11.30.00.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:00:30 -0800 (PST)
From: Priyanka Mani <priyankamani2100@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Florian Eckert <fe@dev.tdt.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanka Mani <priyankamani2100@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] leds: ledtrig-tty: Fix memory leak in ttyname_store() on timeout
Date: Mon, 30 Nov 2026 07:59:50 +0000
Message-ID: <ee85f4614c5e030d7636ad60502249478d3c6469.1796024108.git.priyankamani2100@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ttyname_store() duplicates the user supplied name with kmemdup_nul()
before waiting for the trigger work to complete. If the wait times out,
the function returns -ETIMEDOUT without freeing the duplicated name, so
every timed out write to the ttyname attribute leaks that buffer.

Free the buffer before returning on the error path.

Fixes: 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with completion")
Cc: stable@vger.kernel.org
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
---
 drivers/leds/trigger/ledtrig-tty.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/trigger/ledtrig-tty.c b/drivers/leds/trigger/ledtrig-tty.c
index 3725571144d9..dde0d4172301 100644
--- a/drivers/leds/trigger/ledtrig-tty.c
+++ b/drivers/leds/trigger/ledtrig-tty.c
@@ -94,8 +94,10 @@ static ssize_t ttyname_store(struct device *dev,
 
 	reinit_completion(&trigger_data->sysfs);
 	completion = ledtrig_tty_wait_for_completion(dev);
-	if (completion < 0)
+	if (completion < 0) {
+		kfree(ttyname);
 		return completion;
+	}
 
 	kfree(trigger_data->ttyname);
 	tty_kref_put(trigger_data->tty);
-- 
2.43.0

