Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026526;
	b=WXaYRqwdjmQf4jxamOWoay05+L8nsaUvPF3nO47ky3QhiTnPFTY/T2hNYDXDsIiPXBWj
	 +jP98gWzBzD4b5vpnMCyrk8fsNZ3cSGVRFTXv4iLenOymcYt3eM+LO+/JjhlUL7gKWsqa
	 k51J8WVwsk1AT4EnmSO1Qmz+3AFHoHmTVdiHEttkG3LEEqyc2TIl4DW/BGXuXSaze45/C
	 sUT3G4pJsEw0pSvDnHjU7sDCJMXHB6B0AL7oHZIGJqvYh7l6VoDh88iYKXuxJk5fkiVCs
	 l45aTOImdFKUM2p2x6j4h9WoTvQxgbP9qyXniwSmlqTBpWrZZiHlf9zL5+1g5ukE9Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IawfKhbVEc2Sp26AUDYV6MQYT2nFnOIVc1m+2vC/cic=;
	b=UM4rehJFAJOG7lA0iCYDk5xRqMubrMRb7vLvBVDmaN5mHul4L/+wwFBTiK6JeVxtmPWd
	 qyY3HJGGqTEy/m8DxCfAJdVhqlq++N5bAPUQSLgQwod7FMrNL4AJPdO1fdnTqPs3EURdX
	 VfKDwglEVA1En2R+37qccxF2nJ5MwhC9vrpfsGPnjjrBl5wEwogVdRnZ/lC2FOIJoK1XF
	 MP1e8vpmZqpxptpI8mRVW894tensmqP+8EHGYDSVhvLf5x67QGb91FxXs8vi+Xpv3bibl
	 dB6sSAbUqPmCUCwliAJ6AI7+c1bM36NX1Jlae3CCLH6k6Nr7yJPY9DFoKERdwW2xShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqCR8Cpp;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD08606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqCR8Cpp
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1074480f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026524; x=1798631324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IawfKhbVEc2Sp26AUDYV6MQYT2nFnOIVc1m+2vC/cic=;
        b=uqCR8CppesNS7n2/8UFPd/7RXxae+dEBgi0xtrz2g0k3mWHHUYX7SNp/DCLotoc2Zp
         UBAalkrp8V6vdfvzoyIGgsr6usUhEYVUkPl9w87He9xljRn9HvXen7nsr9nWUyW1QIuF
         KybcOgWOdJdfqKBSXZ3BAc+tsM3g1e/nxJbR1AUNow/lZ8HdpwmS4SMlzH3zxr5TTlHY
         8eWipdaWxxDTVLF4RDJpX5+q+6GSbZXeMzxDU3UCnJMHc5HTckhzQ/C3UIBWnxdJr3NP
         XE+h/8TwZEgf990UF5FOQr4ywccK2zMXxWlByKyDXcoGJCabM10ltMi97pmofXiAtmi0
         TyfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026524; x=1798631324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IawfKhbVEc2Sp26AUDYV6MQYT2nFnOIVc1m+2vC/cic=;
        b=Q0jCWPoyVveYi8dhFZ7y+LDgEEc7YiToqVHxv/+iWdQgct+iynO3TsD2/yDaHb8O03
         7xrmgVbW2EYyVbIq5AlUcqTRH5F/5Mm+Jr4tB2yKwiNyvH74ye1tXJnUX9O4ApRuRrv6
         /w7DR8yD7hpwv/kAsDrg+C5HPPttc1LtHvTGxLxDs5k24x/d8WKvdOjWj4bDsL77YEBW
         AVywJGgsx8VLJOLHGNsSZolHPQhP3/2VrVf8jKP1WdNyo9WL++x9ztuOPLPkznl7Fs7t
         0gcXxUVSCZNs+GZcrCvaN/d50pdBI2Ra1eU5/CXJSq8GLaTcddciy7OYEm1+1LCPUxyY
         ii1Q==
X-Forwarded-Encrypted: i=1; AL+hErHzJhtJMzIuB3GTyKDu6kjL0T0CV4hKTFsykSy4OaVKWbpjqVCOgcRnCVXe13tHSyjgqsaHVj6oDJFhKqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6zfK/xVyGeL/TQU8d21H07iD4W82t2ntP8kaAQVFSg3++FOwl
	DQtz46ruaQXgkiI32ZptOO3pHgxuUyikDbBrIA+zP/jBfqVO8fd1bqYt
X-Gm-Gg: AZFdTZcYUm/BNXBHXrIh+5Xj54N3dkuV4acYcuygtcvrQi8lr7n5eNfwBjhNHFI8ix1
	wvXZcAmB+MUWngYUMqUte3tkVtjwbbpdBAGggrTPj0wRE1gMyGliEm7F7qG1atzRP/75hMVkQmy
	sJ/qSHKmLBZoh79qgVQPp7AoD3Og8wBMGPBisyCPA+BMnmGeZiei7VCN+9XKdFJE5QSY0GAiKe6
	KfXq8vMbEdwulS1AlaF3WBTkryrh9Gc6HPYJC1v5EW3/Q4JmbmEIGv5uiYHS47bLDIev5hLl2nr
	+vmJuz1ONhIBNtbKgprZUia+7Zf/Pi3/KzF2dmiKoJ25Wxot9sbQZUdAEiysA8dM4SFaOHU6teA
	4Moapmoa2zGy3iNUWiEkfL6s1fPHzLioMKRGzxm7IaXtELRx/ZbmJJgHi0+nEcSJMyQIWeqjhrT
	9ALXjGxgEBnrPQRkDSZub3EzkFzrGLsMO57Gb5SMG6pord5kK+h8mZCGpnfw3UGcWsyrbiL8UOE
	3Smkru2mYUFJjFydZ5rUCe0PxKqGa/kZqqdq0yE933Lnolj/jNdKDysvRLk1WmEBqAna+kb4tak
	v5GB9AaDKV/ZYqjaGdcQQO/8JNv4w8osWqNyq27sLJG73HZOJPuJFKZfZvZXA3xi1CjrjYtpeLF
	765uDOoo2chL9bhoWhWo=
X-Received: by 2002:a05:6000:451a:20b0:4ec:455b:9f6e with SMTP id ffacd0b85a97d-4effbcc8e05mr7565089f8f.13.1798026523525;
        Wed, 23 Dec 2026 03:48:43 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm20549701f8f.42.2026.12.23.03.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:48:43 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Wed, 23 Dec 2026 13:44:37 +0200
Message-ID: <1c7ad1897fab65e1384f69add1b520d835a3c8f5.1798025834.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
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

Make the device wakeup capable before allocating the pmic_glink client
(with a devm action calling device_init_wakeup(dev, false) so unbind
tears down wakeup state after the client is released), and register a
filter for charger notifications. Leave wakeup disabled by default, it
is up to user space through power/wakeup.

According to the comment in the driver, the firmware for the SC8280XP and
X1E80100 variants sends no notification when the charger state changes,
so enabling wakeup should have no effect there.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 539065978c1e..946acfcd8867 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -5,6 +5,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 #include <linux/auxiliary_bus.h>
+#include <linux/device.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/nvmem-consumer.h>
@@ -1724,6 +1725,20 @@ static void qcom_battmgr_sm8350_callback(struct qcom_battmgr *battmgr,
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
 static bool qcom_battmgr_is_response(const void *data, size_t len, void *priv)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -1800,6 +1815,11 @@ static const struct of_device_id qcom_battmgr_of_variants[] = {
 
 static char *qcom_battmgr_battery[] = { "battery" };
 
+static void qcom_battmgr_wakeup_cleanup(void *data)
+{
+	device_init_wakeup(data, false);
+}
+
 static int qcom_battmgr_probe(struct auxiliary_device *adev,
 			      const struct auxiliary_device_id *id)
 {
@@ -1888,6 +1908,11 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 					     "failed to register wireless charing power supply\n");
 	}
 
+	device_set_wakeup_capable(dev, true);
+	ret = devm_add_action_or_reset(dev, qcom_battmgr_wakeup_cleanup, dev);
+	if (ret)
+		return ret;
+
 	battmgr->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_BATTMGR,
 						       qcom_battmgr_callback,
 						       qcom_battmgr_pdr_notify,
@@ -1907,6 +1932,9 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 		return ret;
 
 	pmic_glink_client_set_response_filter(battmgr->client, qcom_battmgr_is_response);
+	pmic_glink_client_set_wakeup_filter(battmgr->client,
+					    qcom_battmgr_is_charger_notification);
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
-- 
2.43.0

