Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070810;
	b=UimP+88QosHRX7rYpaSZMI5T8ae20GwBd7tvbq3bMhUzXOClApSCGZaZ9hjwwcWv3ZeF
	 D3gCWijlFmZP16UXu14BuEsDTBpFmVagXwdLl+tE6SpubiHWT74EtVy1+PDnlLOohLqbE
	 mxYX90ne6S7UYnHe7YPJIorGcsNCCS1BpXv6GcIx9gsLESmNJVbgvZRCQGGba0Ed03v0K
	 uEPU5o/3+YDyzLqkiYq6toQWCbMyijSnxE9d3CtiTJMQMgbbdWtiNDmI7muWyBgxLTsfW
	 vSooFOCtLeEBK2AAep+RQGSAep3AXamYQw8LjL92FHq772wliOboLFxVWWBDUdxZbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IftQX3ZhcKEUPN5btFAGHce9QOEgA8dclWrouMNnALI=;
	b=g1wWZFeKBtgh+mIojNbSJXZonVl6iz1wBR3vIz2iu8k57/WMPV9/NAJpW/KEUTjZ9TUD
	 OtHmv+zQQN4Jnr+hi8Dp3TuTYzIYl1rrAf8O/i2wSZ8D7EpH73bNmV5NXwo/g/q7kihBx
	 aYp1ojcq9cQCFxl+qB87BoAcp8ESdkVxIX6ALL3Vs39RcEwV6PpmZsqpPzMliOkcMaKP4
	 GvO+iVtMr+h1Ht7/SRIOM3GxfMjVYIqu1B39X+erdObvlqmh2io93Ssp6ZtPvtgJlEFvo
	 RIrDqkENqIv5asrKz+Qt1naf+oc+DQMHzZKJcCtg4h7iO7mTyd5zFXS1NaRyMCXwvbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tCqdKrP;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1597606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1597606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tCqdKrP
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05bc71e01so10509525ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070809; x=1797675609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IftQX3ZhcKEUPN5btFAGHce9QOEgA8dclWrouMNnALI=;
        b=0tCqdKrPph9Nv4opBR35PeHAclfO+2rMrXxHCuv1mHeQllQ6epvTSE7+chmcUTXOhM
         zvMf+oH6Z5b1EGy4IS8j5uhJdK9h0Ydz52mcxWlx78U0CpU9bLkHgjK/8oDyjmqfP8/c
         CAQEGnZVhUuThgUC3SF0n3vBCnT/6yuwSIAMujkLZ2oFwsHVd7N7AEIS51mCwBI2XGup
         eV8nzB1SAq+H9o9AFcX48Nx4ekS2quWZFnwhOTWyArlYMmb54QEf1h3bq5OOOx+lRfbQ
         Lh5LSnVbyU87qu7iIti1Fzk25a8tS94ESJy9hPt9skhbLt8Qmt8Cj7TOMWi8j/ANhA4i
         KEcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070809; x=1797675609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IftQX3ZhcKEUPN5btFAGHce9QOEgA8dclWrouMNnALI=;
        b=EcF19ALpkLfZPGx2MxmmI+nMQIRgs6PgkKTl7Xg9juLla169tze2x5Pfb/rsCd66ZZ
         bN8Ep9lVDwOoRrDdK351XRHno4CSN8TtwXmiN+hBCXyE3t6+InGgUYZi8iBDlZ26JYU0
         9XIK61VIEClNTrcnS3aYGBotoI1awfE6Xu/3c/WFy31hp4g0H1yn0K91QBBtead8V0nz
         P8BAqMbmc8uTLOenQ1FxIPpm+KQ/nnP7TNmZ+CnxYgZ13phbfp7mSN4kzAy9mH9aFCdH
         VGO9+i7oxNbuV+x7gKpW9q8BN3rkSnT6rzsBAh4I/k8ZAXn4mqwg8g4frKCzkCxvwtN8
         ORcw==
X-Forwarded-Encrypted: i=1; AL+hErE1XbCFol/3iYs5/mos/5qk7uhf8/thsWfPjTRO+FctLkYyUBDKGpad2gJjWITuabiQIrL9fz17tOVqzeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGjWpkk6/rvD0zHk6gpJQZVIg1qEU0KC486+9bHO8G9/Buzs4e
	Ys8lKYEVQf1sL9Wkpr9vfC2zReT1iau52aZdPkul7JDtbkAX1H4cLBAk
X-Gm-Gg: AZFdTZcFWrdiwfWvlm5griG9W7dcFaqo02cngYmu2GMn3uvl8B3FD5gdgjX5nUsWLqM
	3jE7nJVnlAl8GLyAhie4MC2rVNR5iTcUo7Kj4nCK0vhw0TuJBZaio2sLqO2U/W/iDIMwB05f90T
	Lqp/DaPIXSpj7nJrabfBdYkxWAnwVgF+ZqGLYuCMna8lG9QKni25G5q+fnv86eQo3WAfU4Eq4la
	2PsYxjDX19HHONHOkoDhFOOY1EAlLFY9pdcSztaAHmWMC1oOb5xC7FbdXJ7NedKWlagJ69/KKHw
	yxeyJs/yOqo8+O5bEmwGKwO0FO5XgFEOgEu/jISafbyb7MLlLt4eYchuQQQjM0eLPqfpLxRCBer
	XvBGIqmsJqCurl2t0ltYM7KG2+e5UnuUGbbUbW3AebmSWJ6duoqM4yDYbgUI9mrLY/+Hx+mLtp+
	VXYuLdaDxgcz8TeySD1Uzq1EdUK2fmARvws42couRffLE1DFkZuJpg2JkY4JqprGBo1PJN5wJHe
	k5c5z4KZziXMuN1HelS+zPCN1Qt+RFAdGueMCkzOHr6xUmtGnEDBlF+Efz8cCexL1FWtYCs5xYS
	hN0jIKJkNBHwnytI2RIEmef8umcOzzsfGE/4viAA7WoqDeb8cXvMFeK4j+zXlQvmm8to+poExNR
	x/uFnGg==
X-Received: by 2002:a17:903:1b46:b0:2f1:6bb:55e3 with SMTP id d9443c01a7336-2f4a94f0e7bmr4664315ad.46.1797070809276;
        Sat, 12 Dec 2026 02:20:09 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71718sm180195ad.49.2026.12.12.02.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:20:08 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: piotr.oniszczuk@gmail.com,
	vikash.garodia@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com,
	bod@kernel.org,
	mchehab@kernel.org,
	mchehab+samsung@kernel.org,
	stanimir.k.varbanov@gmail.com,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: venus: allow interlaced video streams
Date: Sat, 12 Dec 2026 19:19:53 +0900
Message-ID: <20261212101953.3589069-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <pmt7y732eidnjlzuolisfyk5xqfdsfkhvrke2rlkjczqqbwvu3@ru5mmhurfa6w>
References: <pmt7y732eidnjlzuolisfyk5xqfdsfkhvrke2rlkjczqqbwvu3@ru5mmhurfa6w>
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

I am running LibreELEC on a Radxa Dragon Q6A (QCS6490). I have managed to
reproduce the issue reported by Piotr using a specific file, and I would
like to provide some additional information.

When decoding interlaced H.264 (MBAFF) content in Kodi (using the
h264_v4l2m2m FFmpeg decoder) on the Venus driver (running kernel 7.4-rc6
without the patch in question), the firmware crashes with an 
Err_Fatal error. It takes three attempts to recover. The video can't 
start and Kodi stays on its menu.

I have included 6 lines from dmesg below (spanning from "no valid instance" to "recovered").
[   65.598688] qcom-venus aa00000.video-codec: no valid instance(pkt session_id:ff, pkt:21001)
[   65.598724] qcom-venus-decoder aa00000.video-codec:video-decoder: dec: event session error 0
[   65.598744] qcom-venus aa00000.video-codec: SFR message from FW: QC_IMAGE_VERSION_STRING=video-firmware.1.0-ed457c183307eff1737608763ca0f23656c95b53 Err_Fatal - C:/sagar/codebase/video_firmware.1.0/video-fw/venus_proc/venus/decoders/h264/src/vfw_h264_hw_if.c:1227:3e928
[   66.910641] qcom-venus aa00000.video-codec: System error has occurred, recovery failed to init HFI
[   68.158628] qcom-venus aa00000.video-codec: System error has occurred, recovery failed to init HFI
[   68.219334] qcom-venus aa00000.video-codec: system error has occurred (recovered)

How to reproduce:
1) Generate interlaced video using following FFmpeg command
ffmpeg -f lavfi -i testsrc2=size=1920x1080:rate=50 -t 20 \
  -vf interlace=scan=tff \
  -c:v libx264 -profile:v high -pix_fmt yuv420p \
  -flags +ildct+ilme -x264-params tff=1 -field_order tt \
  -an mbaff-1080i25.mkv
2) Play the generated interlaced video via Kodi

The linux-firmware version is 20261124 (the specific firmware version 
string is included in the logs).

Regarding "iris" (in response to Dmitry's suggestion):
On the Q6A, the current "iris" implementation is problematic;
- The video_mem is limited to 5 MB, which is insufficient to load the
"gen2" firmware (see https://lore.kernel.org/all/20261212074524.3544285-1-asai.6265@gmail.com/).
- When using the "gen1" firmware, playback freezes during seeking.
I have not yet tested whether interlaced content works with "iris."

The problem was investigated with the help of Claude (AI).
