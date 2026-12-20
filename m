Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778994;
	b=KVJw2wbv8EyiiIgyP+yc7YzbaYuuhhyX3RvTo2Oisu4AKC1jGUy3lR3HenTh9ZHmk/GG
	 4Z93ROyp4nNO/d3zdyozBOa49XnHsenhnF4VV3JWvoukfUHMsQIUPrlOcwAam0Y5eVZAd
	 RAM+k/iDGz/f2Bryfaemj/aUhzV0zhFBvhmzp4TVTLWWJMy0F9RGZGYhRE9MLWykMAF9Q
	 6Oku45l/rgjeJOXPK+KUD1Q6I8WkmsF82mKHfiJBzCLTVYblBd2rDMuEl+IKIR81JO8Xl
	 9n1NNPWarX5bmxz8fv8ARpj14VJJjOEtZlfMb/y5nf0JldC6tpQeDwlSHreEXzcgznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IERp9sC6LaIO2lmECabncEg3g36opHYh6hp3tCQb0QA=;
	b=4sapsnZi3NR7Et6oGhHTJ8IyLEiSh0MvDjmqV/E+8ZJb55qYA/LwYzQv4zcIQTreNs+G
	 ZE1yuz80YM5d7WIJjQ/XH/RPM2zb+X9mbAanS6PbGB/RDkOKSvRcTo3LMnBIdXVPEKwzE
	 JZhI3LRc/S/Wjx3igbspb7WqiLTYPhgazuUVDHgPfwwIERYTH61/Zn593iAh4DVfZ2uKd
	 4UjN9R7Db0WqirfqqTz6zd/N1h7mSRb/PiJmRXu+v7oGFREu/YMHl914LEhAKhxTJ69eJ
	 Id13dYTlb1yYFwpyZRPIzI4m6RkDxZ1/47KpuZ42hTWwKiL6pOeHLawysvlBOVeOHoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A24wEUyj;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2544606A339
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2544606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A24wEUyj
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9247e3ea98cso6787726d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778993; x=1798383793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IERp9sC6LaIO2lmECabncEg3g36opHYh6hp3tCQb0QA=;
        b=A24wEUyjTYgvqyRVIWzl8eY2Mgj/WY5oi5nSndHXBrUJYet1ZI1tSyUOlYITWois9Q
         etTC3zgrBYPmHD/DfyYU3ybT9n2Lo50Max5zy3IUZB3IB6N5qhDJPcLsYmqt4l5+NvA+
         Q8VkHkcScVjO7MLvwWIjDH2/2GHgcH1fuyfb4PcJeqov5QDrrg5+H7MSEIZ5BgMZ/s4O
         uUUaXzwqzpyvB5iyFr6TdDV34ruFNRgJEyOzzsYQLzgRkjAT1XWR7xkNdFV2pbdV9I7u
         pemXx8mnC7lPrHW2dvfg/YxUB56znkSX6CAzzX9ASngjpA6+88fYOS9XkQesCQpp1nBD
         oRUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778993; x=1798383793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IERp9sC6LaIO2lmECabncEg3g36opHYh6hp3tCQb0QA=;
        b=Th6c7y49oOyaDNNlFuHNk4HxF983r1UCwosvMAA0KyCPpwDq/77tCn5mWdjSPvuaG5
         PU/E9G/Y690HPpJoXXcGa3UO1SGRXO9pcb1+fzIAARoLUTiafFlGJW2f9BGFVt0L+wbq
         IAOoBxaRSJ/on7F+zBuizvzuQoJWZcTZCv1x/4jL2AkNBN8B5wq6PVJMYf5IT1TGYwK3
         H5Dx8Yf6f0UAV0edqqj34QADRwc2HcGVIgc9eW+Wo81zLLs78iCycdBWaq7a2tZaiyRo
         2gMsRDR0NNijMMdKNBzEGaTk1EPNz07lWBRcN6+oUlkhI6JZXi5xdbybd9BwNVMXDzdO
         ozjg==
X-Forwarded-Encrypted: i=1; AL+hErGWx5WKxo+NMAw/6g1RiXIBI4Dd62K+/if0SkwpCVEYGgnhvcmc7dCV1pokideD3qrhzqem1+obGDDkS04=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz8B7mRv2WFf//p5cGte7efS1KTlsOW74SFgvVkEqJ8oeLKJNT
	F3nX9TZOJRTG4u6BBsqM888t5AYWsNiIbzoFwUeyITXDS724AUyJiuiuoRoCmSTo+hw=
X-Gm-Gg: AZFdTZe0DVdiMRjE+DwbquABDSJn7LugN0SbLR2z6pyaL+RrL9naRgS0lNL+nqoIOrI
	SsVr4Lcg7JuiL/hfYSxCSwkCYEX8ZFeIfggWxmBr61yHtnoQMXE3NCf8vPYa0ohpWFM/OzaEEl/
	G6P6zCjkL22KNn/7IpNRUIZrTd1208bNoVXN3QaxxfS6kTTZGjwAtDqNkzkO6Hrcu8OlBJierPN
	AXVlPhPXy9vyOP1Al0Oc+tDm9agFCfrrHdCDJguwOBq42tfThXaqJzlyykRB5qJ7wf1/tyBiOpQ
	GrzKZxyus1lnNAB0dRLsZBLKu6UmIDP2VBgMnrKx0MzEK2XK+InNjEskV5JRQth6DTIVl5kVFke
	G0m5iI+tQysAR3yj17yDIknYj8Dg7g56TVSKyXy4JUhM7C79XXpDEtx8Wr4qkkMAwLBxwbGV1PE
	y2plouFvOyGuJXWlDoXLY3qZrSqvlUUjABqo0rLcXAr2di+Tj/mUaHKoPK5Lavg1eHPlQyBUz4f
	CHXXu5BPvYB6X7LDgPnDqmNyJcpj5hhYnzNSXa72bKJb/DqpW6D747YDAY4VCFGGCogIn6EIJbF
	kNUPPSyDjP8t0SC1DMF03QmrEiO1ZXeKuhyfpms0QF3bonHYRQ5td5UJLKVHlLQhD46x4KsHZo/
	0+VoYhXROUFffmySC0j10A1F/Tyx1OspFP/Cgc9ufWNlm+2pJpNV8seWx4ZA9EkCd16i3fZ2YQR
	hJDis9zdeQqTQpb+kZJOvzIEsCXAwXB6n+K/UQg7qB8+c=
X-Received: by 2002:a05:6122:e46e:b0:5f0:4edf:9e9a with SMTP id 71dfb90a1353d-5f1d896c9d9mr1248882e0c.16.1797778959974;
        Sun, 20 Dec 2026 07:02:39 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:02:39 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 1/6] ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
Date: Sun, 20 Dec 2026 15:01:05 +0000
Message-ID: <20261220150110.17055-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

In imx6q_suspend_init(), __arm_ioremap_exec() can fail and return NULL,
but its return value is not checked before memset(suspend_ocram_base, ...)
is called, leading to a NULL pointer dereference.

Check for a NULL return value, free the allocated OCRAM pool buffer,
set ret to -ENOMEM, and jump to put_device to release the device and
device-tree node references.

Fixes: df595746fa69 ("ARM: imx: add suspend in ocram support for i.mx6q")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.

 arch/arm/mach-imx/pm-imx6.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/mach-imx/pm-imx6.c b/arch/arm/mach-imx/pm-imx6.c
index 3c73e2cdb..affb8469a 100644
--- a/arch/arm/mach-imx/pm-imx6.c
+++ b/arch/arm/mach-imx/pm-imx6.c
@@ -523,6 +523,12 @@ static int __init imx6q_suspend_init(const struct imx6_pm_socdata *socdata)
 
 	suspend_ocram_base = __arm_ioremap_exec(ocram_pbase,
 		MX6Q_SUSPEND_OCRAM_SIZE, false);
+	if (!suspend_ocram_base) {
+		pr_warn("%s: __arm_ioremap_exec failed!\n", __func__);
+		gen_pool_free(ocram_pool, ocram_base, MX6Q_SUSPEND_OCRAM_SIZE);
+		ret = -ENOMEM;
+		goto put_device;
+	}
 
 	memset(suspend_ocram_base, 0, sizeof(*pm_info));
 	pm_info = suspend_ocram_base;
-- 
2.43.0
