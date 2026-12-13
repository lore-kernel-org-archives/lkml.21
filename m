Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156629;
	b=wEEm+2rW2X4I8gQD1RZt+uV3g0/chPrXDCSAIa5NpejWFXuPm+9fTO23nvt1ShSQLlaP
	 hEbTDamkspUZx33wo/fwWrHkhAYpVswtmsDmReGevcdMabDwN2avcLQ7Azxz4Kl1ytzp7
	 BoH8k5j8hxvOfIpbvzKxYsC2zvjg+DPV+KPq4b0OSAOQLrK33Q5KLQ0q4mn7zc1pLKYUm
	 +8CBn1EJ95Knhr3hZsonNpNnDB4ugX2TjT3xGg0JdSo6FGYHHNg5UK4q/kNrGE8lWDCFq
	 ifF+KD6r45+0LJBiCG42E8uH12+NUU+wFTgTus7tsqwv6Xm/CmQm5VO4m8+JBtCCGGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XlM6vkxAYd+p9IJbe50DzP4JhXaacGUharQOVo0cpSY=;
	b=ak9tZNEUcNLtWjiOslxpPBFXmY2na8WV7xlxeHENF6Uioc+0SbKb0CH8/okSiDXLPYT+
	 G87xkCY445H7BVOrH85Xmm8AzM9cAoxk6vyAhd3KNszJXI3RCc+EQ3WYOfl7t5hAC4YSm
	 /B6e1Sk7HOClRWBqYItn3N6dQ2CpSjY2xlhgFdlr0lCmdpsxzbjQdeT5JMas9xxlt0WsC
	 X7b72ldcU0SLDRPrn+W+Qe2pVltDDucy1SzKJhF42XXXL/xGSvj2jg2Oh4Zi6Aq+Y2bL8
	 zWMJ9tqIrbrb2SpzHH93PzCmaOv5WywYBkPzHgH6jnY3Lw4Ye98ZHgT6g2tPxtSkK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIGrFh0V;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C2E606A69B
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C2E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIGrFh0V
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so19351755e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797156622; x=1797761422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XlM6vkxAYd+p9IJbe50DzP4JhXaacGUharQOVo0cpSY=;
        b=nIGrFh0VFa4bHg0uHdMBAIrk5WjQjbhyZWZ8F2CZ9trOh+wq8nWpyfuk88uwvGG6O+
         Vi4VrHAoSYJjyovMsHVjWOgl7SXzGot0ZGaBYAD9j1fmafGzFjKfifudy2VmlkT2ovQ3
         pcgn0DvORClpka4h2mlEblg0EbC9d7U2Q+s0o48pRHULNlnVt+x6bA8p87/sQ0DQe6jU
         WJyS35nDQVe8+cA0+5wihd4hJp5PntsyhlIAP10ksJhWXe2tkyNgMEEtE8GjX9tMiDhh
         pm61rn0wfmuNbd4nZ1PLV0QKj5DPeXERoGzy0AlROJWV5KR2KrH8Gvoi8BQs7+0ejpxn
         Uq3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156622; x=1797761422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlM6vkxAYd+p9IJbe50DzP4JhXaacGUharQOVo0cpSY=;
        b=Du2DajogG3KHO81JlIXMu2BQVX1uNOxd3zPLor6+Bo6RuYKG5hOdsKxWXN8tSWvBxP
         p1oJsfy8LxMx6a050MPfLpQzch80GDu7Lzm5kPy9PRZZMidWOpk4qwq18izGx9Lmnwjh
         Pc7NBdkrqGcE4GAl8NYnSUE+F7eEh7be9ZW96GjKjtNpWOKJ2rb1rT5x8uADU880fXkr
         YunHgyeWxzExtXe3ulLEkxsqZwH5JmmQilEvE3O1JEwUM2RpcQzPWWAyCVSpIuizsCfH
         Myuinaw6ztIOsDBVIBTcs/A2dvVVn+VgDIwlAFUr1vGUXHIST27YQbmTFd/dVsutwl4W
         UkMg==
X-Forwarded-Encrypted: i=1; AL+hErEqzTZzXf7s4MvIWz9IgOsZu7//qvGXSZ2zAolKfbZ37VSlPAMesEbWteYe5ZH5FrL/+WCGf+p7KwId/l0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ivsVUz+aeoemdKUR8fvFWL94yD+cZL5C9n7xSvYK0gLNnTNud
	rG3Iom0mo5Ul4zWWvgq+t+wAdWys+k/H/Kb59UEq6IdRtqpLWwx0czx0Cj2bUSBXTvcYqg==
X-Gm-Gg: AZFdTZeOgUptWwv0zMCvLEsK2pcb3gRBfDkdVxkN1f8gjT8qHqJ47Grt8c5xuQgn/YW
	cgy/Uq/kKWw8geQ8+YWXuW2xKIpeTBTU3ujma/N359ZyTVt+r1dkTWczvGaJGIHd6QO/rokc9Hh
	C2U3HtcNzeYr6hKNmLI9ZIgKKRmmKX33gaqOrkTbzyv5pk39+c7LQQ9AtraExal9yH/DxJHMH5X
	ut9FKSnmxTZQKnWRZiBUrKjuzHRqpxMDVhFtfUoq9XvwVEdv+wgb0jHOzBdhcjy2EbM0ApT3pM/
	3Vs6S7F1NyNEhNIx9xv7Iv9Rghf/pd10nbPwT+KMmcaOM6Hbjz3u2rxUECKsNxQpMHXE56tsgI4
	ktadYVA2AHnQnIAvYNoXFVLz8sH/eUaBTJ1RZ/OtvbLsrDNzX7zfyDbjCN7gAA906uqquyz5Bhe
	gyecZmP9EG/ofCifpagf15v2E9+f5IFp9GdV0OHiU16Zzhwdx+TmBwVTZMt6KSrt68tOBHGgkor
	P9OgXsZg4hdZkOeKlIoAPsfkP5Jk616BH4rBG7oFLaOfdt9ogoBOYWpqvMrIWLg0gbgEBRYY/4u
	ImaF6mtTc6pXeK95NbMvxD3o9KquOROLXzuj9GRKb7/7c901BsWjoRbM9J6VW4JbB1c=
X-Received: by 2002:a05:600c:310f:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc368b27afmr51406775e9.31.1797156621876;
        Sun, 13 Dec 2026 02:10:21 -0800 (PST)
Received: from Hp-CachyOS.google.com ([78.184.228.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm225670665e9.1.2026.12.13.02.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:10:21 -0800 (PST)
From: Kuntay Keskin <keskinkuntay@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kuntay Keskin <keskinkuntay@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Add support for OMEN Gaming Laptop 16-ap0xxx (8D24)
Date: Sun, 13 Dec 2026 13:10:11 +0300
Message-ID: <20261213101011.14344-1-keskinkuntay@gmail.com>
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
Content-Transfer-Encoding: 8bit

Add DMI board ID 8D24 for the HP OMEN Gaming Laptop 16-ap0xxx series
(tested on OMEN 16-ap0002nt, BIOS F.11) using
omen_v1_legacy_board_params, matching sibling board 8D26.

Verified that hp-wmi registers as a platform profile handler
(low-power, balanced, performance) and exposes fan speeds and PWM
readings via hwmon without errors. Without this entry, the EC remained
in its default balanced profile and limited the dGPU to ~80-90W under
load; switching to performance mode allows it to boost past 100W toward
its 115W limit.

Cc: stable@vger.kernel.org
Signed-off-by: Kuntay Keskin <keskinkuntay@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index a1ebd75a5..553b5ec09 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -329,6 +329,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C9C") },
 		.driver_data = (void *)&victus_s_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D24") },
+		.driver_data = (void *)&omen_v1_legacy_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D26") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
-- 
2.56.1

