Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020878;
	b=A7WDynYmNN/zJjDyQH9IdvpT+bnu38aIzs6XfGQOUFEftQdMDygBUs89Z1t6lqVmEB1q
	 bmSPGht1EEWWRS+Q3pkmrRnKcWLcJP0RXTUwDZr4/VaKITeom2zSPSQq00U3tYdj3SS97
	 Psw7LZkSBVqk5XhDIs+tTnvDa4ro01u2K0DiLv3NigiB6ck4MjhqB1fPIHkTrYPvflTto
	 0Vv0DcfHdNE9XQ8bdGDbK18GNZSFBqfFrJb2Nm5/4F2VuGFKCBi8mPOL1uB8XhLhmh2qS
	 uNjjTPSszavROsGvRDJPOAwLkQBd/+Fpjm2qJhsLXqicagZ6I+QMfNDsD8X4Ga6pm1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yZBBmHQWbK2n8Pi2YYztV0Q8IXQ7ShuXUecmL4GYwrU=;
	b=AdBXEMQKKfdi9WHIpJQCiCr0QKZhJCDRE9IdGUmSZuyma89iQNrLtyLTs4dGe0NpAvNF
	 ECoYJKuWaq7l56lH7A2U5JJDDE1HQRRCZDSNril25ZuNgKQLDNZEj7QDowFnZ/dzze7Ta
	 bID5JlzRLoOP3j5VFBdvNPH/yBFstbgmAT+/XlwujoFIu9FFUjB4Gvlhn9gdqlzYwPp0j
	 sn1COHwuZR9a8kEeBQtbDEFMZKEy90mhg86dmBjaJkB2AUZ+FqXiGwVYFgGW8OjiH4rkL
	 gtgc5yYl1lSg3ZQxWxRnNwK7iI09xV0LBbckH3bkpk3FzjNZEJx83cbrmr0yURkjwlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjp26Pva;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E59606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjp26Pva
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874e580e2cso234268eec.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020877; x=1797625677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZBBmHQWbK2n8Pi2YYztV0Q8IXQ7ShuXUecmL4GYwrU=;
        b=yjp26PvaTvKp0qD7g5X/EwNXd0s7ibDp/wzFMObDE2ziTO3lvx7D1Q5eKQrV+94Eck
         o/VWC6ngv7AHQfhch1F7vnZXpaVcKSx/j67PAy5OjYpbo/nB8jTrcEDK021ncSnEcgE9
         HrKm/MTsMlQpDzbm+kULVqnRFChQiolYTBrlaySGZz1t8KoOEq97TXbk+e0gtiN/0gp/
         /Aw2RgY0PVaGoHuqf2gLojRhRf3s1nAeEUsr6qrT+bphVSnMszv1tipM4lozooatm7u2
         GETnvda6STjdDt+AU0DaGFwiLXnnb0Q478NxNPFM33Vy2FdMs2FiPVptjmNVPmT/ZHxs
         usUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020877; x=1797625677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZBBmHQWbK2n8Pi2YYztV0Q8IXQ7ShuXUecmL4GYwrU=;
        b=Vu9dwWANJBq9gJNVgvG6mbKQZByprTXoUsPWdbxdGTKuIs92kw4eLkWEjhwUmR27Bh
         3EInVkMXm9AYVNUaPQX2qqiYS2FCcjEGJem7HHG3yqFE/HuycngFUYVfwsa7Dhu8ppR+
         M0puNGD20LWGmQ0kZf4qQiSCXEDxjq/BBnzNNK+pT+BE0+sBJ/bY/VgGSoCv8zfSHgOZ
         kjh8JMt/JhG7FkPfEU92WHEOJg17z3q6qdG7HPzdJG+wx0kb0eikwyu3hstImAtBt5ep
         z0cvR2XK09f8bhoD5X7c4YZiqJ2Fdaz5b7EenqJHqQxBZwtOR0Wo7nIKSuOa67k3RRfw
         LtiQ==
X-Forwarded-Encrypted: i=1; AL+hErHY166UajLIMa5HdZZT8TYTkDRTr61omvjPDebsstwxxO+MoCzBsxHLfcrIhQDQQG0B28S5oGfWxbcu8KQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jB9TATmlCnr+kCSFs8xtl+WTsqzLZBammoXJ4IFBKtbm6i6Cb
	ZC3fo5TD3YPbfwNXqBd1gAG/NFtk+u9EDZVXsAjg1oxDwRr+rP8xWj/H
X-Gm-Gg: AZFdTZdnUM8TEtFs9YZrcRHswSiUlMYOdhBkiy3Sqn0UI8gu4JN0opHdxC1/Xz7ico3
	pzAU3DQ+6WISeQ+pPIGS2MbzT8a4bUJMN8SlaBC4vhnTV2TxVfv6c94AG8rWQgXvLxwXEAqj3m4
	/erFcq1AZm2/BfvwKzPkOVSTE/o8A8JYeHN5JAZ/WdBexjGwpfbFM+g9PuDTfk+KehJppJiVFhX
	IHu/leTXB2K858BX8Lk1hw9EQokG3EmhozSgpAkdrIbEMldQFDGQZDEiBcN9JE1Tq+8jq0QeBA7
	mXkFDMi8SFUlxgQ+pfgX+OIf29VPdH/wkUbW/0j+DkDXq44oXvFdT3iNjl9QrqZZPu4JVQ7eouJ
	5S8Zb/AOUrpQHq1TppVhl2q14QvKE0Lk5PvHnng0CVk8cOi6JRtc6Teaf6SHS4odTrAlRYuLtW1
	NcH+YOdTvn/gNuSCFGxWWpRPNnTCzgLGMFsjaKbXDMT4uIYmKLw+WCX0ze1Wgeg1Pz3N/m58UUO
	EM0tS4k+LZxDkSOzIx4w6ZHsaFuLELHbtz/bgQSfyktOLDgg3OvDuix/hqh6FbORN39vraX8Id+
	VqpAS421pHs0U8rS5VqzeCCNHRUk9trJuZVaOWMbL64RvQFITd9JRVM0oHDMMQJPBFgMLynCwro
	QZ9KX19uWrKrj1uEN//GRuCqv9+x3m0+P4pWJnNeocxvSXGvF0AcPUo5625nVnCfhjpEOarFKtu
	G4Dc4fLPRmoA==
X-Received: by 2002:a05:7301:f02:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389ea6230bdmr2762020eec.1.1797020876742;
        Fri, 11 Dec 2026 12:27:56 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f36e2ac1sm850913eec.1.2026.12.11.12.27.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:56 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: linux@roeck-us.net
Cc: clabbe.montjoie@gmail.com,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
Date: Sat, 12 Dec 2026 01:57:51 +0530
Message-ID: <20261211202751.72157-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
which fan_show() uses for data->fan[], a 4-entry array, and also for
data->fan_div[], which has 2 entries and is the last member of
struct adm1029_data. Every read of fan1_min or fan2_min with a fan
reading other than 0 or 255 reads past the end of the driver's data:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
  index 2 is out of range for type 'u8 [2]'

and computes the minimum with whatever follows the struct as its
divisor.

The minimums use the divisor of their fan: take fan_div[] modulo its
size.

Found by running the driver against random register contents with
UBSAN enabled.

Tested with the same change on Linux 6.8 against a simulated chip, with
and without it: UBSAN stays quiet and both minimums are read back. Not
tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/hwmon/adm1029.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index 5602989df..ad51b9ca8 100644
--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -169,17 +169,19 @@ fan_show(struct device *dev, struct device_attribute *devattr, char *buf)
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adm1029_data *data = adm1029_update_device(dev);
+	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
+	int div = attr->index % ARRAY_SIZE(data->fan_div);
 	u16 val;
 
 	mutex_lock(&data->update_lock);
 	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[attr->index] & 0xC0) == 0 ||
+	    (data->fan_div[div] & 0xC0) == 0 ||
 	    data->fan[attr->index] == 255) {
 		mutex_unlock(&data->update_lock);
 		return sprintf(buf, "0\n");
 	}
 
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[attr->index])
+	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
 	    / data->fan[attr->index];
 	mutex_unlock(&data->update_lock);
 	return sprintf(buf, "%d\n", val);
-- 
2.55.0

