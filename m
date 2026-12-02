Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206337;
	b=GwCKyOVG2M8JnmYummYw2XPD9cLNYeH1aVNawHjK63paTf5hR+4kCeXjo3ZMmHWhNDOX
	 o87rrlXlmXs5s9PMkVPrDU/RKP17xrIQNJAAx+C0mMtq8SHpNaeVo2QNMcZYz+rGX1SxV
	 4D4TlnymcC8e3heSrNRaLB930cwuZq3Eq2p1AGEkZpbKzTWehMC4T9aVLxhr1W4Ae7CuW
	 fHx1gROVao8uihI3sr1ZaNqoKZmETT/2uFNE1HcxluWOcXOXCVl9MI1/U3bOBFteQyUat
	 LBRYuYe5bKdRWCSQLkQeeh3oMcdh2+enaWiqDNdAtL6bpIkg5x2ZtgL5TYRKQLZx4LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=H1BJxdI+0Y7rJrWhOoBFtgephOUUHqYvwoG8/+PM3zI=;
	b=fDw9fLow6TWwBSxG/pFIEpl3AqxN8MNQc3q48UxK4OxXXz5ooRaNzCHT/x44fd1dC+Cx
	 IDFOzKLy0uVBq1k9cah8IQXPHxUPS7zsGCUdWQrk3dECTpkcZuuPT1BQNVJIG8yEumb2F
	 kwNKPv8++RHD6fhFJyF2gg18GdhO+4ppzFNg+13LG5XM+Gns3K+nwwLN4kB17R1cFMLbE
	 UdIqlmBuArHLWgg8PJxx5LUomRC3gH756Uwvnw37BH4lusRuXIox16D2LvrGjKY1i5kM5
	 swOmuV6JcoiBeC4CqoIm8kbAbenF/mwXtiDT1KdWbJqSRjozzlViZP1+weHG2hE4FIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLJ5q7Lv;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3471260A2634
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3471260A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLJ5q7Lv
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so77745635e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206336; x=1796811136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H1BJxdI+0Y7rJrWhOoBFtgephOUUHqYvwoG8/+PM3zI=;
        b=VLJ5q7LvmSFHOvYlaNn3mBKAYk+te5hHnNb6jwG+O3eM/qBCFkU7VgBtRpLJ3MMHdL
         0JAh0TQDuqyvGCshzQjpMm5I0tBuK0TcdMJpaSq/od9ePLe3TMaWbx9RMwBQjMPSOO0J
         VjlciTLCY1Es6Ujfh7tie3yAZAUxuMsWEbDvT8riqZzZH0FXBjUbNsfVk4QtdBEddQUt
         BknpuNwQgvOW5Awc4aYzPZjcStQnWD38fvMCWNBqj+kfjHm6Bf+9bJh+DGW8TNQQWtCC
         HTW4REz/mqi9KkZM8qZDh9/+xekHSO979tjCTF86Uw2bBM6JBelFxtBjFYBu/d0vxZLi
         6fqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206336; x=1796811136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H1BJxdI+0Y7rJrWhOoBFtgephOUUHqYvwoG8/+PM3zI=;
        b=0KUM8cIxE2blrIr8cBw4S870Xl3sZYa4dVhmaV6n4NYiOz2EjdbYnO3UbeN53vTA66
         nxK1uQNYE2oF8qVIlw9adxe+HlyunSzNoWgjHoyyZszJVn+W4JbU8ASPxetsvZBBaQXE
         wUXmoboe0mIVKfji1zK/oHdhsj2oFGGNG3vo3hjQxf5d0xdP6H27rFaHHu78EnA8MUui
         omapO20e/dU8NjOum7UTq5k8oRIeU1wDfZxTSjmA22EH/vnMyZRjH2tuG07ro9fR8K7J
         qOOgMU+17FIApmSbQ3YkXLAKkTcNs81kmoqCEuV7aNqCY4rfWfut6RL9m8kyGlbCUgJ4
         dVMw==
X-Forwarded-Encrypted: i=1; AL+hErGiSrRRIyvjzbV0fbIc4uXCaA4vgVYSSPCPAP4+B/9VHobM3x4nCazb87Akun/73yVJxp6Oyvn8Odm2KZg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cgb+RBU6y3VsQfZc5JRPMbprFCekz6XsmME0cnNuTi6R5KNEh
	/uyNGdlRYp8Z+ufimRoZX0AdVdJAJ00STzYbC2v1W7ZrH8lYX20PBDzx
X-Gm-Gg: AZFdTZcY/CzoWMNLjEs6a7+CIlFob0rO/IxrVmy7LCc/jt3966iM8QjayVbYjbJt/D8
	8kztU3+C9mXvKEMJCzp/Xz5RZp1b2kqiycFj0nQ4vIBrEqS8QynTgNmu+CBJwfw/qerlto31S0c
	bOV/9JYOgjd8KvTGNbXMcoNv3FCh40FizzIDX+BnKxKVWHogyyttEdPio0oPH9pN0o/vxZQn+3x
	ra6TLGUA1DWI0WGefVUCxAdj7I4Z+IFU6NhSHX2+Wj2n2ofFc7waSOEFzPz/xiViTuYL8DpQ1aK
	1lpRjg/L7GSxalrs23dLzTooFVV0US/PWDVXGccPcJf3QJnCGwbC2D/2nWTVkyxQG87zaNnpR1m
	jNWczRxLi4L9Gkqzmd4HK3xocpbezz09vEFyPURPEaQ8d8GN4qb2zE8v18gg2Ta8OC+sDFx4/FQ
	EEgKkL9XQ1TtPH4LpHnNbTtaHJNWHXbeqXwTTWn81YN7s8tH5uQ6C2hTmmm+g+THk91GaTHkM5t
	d/oRr1micQTGbwAbnI7NJf5+tMIO9qdszFNbRfAjlow3Y3RunuPRiLXDUgxWDZ39n3AG4Kqp2zO
	Bg9sZMv8d5cVfrrHpcuUs+6jvCrc0S6dbg8KjA==
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bb8881099cmr748240285e9.12.1796206335600;
        Wed, 02 Dec 2026 02:12:15 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm704114235e9.2.2026.12.02.02.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:12:15 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 02 Dec 2026 11:11:56 +0100
Subject: [PATCH 1/2] drm/ci: re-enable the vkms cursor CRC tests
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-vkms-cursor-ci-v1-1-ff0140820268@gmail.com>
References: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
In-Reply-To: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Both 6.18.63 and drm-misc-next pass the three subtests now, so drop the
skip and the three expected failures.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt | 3 ---
 drivers/gpu/drm/ci/xfails/vkms-none-skips.txt | 1 -
 2 files changed, 4 deletions(-)

diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
index 029bd4956e85..83346e60e211 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
@@ -1,6 +1,3 @@
-kms_cursor_crc@cursor-rapid-movement-256x85,Fail
-kms_cursor_crc@cursor-rapid-movement-32x10,Fail
-kms_cursor_crc@cursor-rapid-movement-64x64,Fail
 kms_cursor_legacy@basic-flip-before-cursor-atomic,Fail
 kms_cursor_legacy@basic-flip-before-cursor-legacy,Fail
 kms_cursor_legacy@cursor-vs-flip-atomic,Fail
diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt b/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
index afcc09d1683d..e44157445276 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
@@ -3,7 +3,6 @@ kms_invalid_mode@int-max-clock
 kms_invalid_mode@overflow-vrefresh
 
 # kernel panic seen with kms_cursor_crc tests
-kms_cursor_crc.*
 # kms_cursor_crc@cursor-rapid-movement-32x10
 # Oops: 0000 [#1] PREEMPT SMP NOPTI
 # CPU: 0 PID: 2635 Comm: kworker/u8:13 Not tainted 6.9.0-rc7-g40935263a1fd #1

-- 
2.56.1

