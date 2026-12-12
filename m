Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066865;
	b=OCobMbFHUspfdwmCdHPRR3ip3FC0CNSMxSUng9t/0GDmrb6DD/8qTm6lKpqZssG90Teh
	 e2c9K/pwNGZMJfDwKKxtHztKo9ofV/VRYYL7cB4W+ICrQQHuewOZTHzanTBKriHvoaRlZ
	 8XQh4n0O9DFmubLuQ3y9shPMc7WzNTYubtjP8VUh3GWvZ8SwXrmytqfvlJnzJbZcce8hl
	 qZ88QFQQJmD4ypJb+ruLh2xjckg1+MeCb0fxBIIH88ZGiNS3h1d/Pn/pVGi+eY75fz2Ck
	 Ree86bGxmo4mfrEFiYsJGQ/v5FBaj5obHaXyaDNR0MgJ3eAGIS3Q+qgzB9M6venq27g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wUlYs2i9/ZzN8cIdgPgKWXAFqCm7WM8YWyoZDCW4AFE=;
	b=SuF3ltjJHFHybUA5PM8MUvc3sPun7caMytfS2Q9FEIR33q280Am62mv4Cecrik/XNABE
	 7QaXN7LDDCNPuTU1rzWRsa2uLlO7lKF76eSiTP8Yl2n6MVJ5sfEZlZQl/ZICnU9xWGvR3
	 OBXlwuWqwIljHVyMwGIMyZevYh2UOGynbGpUJ8FJL3bj322GvucezWRPGhJqkTGSPAfqj
	 87p3Shhg/xvJaM3/Afz6aEfnefvNxBKdlRO59V/ycHWquqdOE/C5dbbbPFyQWYY+XXFoy
	 KYT8hRiduWkJ33f7tbKGdpSHnKQf7MhAQlRjcp6jRABg9uLCIg8GINvLgA8Ma8xdrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3TW5mU;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C04606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C04606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3TW5mU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491846221ffso1050980f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066862; x=1797671662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUlYs2i9/ZzN8cIdgPgKWXAFqCm7WM8YWyoZDCW4AFE=;
        b=Yk3TW5mUN7CenQNy0CyRd790xZSpGIosdHULTvuLxgUe1V04VRN17rxB3g4xhRFAFL
         9SnGciJepwXI//Fc+AtaMhQG/gtnh8J+p1DtvpsYbS5MtdzQqlyB1F+eRcO6qL/eAvm4
         NiIsN0Lty2OFKOHNo7WYkG46tgv1qexOLjSyog5UT0WUcn0vOPAnKQk6tdoxHrnNPMKZ
         fmuULPg6DjssKLOrTLRJy2oMkRm3SR9spzXE2Wd4/bJJGCHaH1DeTEn9lHuWSYxKR869
         S3cxPf+xORi5ewtL+Avpc/qBg1R8H7G5obQ9HzlWSnxYo2OTWlWGTmnAk39TyaSm6Lff
         x4MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066862; x=1797671662;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUlYs2i9/ZzN8cIdgPgKWXAFqCm7WM8YWyoZDCW4AFE=;
        b=N7/zdL05txGD3g0Ynw7vb0MvyB/F1E5Vqtpfz7WAGHAAQxzTtSIYII/HfH3TRliTo1
         6zzq1onWW7yCMH/3eu7RxYD9y2TyPIeyQNRzcyvwhbld51H2xLERjM4+lNY9SKzIf1je
         CktgQC7xqdfKbTDmhRwhhaS9iO6MXy8gXdJWyZ9kWIwNrrBuYjN3RKMrT94bkZwKbNN5
         slDE/zFk5QmNOvLiri0pH0zzFoixxRF2YRQ3bzr02SQiXjzxzkh7J2+dlXwxQ0JlSdPy
         BcMsHl7ojP8MixhQ5cOtwf3Fu/FKg0qOyWxiTIOzSo2iQEdqPmPNisxzSuGo807r6fBo
         BZsQ==
X-Forwarded-Encrypted: i=1; AL+hErEdYXfPnGbvy4K4zfDCa9Xjgy03GzB7JM0oHawEp2rF6ncd+rR+kIUWd1yjsqtxIt/9FGu2Dqf5V4CDzrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhucxOTlIDIVMgEMidaVpnP7gSBr30tZWqY4E1QPQtskP2XLR6
	jASDHZrBZCfArx+n2Yoktz7O/dTqUvmYuodZITZMzB4u9Y/AF+zhDRyS
X-Gm-Gg: AZFdTZe5FPHfA5Gski8szNjxaxoVkgoMOzuy1fSKmMZUta5dLiBlj74lQoLpXO+jHcm
	27uSkNcpLvYwcWpSjnB097hbD1chLtZWowVuJvODuCTVkzOvHQRkBGrQrXhnZlLm2iAjcfNAzGo
	fzSz5jbvWiRoFbMMVfYiwZj7S7xv8olzi6Kn3m0x8UCsKEgGMiPuz+7o9KtzSxZ6kzBASQiey+6
	BSFE1PxinWp1m3gxjJGv/0g5LlwDjsrih3ySdxdxB8IACEe3iW1uiinJAHUeYPzN/Z2UbcO1Wd8
	eHLFa7NDh4Ybkt0x2UI6RXALoFRa6IsDBTAYVyZ4NK6DZxATzS0HFYkJ1YYVCY+enEvRuyQAU03
	1QOB60jOSootkwdreAhK/uMDlHEoN79P7LKDoS8KfTLA6/bYURw2zxWVraq5W23G7xMqqQu/U9h
	d4kLHrV5mBb4v8zl6wQpvY8Q/2zSiwEI1VSk6wI0Qgzgt9vkaiq6d3FLwxjsUskHjpzplBXuZom
	+8jc/i3w7/S9r4cDqjnsh9Vz8TEkr6tR15AK9AoOov6bUWsBcGeJOBKNlD/jRFb5h3arBZTm8vQ
	BV/ULnP1HtFdUeOiu8cuoR1lPvo9JmGJK0VAd/VaySiFTENvtYczft1VhSyCltR5oku1akx/4lx
	EeK5STBA7Ik3+ZbmuHHy5S90N1Kage41+ru9HldiRaA8=
X-Received: by 2002:a05:6000:2997:20b0:487:27f9:840 with SMTP id ffacd0b85a97d-4e4e7333534mr1500062f8f.53.1797066862367;
        Sat, 12 Dec 2026 01:14:22 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33c7c4198sm10550341f8f.0.2026.12.12.01.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:14:22 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH] usb: typec: mux: ps883x: Clear the connection status after power-up
Date: Sat, 12 Dec 2026 09:14:05 +0000
Message-ID: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Since the retimer is powered off while nothing is connected, it gets its
final configuration right after power-up. On a Surface Pro 11, a USB 3
device plugged in with the reversed orientation is then not detected at
all. The normal orientation works.

Write a disconnected state and wait 10 ms before the real configuration.

sweatshopking reported the problem on the same machine and proposed a
similar fix.

Written with the help of an AI coding assistant (Claude).

Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SSD
    at 10 Gbps, with the delay as a module parameter:
    - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 with
      10 ms, 1/1 with 1 ms
    - reversed, port 0: 0/1 without, 1/1 with
    - normal orientation: works with and without
    Port 0 in the normal orientation fails with and without it (-71 on
    address), a separate problem. Not tested on a kernel before b38fa168a848.

 drivers/usb/typec/mux/ps883x.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 66072a08d3bd..088d0b5f371c 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -178,6 +178,7 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 			    int cfg1, int cfg2, bool reset)
 {
 	struct device *dev = &retimer->client->dev;
+	unsigned int reg;
 	int ret;
 
 	if (reset) {
@@ -195,6 +196,21 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 		msleep(60);
 
 		retimer->in_reset = false;
+
+		/*
+		 * Start from a disconnected state. Without it, a USB 3
+		 * device plugged in with the reversed orientation is not
+		 * detected.
+		 */
+		for (reg = REG_USB_PORT_CONN_STATUS_0; reg <= REG_USB_PORT_CONN_STATUS_2; reg++) {
+			ret = regmap_write(retimer->regmap, reg, 0);
+			if (ret) {
+				dev_err(dev, "failed to clear conn_status_%u: %d\n", reg, ret);
+				return ret;
+			}
+		}
+
+		fsleep(10000);
 	}
 
 	ret = regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0, cfg0);
-- 
2.43.0

