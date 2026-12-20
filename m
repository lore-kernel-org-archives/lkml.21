Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808434;
	b=ESjT3nVTcVH9dhYfLTtBSRo+rPtesSRKrRnSrVMITsT+gG6EueI1UtFWe5SpVnlgL/2w
	 DjLFo0sCxzmietAyzZ5HuQDwEoSZ/Ly11ZgfTcjjA947nkl+VpTYuTYPw2EYH5iW19oox
	 TJ/N2axOUmIBcG/WVjNi+5d5Q5xlr5moXjLm1cUjcUf38DROxuCab1o/ytM066i+gjJ7S
	 HSfftLYIxsiHumacRzxnLrUhm6UUkk/cOEGmLTBtgqHVTp4iHS0zTcP6iqW/IXZDLAqxJ
	 etKlMyaGJAzSq1rn6EzOaK8MoZec8HC8gZlgKgFiTYBQ2HgLxSv4uhntM/kGCzKkM7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=;
	b=bbt4WqFQ+YxBC0vxp9IolpMYldy/T+/thw0yrvUW/LGV4OHjK2k8EtW+DeSCKxqqTGz/
	 KDvu6eHEk851yiyqt+H3Q7FuHIw94J2Mygjs3rOHUeppxJrzlJv+0YKidoRYDgEGOjn1v
	 dfaTwWVt8yauGqUUpP1BVD8xm70QnXEgL3KjxZEMfdNatRyQTuoml5EteNOYITodHnB4w
	 ovk0vM6RlvqeHgiqGjfxzTpRZ5Q3w1SYAOZJY4mOh+0pseBxB2Jj77y9Xek8Y9S803R6R
	 EIEBuNqqmhfwACBwUnAItmK0rgYO0egCc1VQpPRYumil+rOJOq6d0U0viTy+YiIH4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K345gWBg;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72880606A337
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72880606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K345gWBg
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so37382585e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808433; x=1798413233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=;
        b=K345gWBgIGtdTIVIsR9vHmbbM+d5zmk7R50Fssy4natiHL9AVDqhfKcDuY7oNUpKfE
         nLrHlmdLt2KDGCd9/5bQhD+PGp06dIh49kGac4cGRtNEhpe+bzJGkRj8zUubAYnbOvrb
         mHDUFVUbjMjlciyJWYHrJFWsnVZjglgRzrTsEH+yIgtEKgpoDH9kmbJNZJ8XhvxzR7DN
         6R7t5iWz+G/7+cMzSlLHDHU4WrJx7pvPRmA6IIKNOrQTZU764Kxf2Jn4Nf6IDFljUHlp
         ONb+zJNFDxhFxTZAxzngqUOjDpmV442Cy1GMRJDWxA5Y1juXdVzfj2PE+U1ecIH1q+ja
         2kDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808433; x=1798413233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=;
        b=E4p6dLy+A+51u0ivHrNFbgQngvrkVrcV6d058J4YMQPGizlhm1uDoxUzpK8FysfNrR
         7d6vShCKP9yZzaZ+rya85aKFLoC8LK3q32zwd6KnQ+B0CSEd5mJJ591YxdQlzm2uXrB3
         XO3iT7UJvi0m4sa0WK3uv+JiNsSnErPaQN9V2IDg3ly+8QRzBbA07ZDx0HYypYO4I2qF
         KyHkdXRKRlMZmyTMBA30xGD/6GAq/+QkfHg2Lz/7SwZu6qGqQArktbdzwYbpynUrYOjG
         k/MYMiLRQULCyiNcSZNP5It/hFnGS6H3POyyZLrE+/xrv238Wd42vR0yBLZZrbyhEB/Y
         W2Kg==
X-Gm-Message-State: AB4q+uF7VLZrpGZo0/s0ia1R4C3QL+evGYPckXBSz7hBzH9g6dLO3YlN
	dEforvexEX9gxKXNy84MgmDqOIyPCosPpJWnFy5zkgNjDPJXcnmPIOf+
X-Gm-Gg: AZFdTZcKyn8jetEBSNDR+SrHcVfkjtDKyxQdyYNA2Phg9wh3fdmWEVV4JtVU1deejuH
	gPdVeQAQ0bev1THXQI4mIvOWf+XGOiqIGbosZlGD/f+TFPk+HYOBlPq/3BhLCAF3rIfxqlcX/qi
	fSOghw2eIn2QY+pQpcUuFKWOLseVUpouPR/K+1DDXBDjZKMQwcKAie2P6rfYU9aluI1BrrMhamO
	ZSPTSJY+/OBbX4e69XO4jdcZheM8RUsbAK4ob+U+uNy164nhXXgofz4XuhCx9pA1aMH3d+NEPsV
	3ysQQSFzJowfBE7pa6O2cqmwjtfVjwuHILHhumNhNzTzJCNur9MBBfGX7zRktC5eKG0xh7wl3DM
	KkjDFD9HNhCrtSSB3OZ81Ep40Fx9q4QbQpmS6PHtnCiJ+TlviHS0fO/pEVpzOtrk5bEw/K7oa1M
	5pF1a/N0fxPmkUJeM/gi3YbS5UaCA2z0UNrtFL/vierDYbtV3hlCLXuWVp6surpRCkiIlha25Sc
	wyfB32XwpfwoCFTq4pGUUNJOcl5PrKhqvObu9ZlTBHfEO92rb8Cm5wSj3xQtczDXScL9HhCViuM
	6caT5Lyq1DhASXKVFRGWNb+BPS/szL5ixMcO48xeI9ywQsXs2TgVgR46ky/Z0veo4Mq23T6RNeG
	v6QUVuM2R4M/7spVRGRmGiroe
X-Received: by 2002:a05:600c:310d:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdb28a93b2mr90738255e9.6.1797808432781;
        Sun, 20 Dec 2026 15:13:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm12655377f8f.39.2026.12.20.15.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:52 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Joerg Roedel <joro@8bytes.org>,
	Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 00:13:51 +0100
Message-Id: <20261220231351.41262-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <fd4e087a-982e-414f-89b0-96505ca2878a@rock-chips.com>
References: 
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

Hi Jonas, Chaoyi,

thanks for checking -- agreed, and v9 (sent with this series) does exactly that:

- 04/13 gives the NPU MMU a new compatible, rockchip,rk3568-npu-iommu
  (added to the rockchip,iommu binding).  rockchip,rk3568-iommu is left
  untouched and stays on the plain v2 ops, so RK3576/RK3588 fallback
  compatibles and the VOP/VPU MMUs are unaffected (matches your Fluster
  results on 8 GiB).
- 13/13 maps only rockchip,rk3568-npu-iommu to the constrained ops
  (GFP_DMA32 page tables + 32-bit DMA mask); rockchip,rk3568-iommu /
  rk3576-iommu / rk3588-iommu are listed explicitly on the plain v2 ops.

The ISP MMU has the same v1.0 limitation and can use the new compatible
when its DT node gets added.

Kind regards,
Midgy
