Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659170;
	b=xn/aOlyTyVeaPDmgX2uMkn+3xQgrKZLpiOvzIBG0jEk/Q3IGSmtHkrWkXyXS6/BYt5Ex
	 PBZ0OvPxsUW7f1zISuk420oHIiTHJ9EDY/F0B2+VrPjvgp6l293zrIcuylJGSX7/rhEsz
	 kl5e2H73h8FZO3hYyiGdNHjwhFsMJ8psPRIPW19vWYb1vfop0NhWQLYRvyIA0vVrHZZE9
	 mmUq0TMCAPzBG0xNd4MOn24MJ7n4A1Wqhd/kwn1ideLDtF+n9GoYnckaZJyJxmkE8y0LW
	 gI2H5TcTOhE7bGVPGnUzrn9w80A202zZ53zRbaLYbNJUD9MIqfndqLi8EyVc3B8sc7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0te837Xh56Vv7VL6H8rGNLXSG36CNPPjeSmAnLMrLRg=;
	b=pB6D4K2gJ8H5Lw8AlbRJ3PsyN4iki8kU5ojd1fdDbqje/tzYZuONvOMO8UtOUKPiZ722
	 5tPXugvc/hz2MQP4FPJHOUCepE3P2cQ2/7mlV722rrRFuC6ihKLD08VS6N1WBBR4/RW+p
	 9/Lir93EFnENChN1IXg1Hucerr/aFjp400jgGUrmxb+RH8yMSzilL6rzPw1yjmlYb/f0B
	 a3i2egyIRv3P1zQMnaJvMCRzpoLTNL0d8LFm6aKF2rwwAlUpaGncitg7ub/YdG1a2WE5f
	 zxmZwGIfIPlUPfypP4eWcRLDrB3PT/KpwGOfjYTwhrwUWHEuBEsxc4QJ+dsCummP4Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JicgsNbk;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9C7606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F9C7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JicgsNbk
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f738ca2b60so39927985ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659170; x=1799263970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0te837Xh56Vv7VL6H8rGNLXSG36CNPPjeSmAnLMrLRg=;
        b=JicgsNbkch9QZqkOLguQXVWDHN9Bj0DcN991BDy9uUIWjU9ucWcfBOe5JKU2/4Noub
         qc+7mp0MgjOnLB4h5FvPB49A5mZVAqGO2LzLxEDWsWldW5kDWPIk5gkhCyQh+f6xPRyM
         ji+wTW8W04qSqIj/VpcHzHRU6qBTDewWcLrMZ/4Wr3FHdswjcW/b+ih1ODXx1HWoPpcH
         8oVezU8BZkejt76JLmw9u439QLuKGN7BJI1vi8wufaNMm0t3jsVAdlHrBD0mkOFVBGYK
         gIQePqVgW6mD22lTR+xJRZMJ8W44iFIZHxEoFUtPXaXeE6rAfTyXlFabY3CmO5t9BCsC
         vLjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659170; x=1799263970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0te837Xh56Vv7VL6H8rGNLXSG36CNPPjeSmAnLMrLRg=;
        b=qtc3g+8V/8lmudt8CBn7nu2XHKIUQJOGEOVwrY7IRqTCXAclOa/kNZF+I30N5W5KiV
         Ve1K2maXesMCphjUogG2uxdNLS0dW/bT+1ztVLq30IR1Q7/ghFIxQLtMvmuVcGSPOA1q
         GaxtOHzvGDmYf0I7UbyhNrO1CgMntIMMv2ZmfrXySzxAQMMGVgQnf/DtPeBajXfZwpv2
         FQz51a159OowXsII43CXYVI9FmTLLISE3tX2ljwIAHcFuyDaXSvyEp0wObQHlITABrPQ
         8epyfvXVwcogbTP6TV5axePNItCSoyewzVQmjRKnQc6QK+vxGH4csJQQ9V0rGP5KYbH/
         0/QA==
X-Forwarded-Encrypted: i=1; AL+hErE4CiGaV9dpXJfRN+qYe0RCXg+PzPmkOxQp5cyeipGql9PUEdADG5T00XKi+A6kOqBmcf/16QLQUFIIRVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRPCfg2vawjJJb0tKEcARfWy8X2PBED4IKat1X6rBGZCyBU+w2
	QsndNnMOPdpeBhKHgH48luahPEGi9zrfrQ2N+UGr9AWwmiG4dNCZ4nnuHS8WkDDp
X-Gm-Gg: AZFdTZeZKILxL1xWVlvtqBZgAqnBwPRxf/Ldh/eiEcUxecBeN/MSpHhLfP6hBNtAoni
	K4A0YpX0sMhde6USPngtryl0LjjmgdmbENvQiaqJIEUGuJjzjfHV1407W2dYL+Cuytk9ZMHcDTu
	4R33Qmcc+UFBluHENbFoLM4GUZkhQu/17DQqnfcxBushffqcxM1pgBxJ1vlR7+1fmbmlUawVcMY
	oqstl0lA1KKCkPl0c5SwvMPth7v2iYqp5OO6sRgBx3eAudtTH5YViDXYWTb8uZa/+7NGouek/Fh
	bUgWvjFZxWiKZEsw0a6xVyOElEJo7A6Yr7PyU5RwtuYd6RfBKFYtK41TttEperTBC3oaPsYtMmG
	PhXE9H3zwdfQZulGtUpbYE1YlM00Hjw1fsjQY2HUfZQX7S8GyQhltgL6N7Mg8siqUnjH75YiotM
	MRMbnIkyjHr0K8ASisCKizT3MLqYw2u4yBeJFhW0yXjx+svOaBw9QOO5HjqaJT3EeCkdc7wNESb
	ceAbOSvxW+7LPsxXv8lNe3DUe2JwwNTIBzt6ZLZj+GNw3VnkImFxdyDqK0LA8nOpBFUrDN/tYmX
	lxzTF/WmZY2Lsjkxm7MxQO9Pir2lEi8NBGgrAEvaCb0YdkM/i/15if5hVPQpYY8t0mM0+Odwv98
	ExjE=
X-Received: by 2002:a17:903:37ce:b0:2f8:8b37:5191 with SMTP id d9443c01a7336-2f88b375212mr11080605ad.42.1798659169741;
        Wed, 30 Dec 2026 11:32:49 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm221637325ad.39.2026.12.30.11.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:32:49 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/4] media: cx25840: Fix CX23888 vertical scaling in 525-line mode
Date: Wed, 30 Dec 2026 13:32:19 -0600
Message-ID: <20261230193221.23758-3-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
References: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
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

On the CX23888, fine horizontal lines can lose detail near the
bottom of a 720x480 NTSC-M capture. Reducing the capture height
can also cause part of the picture to be lost.

The driver programs the CX23888 for 486 active lines and adds six
lines to the requested output height when calculating the vertical
scaling ratio.

There are two problems with this calculation.

First, the decoder can report 487 active lines after automatic
configuration. At a requested height of 480, the driver then
calculates a scaling ratio of 487/486 instead of 1:1. This programs
VSCALE to 0x1fff instead of zero, introducing vertical resampling
at full height.

Second, adding six lines to the output height gives an incorrect
ratio when downscaling, even when the decoder reports 486 lines.
For example, capturing 240 lines requires a 2:1 reduction, but
the driver calculates 486/246 instead.

For either reported active-line count, calculate the scaling ratio
using the 480 visible lines and the requested output height.

Keep the existing calculation for requests below 60 lines.
Otherwise the decoder's 8:1 scaling limit would raise the minimum
height from 55 to 60 lines, while cx23885 would still allocate
buffers using the smaller requested height.

ChatGPT and Codex helped analyze captures and draft the code,
tests and changelog.

Signed-off-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
---
On an HVR-1255, all 448 numbered rows of a PS2 test pattern were
captured in order at 720x480 on both S-Video and composite.

I also checked format negotiation at heights 55 through 61 on
both inputs. TRY_FMT, S_FMT and G_FMT agreed at each height.
The smallest height tested while streaming was 60.

The same test pattern could start at row 14 or row 20 after
switching video standards. This patch leaves the capture window
unchanged and does not address that positioning difference.

 drivers/media/i2c/cx25840/cx25840-core.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index cd9245c2d2d8..8010235f3083 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -1894,9 +1894,21 @@ static int cx25840_set_fmt(struct v4l2_subdev *sd,
 		 *
 		 * See reg 0x428 bits [21:12] in cx23888_std_setup() vs
 		 * vactive in cx25840_std_setup().
+		 *
+		 * Automatic configuration can also select 487 lines on the
+		 * cx23888. In either case, scale the 480 visible lines to the
+		 * requested height. Retain the old calculation below 60 lines
+		 * to preserve the existing minimum output height.
 		 */
-		if (is_cx23888(state) && !is_50hz)
-			v_add--;
+		if (is_cx23888(state) && !is_50hz) {
+			if ((v_src == 486 || v_src == 487) &&
+			    fmt->height >= 480 / 8) {
+				v_src = 480;
+				v_add = 0;
+			} else {
+				v_add--;
+			}
+		}
 	} else {
 		v_add = 0;
 	}
