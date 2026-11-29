Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960056;
	b=N8aQFjamZ/NZwRAiXe1ORW3iN0YTpnTqACQfnBQv6QUeqyI1KWsMCrxItxm3NH/4l5ee
	 2ZTDN1UQV4FEnEhLk+IrgVBDTgFkhLROJoyC+Q/WJrFQ1stRAnG9D+I2lsCkMbQ77wqU2
	 omGGq3J5cRsP9ytRJp9f1iiEo/oZNIRRfGG8k29zvFfP/cSr4ed/DS/UT9LIWioKKQktB
	 VeX6VJt+ZvpMRDuy7uuM5whFJ4bSJneIGLeB84lHrwu2nwPsYMNWtrtWM6XY/VovmDRZH
	 rhAE/wehdQoQE3brPLJ7r0k6M2tIcoiUHc59pc0UGmQ31EqW/Wj/ZKRVu7XpaxQ2HHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
	b=S262UCMDfd6iCPKjHKSUKbl9kKRrQ3DaXLDGY3sMh9gGBIJBTrWaDyWejyJXy3p0dE+A
	 Mg3sI2OeodMOhz63fcqrB8ytLhjesBF/+SJ47qhr7lOVxQA8AQNie8HT+60U5uldkPpHT
	 ClIRiynD/68aygEtbZ1H+L3q+3AMQOa4oRMgDSu+AwHp7w5wwF19GW9v0kuNCiKR91qdP
	 +JsayKm/FrHjjt4TH5MGiEv66+NnS9tEG+2WQCwsvBSQ/v7N0oeu3nOmqWg7UG0RZRtdN
	 pGwvqj4QshOroMJEyvLSJ2MIJwEjk+Ccf0VLfeMyMS/6wpglhqOnKC6jEmr8YZoqCEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ultMkePF;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F80606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F80606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ultMkePF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so5988507f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960054; x=1796564854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
        b=ultMkePFvBOmUIO7TIWZZd4LpoWzgaT4Zpx/a7ed7R1em/MmZLAICXSZVeMf/CBaMQ
         hSLSvdAn2OXuMkohQMQBokmNOCzxz6jqxcEHNSFT72NB25k4vd+TkojYVD7bFjuyF9hk
         pM33soUlnXH8mfINK6kTo1AWJ3bDVmPtzhJJPyTQo+Fg1m4zOvxVct7nWYVeY7slUV21
         c4FxIrBHHsMqzBvNVgAorTrswVZoMk9QmDjYvEDvoh8gOKNU/9fRGoeI9lpVvTxcWXF2
         /JCs4xt81khkk10jO+isOIfvqbTSeHCnJoEPeTT/y7vPFefGJUbAvZs6rLcb7KF5t3Sp
         00Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960054; x=1796564854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
        b=giihXN+WNIesIe2S+SexqE25O6XLWWRN5zEu6HGbYV8lO6voM3gSpdhgWd9uVd8rm/
         gk0g1PRtNSQNIO+yDGZdqwXm7cgQEgjZtLNLrBm17DiJ0xawrxc8kthPgH8Kk7m2e7cW
         wWPtb4hQ8A2/BT5aV/jxtPsCT5lYF+PlyC6tGhVLI+0J2TuoDXwDQL1WnGq3vaY9rAj6
         AEMYnyc8uNY28ABSLEQRw2PwiR8nY9Np764/9LpLLjRCs0AH10oym129FH8L4agXLTWK
         JwvSfkcGonh3pPLrXVp+D6mMQ8Kvskzu1PUsKGQFZpAxLaGnuzyTPj3ZC5Srku6UHZhO
         wdUA==
X-Forwarded-Encrypted: i=1; AL+hErErVgYRGek4UcfCUxwe/Bc33zvdglY4D+w9o7lZ0yVOtISj/vMKfdkdDFsoRwOPZ5AbaeiHf44UsfQqLFc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QL/2BNYvwAgmn4pVP8sTvhX98ViOuYqJ5Cpk2A0JUy0dC3CGN
	3D9xq7HdiyL+sLOjiDDxyvlFcY2J6HQ37cTfYWbZ4frKf5A/oyNTwwh3
X-Gm-Gg: AZFdTZe10QN9h2ElviM4i1/VnEvspId4/1C2XXLT+PDliypZUKQMgSNTxAqlehWdKsG
	rGJX33sJ5imIupNBPVU6Hf4RMbXYerBmlGWD8erPZOgrnvlY21dpqITPKNGa8g+mpxAm0Wj8uHt
	/aXK3z4dMtn5fHeS+n6lKz1xYOMhDbTeo5+GIL7t1hksicHmRGMoYBrtw21wJEphx5iC2uRGQ7Z
	O5p68nYQY1g3aPLhBESTSwwK5r3oVdnynkK9ST8LzhC5rj9SIG2jjp+jiU6ofZwMpW2Hba9UfUT
	ySB2KPu+HmdmB+WG3Z5UzgN6AH7guP9bcnyjdZu7kI6NRGLkWjiu4CAbrF6KcWhpBe5GMKugRyf
	0LH2hwoYcayo4ONTuqo18ICk1ocQOhZzCQXo1rboa7KCSpB29oYHDmGqpnwZiuioXtsbif8EkSJ
	jvnqmos7WWMG+lOJ09dLWNcV8n7JUfs3XvdiXpP6JVFqkOSikEQfGK8PibWHjxX8vTZQ6RQPwwA
	94lrlUA4V/Vcm+11JU17UKgeoBH1JmJcteTa73Hevp9wukc8kKpbulT4fJAk+o6/taD6SoauQDJ
	mebz9ziW9HMb2YKN2wquxeIuZ/N41Dyzup1pj6VsdCmm4AZl69Rvx4zD
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bb88807d87mr621864915e9.7.1795960054072;
        Sun, 29 Nov 2026 05:47:34 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1337555215e9.14.2026.11.29.05.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:47:33 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/5] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Sun, 29 Nov 2026 15:44:41 +0200
Message-ID: <20261129134442.579-6-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

Most notifications of the battery manager report battery status, which
is not worth a wakeup. Changes of the USB and wireless charger, like
plugging one in, can be.

Make the device wakeup capable, with a filter for the charger
notifications. Leave wakeup disabled by default, it is up to user space
through power/wakeup.

Do this only for the SM8350 and SM8550 firmware, as the SC8280XP and
X1E80100 firmware sends no notification when a charger changes.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 69473ea753f6..9902192b2921 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -9,6 +9,7 @@
 #include <linux/mutex.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/power_supply.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
@@ -1723,6 +1724,20 @@ static void qcom_battmgr_sm8350_callback(struct qcom_battmgr *battmgr,
 	complete(&battmgr->ack);
 }
 
+static bool qcom_battmgr_is_charger_notification(const void *data, size_t len, void *priv)
+{
+	const struct qcom_battmgr_message *msg = data;
+	unsigned int notification;
+
+	if (le32_to_cpu(msg->hdr.opcode) != BATTMGR_NOTIFICATION ||
+	    len != sizeof(msg->hdr) + sizeof(msg->notification))
+		return false;
+
+	notification = le32_to_cpu(msg->notification) & 0xff;
+
+	return notification == NOTIF_USB_PROPERTY || notification == NOTIF_WLS_PROPERTY;
+}
+
 static void qcom_battmgr_callback(const void *data, size_t len, void *priv)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -1896,6 +1911,13 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 	if (ret)
 		return ret;
 
+	if (battmgr->variant == QCOM_BATTMGR_SM8350 ||
+	    battmgr->variant == QCOM_BATTMGR_SM8550) {
+		device_set_wakeup_capable(dev, true);
+		pmic_glink_client_set_wakeup_filter(battmgr->client,
+						    qcom_battmgr_is_charger_notification);
+	}
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
