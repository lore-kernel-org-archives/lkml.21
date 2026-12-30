Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666021;
	b=KxWYZ1tmP5ywhYsS4I/S9zEloQ3iPi4SddQ/dmDRmQy755lHi5qPP1m0PQxWc8CTOZwC
	 RbhLuB2i88P2LJ9gImrlLGQF92ALa4oi3KMiZgQvGoMfJSTLyEHF4jdJg3+VeTLpHBe3q
	 R21l0UC2h1Y76Z+7U5qWDuynlnTc4svQMMhXv269L8PFEBCxwF55nz+rH2e+d3SjU+V7m
	 rAJYDcZA3RSKHoG80U0TFtTIDvQ7T+c812W1DGZaMLg+ZG1MgNoT4UNxAW9qiiY2GuU0x
	 slk16ilSoDKq7Yhdd1hwEz4iIoJDy1H+/qqV9uw5FekmT5tXexT288osqajE+X9ROYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666021;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=v9+mmTW6A7ClP2pwS0JIZtdoNWckI+mjYKWTht92ETw=;
	b=UKstD7sgK/uhMxFZ9+RMghj/elQ2lpdhCUpCkgHhBnxsjlLSiFFHFhL4Lj1rCyifcKYY
	 avaPuiLW+inZn0DNqeZxAjKyD3CuL+FJdEgUKeYlteVhyNObcwGPkvNvCA5v7UMob6JPc
	 uROApubxWliu3fbVzxJzpMvZkp50le/jp5LoqVky5RDpnpSJK0BsVfOJSjACOe6l4AAJq
	 KvIe/k8D6sxdXn7A4PNpUJFd684YodPztZ2sNCMasBcGzwtCXfnk1MX8cVi8SkzBE2uF1
	 XCOVX4csKWkITSIxnomccBngnZokRV/ocwwmG5EUuxcty6Y54LxTHG7H8PKaKtspkvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuFBm8gi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97028606A6B4
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuFBm8gi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCCCE1F000E4;
	Wed, 30 Dec 2026 21:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666021;
	bh=v9+mmTW6A7ClP2pwS0JIZtdoNWckI+mjYKWTht92ETw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IuFBm8gigHngf5vWSHxJiXTH2mp/p5nNh+dCXso0ofUjOqrMT0dzocjgQ2Gsrc5RG
	 1yODmzS72J17xgRaFaKExn2Bfak5su4/PCDNTahFFvJpP2i3JZXohBrcmKImaluNTC
	 yxyZ9+K0DaS56p2OI4hoEkBgvkAkD5iSS8fFJo5F9NIW0Xl47btlBrV3HAMbtAGqaC
	 zVbcfWbLyyOMV0hFRorgfFE3NNh5u0W6xvxS4uZ+LKbv/1eRyi6AZOaaflXOxNTPQG
	 J8rrbo0sNLNQqbaH9LMJvwHQxrGX+EOTQQAEP452JwRFSclGhHeISZua5gTiYsnlzK
	 ieN5Hiz5gbLoQ==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:20 -0600
Subject: [PATCH v6 09/20] accel: ethosu: Account for feature map element
 size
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
Message-Id: <20261230-ethosu-fixes-v6-9-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

The feature map bounds calculation currently accounts for only one byte
of the final element. This can leave the tail of B16, B32, and B64
elements outside the validated buffer.

Use the feature map element size when calculating the final byte.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - No changes.

v2:
 - new patch
---
 drivers/accel/ethosu/ethosu_gem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index ae2a0ccbdce3..ee1e5eb0e755 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -435,7 +435,7 @@ static u64 feat_matrix_length(struct ethosu_device *edev,
 		return U64_MAX;
 	}
 
-	if (check_add_overflow(addr, 1ULL, &offset))
+	if (check_add_overflow(addr, (u64)element_size, &offset))
 		return U64_MAX;
 
 	info->region_size[fm->region] = max(info->region_size[fm->region], offset);

-- 
2.53.0

