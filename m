Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673831;
	b=MW1fyfYzmN7qFgrhozuwlVB7Nqi0XHzYBhGRRvHAFsGLYijnrz1fNG0N0l1qyMXVzWuT
	 Kg88wLAv53euIq3Y8LBQqLdcPjld1uSbFXijld/KoB4G3Qsgcl9zD3VO9Ui2mymajNVdh
	 7XyR6n8xpMhYKx7h6michQdFWJRjYDinqw08PW1O/TsdljtEdJ1Mf9OPqU5zIPk5Gk9lA
	 BrnpAwDFItTky9PRXA8Wi/RGIY6p3AMyYh8h9544HDoS9uDK0fhYzlPSsnS+HHEjiUI7A
	 pAAiIHV01tgIigHnFwytMmypW4zU6yP4U37htFZb+PbQbP/MgjNfpaDHQOa4ZZjF+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
	b=A1K6FbHoyVP4YNauPP5jJx0/ajMmbwTxgBjqiH9oNU7XSJQVbLIVrYEYfulR3tj9t0hK
	 XV4tr08uSQLYvvqfQr0Zh9DFy2dD5PTZsU07TxdzyQ8/EhnQgjdTEGQOGZk1pzO9fLZVi
	 XLnbXdk4rN1poGYj/+C7RXo9dgrPlPZW3zrYQAhuDLRCJuoDBtM9sdVUw4qTxV1BwVrWq
	 Dc865MPOxMxIV8zFBgB8EIR9rhCNvrEi+SVoVNn02W1Tadma91PM80Tny6nMa+/54XJib
	 Qqj9/roi97CmCZAIkYUjGEX9Uow54JLO+MbD4MJbr3kG+lY4JODKVa70ZDmHU2N8zsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B197606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B197606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1922159e87.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797673829; x=1798278629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=KstvsiSfnQD4SnKzH9g9qO3l1LhrG9cts6rQmwmQ4HxJhiTTwHWXVRAotQkwrW7oR4
         qTqqBC2t4+dTA4ZOyXa9sF1NTrB/Dl3ksjQhWbwYab+vdqsYQ5nMbLu2gecxfH9Lr0Tg
         j8hxZTxOmcB44Q1EHf3pUU21tIl/bLtf6F1TaYo6Yv/kACk6Es6/IFt9tI3owV3nTwov
         StOGXNDF3OJeExFIHptWdEuwMLQzSW4ivBbrdRKJYNNb+WzSeXXQq1B9UL0npvchDgwa
         sLth65CV9la5At0gZ/EyO4myskH6ZIBnJT9dq688iTsYIY3+1gqGQzoTdEhR+GgozYZF
         U5eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673829; x=1798278629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=vMlXjIn//XAO1r7Zhd+xu7FLlhqwct/oXm5tgmQTBTg0VkgNk/+sFQYbcwVssnVEkU
         E0dRh7RIYqMcvMQN4K1ocNdufRj0FwkLt4RCwhIyxDpEJ09USv0GRVMIK5vSLpUlocab
         mjeMnuoomcT8gO3TlrY8CShvZgqueSTEIK/YdIXagH/yJLtv0TYP6SVcwU+c5g3bIEB6
         sH75wjsp2JtIMMV8vOjlhFBU8Ijwe4x0DoNY+BteFpeCcRZeZKUtMdCnXqiVF4k6rAVT
         XPhENVRH1UZKU76BaGpQLCmQQYqqISY8jc58OgbWd7QjE+yuKe4gmeqX1uBNAc9C5vug
         ndgg==
X-Forwarded-Encrypted: i=1; AL+hErFEPdn5RDmSN8SbxKIBSvvxTMelpUXX2DFRb597sGDe6J43+cCeRUN4ClG7onAfQJY4B0f8c3yNQHsXYmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg88T22pkr75OgfwxOYSjxCbjHHf/623uNnx2kdKfeJeFh6BNx
	vBNRoVRVwKfWR+aC16+GPANm456bW9ayp6yhACAimuhMQnLtRmM3ql5e
X-Gm-Gg: AZFdTZdhL0xRs6+5LRTCZkfy7hopm4aYk/T9Zd84P7GrPZt4bxP5Q9EQsg3/qv/8WHw
	gK81eXmtTmApldF7eF/jmWYuLBQkNCutozfxd+TD/uSp7STpxxy4nR5rLuYLMR37IOYg+zwlVHQ
	tsKpncLHcUtgO3zDamlj9pd1LJj6UL3btJxDtviwrIt1lbOPCPbjQEqEnv2n5ID6Yv5KIwrUq3i
	Vf7eTS8+MD6tAZQ+UPrD7Rq2xv+ZNq/5VbeepYP2w6DsvDoqUrLWTWLwrB1JqUq1b1AZJ9DHOPL
	zavr/p+dAZa0YJJfJsSXt+SgL9DsM5XQPwLCKQI7nD4+vB0an9MDhLzAvViRCsW7I0Y+sWmnIA1
	oIFHKuc+kpWjQ9ZuPkXW3qNCiVwIdY6vFtp8L0sVYZyFimfX6URkFF+k4nb9C/lFI22rzDvctqJ
	Bp/scCUPXyPLtUSVFhQJdXGADyfTdHTMFDJ4+Nn7tZvHw5giTMFuy3YEUMOUYPCw4leMLGxqfKJ
	drmGv9lKexa7fuvbTYwxs9GOXGKI+daLPkzNQsPhlxyVOBusfLqq2b6Q7BT0wmuNRCfBbUKKRvA
	Ir+bRfDMRbDpJB7Ya7J+MnCP+3svtFgi14gMYKr8x+cZGQn/EpaQAwyim9GZ/XnMsIiAB8C72fW
	RSGJLMhcQmxmCftu59TF0xYrMDYAPkkTBpsJMMdrpqVpytVoE9ZGcGuA7gEzBU4KbUoVViFiKr4
	9ECQKzKsW4IGXhK5wTiDXnDONUOlUeXG+3IouZEVcAOE1yWO6xVok1
X-Received: by 2002:a05:6512:3b11:b0:5c5:84d1:4b3f with SMTP id 2adb3069b0e04-5c584d14d75mr93736e87.37.1797673829011;
        Sat, 19 Dec 2026 01:50:29 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm3766551fa.34.2026.12.19.01.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:50:28 -0800 (PST)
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
Subject: Re: [PATCH RFC 06/12] usb: typec: qcom: Add gen1 Type-C port support
Date: Sat, 19 Dec 2026 11:50:17 +0200
Message-ID: <20261219095017.2252365-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz> <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40PM +0200, David Heidelberg via B4 Relay wrote:
> +	/* Disable first so the state machine restarts toggling. */
> +	ret = gen1_typec_set_power_role(port, TYPEC_DISABLE_CMD);
> +	if (ret)
> +		goto out;
> +
> +	ret = gen1_typec_set_power_role(port, role);

On the Mi 9 SE (PM660) this restart raises no interrupt when a partner
stays attached across it, and TCPM can then wait in TOGGLING for good.

I hit it when reloading qcom_pmic_tcpm with a USB cable plugged in, on
both reloads. qcom_smbx takes the port as its supplier, so it probes
again right after the port registers, and its init rewrites the power
role bits (the overlap from my earlier mail). CC comes back 100 ms into
PORT_RESET_WAIT_OFF, where TCPM ignores it, and nothing follows the
start of toggling:

  CC1: 0 -> 0, CC2: 0 -> 3 [state PORT_RESET_WAIT_OFF, polarity 0, connected]
  state change PORT_RESET_WAIT_OFF -> SNK_UNATTACHED [delayed 920 ms]
  Start toggling
  state change SNK_UNATTACHED -> TOGGLING [rev1 NONE_AMS]

There is no partner until the cable is replugged. It can happen at boot
too: in one boot with the cable plugged in there was still no partner
45 s in. In the boot I described before, CC came back the same way but
TCPM recovered, so it depends on timing.

Reading TYPEC_STATUS_4 after the role write and calling tcpm_cc_change()
when CC_ATTACHED is set fixes it here: TCPM reads CC right after "Start
toggling", attaches and reaches SNK_READY with a partner registered.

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
 
