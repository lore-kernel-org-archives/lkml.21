Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845734;
	b=rysTjmAX6USzDWGBakJMiXiuEmX1P8qpad4CWJkFqaKoBEMkEcQCPckdHaveJL3uLnkZ
	 VI1ZAIdul6ihHcryMxVvZSfco4d+FAwehx6i05pKEeKRjNr3TyadhxF2qkWa0KZzLsmrE
	 XJvWMeILAG0278H1DiKd5z5pT7AuO/SsaR3+qAjDsjyoOLg982ncPIQb7S1G69utEIc94
	 eORXQByuA9vgxeLTShBJuyZGiGezD4xAOBDmMFYo2Ds9niquS/F4O5rLywdr8N+/LucAX
	 +v8L3RU1M0iHsvYy7x+j/OVQSLzSDwqUXtY8ZFnNNkrcfZWIskHpf6f76sfd14XGn2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
	b=cXpH6BTK0MwzqARcXr7emEgrtL3KJlml5zniRJO/wuR9dd94wb7qHY60T9rgshtW3kDO
	 cei1ICA+e5Aojg5nM5zLgisK6Ymmo2D7PFnsaANVbh4uMhohMhBYy7nINpM2cW5MZ4vZx
	 mkh+v14Y4qultvoN/gFiyId4oz5owOTJk7pycnJ3jnVeN4CYfxrxfM4FP5jXrsfz+P5I1
	 UI8DJ5yAjDBdc8iYiSzr+uLcFWXWkXbMEnnA31sk+nc59N/OcAdmkUtUQaoW0tavARjuT
	 01qS2InupzJOi4+6GxJIQKF9BwV/p8NTDIb6hcXX05A9QEi7YQFIAI3NMcbqd+9CL4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D70D606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D70D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso2509700e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845732; x=1798450532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=YLUndYoGaTbS57bJ+TGBhiCg+gtvhAKOVHiZWS4It3Q8ISFSKW7t4MszX5az5B7joF
         6Ho77lRW3S3dEHxYuAblahRm9+0WcYSneJOl9X69iCl5GkDYGE6kSV25iK6X5uvO8Rol
         iE5XSn/bmq4kUIsqdyNEcWVcKHVkGDbNe+lAcoDAlQ88GcyZpwY76ldC/bxh3imp/H0G
         QYW4qkk+zkKgUbuk3N5pc1oBlVosJ1QRJYWm9V0cqHucvCx0VisXTb+RTH2P536SZiR4
         vUFP09VWQJfaiG3ZqoKXnCnbmrpvjM+DgLIVD60U/1HHGomHwM1em5baGyfvGdxv03Xk
         XH/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845732; x=1798450532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=ryQZKlUL1nyPS78a7Jg3M7qL287Qh/x5iPLXGFOoRzOcTnNDqec5thoJyMTn0aKGKs
         vH7Aum6ecvMFLfXL1REza7niUo8tZUTTrrYp7ElMCB1mU8qakYtXkhob8MFFUYPvkEmx
         dTLuepxF4IJj9w1sk0Nw0XHVOphv4nQ0PLEeInSzb0pUif3F6cuxj/LEvDcmVBxwB8hg
         ld7rvc6Bvh8eNW/IQGq1egjTv7OynWBBMyGNki4HYSechHZewniLhrINhSMqKLveEwwa
         sKdnWZaIx6W+xb4BHf5X3OfDI41lfWB2ciM54ZonNYYNMCTTjBnKLrhy/fn7KQ80VTwf
         f2Nw==
X-Forwarded-Encrypted: i=1; AL+hErHduKvaCjw2D9jYS/CdtEbHefAyxiyoqd0b7t+m+1SkhWinjJnTnIhgvDHZaWKjnMZlNOZ+X8HW5F6vzoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk4B+mVpTbcU4Ogl1jYWVAse57Z80na7bKLfu9r+Dznur03BgH
	75QrVYOe6bDhEqBrXo3qAHm6LDKBzAm4ovEPZlGJ7niIB3Xbx1IzMYFMFHehb7KV+3s=
X-Gm-Gg: AZFdTZcEBRU27ScFFq4RWB6TsPKyLzyl43Xtn48C2gyOuEoYGOSFIK80uTUEvbolVy3
	xaKVTJNtJ923zUY5yneob1a4MAO6sIalaGdk0n/5DB47X5HiUXs8eYI8tYL5P5IuX/cNqR5tYux
	qNHqD4GCn/5R8UWlzJ4oGBrYm6VDev7V2IlU9A+HOBATULNcIFW94K7aQTnorhdvFaTceKNuM7G
	lHECYtd9pxRLcU55+5x1uYDpl4UWq3S9aZnNHyZJvCMUsmy+aEv63UgdOgWtyM/HSyGVxEH3tEQ
	HSbGJlIaGCMFu54Zag182jL8Y5cZ8GGgrWZ6ch5wDKC2sejv5IM+6bWPT+2ia+qGfOSzNTSNioo
	2eRkHjVb9HwQjbBT+c76CDHrCkDuZeok19FcmPG0mbYNEJnmVfy5eawf4kc2IEWPSAzCLVTV36r
	j4ltnhhXJ0zss6uSThT3fTUM7pstIb/O/jVPfW4UTmmtpA5oGxypa5ImW7H4DY7BdelS1rbYwwP
	e/GPa6pOCfMKW9QpAXVSP7UIPUy3kc0HKVyQe+1iOZgXCRPxoa6lK0lEKk6qSB96qi8YmSkWDhd
	xGaCxJBRJvZx5WR/E4HGCWs32MOEtLUyuvyRbhhB8plUw6ywrPROUlpveOHecLzKDW5uswtLNiU
	fof+WtvjsjJdlbfYkzCM4VhWVJvuBA/VqNfMmUN1ruanwC/jHmCA9J6eSKFdbOgRzDG3itV8S1j
	nrlZ3puBkZkvpGTsHm501jjfug9HnADnjR2OQJxmHaasQPmQ9pDPQOjQ==
X-Received: by 2002:ac2:5f02:0:b0:5c5:80ab:f508 with SMTP id 2adb3069b0e04-5c580abf564mr1104464e87.30.1797845731888;
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH 1/3] usb: typec: qcom: gen1: Report a partner attached before toggling
Date: Mon, 21 Dec 2026 11:35:18 +0200
Message-ID: <20261221093520.3310571-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

gen1_typec_start_toggling() disables the Type-C block and enables it
again, but a PM660 that sees a partner across that keeps CC_ATTACHED and
raises no interrupt. If TCPM already saw that CC while it was not
toggling, it then waits in TOGGLING for an event that never comes: no
partner and no PD contract until the cable is replugged.

This happens when the port is registered with a cable plugged in and
the CC comes back during the port reset, for example because the
charger driver, which probes right after the port, rewrites the power
role command bits. On a Mi 9 SE it happened on both reloads of the
driver with a USB cable attached.

Read TYPEC_STATUS_4 after enabling the block and call tcpm_cc_change()
when a partner is already attached.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
The change from my 19 Dec reply to 06/12, as a patch.

 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index b4e3e49664f9..84059abe44a0 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -399,6 +399,7 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	unsigned int role;
 	unsigned int try_src = 0;
 	unsigned int try_snk = 0;
+	unsigned int status4 = 0;
 	int ret;
 
 	switch (port_type) {
@@ -440,9 +441,23 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		goto out;
 
 	ret = gen1_typec_set_power_role(port, role);
+	if (ret)
+		goto out;
+
+	ret = regmap_read(port->regmap, port->base + TYPEC_STATUS_4_REG,
+			  &status4);
 
 out:
 	mutex_unlock(&port->lock);
+
+	/*
+	 * A partner that stays attached across the disable, such as a cable
+	 * plugged in before TCPM's port reset, raises no interrupt: tell TCPM
+	 * to read the CC state.
+	 */
+	if (!ret && (status4 & CC_ATTACHED) && port->tcpm_port)
+		tcpm_cc_change(port->tcpm_port);
+
 	return ret;
 }
 
-- 
2.53.0

