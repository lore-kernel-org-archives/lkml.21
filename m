Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751405;
	b=kuUXvaWjjPXWfBVEIgQPbYbNHxa8xEIuihKhMFEDQsZ7+46tZJTtPY15scb5nhqGQNfj
	 ML219mdX92cC0fmRcEIPPjuDPoPspd+kdrQDOUaioo3rgl4HGegl/cP7d1cMK+wtfVhy8
	 2rpUgXAWS42+8+IWO4EMeP1Sa8VvXgRveE7//uMiVyG5TcJCq2EEluzGdlDrgl3SQ6IZ0
	 1ycj+vohWsU65II7LHjJjTufhGw8pu49DK3dAwnCR9xlplrSG04ZhQsFTOxm03NZWExP3
	 3/yQE4j367LG4hEBsW3akSAkUGUwUfxe6aNHPGXTX+nfAn9IBQZwrElTIE9+YCAnEYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SVGYO8IqMvdL6vmuHbd35RDrLj2PeyBFu08dSf5zk9Q=;
	b=LDWYs54KezK+pJQQz2iM2zLvrZ+6xm6mFUUTYKAd7bYNr0PVRQUVOKKC/eilXYRuFrNq
	 hpPVB2uLqUMhpVUkt/8KiKhjmwO/SmZFJG9RCRuCBpGG/wPTp40h50Owk92bfNvMo47C2
	 012MN8QKAHaY6hqXPT5CVAYShUa55mqVQK/6B4Avsjgseq6L/eGuhYN5M8/bUQUglLHcZ
	 I1L9pKWw55FZbvlpntuR80jClCXQ7YCVgaiO6chchDO8r8kVYsN+3N592zMZ+Md7Q8YKP
	 8Jeqwe0WLKv8NqBHsAIH4zrx5ks8+tj3H3tnttyEGoPMKGxkyhYPjpOX0jm17WNYV5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2PEbQIM;
	arc=none smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5270A606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5270A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2PEbQIM
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4a4afca056bso65077f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751404; x=1797356204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVGYO8IqMvdL6vmuHbd35RDrLj2PeyBFu08dSf5zk9Q=;
        b=j2PEbQIMf3UissXlNohpultC7lXLUWyURN3NIYUbUhHQEGUoatblWYgUJGGc/oSHoB
         TXUF8jVwBHH/cGCRjPBAKyQvogcbTVYIL0PhhKla3OiPlpZgiF9Sl7et/bZix/CTYzz7
         Z5VasfypVyBNzNpNFeZcfKiGC9UAwin0dKKNWs1INiSyFZgKLhM3XAP89g5p/APDpLZO
         I0GlLwv9ba4dX5scUCY9URKGxjyTpfooGNHmm3v/PdXRwAfq4kxKa655N9lrsSv4eUS9
         frAJvClqYgHFe9t59QO3Vw3Ot2v+O+kqAbpURRr+4dxTowSE75BtV4hHZDoGpLIf5Tzs
         tfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751404; x=1797356204;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SVGYO8IqMvdL6vmuHbd35RDrLj2PeyBFu08dSf5zk9Q=;
        b=n7kWdSzh0CAWECuZF6XdY3eoi7mzoQAc8dzb/Cbkr34VuBez0kylLH/90S70EtMzQY
         XohU7JDEKd9oyOUJgVaYPuYGL2sQgDIkipKpfcDQF2Xcc3RUOhPUWx2t1a7Hv1mYpJHF
         ndp8F94u5AUjJngcYyfWH2A0f1DrJvHgpkilKXrjmOY7xEQlZmy9MprZqTrqUHoSb8iM
         zq50JF9+fzIQW+bTgKSL4/3eCgF/k2FavDCjKUDIeqagnGKQhu08+WK4qLTD6KV5/vPi
         JE1zQEe//KLNl944IMfVWsOcEFnE+zRd7Rky9mCVZLTJ7XtoXPewxtT8AMVIG+gI9V1N
         I1KQ==
X-Forwarded-Encrypted: i=1; AL+hErE9rK3Wao2JW0ECwXPX0tRygU3YIkwR67tjiEwvBVEGhV8cw5fJFo2r/hPy5RMkyzjUqCcV5JPTP7QCO4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7ttEVAbFHjDOprsjTwgAAFbS9acnJKazoziGhOcpgq+mJrYNH
	KK5L7tG/ZC2+LS9a251K2yadLxzSs2ZTm8P8TNC3JDeqpLH/+j+T5tIz
X-Gm-Gg: AZFdTZcIrt4rbSg1aJveVcAMNvHUgvhoSp1M7c4gFZlr1AQIpWmOMVvId8iUENyVJfQ
	zjceCAX7Rdp/WsqnzGxeq/i6u7/p1NIneIeYunPj47NHqTIIb54Qw2l4eb2PYv9IVFDom+XS2PC
	oZ2+XVl4T5b/zvJbXhi/GcOH/JCDr1vbyAPkZexOWGw7io0s6+/sPqxbsrkyoqS+ucJ9EIjNPXx
	TgcYJGl9aLvuGZ4WkHWg8Qo7B/7JZjS1EC66Qck/iUD83XQIHbAX0GMvKzQgXJ2fDOfRVBL7FFh
	HoS1msv4n8tTlh87Df6aA0TJ2Ouc4dVxvr9wRH/DNWTgX9mbMCA3cXSobReHdVl0Md+izWiIEBJ
	B2fYBBGuys6piVlIyL8wsO62P74rBrfVBB76M+1WctdU/tEtzTIqW4/gxvm5Qf98fMB0jPifaxQ
	GZdK/uqrX4+FalZ53mX7mLqyWQAg5m31LMba/f7pVaGYj9QNk3WnHgLvNqkqSYva4aea+8viRKp
	cw7c61aHAJVYiRG6KhIFaFRPvhJxOP1qvBbORNkQw5+eldRD9I1lCqFj34vJ+a8QHIaa5Bd19LM
	i5j5EnDDOG7NKrbSBrSWCxktR4Tf5ZXZYw==
X-Received: by 2002:a05:6000:2997:10b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e04940bdbamr78574f8f.33.1796751403469;
        Tue, 08 Dec 2026 09:36:43 -0800 (PST)
Received: from 192.168.1.53 ([182.182.201.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1993sm386990f8f.41.2026.12.08.09.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:36:43 -0800 (PST)
From: Shehryar Ahmad <shehryar.amd@gmail.com>
To: jic23@kernel.org
Cc: radu.sabau@analog.com,
	Antoniu.Miclaus@analog.com,
	Dragos.Bogdan@analog.com,
	Michael.Hennerich@analog.com,
	Nuno.Sa@analog.com,
	Robert.Budai@analog.com,
	andy@kernel.org,
	dlechner@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@analog.com,
	stable@vger.kernel.org,
	shehryar.amd@gmail.com,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>
Subject: [PATCH v2] iio: imu: adis_buffer: fix buffer ordering for IIO core demultiplexing
Date: Tue,  8 Dec 2026 22:35:16 +0500
Message-ID: <20261208173601.40035-1-shehryar.amd@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix adis_update_scan_mode() to iterate in scan_index order. The adis
library constructs the SPI transaction in channel array order, while the
IIO core demultiplexes the buffer in scan_index order, causing data to
land in the wrong slots.

Signed-off-by: Shehryar Ahmad <shehryar.amd@gmail.com>
Fixes: aacff892cbd5 ("staging:iio:adis: Preallocate transfer message")
Cc: stable@vger.kernel.org
Tested-by: Radu Sabau <radu.sabau@analog.com>
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
---
Addressing v1 at [1].
Added fixes tag, and tags from RFC.

Link: https://lore.kernel.org/all/20261124213118.63979-1-shehryar.amd@gmail.com/ #[1]

 drivers/iio/imu/adis_buffer.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/adis_buffer.c b/drivers/iio/imu/adis_buffer.c
index 9d317b627eb..5a3d054ed5b 100644
--- a/drivers/iio/imu/adis_buffer.c
+++ b/drivers/iio/imu/adis_buffer.c
@@ -112,10 +112,10 @@ int adis_update_scan_mode(struct iio_dev *indio_dev,
 		spi_message_add_tail(&adis->xfer[j], &adis->msg);
 	}
 
-	chan = indio_dev->channels;
-	for (i = 0; i < indio_dev->num_channels; i++, chan++) {
-		if (!test_bit(chan->scan_index, scan_mask))
-			continue;
+	iio_for_each_active_channel(indio_dev, i) {
+		chan = iio_find_channel_from_si(indio_dev, i);
+		if (!chan)
+			return -EINVAL;
 		if (chan->scan_type.storagebits == 32)
 			*tx++ = cpu_to_be16((chan->address + 2) << 8);
 		*tx++ = cpu_to_be16(chan->address << 8);
-- 
2.56.1

