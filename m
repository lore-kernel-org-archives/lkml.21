Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598314;
	b=B66R7eb7FU2n/+s383yV05IW001uXK5sxPF4rAR/fvfBuHETl+JMiA1RBA/YkFQBpLz+
	 Ptn1rtM8GEsMQgsBjtLetn3ICKSD34Kqtkec/7zHHrDRcl46u/UNbNxMfpFcgroD2oord
	 tUs+B+hYi42NtP9Y6mKHYd7kLim8QzngBLPOUiLDx2V9dvhzJPIUITlDEG6g2ZYcfaGZy
	 QqnCFgIjIWFUHQ3A4T3iOV3iMbsngXsqP1Cx4RyAZfWWt2qCmc3IqvRnm1x9XftIIsmpI
	 dJHDdoFsC5yI73QNrWxic6RJyJy8tvMrJaBicYV8wdyvrEyLsroKEsVcOxFaQwMfw1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nwvbt2pwP5znGR2sETRD7dwTID+/d6ChtZ7624wUO8I=;
	b=HgMUXPzQXjvpeDNLPS0j8IMF4zibbty8RjFalzO+3yvUZdFPpQ4jyOzmiQXdizvI41u4
	 017bw9aC3G7yAAffb2SSXPNo43JZIVOhsRkoktxHWvqPxWC9PIzPE7qj/7xZH10pS04w7
	 G3GzI6YftJvos1j5GCmgRX0dIk457MeI9cx2pFk2wHufrUMHmdHeJXRsCHQh2WTYimDBf
	 FX5e6q8gwuO5f/cBFsM6t+s9ZV0hkdHBTPdxRmnDNIGFn3ousjQ4/lCcCN5DRwfmN3vn8
	 64yyE7g1CbFlaERGuUymfNkYnxV10homsrebmK09LZqftY8gRM6rDO1Zy2AEcmCszWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L84fVfZB;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89AA60A3809
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89AA60A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L84fVfZB
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2741828a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598312; x=1797203112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nwvbt2pwP5znGR2sETRD7dwTID+/d6ChtZ7624wUO8I=;
        b=L84fVfZBEtlddPV4k/4ee/UOLMMWXb00aoxc530RHkN/BCviYaKnFixC28cCB41GR7
         fo2d9kF5G/fndTnohUs4LGa+OqZSLIXrHGK6POqLD2BNxVl/6fGCxgiNu+mz3HKQ4yB6
         Z4rcSu5CeRit72fGQ3yXSBNQPgWzHsF+DnedHkpxzCZlJ2x3+F0xyafMDZtiBgdeaRM6
         BFvwEvVYtxl7IfsqH0FOCb1UadN4Cml0+CIZjuKENunB9qFH3PGLhWFBHV+gLmKvgEie
         BApOCMzh/UvrOXyAkB8ZYgYWoEU6QWgVs1dGW7ucIw18QMJGe09CmQENcYZ5PgaG29f+
         0a2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598312; x=1797203112;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nwvbt2pwP5znGR2sETRD7dwTID+/d6ChtZ7624wUO8I=;
        b=XgLBBZd7IFZBNwFaG6CY3YTzgTznNe7+pwKVGgTlbOr8UN25R8uXVpSF8OW24HVveQ
         hjfuwIBccTYVXBMRpYNLkN9odK78PpF8sMYDvK8ZU/AFeXHStLbJx+RxvRPtCJTWqpFD
         nKtw+iSQWqcRyG1W6o2WmUk7ulob2rsS71XVqpamocf+gaKJjPjfFXoIo/9s2QdVZshy
         cSertyiNHD4Q8xUB1XNfZ3g4Ydo9he4nO4x5dmB+kID8DoEFGUtIOLJ3Ui7GLrNxfbgo
         mbiBD4G14ABPeK6gVHbeWue93OZXWXAKtDJtwUq4h7bsqjVyFvhxzRXB/ZeJXHkwS5YE
         GCAw==
X-Forwarded-Encrypted: i=1; AL+hErEiZC6QXA0jPe5jFitjoTrCXqOhp8P9xIuLFAzzg32e16q8iTJpv0b00cPkNaql/w6DlDGpWD9qBMsj3zw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTQcoPsvMXMbt4l5z58AkCpcODEQHguVRhBd1gYQP0U51WriWZ
	Qr2Kv8ydHxOTcfJp1B8BclyPQevS0gHkmuTKQiJTYefFw7RW4ecO4BAWbayq9lv4buLniXzmXwP
	oIchfmy7g
X-Gm-Gg: AZFdTZeI2PdqbIUKmxrTRjKX4NyxfcIm7/wEsiS5hgHso7GAGsQd1UgxunPuSwDg0VD
	n8uEZaHmgc2jYRdrR/jJWbrluFOiXo/Mep5+H5FQ19e6xxxLcTvJkVOcA42aCJmqUo/kF4ki54j
	RZPVV35tm4H2klsJMQlmH4jCZnOlFC1qSWybEEhzQK9KvuVRrNeEEM959GIVXUnF8MTzyee7bbv
	j7N+l1Rgr+CeJiohLCSPzYuDehYwQGNVn3ppBlhPacw0K0XUUWQQvPNLn4RHtWU9bEXT9H4TUR7
	C6kI7L0aN/pomrFFpwpHbSGIxNeynXBKd5W3r+MFR1Vi2U1q9pL20cZa8EW+TFJBFUH/YIrinwY
	QdDuLwaymkv8jDWUaLoLGl9H/vgxTRCIatXQTBhUlXmSAXSe9OBjIxsj7lJqcwjkx37qRQiM+TR
	urypbBE4rDK4+A0zftLEQL2763hCUPGOuIzQ2UnoMU591Lpg+P69Q/PdlFB/kPYwV/e2XFtmJQF
	AZD+GzBmibXXB9y8vut2KB7LhHWgtBXnpnsURS1gC6XQmOnzCzBVb9yjbde4qPzYWcpzmRaORwa
	8BKkk4lk+R0vbyxT3eGptj5BsxzWamwLAgwC66FvhgQbUTD7b7Wio6Wsod/gP3DdsY72+fVP3ap
	Jvxvj/WCrF1sGfovQhtBOYlCtiWypMJTD4mqaI85jJowr7320NwL/l5XDWFQOfkVYDJSqoJRFQB
	KRXP6E0Fqef4JDhbrbJ5TSSA6+ZeMfDVYJhVyUCgbQoMhyotF+M20rEu72xybCqWxGAodau7MEP
	/n0g5TtkrOC+ML4vdjB6YUjoesKbk+1XVFapA0EEiqIxh6bAuRdA0OXnei9Kktbv4kS/e0p1Yr5
	LJPnw9DmFicgKy8Yx4q4UyVeU0msnGPWmguhg2GyBnJu
X-Received: by 2002:a05:6402:c746:b0:6bc:2470:e2f3 with SMTP id 4fb4d7f45d1cf-6bcc1c0cdebmr4766154a12.31.1796598312364;
        Sun, 06 Dec 2026 15:05:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3eb9ebsm368108866b.47.2026.12.06.15.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:11 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mailbox: qcom-apcs-ipc: do not unbind the APCS device
Date: Mon,  7 Dec 2026 00:05:10 +0100
Message-ID: <20261206230510.629957-1-julius@bairaktaris.de>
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

The APCS IPC device carries the doorbell the RPM, GLINK, SMD and SMP2P
edges ring to signal the remote processors, and on several SoCs it
registers the CPU clock controller as its child. Unbinding it through
sysfs cannot be undone safely: a mailbox client that is not unbound
first (no device link to it, as with fw_devlink=permissive) keeps a
pointer into mbox_chans of the devm-allocated driver data and passes it
to mbox_send_message() after it has been freed. Removing the module,
possible while no client holds a channel, unregisters the clock
controller the CPUs run from.

Do as qcom-ipcc does: suppress the bind attributes and drop the module
exit. remove() stays, as the device is still unbound when a supplier
it has a device link to (its PLL) is unbound, and the clock controller
has to go before the regmap it uses.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found while reading the unbind paths of a CPR power domain driver that
takes its APM regmap from this device. Built with W=1 for arm64 with
QCOM_APCS_IPC=y and =m; the module has no cleanup_module.

I used Claude (Anthropic) to help write these patches.

 drivers/mailbox/qcom-apcs-ipc-mailbox.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/mailbox/qcom-apcs-ipc-mailbox.c b/drivers/mailbox/qcom-apcs-ipc-mailbox.c
index 1a42b4712ba5c..b7d5f224b8262 100644
--- a/drivers/mailbox/qcom-apcs-ipc-mailbox.c
+++ b/drivers/mailbox/qcom-apcs-ipc-mailbox.c
@@ -179,6 +179,7 @@ static struct platform_driver qcom_apcs_ipc_driver = {
 	.driver = {
 		.name = "qcom_apcs_ipc",
 		.of_match_table = qcom_apcs_ipc_of_match,
+		.suppress_bind_attrs = true,
 	},
 };
 
@@ -188,11 +189,5 @@ static int __init qcom_apcs_ipc_init(void)
 }
 postcore_initcall(qcom_apcs_ipc_init);
 
-static void __exit qcom_apcs_ipc_exit(void)
-{
-	platform_driver_unregister(&qcom_apcs_ipc_driver);
-}
-module_exit(qcom_apcs_ipc_exit);
-
 MODULE_LICENSE("GPL v2");
 MODULE_DESCRIPTION("Qualcomm APCS IPC driver");

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.53.0
