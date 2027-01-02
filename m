Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882124;
	b=wobVKTHaELIr0MrJwb8Cixifkfl+HcDe5SrEqydatOJfA9gYRwFW6B21hK5tNI681I5U
	 ADSh3hQly3oE0QnJIC3vSl557i26DXtf8Ou+iyH60MaLXl0FZmAD3Mbx5EYtVjh5ox4LL
	 1fzC3l1KQ5MMRE92gj2k6tPwy2JyZb2y90MpAPfqZuzAc5zVzfLCxz+OyoB0mLnpsI9gR
	 ablknh+dcv3YMMibGXsIiXOQPMH9+bClQFLNWmn53XcaqSg9AzqHvsXf3g8vctsG5ZBkn
	 x9tTXmbWnFHdmEVE1vIM55V0jDsCa6VmAl/vVGgRuHIAef5zr9umHx9syVLads7vIag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tO0CSYxl789z8k/7JN4fw6tZpuPIUCWs2ipt+ddy6iU=;
	b=qPT3RFMCVRihaxsiqkYtsgbDBpkZuzcc+JkHZ7jElskcWwW8osQ2rHyKvwwZvzTzj/9m
	 +Z07jWhaWAW6e5ZCi4j1aI1wz9kUr8jR+5oygQ5zQgtnqlM+zCAW5MgMNdnjTyxX2eAWp
	 eZfA34QoKQwMkeZ+k0g5qMc0lPSGTEwqiGrsaiR5DpYH6b1xdiQaO5Trp4fxDicYhbL71
	 4R9nfF0j+siB/Ipkf1RyBJHVfZfPxECidZ+5g74dMiokCfqDTaH4J7l+3f6CaUCT2Fjio
	 YBldKnt2900suoV7rfQ3xQlACoNKbf/CRKLFr/AirtUFzvQT0s7yg0PGXL89qYES5+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRA7QkSH;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDBC606A68B
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDBC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRA7QkSH
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa42d64daso15693134eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 01:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882123; x=1799486923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tO0CSYxl789z8k/7JN4fw6tZpuPIUCWs2ipt+ddy6iU=;
        b=HRA7QkSHJgb8214lFqGi7mjqKmFWFBxOaTXGnAeRMco+qHet1hpDLIdUEw5Ps99UGr
         Byqf6mGWsAZH6w5VrKdaX7e4mccnrOJAWbEyqt0sMeERTE5h30D66wLVYaLYaoAyire4
         2ZZcRIvXuwhNENtVBxXUqPmjAgOVXknydmNUypkea6T3AEYIdrPIwVlK61SyvF2RgYA6
         77wE0FyN3FLxrwhXLgShDWj0xUPcl18Frj5hp8e7FDVDh67P/H2C2HLn/JJ0bN4JBdFo
         SYwq9LOfSi1ERXdqCNSaFwX1Q5FdlcxxN2Iyqt4wX6VTLoHJ49ACaT2Mkzqy7KWYX23o
         ANZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882123; x=1799486923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tO0CSYxl789z8k/7JN4fw6tZpuPIUCWs2ipt+ddy6iU=;
        b=BazPl8egF5t5aYekOju3QcSJtIZAvU7VM1O6agUyCVZ2z748RIifFbqw+K6tZ9DVVk
         0JthcSh66Ev48OQgMpmNm3nQYPFbzqnP7O4iXQ8S+yRand07RDhYHtUIKfhCRhnt7bS5
         nzcpkjOkf6tOepv+avRhxsyUqKJfK7Rc3hxk/8YgFrOWPUnxWKy10yn65AJ7fFjXrPss
         mS08lVBRJLRzMP3Gx6X3Z6ns1Jc92OwXHVWc4PqOwToQ4Kjsxy5Az4emDKyIbrXwAKz5
         aTpYOmFTEU7Z2bzrbgxpmTZmjGHZVnN6hr/r9DxcRfQbrdLvxAOyLRlijb3eCMo92Uvl
         tSNQ==
X-Forwarded-Encrypted: i=1; AL+hErEzLXJc4hlzgDaSx8pbK46RfELMidthsHjgUHocr72+jerSosqBsrcjwCz8EIu5mHqJwuIdXyCcd9um6Uc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI9EkcuzWdwSFwmYXUSlsGmIYqV8tnKmMmwdYWGMJRa8pKTE8B
	7Z4kpR9fqYfta+5JkeNcYzrFHPjkpb7FL8e1W0bR5jlMHibeLws0EcBfFUwOrdRUGPA=
X-Gm-Gg: AZFdTZddSmWiAxY63L1sACai3gML/uH7r9tAc6k40QvY72pXmhwPSiNMswWaV5n/ciz
	cUe1N7g2nisTrf6zDtz1AlR7S/mT8HfpoxFRPfBh5B567hzSbW+1/0oJ9vofZeJ079AfY/W7UR8
	JakoohRznHXZQ8gvYk1Mjxghk2oi7hX0KF+34bqxj77WzhLi1wG5nKxV+bK4Hud7t+E7z+zv6Tc
	ElsoqLiszowAHUOH2wphpWg/+uU/29OLrfHfoUqRLYNvtuiC6LQS2wzqgo+KW098gyoMQbRBCOQ
	4hBKv+eA0JILq8F7phTEaXTCVf+LjyEqkrd2dHoZoLJ4o+vJ6lIhRmEip86dJqnwopLfNsWe1sQ
	JY4cNp5rXcWCLGYWg5Ykh6MB29n0zDcZVJbd7kqQ51/qYR3uTCOOW9WYKyogbCM3W+qBkb3wo8L
	fxw3DaQ1tJfWtYqeqJftvTgbnOvrWmbN09v3eel4Uq/bbqIRi5dXvaV86HqwZbTpiv9mqj/T9dd
	BWTk1eSRqGIhn9mClnG/xVY5Hq2zHllzfQ7xD0OqIU1Kg7aiqvSB4pFb8Bw+fSI1LpCr4U1Y6ND
	Eh3qlVzgOEE4HBhWlRoJ9xA5QGSoMISbQThhZB7zzZtkRpSFjNkUxFvHr4nYfGKmP6cRHwL6ng/
	BIuzvwSt+/P719lz1GIzowgqqiypXQpoAz+srGz/pgP4stDVq5h9zr+m5r1ZF/0ZwNjkU6kBsd4
	0tjjeUbMebW/oTqlZKRk3ucf2JpRqSAZD2W31okae7
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr52120323eec.0.1798882122971;
        Sat, 02 Jan 2027 01:28:42 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:24f6:c3d:5912:f4cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm111885425eec.16.2027.01.02.01.28.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 01:28:42 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] iio: imu: kmx61: take the lock before checking ev_enable_state
Date: Sat,  2 Jan 2027 06:28:32 -0300
Message-ID: <20270102092833.58448-3-grondon@gmail.com>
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

kmx61_write_event_config() compares the requested state against
data->ev_enable_state before acquiring data->lock. Each axis has its own
event enable attribute, but all of them share ev_enable_state, so two
concurrent enables can both pass the check and then each take a runtime PM
reference.

Only one reference is dropped on disable, as further disables return
early, so the usage count never goes back to 0 and the device no longer
suspends.

Do the check with the lock held. The runtime PM reference has to be taken
before the lock, so drop it again if the event is already enabled.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index 30c173e..8c1826b 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -920,9 +920,6 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 	struct kmx61_data *data = kmx61_get_data(indio_dev);
 	int ret = 0;
 
-	if (state == data->ev_enable_state)
-		return 0;
-
 	if (state) {
 		ret = kmx61_power_on(data, KMX61_ACC);
 		if (ret < 0)
@@ -931,6 +928,12 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 
 	guard(mutex)(&data->lock);
 
+	if (state == data->ev_enable_state) {
+		if (state)
+			pm_runtime_put_autosuspend(&data->client->dev);
+		return 0;
+	}
+
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
 		return ret;
-- 
2.56.1

