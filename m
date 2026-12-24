Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154982;
	b=cZaQNvjLsatFEfdQTgx6LC0zxuOXVkx4cX4F5YWxIbD18mwyzlEafDEG72asvjiJbu8/
	 R09NZBv2hJzmPM+RSdBp2VTdhKQntFh96i8OF5wV2q+99DG4srRVX5DY3nsmTqdi+cVtJ
	 5beIclp3xanwenCklSUIQZQSUBsO31hctvmgHRMmAJcr3LvzrI4yLPUxkKiOl1tam8Isi
	 VgW4wbYeecVIRuvAVD547O/y3bBZT8Vn43v0+mf8nDLumvJUjdZJCr3M9GcDa6M9iL+Z6
	 ECRr9F2J3MS1wDuMfynlBna8D7vqTGX8vEu1zuM6Ma1kwQ375g/X+igmgPHqihPZOEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fEQiwgEc7Gv+ZexjHtt3bLlGve9wKv6AW1DZZQiB85k=;
	b=4ZjTev6KRXy2b1DXzQdDWnP1dofENYqCd2Bi6LwcLxY7meNUD47de0KH2eQaO67PlO88
	 N0h2KBaDRGhFOAtIxwVBgau9yQ4MNcsq2fCesxfPcbX4+An8xlwksWi8Qjhfh9uqwWsEP
	 7hks6BWBnvw5uQPg0Pm4kWDV85a7j5nyCYavrk2MYpUd5sZUnRaElASVjnl1+qacpAn1M
	 h8xwlYHK34Er757sgU8vVHHit4tTtfKJ6lKJsRJ+7v9nAWbL4mJWxGiTx8CQEy4wc2GRj
	 tagNIUX86b5a3yqRuE4T+cMfOog9m89iRanfHwRLdK2dtBJPrtYSTafCf1DBWhP/KwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sku0OQwR;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC9F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sku0OQwR
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1540b4945so280508f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154980; x=1798759780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fEQiwgEc7Gv+ZexjHtt3bLlGve9wKv6AW1DZZQiB85k=;
        b=Sku0OQwRd48+Or6+NuhjypJCCY9d79by3gEfAxxu/KfJBmQzudOds6IRyAlGZjAHbG
         RK4WP6dPeBk8ww9KSF0ZrzO4UsXRoX76aCAEWkVdOdYVzFPnO3OU5ze8Qqc4ijFG97W0
         jEbdrQ4KIxjs/P5WDKrxsEAf6wv8riCZ4RJlIOeXzrm3omIAA3sOcC8mXuSZiU0GdCUB
         phuZhK95XQmUbAxXDvujILVU/BOFlhdbgl+PDH3N5iHlrfOj3ZQrt1c6K8fufqc9ccbI
         wE/4pQh0cnSfGztnpz8Mpt/B78Zc8MzGN1VU2FftfHdcfxvwE2Wf2OSwjCHyqQ8R8en5
         VXtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154980; x=1798759780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fEQiwgEc7Gv+ZexjHtt3bLlGve9wKv6AW1DZZQiB85k=;
        b=OOjE6JWBRUUL+Vag/+3Vhsl0a9OV0uEdAw/tlzWZEveAUduDl/1pSiXgrlXDqoBxI8
         O1oEimUZHWGx87X27ch7N1rUv7xqMKnMwaYUNIuZF1vLHRkMKDl5fhoiXSOQlf8fbjOm
         ilDGUsPILU8fU746PCbwVphi0/hJboLR5NteVd2jrJ4LzKZwwYXs0GN8Wo+upf/XN/Yq
         usJeUfDfidO9jmhskuHh+jEy8TuKZJOauUSh123FUf3WJLVLZg6gwNzIfZn+hxgHNQH/
         q4ISKy/eGbU/fYgfoMkKvnKrESu0zb3D70rly6OoxrNFwOSQqRMPxz3ifGUiCEiyC7bf
         6vcg==
X-Forwarded-Encrypted: i=1; AL+hErGB+sPE03BYigDe+sKTOWEZqrYES9Vlco91jHfvOoAI9tX14C1f1gDH4D0botBKxKpDIkDqwpCHqFiKZX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1mpnmbs0qsq/ARCffp1s2SwlzlIqDak/dLsADK5YRgSzGOE1E
	o+0EYCSXybdrISa/yusiAQs5g9rMfSqEbRcsHVIC93w3DjCCcpAiQfNK
X-Gm-Gg: AZFdTZdMU7uWrZbS1T3JFvuBORWMWJetRV4jItp/JbfSBOUpgFNZj0mbEcE1Iozdt4b
	J8xxjUkuLm9f2u41cGXhvzc6zXKVX8SSR9GiLxbYI9ZsjDaJ0g36b/+5ZDV4b7B0ux3LVvGCKmL
	pcrwe4vw1ljXMTJER6xvZDTVKbIEpPffbNoyMBkTL3cyugDo0bfg77V6Y9un7yzn4zwbSeoAhxm
	IQwQQZ6FBdj2RkaoFA/2gg1lbvVdiDIHk6rwG2abZ+ok+HhbvoO2PTXbOD2t7xYzTjEt0wUDdmc
	1e16dAN8So1ikCOarvLVEy4hU1fOF1q9QLSzQut9EIVMSbOQR8pBpe6iD+OcxmPqeQ9UmpqlKA0
	LlG8Lwa/VycDEKGBv0Pbw3IaLn17NO3G7sU1RKqaRqj1RbH1SgHw819DL506cI4ZKSvWwD7UxDW
	jZ8UrD8ZNI5eXQY6YoihzDTAGyeqYWFMAGAWL62mI/iuNEemF/gecMcUDvZ2vn3d6p239oB1Iru
	8kmaTe4hREA5xZuV2hHw7pzQ9jvB4SvTihDXR1YBoqVdKfxH3EDRdQu2v/FxlIyAknn+nEipBlQ
	8H8kqNboqSPguX/h7M3DIXm95Kvx4mT/Diinv+6tnXDiR1UPkKE7ysUyJnI16Cki/mV+xORcaWz
	XB2RePC27qAwkrgayAtbYUNYxbQey/qpwUs4=
X-Received: by 2002:a5d:5f47:0:b0:4ef:f30f:28ed with SMTP id ffacd0b85a97d-4f00e1e60femr17585933f8f.53.1798154979980;
        Thu, 24 Dec 2026 15:29:39 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm24695550f8f.34.2026.12.24.15.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:39 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] platform/x86: Yoga Book headset detection and haptics
Date: Fri, 25 Dec 2026 00:29:32 +0100
Message-ID: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Windows Yoga Book YB1-X91F/L needs a TS3A227E headset detector
and actuator properties for two DRV2604 devices enumerated by ACPI.
The companion ASoC series uses the headset detector.

Please supersede v6.
https://lore.kernel.org/r/20261224213413.404893-1-mauriziocasciano7@gmail.com/

Changes since v6

- Keep the two x86-android-tablets patches unchanged.
- Track GPIO provider references by client device pointer. A new
  client can reuse the name before the old removal notification.
  The old client now drops only its own reference.
- Initialize the software node at its declaration.

I tested both series together on a YB1-X91L running a local
Linux 7.4 build. Both devices bound to the stock drv260x driver.
Before and after s2idle both reported status 0xc0 with GO clear,
rated voltage code 0x51 and overdrive clamp 0x90. The two
calibration results were unchanged across suspend.

I tested client removal, overlapping clients with the same name
and provider references with simulated devices in QEMU. I did
not repeat tactile tests with this revision or test the X91F.

Sashiko flagged issues in the previous revision. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 47c288728a64eb14e1a8f739bcb6309dcb0173e7

With Best Regards,
Maurizio Casciano
