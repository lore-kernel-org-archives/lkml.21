Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342504;
	b=BQpiAv3FDNmLRcc2l6LlXw4o1gM+YsvOJ78L8qwcCsMDKcAkBK6UNzCWE+POtyxFe0CU
	 4/ee8bu26KmXkwJjt9BUeam9XcD9PEcyi0qfekVAHWIZsylWr+49ZSbrJ7YlOhQoKBdEt
	 +hjzOQYgRNWfW69z/gryLatwk5Vet1bjzRekAXp5ZiQWhcrHJk/T+b8sHSqtVA0k+6gvv
	 L+I27AhnPFZZSi8w2HDbAoDg6cx/hMPHRfQ7qmetIsWY19pCA/P/8UoVrcbZ65WcOh3SY
	 m2a1kH7bsavqPWhbc2CLsNWPan7aST3YaU+VLaNdUtaY6ZTLwUZsMkN7VK9rFi/sHjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eI7XxkFXpUq1vhjaEqyvNkqPYnizs4aSKD5cIcdLCx0=;
	b=XoaglvbEuHwDxqn8DD+N8SeasapmhbxmcQL6vqpc96Efk8GRElnk6fg7E+PDiMF3mCSa
	 KnQYldoYyU6BymBQo+xEkN2XdxLEDC07w/UcvIheM0o5t5RW+wIFyWEEm30HtvNlbyjYq
	 L61uDkNEHW/5c+MA9aVkPJghKYS/NZY20dIFMhvzneNzuLUuDJzPBkeZIO65J/m7ETWGa
	 T3E+N0LvKmOhjYSr3eG7ybTj4MvwSwk02AhEAdMHJSSZ7dK0fCqL9ZnGYhnlA5fxpW1UQ
	 RjZNzhiTx61otse91yidSU5sp5jaKw3+jxVRWPVbAmb++CRro6KhHlhSzkNTYMs8XgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC0h0anc;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6E0606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B6E0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC0h0anc
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso395536a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342503; x=1797947303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eI7XxkFXpUq1vhjaEqyvNkqPYnizs4aSKD5cIcdLCx0=;
        b=UC0h0anc2QW2+Z+Z9iFM0F6BpiuIxs+ysFJZWCNtzbYcxSHBIarqEkitqhO8PDL0QL
         T0JHj8adw7EubbFtPwM1gtjg1G1qfq0okBDPd2O9bxJ3WrNdU/rV4Kq7PsKEiHZHgYSl
         k8JkJ0jo2H14dl5ahiSa/MQTpiwSTsbDaglasC65UJU4n94apmZE4gHB+bKNOZnMI6JY
         D0qRwOLafgz3ywwKQpPkjCSg9lh3Z8MCl5+dv25Z5J+WX+zU/lpU4r81Nhytbisi6hNi
         WSKmOkS2BWQsgTlGBCyAgoK+8CdAyHACemiSQZFgYoTkw6BrY4BMs1VlV003P/xrEe9m
         EdBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342503; x=1797947303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eI7XxkFXpUq1vhjaEqyvNkqPYnizs4aSKD5cIcdLCx0=;
        b=E6koS5+ZoWc9OuWSQp6qQv8kJaVhh86KKi76+HJFeJezCTsBwANJ5j6/Axf0S0PCkv
         V8raG7SemrCbwVXSuexA+CHFO5w4q9fd33ECbWCIluDSotkAb/PgzqjRQ7kGnK6u0sut
         7CRgQLoTt/g4fXyRGnGxmBXVxgOA72qyUtBlEKwFTiv7I8kY82C1pycqpyN+4U7H65vO
         ebwsb4GaIQslyBdALkc2LUnCkb+sbHI/7KJhEYb0zzkH+SflkNPAbqDM0wyA3vDS9gVw
         CuZUTv/NSetyN3k1m+YMyG1gYJWv568mV0YZ9ImCUwWdr7y+Q+B3AN/wV2j5JhNi8W2D
         JwUQ==
X-Forwarded-Encrypted: i=1; AL+hErHem7G6xNU0WKI3+eKSyyxJszQNXoGrynD+tIxaXWxMZdDOkBk3tYJGOvFhXOmI8tCHbAxOXEXtyJj6mqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFnMAfWL0rhBFVZxWqTC985qM39NqNJSv2huiGTXqzV6AcCq9x
	PS7RRMX0qTUQC1yWiVs7/qG6a073vV3CEO34yVjCTvV7OBiJ/EL+2E67
X-Gm-Gg: AZFdTZfpxTO/8Z4mxxz8vDb08LhZYKewgiNvJqGza7QQRQxua+kUtA+u6Rkb4D2JmGw
	gQUJI8ItBI7CwyhA2hzBHXCtNWprF7MSJayx3fLsVx88DFUUHXwEnnQhg13EcbiIJlFfADcru9Y
	WD4orEB9i4jUPZbFB1Ov1sMTJvVfr+7gZSK68+xxnoYWiSDcJxoJzcVLDf3/j8IAQ5NwduOxc0m
	yZp1+wjLeoYAUb/h6uRuO9IFzQVQxTm8hjZJYBqFrcIT3qBdp+x10bI8ehRydn3cflWkpucWwer
	RL0aDnPFhl4nejZ1FK0B/NOqMGiSpxF87c2kqWQr6dOb+p8DYrsSFAWC7ht9/Qn4fndrwECkDC1
	DADF4QuB6BavguDbPQP66uxQblqH3Hk45V8l5fSI9ei0N9hLiaSUJ+PHEnY6sC0VVv3x9OYk5Ds
	+Wds7+p7jljEy13kVlwNhoip5uooQsnS7mYBoyXbvq1gunJMpmJtuA5/8V/6WE3NplUXI5fw8Ix
	ZZSfUu41tfqt2Pjy+sU5IwfFZWSFPcFhRfdgvKdZNqQdWnvZunYgr2A9frLvq07Mk3uOfKqlS2T
	pf8sLfj3qNcdQM4h62EiKeQShrm7WfT4HAKbnTl+NjY7i+KoOZWy8xNr+kZyupsXWPbiyni9fl/
	lYhq5+l2WfR7CHkCORDWzZfNT4E6Da4Z060SoKe8FKtSWZAHp41q0gp6LinJJSCI43ro=
X-Received: by 2002:a17:90a:c10f:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b93135c497mr2085927a91.14.1797342503160;
        Tue, 15 Dec 2026 05:48:23 -0800 (PST)
Received: from pico-cachyos ([2401:4900:1c38:c2e:9f5:3d2c:3f24:5271])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm4332683a91.10.2026.12.15.05.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:48:22 -0800 (PST)
From: Radhey Kalra <radheykalra901@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Krishna Chomal <krishna.chomal108@gmail.com>,
	Suryansh Singh <technosfan14@gmail.com>,
	Emre Cecanpunar <emreleno@gmail.com>,
	Shang En Sim <sim@shangen.org>,
	=?UTF-8?q?K=C3=BCr=C5=9Fat=20Abayl=C4=B1?= <hello@kursatabayli.dev>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: hp-wmi: Hide gpu_mux_mode when the MUX query fails
Date: Tue, 15 Dec 2026 19:18:16 +0530
Message-ID: <20261215134816.1707473-1-radheykalra901@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The gpu_mux_mode attribute is part of the static hp-wmi attribute
group, so it is created even on systems where the firmware does not
support reading the graphics MUX mode.

On an HP Victus 15-fb0xxx (board 8A3D), reading the attribute fails
with -EINVAL:

  $ cat /sys/devices/platform/hp-wmi/gpu_mux_mode
  cat: /sys/devices/platform/hp-wmi/gpu_mux_mode: Invalid argument

Add an is_visible() callback that hides gpu_mux_mode when the
HPWMI_GRAPHICS_MUX_QUERY read used by gpu_mux_mode_show() fails.
Other attributes keep their current visibility. With this change
gpu_mux_mode is no longer created on the 8A3D.

Fixes: 59f586eb9394 ("platform/x86: hp-wmi: Add GPU MUX switch support")
Signed-off-by: Radhey Kalra <radheykalra901@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index c15fd9218d2..238d2f120e2 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -1643,7 +1643,23 @@ static struct attribute *hp_wmi_attrs[] = {
 	&dev_attr_gpu_mux_mode.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(hp_wmi);
+
+static umode_t hp_wmi_attr_is_visible(struct kobject *kobj,
+				      struct attribute *attr, int n)
+{
+	u8 mode;
+
+	if (attr == &dev_attr_gpu_mux_mode.attr && hp_wmi_get_mux_mode(&mode))
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group hp_wmi_group = {
+	.attrs = hp_wmi_attrs,
+	.is_visible = hp_wmi_attr_is_visible,
+};
+__ATTRIBUTE_GROUPS(hp_wmi);
 
 static void hp_wmi_notify(union acpi_object *obj, void *context)
 {

base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
-- 
2.56.1

