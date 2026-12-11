Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006006;
	b=lyOKIBSBkJZu+o1Cxj0J3Nmq6MtS7TQzXGHqfltvtViLxaba+yYlLED7zrxdKz+ync9w
	 XvSJXn4d5ZtOZlZITyHdnCbtcwilT7cpuhx965uqYu0goQh5XpUxOhHGVsPVXeOw8IA8h
	 vjZGlVVzHtXIN7QLwUaFd3bO2nIbWHM1TKsCSeEuZPilUj8vGFifm6fnz/X3Gm4l32DTz
	 w+Z0N45BBllI/J6+Ka9AiwsKT+t9NV7vbPN+1u2QwkUKB9IkY1oZTppXRkBd+VkQUAn+x
	 dksVXwyKyzw/RLvGKxI0fK9Jig/X5kb4y+f1ShVHsW/7wXUhbA46wqBICkQHihn8T1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
	b=T1Q6j5aaId9CZb0mUwSdWVUyQY7z/LnJ2gvdwTgqlJTPlcVF2+GoMCOWOlCWT/kAEJ53
	 iM8fM0LOkNXlspIOOnjm5OHmbze4Xr3I4zF9PgWK+G3kx2YCwHGuivT5HFKU3fmgDwHOP
	 cZDKL7K0LARnX3Gu1FJBvOgiqr3A/JVTScvfZgdN5UOnezc3LkJy/7+oLiexxwnF+RzdA
	 JajQt8+1QXS4gZKXkk+TlNEEuEsnEAdFrBU4vMFuHt9gDGDUycIAY/Z1nOA5UjdMTnZZP
	 A7CdkD3IKAw+radrY7Kz9lVQaUH9wfGx9ULVRLJvHqtEElMY8z/qPeXHvkpVJ1+/OOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mlrp/R1O";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B78606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B78606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mlrp/R1O
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so659067f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006004; x=1797610804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
        b=Mlrp/R1OfT22+FjabU5pldVMq1HAxQCXk3lEtp79qgaZ8vO9SViHJEG3cXQ4nNLGDl
         I4aoueeaswUG9OeUbKtnhP4JCKt6oxzXmqaMBY6G+8zWAymkWuIAS72wYPqY5FCrJcx8
         2OgYWlYXzvUOCwQ4UQ8gLzSayoD1gMh3PRfnbjMkPJI9LAhKWKbBG+ju8svVvwc0jC3u
         hDlUBIbqDCmLoxkSCf8ilxFvbnbmX8Fr0njkbVpDg7bFW3f+eIzBqKfhcoTETMucT1mO
         zD6Td41Otz9iogkEF+0tucpbdQFP86iWY4sPGekD6+wZy6o6Mba4Q97hh876do3HHWLq
         tqKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006004; x=1797610804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
        b=YKtKSQmP9/4KY1ktY+iXR11GdBOzJQ1S0ZMNbxcxCnu9JGwKUXy3nGWWfCFdqts0yB
         DyATlzXed+vlhzmNfmPvt5y9PpJnESdEONP11JwCwqjllnGoTX3Mf469cDNbm/niMn96
         43s8iCgWzFioAgYAn1HMuF3gkerI0U/47CaOAnb7lUS3u8poQYLr/dX2aI4mvw4Yr373
         Tb6Yh7JZunh+j0/dSwTygVHkhJqJxDEzLNsjDWlFJvVwywJ4/leoYd0f2G/bZDMNM0xd
         Ga67Dpx4k9Nw4QYLPOtVHr3IEmmJpB0wi46B4baBQh/N1vbgXF5OpyiVRUqBuluvq+q5
         UCNA==
X-Forwarded-Encrypted: i=1; AL+hErFiEYdaKrFw6Vs2EB5jxQ4UNN6GwUrf/2eD6zXmCKZB241Q3JqetAxIvcBUKLe0t5XPm5Q97M8q3QeSrxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDP8IvZPOdqDGzaXyZLOIK30jxD1qaEi78layEaa3rQ2wbtQQF
	yFDy662f9pCnNkaST/YzQIykL9G2M1ekog0vQUSftzcSCPW/T1ihyqZm
X-Gm-Gg: AZFdTZexl/GirP7yfrHZEi2BbA+0+L5Y85AxeZ+toBgQGNPxr7/FJybnu3OYCWD4UxI
	qZu072rNTDRfhyRJWBI71VqILM6J7r+IDDvV++3YwnZPABgQevQmet8C0XKe4UVH/EnatBkdDID
	OzDoyo5CQsLjZ552QHxtqyEIgTXU6L1+baehcuB7XLyutPNetr0+b7/vDo3UDTq7b4ssCvM5ede
	0KlKzLCn/DuPkIDIm6p4BANFqKHJ4KCwa2QEdV+UgXXTa0wLqYoEs7u0s3CESWPM0N7wwK3GY5n
	xxdeyXDcJR1ggOd7+KrhFPTKNhYHsYp7JD0nRM9tTJDeMU/jRuqH3yfNQLPluhWrWf+K9cC8x74
	yS70FyF35cal9JuMAbAoqVGg3D5qbBhpuWfDEWf837DLS+7ShJMRMahTkTiupFZ43TDPOd4yQ1/
	qd6CFmQ+j6D25qngBAndaBsqgHgi/UFKDptudPgm6CLwoZ+E8Oz3Xe7rOriigsVyVqGmhyfsKXx
	lVo2ub1nrWOxXI+osa38fNx6AYSejsHxF0r/w5KliTUqHJwzYDXhymQhbazKW2P+iQIeoi4JXxd
	rVW4sK/636dW7WKqj3lyLCaO7Ow+F6MRiUEG5CiHVQbhXsvHz9UJw6rKaVeW/7x/skg7NgbPOA=
	=
X-Received: by 2002:a5d:5955:0:b0:4b8:6c3e:95e9 with SMTP id ffacd0b85a97d-4e33f502058mr4044701f8f.28.1797006004323;
        Fri, 11 Dec 2026 08:20:04 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b90sm6388213f8f.1.2026.12.11.08.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:20:04 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Fri, 11 Dec 2026 18:16:08 +0200
Message-ID: <20261211161608.1773-8-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

Do not do this for the SC8280XP and X1E80100 variants, as their
firmware sends no notification when a charger changes.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 69473ea753f6..146cbdd88280 100644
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
 
+	if (battmgr->variant != QCOM_BATTMGR_SC8280XP &&
+	    battmgr->variant != QCOM_BATTMGR_X1E80100) {
+		device_set_wakeup_capable(dev, true);
+		pmic_glink_client_set_wakeup_filter(battmgr->client,
+						    qcom_battmgr_is_charger_notification);
+	}
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
-- 
2.43.0

