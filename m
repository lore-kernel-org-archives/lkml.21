Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969273;
	b=IIYcgtHaqXC5hSHlbi+ubOE/zv6VXcdZwEV4D+iBnFanUmbFGENBV/vg9gY3dmVN9Ny/
	 9YWTQGGN73gZULrPgoSKbYTHpdltT6L851QQhmovg3dOF05cAD+0gPUboyxeEuo70sgAH
	 B7AUfLHhLVB5CUToi2X06lP4daEQFqMDu6fLTOSccWSI9pHFKjPKJu7egwyd/kHEFZhjL
	 wZwC1RJ68F+Ffk9PIm9M/akzrfffBxZaThUXTJ9/ziXijkQ2Np1VKqri6aReGW436Ecyn
	 ROT5++hGW9S69AvGa4ag8iHv9uv5ok+Zvx8ZsnO/XPbRYkXrrVh6ScqbDZEW737O4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n/o+KdlAQOdJoFsrUVk4Pwcg9WiRwxYqGqB2UYDqVSg=;
	b=LhZ6JvN9PMefKpQ64mn8Y50kdYlWi2kUfrp6rZDpS75Hyacy8Iz+rdBqUDi2JGY2Zc5r
	 t0GjgpQyZGIidkIGzxzJ7R5Z2iJdtljevusZ0Dtp2aohbedTpE2/TiaoLI1jSN50Ykvjo
	 XXUyXQjkZl0i4rx5vXoV0KNdFs6fyCgm+PV3wA3UeH5lCb9YdAxLVeng6V96wImvsQkGF
	 uKP5H9OPCFpZY3EfbEUjCSGLWRlnj9wmW76CMWADXDWtbaXJfVbmfqe0gCfVdYAQqzizr
	 QO9GJ+4H1/5/los7p6EFWEvo8wH+OwfEnkB5I/XuYha1b5vjsHDY9hiYN4ynBnn/mIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hr95Ob6M;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AB0606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AB0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hr95Ob6M
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f47a86637fso2924915ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969272; x=1797574072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/o+KdlAQOdJoFsrUVk4Pwcg9WiRwxYqGqB2UYDqVSg=;
        b=hr95Ob6MI5mgOUki5LGKi+PparYygcRH5Ac3CvGtpRIO0Y1c0vZzeXnXsTC7fPBthc
         SHxc9rWr/OY6jieUlEZHTjP4DhAj7lGkKQwVRVwgyfHW2/iWd/uYiYYBo3g5YpJ90yCa
         WCstE92fNBs/vGa2YzwxulXAH2Aj4srv/n+x14MJxX1XvtbAPt6YxuBpWhCNjlSzarOs
         9np/ksSBxmzBH4cPIuSatEEXKo6jHxNUDPky+WjHM2+KDUWC12l+P/wMpS+cefkWpHER
         zeEQCAFzyiD9mdv48ZpZN4cm+gkyiqDWVxLSmPlj7S7yKTvw2qV53VOx8tpAHqWQL/8T
         JqRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969272; x=1797574072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n/o+KdlAQOdJoFsrUVk4Pwcg9WiRwxYqGqB2UYDqVSg=;
        b=2nR8XN3+YS1DKClu7zUo7WSBwGc8ztejYYxHTUGRIWRD35VjZLKfIY/gXmOR5lPaC2
         HDUVPIdvgxsovs8cGmjpicCdVRIHbtco8LalKq6q5+9GXAz2nZ/PEaogUUvSlJwn27VL
         V7xmlHD5PbRNimkll1AHNcaEZO/YtPXHLDi6XPrfa2hevW9LFeFDj7fPDyx1LbUu63I9
         czrD5Ta54V86tLPpZFyAVsQXsRaAe1P3LCmTvGz3kyQpDU0/iw405dhk2HQpjtKfmqCN
         311VfKVRuHiOIiD5vpXxJzDKNMQXmYv21hcXFQ/i2EK8QoEpH6oKW63putwQ9ZPttoU7
         XKDQ==
X-Forwarded-Encrypted: i=1; AL+hErGGI9/OfH0b89ZcmAGhWIsVWqQDBKGGd2/A2iVlonoGzn7rFscMOTT2t3QnNH7Zf+CySisQeSSb67BwGoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEnffJGIg+5NRCeYmLPgM106zDTjEo8jhZ6Nl76FcqEUfl5BHv
	cMhrDU1K8iqdofHV+J3DUVWnmDiRrAKvga3AlQS1IgA6WynhVJEu+eO7
X-Gm-Gg: AZFdTZeSosvkk01HI3K3qsZy6gAoBzWHIafkn7flVhu1BtgOgM773kJGel4HHqvcTKd
	fBg8IHoBTBUrVr6AL/maIE1EeDmU9pBefyldaa80ng2HGPrr9pyHRRV77LPq6a36AJ/3gIIGZTQ
	bHstOt7S8Fxj0FuXTlTZDuurG2fjNdHDHCzimG0+ohuIQsaU7UVNmmDF9cEQ30bMItPWBtYRE8J
	41i9s7gTNLU4tDZFwP4KbpmZjUgfMwZux/lYlGW/MG1olctq6F62i9AD5cPqC3+YpHBm/VPOoK2
	apTUCTRvrpJNsNP0qO+U+t4Kcp7D4kuvKGmUxnPJ39Cq1n4HVb3NXBrm/36A/RSrJpXeYUCGBZm
	rxsII1Vfv3UtZt8WtcnHmxomL6v7cyNjgqegF2SkSN8w84rzHxjL3thIMT5R8AEHtGRz666+MHv
	QW+vJcbglDQydeblSr5oIKAsqU8Gtl678LgF0sXD8uD/+Oc7QtF2pnKvEWRi+L/iLiJJDruQB2L
	AF74rlun/RpU1cRIyn3KhXXjwRTcDMaoq3KOGFUpetCJD9MCUFsyzuX/SyhBs1cbckUyZWRElbH
	ALL2V7ZTHe+QCQ7o688lhrpv6b2Llto1t2+N8OSLJYj1+vIWGA4hNF2tvtSxzDazRePtOgLGAy3
	Nrg==
X-Received: by 2002:a17:903:144f:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f47bc838ffmr17543875ad.53.1796969272141;
        Thu, 10 Dec 2026 22:07:52 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:51 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 04/11] iio: adc: ti-ads1015: return -ENODATA when match data is missing
Date: Fri, 11 Dec 2026 11:37:08 +0530
Message-Id: <20261211060715.22557-5-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

When i2c_get_match_data() returns NULL, it indicates that driver match
data is absent rather than an invalid argument being provided.

Return -ENODATA instead of -EINVAL to more accurately reflect the failure.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index af3ba6b75c410..d18a2ac1205ff 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -974,7 +974,7 @@ static int ads1015_probe(struct i2c_client *client)
 
 	chip = i2c_get_match_data(client);
 	if (!chip)
-		return dev_err_probe(&client->dev, -EINVAL, "Unknown chip\n");
+		return dev_err_probe(dev, -ENODATA, "Unknown chip\n");
 
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
 	if (!indio_dev)
-- 
2.39.5

