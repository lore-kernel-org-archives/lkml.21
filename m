Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012846;
	b=zuf4e+i8t0ctOSILBkWtvtea3c3cbGntWpinW3puZfauud4HNtma52sA9qGJy9lDzktI
	 CJBtSiKZ/ijyynsjNlc9JJTaczd6CjKlTAkolqUpBgb1arm6JRbNiwMtdyAIQGX32gY65
	 D1ow6jK0Qs7m0n0hk5IeFF069VvCDKwDLzhQUmCoG13tva8BkFqpBvK1iirVnV6eO0SiA
	 eWGeJ/rztdQoB0ICNcL2KnkWUr9oO9nTWoS3wE5aI48RxLmgWyTRuZFSNzxO57Y5Tl5lm
	 Aaymlv8qCCy/+xgZ5QfA5Kyj67svcp6rdVGJajHoxHEMCFQyrjjqIH8x8CUltQM5ZXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
	b=ZeljtUqGValoRwp133m5rxlL5kUpYnJJq/YeQeYsoHLXynjPag+tZODCJq1Hf3G54VAK
	 rdhpJZpxF3Y0bfRyS7xx8S2DNieACle8FoUhtnitNOarVOsQkQIVsuQLxEj82MaZY3zyW
	 8nmI4xHiXMXLS1VWTAEeYMnfeslOwHCE/cm8Axeaq2ixK5k2od51yOgUVwqh/o3BjWmWn
	 itKZT2sCSZsuJ9wuzG+tg9SvxxDjXtI7Zi7UdkvHzBGVBR8W+rNHQuYwITn1xsO3JoByd
	 dWiTJgCEKHCTCLvT/pSYSV7YIBzXjncUn1eXSnGoNsioFkefThA0xyomxeVqDtCHEEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcdP2Ixe;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AD7606A6BC
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AD7606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcdP2Ixe
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8643e92736eso663009a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012845; x=1797617645; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=PcdP2Ixe2jS87hjhTfzwqtkZip0AP+Czo/noeaYUqEDwJSrAFSTDLtHfCt/8+/MKRO
         6Dk9cDf3Vn87xSrCA8MG+kPocTqReSN2tkFw73k8vyisZ94Pv+pKZVlK01AbQxiNtyRa
         3LKxxNKwmuWtBRKJWLIXkBwp1O6dwLFqw4GRvKq465gj6De8y2v3vDgpP/RVQkH/J45U
         DYIYVjR/sSofdMeOXVuT6UUxtzxvBPd3ud72HHJg7g1WdeesghIptrLGfZ0ppqZAdW6p
         6Imhj1mvJcFXMu3Dhqq911DV5nUpwCJtpRkmzm6xFh7xabty6byhUvOkJMwcEk6RC0Im
         2bMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012845; x=1797617645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=kV1to9SvF6Yc2ejYbzKpMIvFuO1nOr9ppAvhbNEm29tQhrpICLmERXyLWuvbn9rs/a
         v3B6IeeiuLz4QW5X1AsnjLB8kj8qRRoCpdVWN38chyfm7t1vXdyCdCGLxcVGiPt+Kytm
         0VOXzA2EeBUEvd6d1PYV5Xek+gLxveCOu1CCyHYoNzBmTNyxF0ADVtpoLIAvP9DSllOd
         re5/F7CPhplQl90a43EN8WdeFNsBWyHacpjEBLEzXPl1A2zdokVJ1DfZv8WpqlyMgw2M
         PLZPLIXsLFgNyPXwXoxpR8a2xtjQZqYXfEaTEVX6jqjQrlqq33JL6IYCc3G5UwZgDGqE
         1J6g==
X-Gm-Message-State: APuU4Z+jNa/toROpJf4DQ6RERSZMGjeUm9qJaSDDOyp8xZycHjMUPYbF
	LpCESJlsZjtLvrYwngSiFXISMSFR7FnZLuDH7xA3pvM8OUqA8eAmMRfE
X-Gm-Gg: AZFdTZe7L8n+7rOuZXuo09E0fzYwEOlMAS5SlpyyU/Uepq5JEqB1XvU54DjsVLH5liA
	DU8cJ9+FGQQkL6YMSHrMGWUrLC3VUsPr4QW53tg9pri37Iifbl7Bz0o+eFM963DJRSo1+JxS3sf
	VWfRedqBB6Rt3TP/evjQbwaILnNXIecEkvUeKGQUUt5eVSkIBYWLhvFzjAUODrVT/f7YMSpijU9
	xyVfIbuKtcxqggqsN5XPjF3MlHtnK0ic1Ss4dvRAY5rnTY2XcuLrKlgSh5aQbI1rNsDmxfT0ieB
	pdYklcIcEQTsE+M2CrArmJGBD9Z0WMYQ6kaqK5/iXEG6HzC4RN7joL1f4O8HUCZO8J9pL4CCLAJ
	sc/Wt+bKczr/BJuHpI8X80hBMyJcxJHMhDYqB/YFWkrUBxPnMqMCmJfiUWU+XI2JaVohTc45Cbg
	xfv+hTKYIVZRyxLFKykrWBtI8qK+aP7nmbOnpFF4SwvOJidyzKvXdhDohQEpwe7WZXyfYOuLGxY
	SLWBOkZt9wH8SgtnU4qT/oanleN2mmxQIccmMePb7XFJ9Zg+5T8Mp+PiucLJ9hzG5m/3Hn5ZREI
	vAOWtVXp1IUt9VXFqT1N+SqeMqkY3AxJLl1ad5U5DJO9ijLDzhLM2Fy/rgWT3NnUtULYNoe+gR1
	x7bqWNaxrmfpHy+aNhec5vmL+DR/CfbB06MsblHGec56BepYv1x63nzy0QSp+elqneBn6c72hXF
	OXZzSSNHe5wWBq9qFBC42hGtjvLCF9eRqxN2RiNpIXBLoDzqLWsmteOVaAPYqgRY92twAsbYJgj
	fQ=
X-Received: by 2002:a05:6830:25d4:b0:85f:ee8:26c1 with SMTP id 46e09a7af769-8645bf78f13mr4364254a34.22.1797012844731;
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:56 -0700
Subject: [PATCH v12 05/11] serial: 8250: expose RX trigger controls for
 custom callbacks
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-5-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index cb882a388e02..15fd4647bb6f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

