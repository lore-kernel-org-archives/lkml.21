Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075898;
	b=5Wp4OqG+CXuCEir3RMdIce8IRULO0JeoB1QJv/XmNYdniKA5Ade9TZN+peaBYk/UpJim
	 r8+Cq2qW8nR1IGHXwTOeW/QP1JVlmxJUDUeMCJO+fN+Eb5YFx11egWbFaSAB+iaTu86V6
	 pSMN0/CSDEJn5OLHEQo5OiRyV5nrJHupcDg5iOx/GDohu5XDQdh03hiuUz8NVaP/4JjNY
	 oxF/e1qtGQwk5hufC23lDUAVyoWYXOORJfpPLuIT3T6aDL1jKj1SFftOBB1S/1eygmR+2
	 P8p7giE3Dl4QPRGbHhOUMUXdTPYkXg3yqqrogm/+7ea+ah69eTduSAQrpZ6h3tkSgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
	b=ShkbQ+d5A3n7oQztKrNx62WxlhQwP1lX0pGX0eRBRTunuA9xqbxT6Vsgpz0FRTfGsm1h
	 8S9RgTurusqVGrsgxsmaSSMZgd5j/YjNosFJ4TU07LziABtMLljVkPaDsReekHt+Voa1p
	 0U0hDsL0hX4nofw6uw+xBL05wfxu9AWX0mJrwkDsTzrdmkTZtqwLKqvxidIilAgHqcas0
	 3yWjvjhp/uHLo5TpqkTkGsqjByglz9WNvuMn7fIol9hDwNGRPkAjjxvrToPua1As6mL5f
	 GXeW42DqCkl5ZmyL5+epe48w+tLOE5zGsqPHWmU4199500oAgsJj31dm4ZCTWe/n5bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUtrCX6+;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CF4606A6AC
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CF4606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUtrCX6+
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866a9a463b2so286400a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075897; x=1798680697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=IUtrCX6+WJRs7HU1SnYtF6E4mr+X8sPWa9yxvO0f1WW5BT9SfddRVZT4TYNg8ZpG7G
         pPSSnPS3gBsb9Hcxw4lubRqWJSzt3Htzg22J11mzv6rrD4eV4vcHe3GVpfgVP9PPVdMw
         ht8etVchIy3U133SNBE0lwtarKX2/tP6HC5BXstR0iteuUPfknJtJpp/spasNznAGAM9
         Dh64M1LyJp/J1mSnZo8nifRIT5SdVN/6PZcmeawMdzDJROEC/ZFBZJOm83yG8uMwVvoI
         ogdQbZI8JjQpJsOmkAvw7rXxpB+TXlCv7KCz1bzOSi8sYysBfYe3rW4ulvKb6K0p5MX5
         JdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075897; x=1798680697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=GoZNeP0JWULDvn9xoqh4h0LUyB0yR3SRXy/nI+jz/q5DFz+5GKgKEUQlNWRTpp0LSf
         g44Bm4Tv9/7snaxMn6Z71a3ooIVXptmbXDc3WxDCWow9F0Rft8AT18WLirvvqymx5ZQY
         IENUETWSiRyjWA680+7+f5k6oMHVZJCC//sQHXv5VxTc7lPoS/6pfyiip5sNK8wUHQOz
         ZVBt0UDPyJnItSixLVnhR4A0gwFVgF4SXHGUy0ROkudk2re49N9139ISSbQzvXvyUi0t
         93g5eLhm51pPcbraOLWuU96ZSKLSEzEQI+oic2YTQqoTRFFxWWUX1GXUOvuqffnv9rkX
         6AmQ==
X-Forwarded-Encrypted: i=1; AL+hErESsVvtMLBtwLtjUnXVzG9WpVjUruEIGuJuET4XeekyEbNPNSSrdyrFFgwRuGvzSytvGDrbzOCt39v/6sQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uElnCu6hmENtiWyXf2bufWaPdniwy0TZc31cQ+ss3oguBHfEfBQ
	+TOvgQ/Szvbleulkgd53I+UsGu5Bw/L7NiiZl1lxpFOmE7UGmvjqQQfA
X-Gm-Gg: AZFdTZfUPB7T6c4I+llKBzj1APnqA44SF34hKyvV1eeMlIs8Tg01fm8aOjjA3AazBMm
	/Bz9OCY2kKNaP9hqfF7N1wOQ5sez+JPr11k37uIWYd/ddbFQZzIsGhdhmRPix24QTIjFZNNhL8D
	CwUiMcFWC15zQIpcG8YCB1QRur76bEKy5Z24/QEobljC86GjjE+qfhevvBCd3Kc8MTjttHtx+MM
	ipYFvhtOx9YkJuLDPURf7Qc+cbxGFJz75MGlHxP6mSUNXW8/+7v8/TfVJ2btN1ogWEpfnRwKtr6
	aM/96uDIhnhRjz91Q33uNvh+p45USVBNEKgcLjsvqziEdjs1xai6jatTbpJmIpg6DF9VURn+mNq
	457tPGb5sL7EkrlJuUY+v/3SuapjEGqWCk/y0JSekTvi3RHfSFbcDlIdNWgTszYoTNwzwSnzgOP
	OgR0MlRXZ6JbJwLy4Ll09CYJdgLJf6/5IYDDOR1HvWuo1xaZOiD7sy8s8jKlMZOw/UpfN/D3X4E
	5jYYDF8PLLgVVh2i2hcc0QTW9P3ICcrBWgjXE9NOUyzBpbVextx28ntbd8eudejaaxLhNDUkSsC
	3z2LMXWITOZAUnM+TtY69iMBJTGxtJgjoYqaKGO9FbYCDfaBTVrvmMAmuJdvIcEQ883HTvS10g5
	5yCazmoMFa0wscDMN1bs/0CxFaDoBx0MEnXDl20fQuHOlyWMOmr8ZRd+NwvytUEyRM8WZnOwSGZ
	IqxQYcHqi048cs
X-Received: by 2002:a05:6830:a19b:10b0:866:74b8:d47e with SMTP id 46e09a7af769-86684081264mr4592492a34.30.1798075897304;
        Wed, 23 Dec 2026 17:31:37 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:36 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 11/12] clocksource/drivers/arc_timer: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:27 +0000
Message-ID: <20261224013057.3518964-25-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

arc_get_timer_clk() gets the clock of the timer and returns without
putting it when it cannot be enabled.

Put it on this path.

Fixes: 77c8d0d6b3f4 ("ARC: clockevent: DT based probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arc_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/arc_timer.c b/drivers/clocksource/arc_timer.c
index cb18524cc13d..1f0e359f948a 100644
--- a/drivers/clocksource/arc_timer.c
+++ b/drivers/clocksource/arc_timer.c
@@ -43,6 +43,7 @@ static int noinline arc_get_timer_clk(struct device_node *node)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Couldn't enable parent clk\n");
+		clk_put(clk);
 		return ret;
 	}
 
-- 
2.56.1

