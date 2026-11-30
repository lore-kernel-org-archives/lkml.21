Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069804;
	b=QyBihIValoxKISYikYsQxMpoNqh6UTUxa7XDUH0wLypqO5QXePKFxtqvEBKPUkQdhNJb
	 9d3TxmD6isUBPS33e1zPb4LEXcYz6nCZZS9qV7RTQS4IsGBGXIzfoqQoHZQzxWW6NH2An
	 M1NiYa6R2+LHb/Lw30uNVj/y3LWHr9JA3Mgm2pPjYQumBH6M+ra6+lBLE//uIkydsupuS
	 eDaYW4S+2yHQ44GuwgPxv8nD0OrCvc/gHJRh7ledkjvxdWZigrhWMsHvzyEUuqPtr7U5J
	 JqEQSyBUBBF0TnUl7tZHMm+B1qnoqYfaDMGjfF5SJTH10zQHboB8WAU0fQuuUOz8XLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
	b=gXYvZTPCRnHo48q592LNkIKlo77um6bBQdkHgN9ocoarSu3XGYivdqjKSEjx84ohomEN
	 6xNwz+nQI7eEXXYHlWVdKHdXD/nF5VCAqOFczzj6HqD0CqiBq42KiXjItlfs87GGa4300
	 YUJOMJ+hr/VRmOuGiInxdZFsWnZ5UYxi6YCQE9Eush3zyl5wGxr0wmMYGKRaqS2KudPNQ
	 wYCSRELySfpfDUXrZX2ZJSf2hp6JpIHpDCyxZ41gHS+/C3BL9YnGMA3fjDSh7b8TIsaHI
	 Mh0c8Is3RKOBE/O08NEtjJ8OdnxO0zn8EmGUWRWryhLZUmaMMRItun7AW8m8Lj53IMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ipAnpyNm;
	arc=none smtp.remote-ip=209.85.167.72
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com [209.85.167.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A691606A339
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A691606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ipAnpyNm
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c14cc3cf00so4353400e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796069802; x=1796674602; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=ipAnpyNmeLNRNfq8AAE08Kj0YNgxXOJu3laFqAXNcPVEo8FsuCk4vMoPrLH4Tb8YdF
         mO8TXcsxnAMiygAyg8o4OrNpsqcEON8+4Py3tfpUXQctJ64fbrw6gQHsj8U9gO8w5WPq
         8/WQ4ykS3ljgG1vVnXBEQczSNZBnwUd6yJbu+nFXkQeo0UQ4ypqLjH+cF+eC7EY2s1lk
         memhRd8mPTL3wrYEVP0knsoDzSRjfQhhdfjK6ZgdHx2UJAVTeWBJabXydHzzbqHIt72t
         XjjxjYEtz+f/FEPjALy7KqYFvgGLVLLLBmJ4L55SNk9dMAI0O93tAfWiwIJI2rGKDhpH
         h2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069802; x=1796674602;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=OYifC6l1cwtVfDJ8KKY8yQyEOdfogM0LSBH+foVSsNDTT/r+rrm7TTFMGe12ZJkzUW
         Pjo+LPi7C9Sxf6yUSuBJPdBaizlDsq8Hi6xhx4Si7c/gGM8P+5WGOp2HbADWHuSBJFQi
         vtVHTQr5k/+dlfIh+pgF98o0Sdwcsr1Xq2xNsuCfjlhauQrJt3y0xZxT5mtSqkG3j3dO
         GgTMqVsMc8OVpSoiTxGTXm3vHq+FzgaliX56gYccGHDBW8xZAgj1Fv4kmtwt5He1zIHu
         FQW+5QXIJI1LDYJoFcuTeNpCaYL+lmONzFokA1jEe0jQMt2ODMVoAPAA/bMukurTcine
         hK1g==
X-Forwarded-Encrypted: i=1; AL+hErHEZJXera2CxassXD01r1M3vlLxvtGc0u32vW1tYBrjhX9RKn3M28lLauEweZ7t0gUwvp6knfDF8mJ/XoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LyQ86rcTUYBOIMDyviZfUexxpadS6VNwoY+9zbKqnnRjYbgsC
	tEe1QaGpUmNn5yMfJurI1Z+4Ah7gYzK/VTqi9Cr6spIYa9E7s8QL0k4rh0lR+TjW01rDFIXRVdo
	JbJMmW8dMAg==
X-Received: from ljhz10.prod.google.com ([2002:a2e:964a:0:b0:3ac:e261:f0bb])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3d0b:b0:5c1:5bc8:ddb9
 with SMTP id 2adb3069b0e04-5c1bc8215b4mr9646287e87.33.1796069802269; Mon, 30
 Nov 2026 12:16:42 -0800 (PST)
Date: Mon, 30 Nov 2026 20:16:35 +0000
In-Reply-To: <20261130201635.3600292-1-dbalint@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130201635.3600292-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130201635.3600292-3-dbalint@google.com>
Subject: [PATCH v3 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>
Cc: Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"

Load cros_ec_pwrmon driver when the ChromeOS EC advertises
EC_FEATURE_PWRMON.

Signed-off-by: Daniel Balint <dbalint@google.com>
---
 drivers/mfd/cros_ec_dev.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mfd/cros_ec_dev.c b/drivers/mfd/cros_ec_dev.c
index 529a23b804f7..9cf85636b7f9 100644
--- a/drivers/mfd/cros_ec_dev.c
+++ b/drivers/mfd/cros_ec_dev.c
@@ -115,6 +115,10 @@ static const struct mfd_cell cros_ec_charge_control_cells[] = {
 	{ .name = "cros-charge-control", },
 };
 
+static const struct mfd_cell cros_ec_pwrmon_cells[] = {
+	{ .name = "cros-ec-pwrmon", },
+};
+
 static const struct cros_feature_to_cells cros_subdevices[] = {
 	{
 		.id		= EC_FEATURE_CEC,
@@ -151,6 +155,11 @@ static const struct cros_feature_to_cells cros_subdevices[] = {
 		.mfd_cells	= cros_ec_charge_control_cells,
 		.num_cells	= ARRAY_SIZE(cros_ec_charge_control_cells),
 	},
+	{
+		.id		= EC_FEATURE_PWRMON,
+		.mfd_cells	= cros_ec_pwrmon_cells,
+		.num_cells	= ARRAY_SIZE(cros_ec_pwrmon_cells),
+	},
 };
 
 static const struct mfd_cell cros_ec_platform_cells[] = {
-- 
2.56.1.911.g883d8bcb20-goog

