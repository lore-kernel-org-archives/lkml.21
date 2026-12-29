Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506110;
	b=RuM/bogWdfiPOh+6N6ykdTn+/NvsNEvW3RjOlbGXEW5R8SIpxRnBiXoTwCnr/hPkBD0Z
	 Ch3oi9u034KkwB4F/PynyzHCCNCmFU1H2xjw7qL/DSSf9K5Bw53211ZXaC28OhmFSGFDH
	 Gv5DPB1yPuVKwf20JhG9BHe1x28gq6x+25tEFKDbjJvS4cPz1rOPnOrfVUY/UGdGZrHeT
	 CYuiD5Nc3EYQI+1WGq/K+tskSaBKdTxSAmNZXZP+nwfvIcnJNuY+p0kkNEfkwCSiPO/4u
	 Zhj3riXMDAB76rTAcEgwDVz4g/n/eRYdelDgDW0rnGiV9xHmArkg0Q8IOz+N98vuDBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
	b=ddiWadVHjC/cPYUQCdcfXc2thwveK67eyuVUQpZqfBSX1aGgV4BSguqL8t+1da0vMVT5
	 IiWdR5skp9yr0LfxOerE4QuEzmIYJvuuK40C4q2/nUGyxq4O3AR1ukzV+UjiURglQZ0zq
	 4jXwFLheAWIC+DwghMo65X7l7xS82qAk4CmJA8yrgvm+Mo7AxuspBWjaUtJ3rbL+ASk/o
	 FEo+0eWtqoClF54XUj+6a+0tHjM7Rq3LDFOu+KJpfMo7NldtCNiYOT3flIGozuQ5EKlMT
	 wKu8jmBwL6PlCReA5eKOYAZdV8UAOOHuTTkzngaDHEzU1qWnDCtPkxk4wajio11q2HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EY8ToApL;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D5C606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D5C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EY8ToApL
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-732d3364b75so3238541eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506109; x=1799110909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=EY8ToApLEY3hIc5Hl6b2tI5H11uxHYLgrTKcKCEJw3K52I9V3stbMhA5H2njLiac5D
         2KWGJdILZ04CqSsSHuU+3n9krEmDWMg0Q3mS8t59dzuM3TQ0mtV0rRNcS+NuaNd1zp0v
         FRCz13P1aAdDnpxXuYii7qCU9Q6fSIzmqUlt5NVU04+FTUwynQYTvwnh6+ouIBR2NoyZ
         lbw2GWrN0XC/WdQfz/2smQ/6U9d1Q1katQXyipRIqKjT7Astbf5VmCYfyKCNU53DoADh
         6VHdkSDm28h0YOVUBtDxIRVvM4Ex3nbwsTSnRN+Sj/c2ll+WnZppX/Iuq90Im2Oxulvk
         0gMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506109; x=1799110909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=gDo9EqFOINZhzJ+TgI1CgnW/LNeffUwCEZh3DMs4hhQyav3ng8mkt0Czs4PeKLvYFD
         uPbyl0HkAcXxdCqosjhFv6K7MyYQgtQjfweG3MOWCzBXrM0B58+poK4WKewL2NAnjr5R
         FtMA4lFE3QrWenLTvHdPXFiQU9kvOnMOBQGDV5iYwM/9gKzFXeywFUAbYfFGTYIqdAub
         h7oxyV45KX3NExE47zFTzI58USptkL0T7JMI7d0QE+x+Cd6tm7MU6z+s8CVAmVniunnF
         soTHPWEkNznU6VUKrBwZvk4Vb/5LJeWsmmi31JnYH7AGx1fKkcDYq/rpmulpHvQzwG6R
         gXIQ==
X-Forwarded-Encrypted: i=1; AL+hErFQtXJMfeuPGCt+/HmJ128r1rcpYbTgnf9eL8VUMFEmwmnVgEpLsb0+ZfbCcuf9dZbnZqIegvUdZ2dnoIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc2se3D8fjM/hCzBL5y2fRbKrH17fBVjjaw61GUW9AI3NWdEn2
	+vJelJl1H6K0K+MwX7NdVPw7s7Q1XeYizsGjEN6O/cE2xHlwagFvM5ch
X-Gm-Gg: AZFdTZeyMqNWSNKmvHMkSB87/bme8sm3RxknpimpHsi7gZ92xl6Cz6o85d4jkdSfRe6
	wE37ihBqkafS6kXz4BpsHVgIbed3U4qIFc/YiK7LZAaY2AtIAMxuUFl1A7maYf4uF1txHfjle1f
	PP7hX7IGu0MFjif+XYzXzdkI+U/vi5RhDeKaDI0t75tJtt6/0/Q4KaU/kTNKC7DLoBEE5R2IhVC
	O/6n0bsZ5Tb84hLdtqmuqxYllAjwmr+sFJanzED6AfctX2U+SstlFBDxWyYpTtXYIYumcGvJXvE
	fnt8P3LoUlGmpsCQfH+htvQhnwiZxfK2nHa98UciDV7lM0EzdFS492Yzl1OvyFQrUIRuIFGdXe9
	LOsTd1JuMzVkQSg16DkzX07xkRGzytq/GwxmEyVj1qeJ+PJY6gJME6qo4p25sb6HM09FyMISfb1
	YIgXyWi+rmsZ7vbYOmM01iB2csqSaxySwrvQ9I1AITZE7vyDSXQXLxY7BJGmYVvPTpr0lvbvCXK
	6RCAwzvW67gKuqVd7TyIeVkxrXsnWOVH6ir72VEafjHvwtBcgPepXZz5saFdBHYW+eLQDV08I9V
	8Q65yH6XQtR882o31F3sA37TnbyuzaI9fx0YJm0V4Iykf72p4Z5yARw9Mb5dngRznQk61VM5fGs
	Tx97S28gfmBpwLKoG2o+5aYB2KZn+i8EiEQO4RuD9rRif+mxu958elr3A/pOAzx01/5+nzXqyuu
	8tfzWOsX1DFFYC5tMcYAyOr25QUGP9Ei+3lKj+MBuKPgDO386c4U+sjac3+IrplmPEEKtvnJ4/E
	0xTqQoVZMCtEOAUf2IIC5go9w==
X-Received: by 2002:a05:6820:2205:b0:71b:c1a8:c924 with SMTP id 006d021491bc7-73ac45c5c6emr17074855eaf.19.1798506108716;
        Mon, 28 Dec 2026 17:01:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:19 -0700
Subject: [PATCH v6 12/25] i2c: cadence: Check atomic transfer support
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-12-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Manikanta Guntupalli <manikanta.guntupalli@amd.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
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

