Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046662;
	b=A4/J3tJAy/Nb60ZzGM27UNho4utEMQ6RC2qdItPyhGlqysDwnfEyG9SkIQIx3EI18k39
	 EtpfmgciminOPsUkglUUaRmdtOR5xNKFCATZh8Ita4uJdOLa74doU2NGdXWVTqy3LZBh8
	 lR5rpJh7ojhBVSWaPo4cf4z4lyt1RLPN2+JB+E8XoZN3zeNPJbxZIeKajoi383/ZMOH3a
	 SyraTlc1tlDAb7ulgltTbOUPF+sPVXVVrrdUis71LXxs2TinMmaHLo/6QiNMBzRsrAnIE
	 69MEKrGjQPVJFVthH9z6UDW9xl0D+YXmz7pGER1LxfhNmZbDfwBNJJP+fcotaMPwLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UhFTjSUnqDX1UXVbEcLMovlPCn30QhKXXjeegsx1+xQ=;
	b=puWvPATLtQ+RfgG9lv9as9xM1rWfK7pYv23/Mp/KJkglqghFL5siNCwkcrsue1wMajj/
	 I02bmTc7yABbd7VejNqSJ5gyV09MBaPWssj9NqiE7PCluRAmXRp/4gnw11uLqA1b/7Dl1
	 ghldHZFIDchnemUaT2QTVYFgIxlTQNq2rCHiw1p6Z8F5d973gazdzbAwpjHXFrey/gSWO
	 atevmfUEDS4cXfbaPhhBu6bmuFPVNclFtq2IdLPPv+3+lvv1bkdTaiYbkWNzPv5bVzvV8
	 dparCq3gWFelyLC5ndaGF4oaGt/sRCkAp6ixKP3DBhxyJa7ehxfLAehNp8CfKfT9zrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OpwTrSef;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A4F606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A4F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OpwTrSef
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19257505e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046661; x=1798651461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UhFTjSUnqDX1UXVbEcLMovlPCn30QhKXXjeegsx1+xQ=;
        b=OpwTrSefKRQioEWyRB70Uw9xobSq5DfV+7YclMf1JOeRPWWReSVtYQDj6g9RVeKpz5
         xM6QmLsZsOotuv6MdIKYQKQOnA/SsiatSepjvjs1V9+hsM2Dba8nDaBtk51Ee/ThYRGu
         nvfO5kxoQGQ89Li17SOcd+G9GBKbAQgFkJVyI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046661; x=1798651461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UhFTjSUnqDX1UXVbEcLMovlPCn30QhKXXjeegsx1+xQ=;
        b=y++EeTCbhqje5B51NhYoc47Bf1b/mobVi2B4bltXb0XB2w6dbXbwksScAkeDtgKtbR
         rWCkY3PpLW+8DfXoU8KCTUYIX/M3qf4SgCJAtz9VS73sbSmPOzQ/XpOBnJYMUfPsEK0V
         VUS7mBxCrCsKk8pRJYtJ0M72izGQA61kGNLtNBiN3BYD/W0q+VyiiOjqoJdRB8N5V/Np
         DjG6JBeehMSbY2WWKj5v9sPPGz7S9qtp3oAKAxS9BhOX8/Q7HldzmPVyp6gVKE/9K7MK
         ehELtN45emiBcAE0rJtd0kdwo6XTgPAd6wgoK3xcq7jBi1dSjdYkDW4aadFQ4xhRs8nI
         jknQ==
X-Forwarded-Encrypted: i=1; AL+hErG9ZQ/OImRb+1++nk79wvYRYuj/ZQWqTGi/wY0IaiNs3UfmdeycjVCZB1f8lEFGDgawkk+YhJF0IJ1Dtqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj8iY0upjge48dOJeRFYesH1EJ5Kp43mZvDk3vEX6rI6nzNk9Z
	efVtf/PWnnARQiBoGNspGjUpMl9J47zcQF/vIwVTKFG2njzCZxOQlZ7YXG8jaTPPbvw=
X-Gm-Gg: AZFdTZflRDyW3oFuK4PLe0rw61xJOp2kGQvCy4wfcD4kcCtd5KEFZNeIN+lN39gJxgg
	WlkF3mLemgdf0d2eNMqgF+3RG+uzlTqWpQwZhu2NJIuJGsggl7tHZSIm8/o4j3ljgLBIZWKRVbG
	A9vJIQ6bfJwAva8LbCwN/XNXN9huNOyhw18HThdEIIWCEaA6OHraoR2Vs9r3ZKt7xk+FhofYC83
	IwVDZ9cXuP49Z9GY/YutNjUKRFH+whqOqrskoxCvpH2Da3UelJ4cFy+xv95FAzb9Q/Y/GqpaG8m
	a9OcV+cVU2qIUkBka59Kc8KQgvTCdugn3Z3aJHjFOBqS0kuvVIQ+OHgALuyEn33OGzHl/ie7Ld+
	E8URrBKG6GTdqjGJOmx6IKRqmSZJrl1hJOY6Y793VfrWkYzpYE9GkgMVhFHc5HKbYDpZHzI9CC+
	W6wgc2zvQXf9i4hKL4ou+WHCxbPrwxkS5MPKCnls8xjICL9mh/zpCSTGNM51/boND+SFUDU13Ft
	1dWwzkaX4wH4oeTBY7joCntGBseb1eUyiSO8XCN1hJOHGKrOKoROxmyCwddBImnYd3hz60APLns
	Tn/s/EwbQB7jScOnpDNZcBoGWuN5jQ67Kq0jDagVgbRiq1J5mB/4rDzauKFz9Xmp3qkyRhUqQXs
	dQ5jWzyl8iSGvK/o1w2bVpkHk6tkFIAn9exaheNVxu63nUKSLqSFgbnt+47x8f7cb5j9bCcSdQr
	VyAjhywlLhB1TcMChAqiwkow7gK0SwA/rsBzau7gsieg6PWszIGw==
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id 5b1f17b1804b1-4bdcf896c32mr106909305e9.12.1798046660725;
        Wed, 23 Dec 2026 09:24:20 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:20 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Alexandre Hamamdjian <azkali.limited@gmail.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	=?UTF-8?q?Kamil=20Go=C5=82da?= <kamil.golda@protonmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Yedaya Katsman <yedaya.ka@gmail.com>,
	linux-input@vger.kernel.org
Subject: [PATCH 1/3] Input: edt-ft5x06 - hide report_rate when not supported
Date: Wed, 23 Dec 2026 18:23:58 +0100
Message-ID: <20261223172403.8502-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
References: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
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

The report_rate sysfs attribute is exposed on all controllers, but the
driver defines a report rate register only for M06 and M12. On M09 and
generic FocalTech controllers the attribute still reads and writes the
M12 register, while on EV controllers it only caches the value without
reaching the hardware.

Hide the attribute on controllers without a report rate register.

Fixes: 23ea98f4bafa ("Input: edt-ft5x06 - get/set M12 report rate by sysfs")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/input/touchscreen/edt-ft5x06.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/edt-ft5x06.c b/drivers/input/touchscreen/edt-ft5x06.c
index 32eed64e2c49..ec4aeccf8944 100644
--- a/drivers/input/touchscreen/edt-ft5x06.c
+++ b/drivers/input/touchscreen/edt-ft5x06.c
@@ -567,7 +567,26 @@ static struct attribute *edt_ft5x06_attrs[] = {
 	&dev_attr_crc_errors.attr,
 	NULL
 };
-ATTRIBUTE_GROUPS(edt_ft5x06);
+
+static umode_t edt_ft5x06_attr_is_visible(struct kobject *kobj,
+					  struct attribute *attr, int n)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct i2c_client *client = to_i2c_client(dev);
+	struct edt_ft5x06_ts_data *tsdata = i2c_get_clientdata(client);
+
+	if (attr == &edt_ft5x06_attr_report_rate.dattr.attr &&
+	    tsdata->reg_addr.reg_report_rate == NO_REGISTER)
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group edt_ft5x06_group = {
+	.attrs = edt_ft5x06_attrs,
+	.is_visible = edt_ft5x06_attr_is_visible,
+};
+__ATTRIBUTE_GROUPS(edt_ft5x06);
 
 static void edt_ft5x06_restore_reg_parameters(struct edt_ft5x06_ts_data *tsdata)
 {
-- 
2.43.0

