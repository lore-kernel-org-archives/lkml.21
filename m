Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195955;
	b=drUaywqC9WtjDiRL6W3nnGofI+bUhuD/MTuliZttlOu80Bl+P4GtUGp7VVzbA4pk2u7k
	 GB/w68lzX+RFf8BRp9uGa2K9g3pqRPqxM0eLWrS2iapx/UQUYSJXTI013QF7FoQKjn5mg
	 czhePhyWyK8DZsSLAHBTbTFdn+whlNK3B2fEUTvRWWyAp7oTS3jr+Ca/JV8287ojQCwfk
	 kZBVW8TMxnzeesyinC0yFGwLnN+MQrUsUkKXPNkCaRDUHc2k79j9cR2qBw4y+fd5vuDrp
	 TTCR5ghDgEm9REdGsSTKr6lu5p5Ea30k0UokIpLO54CzQqERgilBvDShZUwESRgWX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bjkVGTGIBACr/UkrJJr4l/nJ8dqhDJVPg6RBue7+7bs=;
	b=ABSNnV2XbPDZw6bb5QU4M9uEzYaeKlAyecQCfeS+dblU/PtCKJoJEvLukt7GsUag5yh4
	 prHOSTvbkZuH0RirXs37Dgu6PD20H1doFeKu7jUqnObori3NgjEPg/v02fVI0kb6Xd/8Q
	 M3yto0XvMy/ywRPPU5bB5cP4kqqtCeSbabvyX6ljWrOjKt+YXS+vwjhoFi47y/WfDMAPr
	 8ZgUae4bjylOkj5ZD7dG2rvbRwStRZxslxk/rM/+LsHph59fnOAG+j6RKILF3qygRx46q
	 kJyTMAg6a47+qcbuWruYoIQW3viI0rYYoUJ5Y/xMzkgSuizz8XVP2ET9fnSY7wEmbYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VtLbcbzX;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2D0606A683
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2D0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VtLbcbzX
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded697ba49so2332148a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1796195953; x=1796800753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bjkVGTGIBACr/UkrJJr4l/nJ8dqhDJVPg6RBue7+7bs=;
        b=VtLbcbzXd2S+qwv2PUWIehbCA+eB+Y7Fa5XxRo1k7VrHGV3wRznCjlvvEuEdq5JhQj
         R8jLG4fB7sTray0t40CkhdzlFEUPUGQEGLnanK+S8RqwEI/IYrt1JZaW6IiEW4KNhJy7
         qTREImCk/upoLjP9UDFWVALCA3j1fwMyJcm/6cZRjy8wokud/YC7HnudT6EJ1hbr89IP
         GnJU36DusrFCHg37N7NQGITyAtu3SCxfh+gW/HDD9PD5hgLXMzbckJgWmPaq0s4DzYeB
         lvZbHiLBjDy2oHdOlamhmWTl1rM613Bn+w8SxEGDX0s2NCALlt+UsWIccKKR7RjC6odA
         0rCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195953; x=1796800753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bjkVGTGIBACr/UkrJJr4l/nJ8dqhDJVPg6RBue7+7bs=;
        b=AikiB8IkeMUeXvfMNyaffzQA7pg2pEGkCu9iIq789w1NsNfMHsq8A1/cN/pdZYalYA
         4nakvIRAWPr/tiM+5fkGoK68rEi2W6bUu/iSEbEwmdL0nlSU5CSaGNFRHMSeJ1JwgFsL
         kBX3sh5NV+Ec5WNV4qEbGzW+/JNdCANkxZcZORBFJ6ihd2gqfS71ADG9StP7sxoDQR4Q
         BKiHDsVKURp4UvhrPfLdV7b4Q+dEkjhe56rJsQGXniZmL58b0+hi0gyfxrpCJ89mtDth
         wQcJ0ME/kXPkBYkD42xLkmS6KKT1uIqcvCbYXdJ2fqBGGdAJVg/H4Dr4Vhd7/xex31Bw
         /sGg==
X-Forwarded-Encrypted: i=1; AL+hErGGJJt9cn6MEBf9aqc8JZZ2+UufyQjwmug/kU3bACqE4Vz8yXmV1n4YbOuiRzVrIfkzapiogK1R4tYLMoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rr/LfIpGPK7sy1Xe26dKRaPPRUCwAg572/IQs1oydOp/Sf0TR
	SH0Xxj8Iz39n5TIOYp2ryITF4gCBEACSbQwmIUfdHPNkv53+/PAKBlww0YFMnm7gd6E=
X-Gm-Gg: AZFdTZdx1SaG2z7Kdda2wI0Zw0LVu4cdZsCnyYnNIs73jQ27DFEkDs+LiFE32Q7nLju
	tYt5oFCVMG5hIZby1fvN8CG3mkKRmAd5IHm2otvln6JJ5/CsQNqxbE42Xh5iXl4met8FnPMxnvS
	+8BmqePtr8+/lV+gW2C3L/CXG/M9w/aEPJZAvYBygVTMomKMxSTuFye84Kn4gRiINNEUKvsiAkT
	Mq8d6gu7y9BUgJTiZ3khpUyhjuZFm1pvUKvMUnF3B7LdABmI0CV2e4dXDJyoi5ihQgRM3YRt588
	zB1pt69IaKOi0ea6XikrfUOm1KCempUsVZ07rd8Cmsrii9690yMh7ix8XaJfsQG7n0ywD0Dwmaw
	bTL1IiQ9AYJ1V9RlkcOyE0oEdBQ4UaC9WmC29aNVWqZh4U3MzVXPbVs7d2Y01N2+niQl5LakT1z
	PPrGhCwUO35JpYHdLFROcOfkVd3tTO9XWWMw/9Y23fDeQpitIRQCAWDU8SllRDehAvsfqfwFMl7
	7Y5Fl5d/xlltxL8PCJr70OMGwm2XOfYMUaQJqIf7qe2jbmZZNaZ7jLTTR4wjBpsp52B/wxdxFtj
	SNSdv+iMchUPVwUDOVMxuMWTPOo6+6VUa+NHD3x7L3Is91uL4w/mvSrZGskbPOJnB3wiy7CDSi3
	KTYfx
X-Received: by 2002:a05:6300:4086:b0:3e2:8b69:eef0 with SMTP id adf61e73a8af0-4014d25474fmr43259425637.19.1796195953593;
        Tue, 01 Dec 2026 23:19:13 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cf5bsm21300663b3a.52.2026.12.01.23.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:19:13 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	daniel@ffwll.ch,
	airlied@gmail.com,
	Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [PATCH v1 3/3] drm/panel-edp: Support MB122DS01-1 and TM122VDXP01 edp panel
Date: Wed,  2 Dec 2026 15:18:14 +0800
Message-Id: <20261202071814.2318525-4-zhouhaikun5@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202071814.2318525-1-zhouhaikun5@huaqin.corp-partner.google.com>
References: <20261202071814.2318525-1-zhouhaikun5@huaqin.corp-partner.google.com>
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

For HKC-MB122DS01-1 the enable timing required 80ms.For TMA-TM122VDXP01
the enable timing required 80ms and pre_unprepare timing 100ms.

HKC MB122DS01-1:
edid-decode (hex):
00 ff ff ff ff ff ff 00 21 63 01 36 00 00 00 00
00 24 01 04 a5 1b 11 78 03 20 85 9f 5c 59 93 26
22 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 42 3c 80 a0 70 b0 24 40 30 20
46 00 0d ae 10 00 00 18 00 00 00 fd 00 28 3c 4a
4a 0f 01 0a 20 20 20 20 20 20 00 00 00 fe 00 48
4b 43 20 4d 59 0a 20 20 20 20 20 20 00 00 00 fc
00 4d 42 31 32 32 44 53 30 31 2d 31 0a 20 01 df

70 20 79 02 00 20 00 0c a1 37 f0 01 36 00 00 00
00 00 1a 00 21 00 1d 82 0a cc 06 80 07 b0 04 00
f0 79 5c 91 f5 92 66 12 22 02 45 54 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 8b 5a 02 e5 7f 07 9f 00 2f 00 1f 00 af
04 23 00 03 00 05 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 00 00 00 00 3c 00 00 00 00 ad 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 34 90

TMA TM122VDXP01:
edid-decode (hex):
00 ff ff ff ff ff ff 00 51 a1 61 21 00 00 00 00
1b 24 01 04 a5 1a 10 78 03 cd 4a 99 5b 55 94 27
1f 50 55 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 6d 3d 80 a0 70 b0 3c 40 30 20
36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4c
4c 10 01 0a 20 20 20 20 20 20 00 00 00 10 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
00 54 4d 31 32 32 56 44 58 50 30 31 0a 20 01 70

70 20 79 02 00 20 00 0c dc 36 43 61 21 00 00 00
00 00 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 00
9e e9 5a 5c 45 94 73 02 1f 06 85 55 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 41 66 02 85 7f 07 9f 00 2f 00 1f 00 af
04 3b 00 02 00 05 00 2b 00 06 27 00 28 3b 00 00
81 00 15 74 1a 00 00 03 01 28 3c 00 00 00 00 00
00 3c 00 00 00 00 8d 00 00 00 00 00 00 00 70 90

Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 8b91cb56f7d37..432c5754e4740 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2254,6 +2254,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d51, &delay_200_500_e200, "Unknown"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5b, &delay_200_500_e200, "MB116AN01"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5c, &delay_200_500_e200, "MB116AN01-2"),
+	EDP_PANEL_ENTRY('H', 'K', 'C', 0x3601, &delay_200_500_e80, "MB122DS01-1"),
 
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x048e, &delay_200_500_e200_d10, "M116NWR6 R5"),
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x057d, &delay_200_500_e200, "R140NWF5 RH"),
@@ -2298,6 +2299,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2094, &delay_200_500_e50_d100, "TL140VDMS03-01"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2137, &delay_200_500_e50, "TM140VDXP15"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2139, &delay_200_500_e80_pu100, "TM156VDXP25"),
+	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2161, &delay_200_500_e80_pu100, "TM122VDXP01"),
 
 	{ /* sentinal */ }
 };
-- 
2.34.1

