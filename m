Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882126;
	b=W+sqceGCskesR9OkV4FhRoK69YrljooVe6guiU7XQC4pthas7UVmsBNT7OHFAJ+qpwxW
	 MhwoQRPl9UnFcAAPjTbMB6vYgEeA95MWvJ5M6Au+ScHWXCvEuh1HkTfnfy2+t250/jf/C
	 klA9EKz0ZN3FFgogoyT/O74RWgHnlAFWIdbgRS0bQ54OS68/GAv9ADJVR0nWhRGxZpLVl
	 qyv226wkP42OZonI/HLtB8j59JKsKlr06eSG4Oz8iYSX+PK5faU5XUm+pNUGKuLlX6JJB
	 uWbgcIqRhQeGmJ21lV6FefTHdP5J6Wb/4WrNHjRn1FxHdthWa0imkNzRZHFgtpj0sSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LHrCQswrDkwX3jCbReMXUyLAcPAHGj4OWiFk3QFHijc=;
	b=YOeMuovZfVx1bNCVgb1wWAjRfXSn2SRQWmv0nfbCQ5mGYgjePcEYJ0gjsAPr3PJ3+Az7
	 UqGpVhBE9IvT3SBvQ95f2A67MrhpFy7+SrgodUE9J4cDNcDVAvDr0rqD8N18IMBCwNnEB
	 aX7aA37Zy7eTSSXBTRGOEaNazopf0dwzn7a/j370FPHesAddV7MYJUrGuM6gmwCtiNonS
	 AtLhV11XBLlLlRMb8Zr7rNaQrbqNdIAIJ5DJ+hBsA5moaBWVqb+Wc60LpOCky4nngzE/E
	 WyvLugTPLUo3QPdVKMNT2TSqdrPI9Qyr7JDLI+e8Z/KGZouDkvDUGjt0z4aCT/GLPjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f77ZJ/zY";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82751606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82751606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f77ZJ/zY
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso17661384eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 01:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882126; x=1799486926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHrCQswrDkwX3jCbReMXUyLAcPAHGj4OWiFk3QFHijc=;
        b=f77ZJ/zYzYaxu0KFEAjB4fHpL3+Wd/PzELYDj5UauVnvVJOyJ+TX3zwLLOYGviiwOQ
         makI+TntyDioSaolrxvtsSEy7EBF2me50acMi/ZLIQK1WmvLHLr3bhdFA2e9EjEfXVBL
         ov82XFBdBcaLp2ZFnMotRNqJIfOXfwH4mJDSWmYTqdBK8ZB2dIkwv83RDgSE0OhhrCx8
         yZ1uvSRZ1KGwDsEGFz5rqNqwFaIMnbsH3rUvTLaf0B7UMP6HBkko+uF3Daret6ETskO6
         YhkgKG3iKYTVA9w8GcbB9BzLRN1VKcyrkknGim/v6xz1Qe1YKTCBI/0t+GNPvcJd99Jp
         AiRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882126; x=1799486926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LHrCQswrDkwX3jCbReMXUyLAcPAHGj4OWiFk3QFHijc=;
        b=FpSO18tXwuDrXeS1gK6VCwVZsdGnl3ALAtL1acJbGaVQkneNNowFsPQDIrZyQyCRFH
         napviN8XTbe2XuA9wu+KGeITNX1/lWe3ol03tiCZ/088ixatinvbtgLWMYF5A6Z7ZUdA
         uwfO74FoPCGDjzTkbvLisGXniAYKMf/oFzf7ixMQKRYLosqhvcIgSnZIYFARWYkLCkyT
         q1De2UKuaUobHVEhPcDFMKq3Bf+6W34eJ0/TG7IXbrIRQ3QOR/hlMcyhumnxVkGXG8b4
         rAR7z6ONg4aVjUvo2WLZYRLhj1AVPtWOzyd/D/ykh1Y088OoilB2+PQW8KAWGqEFMog+
         v0cA==
X-Forwarded-Encrypted: i=1; AL+hErHFKJ18kneaMEjM5b0IS5sZ79EOPBzrVHKWFGTs+Zxy4yHW1t3mYWG4C2AQ7kDS2KdmBaZHn+r9si76RLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBgkiWhspIgBjpxzNqJnV61cKNPrVTJvzzajsy4lMg2hvu/6+7
	yGSz8rhgOKX2DfS6TpKUyXOBHU+1iiOFBYM8Us0oSqdZzahLkkovt+Wn
X-Gm-Gg: AZFdTZfISvseKl5e3JE22HWO4KRwDrlf+vVeWRqw0z77Ma0AzJ+afIPjXgJ6KHut7WN
	yKoIpZF/oyNiDaxOkdmsMXI2ZvjJIxxXSXZ3/wkViNGIVWPsk59B8Vsl6JmU3lyApGqK6De10y1
	BOAM52Pc2vAunH1ol7p5v4cFcNp5MxI5jcRb3xIASflcZQk0hB/Jpw1Vokh96O6q+uvxrhvy4ug
	XzEB6JuqGKqw+pUfhuUmoR3570klSD4NSBMjXvIIL6Zcs9mektMyCYQ1doXVtsK/CO742asGyhq
	bQ5W6MljDpdAEvYLJSS+sNRibJuCawIh5faI3n6jSvksF0s6wTl67279Xv/TQLoJDV+5oX0sHL2
	vyTyInrYFbWQk29qxWGTF6O1It7aMWk0bW+zYPv6ix54obcvn/DdqCC6O1M9CGR1fe6V+UyfXKy
	1/tgB8Sp5p55qIZ3Wws7rNzkjEdbUryKnLla2artKkPenTtxGtiBf6qcZUeMOsUkqCh3l4R7vlT
	BHpsMJrp1h/f7NiqAEli/ChvMBuzd2ozPjiVlmv3qBKddVPO9hhAZjRRo4cAPjPhMvtNPtEJc4f
	ji+N8T997I3TsTEmsTvB4L9otVE2FDRXImqeRGpu5eYSYyeR7tmPCjWS2Zx4c8fj3HxdevOyEnr
	05BVo1rDunaRYV4s1aH6DptsTnl+98w7T3Ky+2uFGEi1xBk9SvrMM3V654+yJGRrGK6ztvogJFY
	7SgFAqB9bEMd/6UrflPeQ=
X-Received: by 2002:a05:7300:2389:b0:38d:6b19:fef1 with SMTP id 5a478bee46e88-38d6b1a0784mr18949652eec.6.1798882125531;
        Sat, 02 Jan 2027 01:28:45 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:24f6:c3d:5912:f4cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm111885425eec.16.2027.01.02.01.28.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 01:28:45 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] iio: imu: kmx61: fix runtime PM leak when event and trigger overlap
Date: Sat,  2 Jan 2027 06:28:33 -0300
Message-ID: <20270102092833.58448-4-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102092833.58448-1-grondon@gmail.com>
References: <20270102092833.58448-1-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index 8c1826b..daa9a55 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -936,6 +936,7 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
+		pm_runtime_put_autosuspend(&data->client->dev);
 		return ret;
 	}
 
@@ -1019,6 +1020,7 @@ static int kmx61_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trig_on) {
 		data->motion_trig_on = false;
+		pm_runtime_put_autosuspend(&data->client->dev);
 		return ret;
 	}
 
-- 
2.56.1

