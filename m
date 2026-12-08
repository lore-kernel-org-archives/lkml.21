Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713606;
	b=IuMr31Blyrs0F7SYb3+EuqQf/Xl+JbIQt/WVPGTkArKVdSleLY4BaHcEglORmCK+vWNB
	 LcfHOS4ZjtwkUrz0TnyimRgNxPaQr54tYtY5Y5wl7bDzRHfbqCMDaMpVXdrHt+sG37yXy
	 NS3Tu9cLyXSYuYirZV5KfOPD0ccWK79Eb07w1xSc3Bc7I0AqefVO0VHsc1aEfivfyvFAN
	 mMChO42L2VRubS5vthSniu6BB2jyMIHTfyKBLHlWgLR9OE6nVSVQ9+7X0eESoBODGJKVF
	 RrHY3dmREUrqywr47nMPhQKpzwb/MLK9/c1dZ6h3NL1gfpUAiRBdfsZhZyEGX9+XW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=syjvFemm6IQG++eo8DbtHQ85YJ5GMWACxoiBFuPZY/c=;
	b=hS2lUsGg2heXsSNY5KMvvw0BDkxKU4Tow8AMK7JKj/7ojBZs9wiqiXsfKWMTlFq+9dfg
	 ZHAhICnSM+oHHcuCtRtz5sk4RGymL/iUyKwJoctlgBkcszfQHA7aXHuIbJwYg7pkVdJ09
	 Et0sHNqu/wc3Ffu1Ffa24UYJ2P8OcvsDBgKD4QTSxuIW38yfsufrApvuWpO0RNFhPZjPZ
	 jOVRhCA6p9MWEUvs2Uo+xlatUkCuEOnsmCAVhJsjnIRaJbqtv4ERStbWba7l2+DTfmz8T
	 Z0iiLP067rhfNryRJdcKCEhQrUKJyKiJ/c0tzSN+5iqZNbJJWTIRxUhhUS5lWzF0QEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbpklX5l;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63666606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63666606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbpklX5l
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso831525e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713605; x=1797318405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=syjvFemm6IQG++eo8DbtHQ85YJ5GMWACxoiBFuPZY/c=;
        b=nbpklX5lVM6/bTp1WUhptrSOcj92SgWJCBMEtpJSJC2BDd+2cf9GmlAzfOaskd1IzE
         mlte9y0XfZIJwca8YPn4q67ta7LWaRLdwpS5Gl44RO5GGlDLCro08EL6vQ5MgTZf35Ja
         VYgTIhR0aIZPOl2nuM3bFHHD2d7tQCDh09jaCrVKupF2tHTICRK77XdTYcf23WFAZmdh
         3fBDVfuob0xa0he4jRIdDMu++JJ5w9frGddFVKRSA3exprk04W5rI28ruirL3rUjr20n
         5Bx/49qt414aQOLpsL2h82fikKiHCa0M5mq7mydVuD38qjmHfYz47rAow/3hgHJBw3AQ
         BfHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713605; x=1797318405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=syjvFemm6IQG++eo8DbtHQ85YJ5GMWACxoiBFuPZY/c=;
        b=ohwfq8v75cetqIMb8WEkUAg8vCd1w+2nbQG+UnW8oRJWdqwQhvMwgOJSK+dVLSz9r5
         BPn4Y0kiMFZ6mfJI/gcKqlCbD3nKzf4VcRoJJZxYFOUw60fjBGeN7MOMo3LTONDaS3/N
         otdFive5+tpUHuH738Z/JkFnQFlt6hbZ/+9misMXP0ei9Woaf5wHc8gfUHI0qm5nMBSh
         wZowfTz030UjW4EmBvNFUhhxLyc+FFZsalRz5e8F6kNmxhjirH7PmlrPp0g9+9kk2tf1
         lu2q72OPLTfUo85Ec3tmGm1enzIDg+qxtvVNY2XGYZsnoMb9H0CgpWfUa1d2vEEWjPJT
         nIZw==
X-Gm-Message-State: APuU4Z9/k0MHoviOyHa6MuXjH13w4+XFk/GoVSGLMoMHlPZbzIqyhssV
	vI1WrSRAqKYZcXII6IKn+i4yIsaVNLZO7VZM18/ecRWM7HB+TSBtWFIu
X-Gm-Gg: AZFdTZf7vVJjUispMhuZ+lxVogoEjBFWwCZQSzNnZqQkV9W40h0NeH3v/vS+urmK5a5
	EILDvCPcNDxHIMkObDTuVmZAAMAtU17wv+CmHXE/oAwk+T4e39gCRMBXOL2MTYAz5JbnGhNsxty
	3H5080m+SvnG3UetxQtKWvIFS5Sk6Djbq8XhCQjMsdUoZhEKXtLbIBSE/juut6jI9db5H0dYKo2
	cIFVe+a4/vgnHkXDJ9DdMP+fBdzBfKnwFDpT4ow/8eEWraIn60feqnj238fZjZuJO3CMwu2xco0
	DOYf/VSKRvKNtYEIQT+MaEjh4scEflJgriRS8b1UUqoRtjv8AKuJfsDij6H4cTFfQjto3Ds6XOp
	GjUa1kLsG2XPhhHJpsNKnbTVnLVTJ9D7LsSucSqiBwZe0S3N0mDXjgJwJ1CimruzxB+q/1AVMC2
	qr90aI4AQxZkVr49vVQelx4OKz+kkG9JHDaRbMRweLzbJ8x0Wrhl4ICYZVTZU/r/m/qo0LeMEuV
	Wlo4siwAdu753r7OtsIS/ys1o6kKWLDpD6VZtDZnAPgmAlyiEQyzEjwb6+g7Qw/RBU8I09LnZZf
	jgiz8RrIzrYce/Tl
X-Received: by 2002:a05:600c:8b10:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bbeb8bd9famr268269085e9.8.1796713604601;
        Mon, 07 Dec 2026 23:06:44 -0800 (PST)
Received: from oslab.. ([23.81.37.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bae488sm57670065e9.4.2026.12.07.23.06.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:06:43 -0800 (PST)
From: Tuo Li <islituo@gmail.com>
To: lgirdwood@gmail.com,
	broonie@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Tuo Li <islituo@gmail.com>
Subject: [PATCH] regulator: core: Fix NULL pointer dereference in regulator_ena_gpio_request()
Date: Tue,  8 Dec 2026 15:06:17 +0800
Message-ID: <20261208070617.513486-1-islituo@gmail.com>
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

When the GPIO is shared, gpiod_is_shared() causes the function to skip the
existing GPIO comparison and jump directly to skip_compare. If
kzalloc_obj() has failed, new_pin is NULL, resulting in a NULL pointer
dereference when accessing pin->gpiod.

Move the allocation failure check to the skip_compare label to ensure that
new_pin is valid before creating a new GPIO entry. This also preserves the
ability to reuse an existing GPIO entry even if the allocation fails.

Signed-off-by: Tuo Li <islituo@gmail.com>
---
 drivers/regulator/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 14422cfe80e2..2c47beeb5819 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -2864,12 +2864,12 @@ static int regulator_ena_gpio_request(struct regulator_dev *rdev,
 		}
 	}
 
+skip_compare:
 	if (new_pin == NULL) {
 		mutex_unlock(&regulator_list_mutex);
 		return -ENOMEM;
 	}
 
-skip_compare:
 	pin = new_pin;
 	new_pin = NULL;
 
-- 
2.43.0

