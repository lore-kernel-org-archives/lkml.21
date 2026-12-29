Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577493;
	b=kUl4Q2zfkgGLKExh74qNEhmzkxSDUc1yP8OFZOwUfcGaSW9Dzwom+3WzaA0x38JgZPlf
	 djedGJ0sG4yGvnruPGD6AyJ9tvfTCxOgCmhTgFPhr/iV+bVoxINhrjJfSeeUTzv4dw8O7
	 tAZl284F6O+i9ETuhw9DgsZgNNmz4Q0sBzRkPc0vj3QYptp1xIeVolMyCjNMrebJR4p2J
	 sfako+cOrhwhgsD7dpyVc1EFEnvdtt09le/JepoCrgynNjZQOF4tHo3dLtqWphdclQ3dw
	 0AyL/lDdpKwsfsHbEnXIIyTVnUbpJf52SkwzVF8PFNdVQ9bUoHVUwWMKKrEPILqxDpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
	b=U0oyMEgqJURky5u5QDPKAwHmCwyZMZFc3uebo0IC3iOZAelTkav4f5c3nf4d6x5TXHjF
	 xLSu3AMSLzKt36382mdyyhMMYJ7yToQH0DeeuJtVFNL8Z+ixU2iU+d5d1thonzdkVJujs
	 Ynk6jzpToLbGzExAyg11Q0F27D7U48sX4VNwa7o9KhWb1xleiA28FfJIfDZz8SAlHknVA
	 BUdIYfZSKq9rkv2YZ6oNBQ9rj5RaH1LGoVFZCKPLwA7EbadhKe6Y0uDaaPAKEHhy2eDoT
	 VceWBb9jjo0b9CdRBBWS0KHgZpmm+pRVnokP/csbrVeTsF7g+dBZbcd0Msnh9+8f5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFzR5SJN;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F936606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F936606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFzR5SJN
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so8677669eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577493; x=1799182293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
        b=pFzR5SJNhNQLi5DvXfHCrG+e+R+e7bfAep1O/8BUMqm5H8/V8acCUBn4ZxpW6uLVyY
         kmBQ9wDa3Hv6pbIUeTaMB59f87LXkhrw8ccaJ/+3BufppcznFy9jXX/usQ0UmW9K3K34
         mbX3u5RfHvIzz5SFDCYUvc1/G3/vMYMXJ2Unt6vqIoy1yQip3RHx0hZJVnYqteTfrZn6
         VhAJe4PQX8EgsAZ1hAFpSUwiFKC59YKlNEHbVXPowpMKhfw3hKSKzsUnAVOvct2j/j12
         QPFRTwVLIQ1nqU83ha4TH8PRVw14SUMH3i1fAWgBeDXYnsK4xfbnVXr+Ou/UuAmlciSg
         Oc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577493; x=1799182293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
        b=DJg8j8PyaS8inYtyBE1atRAAP/LO8TvfcVc6TGEFbhrfEa4c2kZQW5hNkseML5s8GD
         cYvwCwgmb0wLGHf+7/aZJR5rYU74bGqt9FuaULI1kV/2HQZPgTe+xftCxYu5x/akqPcB
         ekDKPZuWQUTARN5wHilVxonYvirIbcN1ds031zE9f4s4S1DsLskVEKEXsjYu+vhHLelk
         9xs5ENBDmg60UJZ2ygAXrPs7xB2qCaY8n48A85yd/i0nGO9Y43ocUgM1p38YSunlvhtr
         YT8YECGCdGp1g0cIzg8MoLc1N+pFlOapejA3byIZn7ukBJ/xWO89ivRYRY4jWy+Fvvbe
         JtkQ==
X-Forwarded-Encrypted: i=1; AL+hErGcxydNhMtiYdQ8iZdaFMzmsFgC6Cep0a0k6hyBpAPckAHm0aRsfL1+0ucwMeQCmYgUabS+FRzOrxU6SG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4vyFpH+sBR75n3G01r/SGrQHU/DXx/FBuTpIcjqCCZvKokTuN
	felQ23x1hxWZn/6ln8OVJMuhXSHxLILfkS63jdT4/dz+eQqFxk0G3EYp
X-Gm-Gg: AZFdTZc+17u038cV387ELY1Sy+h5scUmEZvGq96aByxOoJ1NvYHXjz18cNVERhcT1Xh
	oxr6tZYpa2G9OEo3PNGdzxTWveKCBnwyMqN+v5hjNYSG4J7N1GQAbvhVsfdTkqRiU3y7T6z1QsV
	Az9b1LYZl4tRVmmscMp4Gaji9Xq+FIOUzyihtyo6kWcIaf4mo9x1Y39uizLx3DrwT1+4mfv7UvJ
	jfrcuaFVtU4R/2p0e2tnhTXX/4SK+TI91LK05NsJEXcEe2s7T6T8Ff0OP3xWTTNJ4p/QxJ6O8vv
	T3w86T0nc9ivOs09waspQMAmohpmjJIODyJx3cEEcbekHveR2gbsBzbiJWWYAXii7JFfw+3feMY
	OjNX22lBLWd0W1ATUW9LsA0uyWRnqQKUMAU4U7x8OundZSaCOQAjH8LzD4/AAWRmpELOsghvunq
	htgfhd0La6oGb1tqm6UCwKDFPe78bww7oiutA2hZ0F2uzc3h46crDo0Ouk3LYjIOWcQMaCCkeFf
	QTL2o3SDKAsiNkOYNBVt8C1MbrSjBjneHIZg82XdGu3L3DiKxa98UNC7y08pECCtEt1o6seT7Mi
	C4UcvcUjU9XuAkfp9esoiEcmCwn/UPnjld+C1y5w+02fD6ZpNibbYOu18u5TL1EQ1TWM5k/klHn
	QKVsACKzplrue
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr28570734eec.12.1798577492501;
        Tue, 29 Dec 2026 12:51:32 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm33117185eec.17.2026.12.29.12.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:51:32 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v7 3/4] drm: release the suspended state when the device is unregistered
Date: Wed, 30 Dec 2026 02:21:05 +0530
Message-ID: <20261229205106.3376485-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229205106.3376485-1-wahidzk0091@gmail.com>
References: <20261229205106.3376485-1-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. A device which fails to
resume, or which is removed while suspended, does not get that far, so the
reference stays and the drm_device is never released. virtio-gpu does this
when it cannot set up its virtqueues again.

Drop the state in drm_modeset_unregister_all(). Both drm_dev_unregister()
and drm_dev_unplug() get there, so this also covers drivers which do not
call drm_atomic_helper_shutdown() when they are removed.

Fixes: 4e076c73e4f6 ("drm/atomic: Fix potential use-after-free in nonblocking commits")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_mode_config.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c69..c7680061ffd 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -76,6 +76,15 @@ void drm_modeset_unregister_all(struct drm_device *dev)
 	drm_encoder_unregister_all(dev);
 	drm_crtc_unregister_all(dev);
 	drm_plane_unregister_all(dev);
+
+	/*
+	 * A device which goes away while suspended is not resumed, and the
+	 * saved state holds a reference on it.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
 }
 
 /**
-- 
2.56.1

