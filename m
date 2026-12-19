Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720122;
	b=t6qo/pYsTrWY+HlHHk4hqFbmjnFupEizIa+vHfF8ko7XwHqVOu2XVGriwuswlU2Ww27W
	 HBMn0MV4rDDzcDUBZEiia16b4IHg0aeHZ/Ta3vcZsnlfCGn94tLd4T6l1P0kDAoHHbpnd
	 DjR7Dqcf39bDsLQ1X81STT9AXqfeSlyjx3BRcqU5mVFYkVjBVe0j0XgCUWLyeXwtQqOfh
	 sAAg8RU4HmNqEaSbq9qpvVtnLGHrChZqUA/CyLtJI/3p6+eAKnhJC7wJQIL4D0++zKLKf
	 w30HLz46P+mi7PjTFI/iRQwo94Jw+4g53UgabxqyuD32+b/n7hklcnwMJ9YU4T9bJqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yLjsefPCdp8s06NIZE9N4fz/XStXC2nw6+D9NsTSMtg=;
	b=Z3DDj+tj2/oQAoevxvxlm+MtdGisjLWWK3xZJdKz5spIVT/3zJ8NC2CPgnF84+Eih86G
	 JUoICdMP3yN7mchXaKHWyebQ+7/kyF9C2mXf3YxsA7AqyXYAfSDxhZetYi9GMenMp4DJ5
	 ElWwotXM51pKHF+G8Cil2944W489B9G9+zpPanyP/E9I98M+heUK5oxgwDZeVXoQBL0pD
	 9dLqyfxVWzFskk/OM7rqpKmxDb7/Z+ZkQhatj96pg1tXjT3H9Dcxf0ebVyq0pwX7q8m8r
	 eAE3NEVlTQHpRqiJ6QWUdEcT164waOHa9qTS1rVbdcOctcVhdXrQt0RdeCym1qpXNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fp7x4fny;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C380D606A6AA
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C380D606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fp7x4fny
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1884542fac.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720121; x=1798324921; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLjsefPCdp8s06NIZE9N4fz/XStXC2nw6+D9NsTSMtg=;
        b=Fp7x4fny3837ghNuMciKZajqdMXZ7bVa0HepqgX5N2uxwdgQ2oaRU+mgn+gZ5yBLs3
         WSVKSDHgwKOjradsgPnMA2Ecsdzl7No+AU0I2xlEORK7RpC7d7ZXfm0SsS8PWicMqro2
         LfTZ7Jj4bOsfhL4Rh5LCRyS66rUUvbKyinc7+2Bfn6xB7M7aEBOK5X+g/XyiKEvzx7so
         ZrP+zosRFHNBAYW8uqmRJqSkSsErcshcyaW1JrSUESWw35BHh13HDyHLx8wJUIOeL0el
         giCojKX80PspXSTTPfn7p0TusFm0adhZFGYSHykr/XuUvKC5L7eFVQ/dMArhzQTIh8IL
         GxOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720121; x=1798324921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLjsefPCdp8s06NIZE9N4fz/XStXC2nw6+D9NsTSMtg=;
        b=LT1mOQzVkFYo2V0S6JgJsWGskG5NDmw0SgXHIV8ttUTGU3WvpuNQ7wn6grnnjsi1FG
         UXrk4qbni6Nrs79ZoIT/i9MrFX7R/rvXtypM7DZ7DzwejgbqzO3AndchEBRlrGJLZEq3
         o/R/7VoOoe6ojPUlgHs7WP9A5KaXlWC/XBLisJW42kth8oHimbR5oG2Zmn4GlsOAZqZ6
         ZvHwovXHlkPD4kM+IJLrCUA/4E3pw9yDFVFq7djsTa1hyQ+FPImPjbmmaRTeE45V8oB/
         Q9gP80jBM69E9QWbC5ShBKDU9X7yoRR0zz3JbHRh/7R5/izvf02pMmSypXABowhCIQln
         nxOQ==
X-Forwarded-Encrypted: i=1; AL+hErHBufZhWPvFhMeYdJYzXye/lhAc32ERzlRWrAF3iDegh8XIRA4nrt28VRyji+uvo9dtlcNfOx0IDvPmCuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAwSR+kX9Bsv+RYvNvdyZL3Bhi8eugrQKSQ3KKqjPhDIlkiIGC
	EXmQdrTxh+xa5DJkCR1pv+dxmuwqL47HK8r9RgJaeaIxHIr3HBikuOQh
X-Gm-Gg: AZFdTZfWdqhvAvQKNsl39pU1qfwHEzDYbfa5UZ5ZiMi6nZUhJdCBpJwwvGdWTZYu8te
	ofNcsHd0Z1nNJHV+RPbLw8IjIgOj+cyW+H7QLjV6mJcf/jlEQyOukhXf3LZcs21Su0xc3UebPpk
	nwSl6+c9f5UOmNgYfFkxOGkcAPH4Wj5rljLVACNc913o/wz2aWjBOFWn7ABxQR29ViuMQXyPE7y
	q8cyMjW1VQgOV3A4+EsC2LYyoj9VFSs0aSZlHCX1sdexI9bYhT7MltEoq23unPhKsHyNEYq6X5m
	w0TyGFVXWN9j6ricVkTHZ1mbob+bhbKXwcdPBUIxX8PstXOsNzvcg/oENa4KhU+YBYYLVtIJMGn
	Idqg1fh+z+PV31b4pPwl9HgXFWeSwSYDHc4K1X3pEKSCgFXNK35pmmHHOlDvLw49ns+dFqIRNwD
	ynmhtu3pgSE5bc7PzTCaZ61olzw4FG9A1kVBbPBcWUdpD8LfKq4tdVnb7kZMRckcrYqBW5kfZXU
	e9BPp2Bnju1zwvfZ5hN668NYqhyKEqHjXAJxO021jxmaP7KXwEu3i+V3/bx6le7xg/s6E6CR5pI
	BT13PnIFavkcz8UegzmMGW1hpEyNEGgBhn3VDMFEtt10fOSHQeWUA+aOmzOC4fTETSDDrXd7qba
	dB+KTTGvmK4iPz7VVBHa6L6Ta88mJ+gY034qiKOLrbR4hAaMedxFNZPp0AtL5Em4ZbwA2bCxe70
	uw4PhTo4koeusvQvm/QFIAGTIndRXKOe0Wufy4xlIlJZM84F7uarvjsCtRyj8FMVxO6vNb7mz2m
	a0F
X-Received: by 2002:a05:6870:142d:b0:4c5:badd:8846 with SMTP id 586e51a60fabf-5121a2e0088mr2138986fac.20.1797720120755;
        Sat, 19 Dec 2026 14:42:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:43 -0700
Subject: [PATCH v5 12/25] i2c: cadence: Check atomic transfer support
 before enabling the clock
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-12-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

On version 1.0 controllers, each rejected atomic transfer leaves an
extra enable on the controller clock. The atomic transfer path calls
cdns_i2c_runtime_resume() before checking the broken HOLD bit quirk
and returns without calling cdns_i2c_runtime_suspend().

Check the quirk before resuming the controller so the unsupported
path leaves the clock enable count unchanged.

Fixes: 7cfe1a45de8d ("i2c: cadence: Add atomic transfer support for controller version 1.4")
Cc: Manikanta Guntupalli <manikanta.guntupalli@amd.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 336e25ad2fed..eb690aa16d17 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1146,16 +1146,16 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	int ret;
 	struct cdns_i2c *id = adap->algo_data;
 
-	ret = cdns_i2c_runtime_resume(id->dev);
-	if (ret)
-		return ret;
-
 	if (id->quirks & CDNS_I2C_BROKEN_HOLD_BIT) {
 		dev_warn(id->adap.dev.parent,
 			 "Atomic xfer not supported for version 1.0\n");
 		return 0;
 	}
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret)
+		return ret;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)

-- 
2.53.0

