Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026644;
	b=YGpPbhgZnPjX70Md9Lqcceozc7LdH9zbtfUOK70hk1kpxhXh7WKgNelwIPgYTHxKzE2y
	 2rSUGrM/cvBO6rQwJ8+Ms16nWeYqR2Dm0g9nFe/9fpiT6owQvEUnoSJHw0VfwIQKQEsTc
	 Ekemo8KieKKzmEslAPQWqCweka1ObhD/fve5iubPRkPy5eVVWvcJ/7WxSvZt7rZaw4JWV
	 T2Wl+vlkw+lGYP4BB4c7u7UF65N3jM2JEpBk/I6Kr6s9BkDOrElDJtftlaTSwcxdMYmim
	 F/B4dq320gHwLixS9r/w/LSJh4r1kA9kU6LJC32qkyVKRjwmmkOjgfKpJ/dGzy1PdZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9F9njSnDO94fCgX0N0wlJA+yjipk7vDAEXy2El4pzlg=;
	b=hG3LGRuh23nIUBfcgbDgTf3lsvFutR+7N+bRVEWbdyJdQDurLP/2hKYiV58xz3ewIX+m
	 3elYHiemsKVFfWgvE28g+l23vSykvMIJthZI5OgOrHAoyKg9AFp0PhizHHi797z0BLgfa
	 eByidxPQCS+/52MyOZqFZZ8VwJUKHjceIy12Uywpa2wol75DIgfmRfkqn0PSMA3IiJz3r
	 T6WRNzeZ3xvy4ytAgm6S3wEQUm3HZ6pRwLU+TX8a+fJZFLHBoUhMB07jlelIKS3ImfLRc
	 6jUfr7jLudiScdm3whAvxUuJKw7Ty2IaIZIb27BT4kbPGNODUHYkwScdRHOkiXgxGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sbKoDs/7";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB03D606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB03D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbKoDs/7
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so13193285e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026642; x=1798631442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9F9njSnDO94fCgX0N0wlJA+yjipk7vDAEXy2El4pzlg=;
        b=sbKoDs/7ZT3fURzg6TamWZfQdXcHzdf31A+TnXe//KI8n+e4dpmFGHwVzvbxLmEJgx
         sF928kHalDGb/3neIWVXmQYWTU+com0sCofXGv9UA7vjrI/6ENAcaOqFJsPM+8HFqrYB
         8OrRqbUW3F+Y2o9mDoVBZc3Xa3x5/fK+2AOk7dJS7FDLfRZ5GdViCKut6PbbBVCKOg7m
         4FDJ2ultCP1e3e68zePkSdojS4l0jzftOwsdasc0fbhtJClDAvxim0/ci+PMNaVDg9ed
         Oy+V6vfIPa3SsSaD8iM13FhgZdWod5TY7taW2Ih0Vo0Hl2ApS6br0cIjt8hMJeM57pD9
         C6aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026642; x=1798631442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9F9njSnDO94fCgX0N0wlJA+yjipk7vDAEXy2El4pzlg=;
        b=Ee80Ohe1DdZOe9RO+nfGwu4yAKMTnCUVvFBj4N7+BR2g2HKnUNJ/G8B0ClW0Kw5mg/
         N6PQbMujWZBQKr8OS6+i2UFiiEJUfS/7uwSGukQstZh4E8YyyeMACSMJrYvbD6kxUTOX
         Y1xeklhQo/1FHt4f30ZBjTn9TO6Zqxow0vthmydNRLlxEeTa0X2yv5kQUXyQSECRUXxO
         szDUQqWFFGg2QEawoTEMbusChm4PWYfQ4BUjPT2zv7UboDO5T8D/OWRvqsH4BatYHuE+
         14HZ7Dksz0rfP8rUO1//6HATvwB3iKP3jitLIrRs4wXll8i1a0GFxOqdFKcRXdP7rwjR
         oxgw==
X-Forwarded-Encrypted: i=1; AL+hErFb9M23UkKMk1ebIPyZzwCYvC5D1vCG8sJA3FGxsf+8dzITX4mtMtnnbF1Yp6JKYZwzhkj6djB10ODcFI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBYc7S0TMxNf746lMOC+VkqqHTteUh/YHvQAm2XQjh3xnNH8YP
	cJKV4WDr3P09HfwyzJsWqE+J4V1BcyyzwBMZU6y5aynnKTCoAlif2doV
X-Gm-Gg: AZFdTZeJJyldbR0kCcCqFshFHk/imt4iphhvb6qNe7kjnN/MNHGDEvHodp8lKf1uN+g
	2jF+rupjTMwxvKgY+pSYJD68FZk1c1iPhVqpPp+KIbj9A4Wvrs/Bml5bpNtRvlBjTnE7J8UUq+d
	JUm/VIIJqACN1/a370nii0N69qhpa4D54Wdnnigw1IDCKKmPqenPFZ7MbcIeSMeYAJdZMqwjVuW
	DNQLkC+w6vaYbULshlkRhINuWfXFBfmeIrRJRc5GX5F4Eo7fPGKmcpyc2mHNABP13039qK+oc+J
	hSxpYnqX8Xl2My3R52gag6LHK/XvIXHDedmVxVRkjogwy7UC0+am/iZ/7RtObCIEZOqQjkPAEBJ
	LAVKLUbcmd3rzvlZMD+rxAaaX9VvmiYpylo+xS6PyZrRMV2UIOtBTJBdWzuIRB8V0PC0HbI6OnU
	nAnSe4bftW7u4HOiTEEiVZvhDejU7pwk5TqigtWA5GyQ4ABSllHUjVkw/h7JQfl3LGEK++HUR7l
	E4X0eS+vq/dw49KZe4gfMnGwRDiriF1UWpWZYn3ZcwkpVfnorvePiGtbSxgBHMWs+YYnihkqpB1
	lEOFev51gRRWwRmvxPlPGlu1CsuB7Rho0fyo0MecDeIBJ2iyh/7/fzBhOSdxqoanvaPEJaskbuY
	RfyhC5/A7L1spjg0LNFqw
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr107800545e9.19.1798026641938;
        Wed, 23 Dec 2026 03:50:41 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm31308267f8f.9.2026.12.23.03.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:50:41 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Wed, 23 Dec 2026 13:49:26 +0200
Message-ID: <5a0e4c2573230ff1a10f40e195d8f957bfc022ee.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025836.git.tvlad744@gmail.com>
References: <cover.1798025836.git.tvlad744@gmail.com>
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

The connector work and the delayed partner tasks can program the Type-C
switches, muxes and retimers. When they are queued right before suspend,
they can run after the I2C controller of such a device was suspended.

Use freezable workqueues for both, so that they finish before the
devices are suspended or wait until all of them have resumed.

ucsi_suspend() then does not have to cancel the connector work. That also
left EVENT_PENDING set if the work was still pending, and the connector
changes after resume were ignored.

The freezer waits 20 seconds for running work, and a UCSI command times
out after 10. If the PPM stops responding, several commands in a row can
now abort suspend, instead of running while the devices are suspended.

Only processes are frozen for a kexec jump and for a restore through the
snapshot device, so there pending connector work can still run while the
devices are suspended.

This needs the previous patch, without it ucsi_unregister_port() cannot
finish while the workqueue is frozen.

Fixes: 7c4a234bd31a ("usb: typec: ucsi: cancel pending work on system suspend")
Cc: stable@vger.kernel.org
Suggested-by: Mingxuan Guo <gmx472@qq.com>
Reported-by: Mingxuan Guo <gmx472@qq.com>
Closes: https://lore.kernel.org/all/tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com/
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 2164bf854c3b..b6c13e0dc4b9 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1603,7 +1603,7 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 num)
 	con = &ucsi->connector[num - 1];
 
 	if (!test_and_set_bit(EVENT_PENDING, &ucsi->flags))
-		schedule_work(&con->work);
+		queue_work(system_freezable_wq, &con->work);
 }
 EXPORT_SYMBOL_GPL(ucsi_connector_change);
 
@@ -1865,7 +1865,7 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 	if (!name)
 		return -ENOMEM;
 
-	con->wq = create_singlethread_workqueue(name);
+	con->wq = alloc_ordered_workqueue("%s", WQ_FREEZABLE | WQ_MEM_RECLAIM, name);
 	kfree(name);
 	if (!con->wq)
 		return -ENOMEM;
@@ -2278,21 +2278,14 @@ static void ucsi_resume_work(struct work_struct *work)
 
 int ucsi_suspend(struct ucsi *ucsi)
 {
-	int i;
-
 	/*
 	 * Cancel pending work so it cannot access the firmware after the ACPI
-	 * EC is stopped for suspend; state is re-read on resume.
+	 * EC is stopped for suspend; state is re-read on resume. The connector
+	 * work is on a freezable workqueue.
 	 */
 	cancel_delayed_work_sync(&ucsi->work);
 	cancel_delayed_work_sync(&ucsi->resume_work);
 
-	if (!ucsi->connector)
-		return 0;
-
-	for (i = 0; i < ucsi->cap.num_connectors; i++)
-		cancel_work_sync(&ucsi->connector[i].work);
-
 	return 0;
 }
 EXPORT_SYMBOL_GPL(ucsi_suspend);
-- 
2.43.0

