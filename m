Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506081;
	b=lKS0serDQXC14dVuXfSajLHsH/NrHpNw5JsAoizswPviUNrMtfV2pw7riUhH8wdIqf4H
	 RnU2lTCcmiomrpCkjab22o3HN0eyenInTrkA/E2reDkWR2mGKvi4fD7VJ77H0cyniRtQA
	 ie4Xu+i8H6kI10nex4pKSlRGV+BeW/6ouCeqvNK/olZUjOs/4UaSpEw0e1IM8w0aivZoV
	 xKOIUfI8q/BwDY0duo+z+elGFFvoJ82Ii34YWnMgbSkIxlGoH2eG3Ru9GwuS0kV2Ny3WO
	 yNermmXShfzXSZcOyuNgW2Qn7OrvdEfggbbIXoRVON7+w7e9WQs3o+2B2QRDnJduY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cBDbnC/A7ZcqK8PLQEByUMGZEBw23hkioWaHrsph8vo=;
	b=39fIsRx88Ctn22S7fsz4V4ShyBxq4RCG6tusGWnx1cXEiryy/KRHFULKnP7C/oAHrpBo
	 52Yucsu0Z6kM8oOF9qxNniYCGeMR9tnIsVTIuNT47kNIyoryROpKV/C9qP97D1RdXJQvh
	 niIaRdNHN4H1OmFaMmjOnrdeJ8H+H0wGoCmGGRtWLNcVZCnQnOvf4g5edl0/uGgkR2i8G
	 XKr4WAiHn9G7Vi51QXCww1MvuZ3qwK/p2DnxexC5QGpHGtnl8GfVThmPeaRxw8Qjxz6jB
	 nm/sYRL+vvh6Dj17byeQRhcGfecutx9L8vq3IyxSl7Jghr9h+4muRsrKemsjpWo+pXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efZx7MUt;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91BC606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efZx7MUt
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so23342965e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 13:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506079; x=1797110879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBDbnC/A7ZcqK8PLQEByUMGZEBw23hkioWaHrsph8vo=;
        b=efZx7MUtuWUQMjKTmspmdL+MdXK5XCllK4x8IUl+aqNO8DvBJyj8quJmVSxVYdgxI+
         MxuCXrjUy9N4fDhG7xt/vOGRitDNwJF8ChUtooMGnzmQb2o1uGzPaf2qD5QkGJb+H7d0
         pu5VFpH/bSjoAtKxppllVlwkZM5dTExt2T0yBGcpfdyQfrJGUJbnQqpu7DfWz5z2dy8/
         sjX9MbIwajf97su1cDy431yGZ5kzBgYlEYoz2FEuoLLRqKULDHf9aDPptVI2PcGCoetr
         uemt3s8H0QC1Yu4NkxjVKQqCEgGCRLT52i+jD/ECs0UUCE3v9MCyMjidtukP3noZxB5v
         U79A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506079; x=1797110879;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBDbnC/A7ZcqK8PLQEByUMGZEBw23hkioWaHrsph8vo=;
        b=qxdBqd7nuim+5PCfcs+XaU8MnPt4SoRTWjRE5W0WG3L3bBjuYIBIz1zW7XN9rWd/0h
         Shw4+3r52RTS3UWDrZuOs7Rzb6qUrPDjYyCDua8A76XXueaJolZBfCN9jL9h/sJg2VkI
         ajRgu81jvEU4dYmD8VVpb0+9nYdDeLAfJDphRheCA16/kbcMZkGWEvVr2eXVrnXZRzU0
         xSi4JIUsls1jKPumEM4X/Q+UidtPAp8jUgaTRs4zEnAfSpUrXUUXbwD+FmB3DE6Q1RJp
         hGd4SmPC8VSbYiNjUnquDUJHfvlUBg4xOerp16AX/d7piofpVCWU1HVL34x71uME5oZg
         CgTg==
X-Forwarded-Encrypted: i=1; AL+hErER6eAbqIZqKpm+KLYxK79MUe/f3IUjUP7Sdx759WleIMnl7INJb3b07pRMTca1VnM3maKSCkrbeGOl2lY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P2kbzVn9AG2yonjM51FImmeTso0GgqeRhnjKswGOXA3KcKBZp
	L9G9xqVbYNd2HmFCYOeme39QQ1xlQbM+3kfkNo8Z8RzRQJkOwydxu4ngeIqf+A==
X-Gm-Gg: AZFdTZeH2q6DbqeCmL8qS/TAv2WfNLKD8Lt4ZY5vtn5CF4/RVLFQFTt6XB6Gfai1GTx
	1vqaaewEWQ33VONn6UIY6XKPzjflENjS7WGSGJ7DTRfbPEKhr5JZkhjqK2MGUsr3+QyJhYLEFnr
	7FgeiSCc2r6EdO8JYJKAMyFguKTIjjuJxNm4xu3FQLL5aPBmoeohuWopjSgu6csNgdofn/By8Bw
	VPBgB8eF6/tMA/4CpjX5h9p2xaWYsLkxIBECpmOUZUWmMOs8g7cjJQeFefGHNd+u/Cl4KoeON5H
	J2UFMsRmtBlRJqlCTJXwZFXBYzCQHnaFaAXiAAcFK5czvkvUasHbufRLxn3Veoxa/GhCtNjmNW1
	yIotQgI/4KqtPiGMf9/21JgAnNtpaTWJvqTXj/DVMXM92cEoYUcEDdiQuhsCOfTYv+6EiZMerN6
	GzkiCNPWTAwceVLyVehkkRuPwKLbpZ7AmnSc0iHBmz2PD3w6LtYvggNhCAncu/RPYgaq7rJJOfr
	p9XTXAMkhydJ2qI1h/rJkdTFkEl+QJcb3nJdDltS4DKlRN6VFU0bxP0sEBq/WcjMq5GHpVFHKUZ
	wIVwR8G1drYeYrrg1el7meV4JyFY9bNhFeeudvQdKFag6PaiawL6IOkMqZnogC4X7bnqYN+kQmc
	YFW+IZs+pIo0t4to=
X-Received: by 2002:a05:600c:1f8c:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbeb8ae8cemr139770125e9.13.1796506079049;
        Sat, 05 Dec 2026 13:27:59 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm127255985e9.15.2026.12.05.13.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:27:58 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: linux-media@vger.kernel.org
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: mali-c55: Fix the resizer source code for RGB bypass
Date: Sat,  5 Dec 2026 21:27:55 +0000
Message-ID: <20261205212756.16953-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

On the bypass route, the resizer derives its source pad code from the
shifted_code of the ISP format table. That field is zero for
MEDIA_BUS_FMT_RGB202020_1X60, so the capture device fails link
validation with -EPIPE and the documented RGB bypass cannot stream.

RGB data is not downshifted, so report the same code on the source pad.

The issue was found by code inspection with an LLM, build tested only.

Fixes: d5f281f3dd29 ("media: mali-c55: Add Mali-C55 ISP driver")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 drivers/media/platform/arm/mali-c55/mali-c55-isp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-isp.c b/drivers/media/platform/arm/mali-c55/mali-c55-isp.c
index 8e5175581cfc..da79d9c85f29 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-isp.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-isp.c
@@ -51,7 +51,8 @@ static const struct mali_c55_isp_format_info mali_c55_isp_fmts[] = {
 	},
 	{
 		.code = MEDIA_BUS_FMT_RGB202020_1X60,
-		.shifted_code = 0, /* Not relevant for this format */
+		/* RGB data is not downshifted on the bypass path */
+		.shifted_code = MEDIA_BUS_FMT_RGB202020_1X60,
 		.order = 0, /* Not relevant for this format */
 		.bypass = true,
 	}
-- 
2.55.0

