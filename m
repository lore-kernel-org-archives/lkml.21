Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420969;
	b=ZtEhYIMwWavZ8ql7DO8tRSi/BX+Uc1KiezHaMfh/yohVdoCBrvySuw2cJFL9RITMcPdX
	 Rz/3xldnvwCuUl3ssxJjhreDV+8YSPFlvnkn+6lhfnhHauBuykUYazCtyiF5eWScttS5Z
	 IZFz8n2jOW7J3UHT7P4gToJ7a6enTRvuvSKVQzQMkMouvhi4mB4UbgTLCH5jxs6V4AL+Y
	 hpy3f+sqcFN9GOQJhIDEYnYhOO7JfuJPKPQznYKAexQ7+HbXJHGb3kDANg46NfbeoVl/o
	 x2dWvdbZHLEBrzLJn0XZ5r/VUAdrH2ghnjmwol+Va893q/WhmiowurYSUYIuNniuzBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
	b=ComFc0o3hQO2rM5/cy0Bk3oG5y3m4Qe/WVT3kAxxw8cc5tCI6amcWsoyeVCfIP13lAcH
	 DctJnAhy1N4ZWv4EOk21qsHvfovptw8f7HAvNzrYZppeirEEfPKqVO1oQ3dOhy7UHf1hj
	 b3ObL0JJ41MDhunCp0wPkxRjH+tPtJGWnqlmtOoAcQccokUOPgrKQLCiJRtfMd+Szckp7
	 yblgaevjJf6W3UtcR8I50BfV6sb4jy08fI3xOYe6KND0vXgRi28M8qhgvs+GsdvDy0PHO
	 aaAfRNSpNq4/Xx2dZlvqt89gfJFRjwGxMbgE/2B4Ksls5ne92VKV9aV/pJEHhR8WZQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CplAadXQ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C40C606A687
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C40C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CplAadXQ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4370713eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420968; x=1798025768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
        b=CplAadXQmAqG40+jo+O7G2k+QOW1oF8wItEpURazCbGyP0zjnSc/KZ3+e/fdLPFDlX
         6/VdrT6HofZ/Psm13yMdLIcdudda9e/lCE26+PE+jnoHTrf2U4rltToiLjfP7Q2vKCb6
         tynQBN8GYN4ugL3H8o/SkMykRKwRCAUXfbQfHInKQlScx5wI/Z+y2rTjqfOMr6uiys1H
         i0hnFiuiV5nvk0EngDfN48eIkaJFLcTZLBxIpqunsn774S/gmaQ5xkcNc6rozqzGI37m
         cpKeY+azYgV1lkTO6q8HMK0jmAHXEySNJrhb4Y/WTuT85V+tcBVQcXsUu7+YyJaE4MEr
         TNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420968; x=1798025768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
        b=pVnrYj7rI0s2yyqv4vQdFBHbPh95i5ZEMS3bC2UwBf0vJ6FCfXogbxA7DHJplr2uUN
         uquX5GNXPfrQd0TjGCK56acTeS/V++RG99OVLl/q6IZ/AlF4vaMIJYZyWucs/VWmge59
         LymDz5KZQzjPGUnEOCmFfwhtw8gkUo5SdquzvUOY62KBsK2LbTLqBdIKirYWKtuWEXn5
         XenjKqcg/bwr12HMUofCY/8W5MDL0WDS1vzfacsjg0GB4q/IOXc1cRqm23TZINSeISJO
         Q4ZEqCZquilGAhAUF1MUgK6wWSBe4Ns2ZICFbkQ8Ze03CovQtyZtnshsl7ed4plkJPEL
         34CA==
X-Forwarded-Encrypted: i=1; AL+hErHtVcnIps68y0lTw+MrZ8ru5V4uVkuf9gPY38h4/8pSZrYeiw9ogfhdmKturXYjqwQZpm68U5QW0yccu2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcu+zAc8M4AMxRSr3VYjehfsZBmiUhinaPerAkrWB4I3mkRZkP
	0AUSEHM60hasOlRkFrelt1c6JbjveI71JxsD38CKHpkl9Y6HNCZInooH
X-Gm-Gg: AZFdTZfWepfkrKKSfKakCH9vroP1ccvlMrNZfZ3b5DaFtUO0/B5Kic4V3NYZUu3WPBd
	Uiog08Oyj+WL9COZ4ENvkQJg7Hf2puELa0PrSkr6G/CieliX34uVOIE3EZ/56NW5VG06d0UD4h5
	cvV6xmTc11fI8pFEDF1ZFkndveURFYF6Mdn4PRhn9nprw3OQqTW7oIddNgkDg1et/3A90QkrCMC
	PLuu2JHPB5bVtZ8L79AAh2TmJBsBUInLpDzfs0BfyMuchjqvGYAmOb2lW3Bjy/BUCMB7nsWYaMN
	Q58NEeqxrhghi5gsFOP7HMPUBRgt2mz5PylOVyXBbi9drvv+U0u9BNvTJ6Rj7o3HhEReVdJnxiq
	Qn0KQHETAY/Z8FxgPDzygdOnT5CSFY1ytViTn7JJ+4JezXru3pEYGt0UiKuq1Gfc+sCSQ/B2rQW
	JmuX4by39gOQwXKVo7/3VVOwcANTvKWSq5X2ymljV+RCERbNu+G6LXy1E6NUu8YGU44FIUGLU3e
	/Y5nAG3XVOi+NOXXaMv6aa2iJQ8asqV3lZytr/ERdG+wMF5ywnfyJcuNLGsdpU867ggJJJeBgnE
	yRPfcqBvIdnbt5jfINiievU/JVSN3GvMJdAukPrW+0QYnT7ASawW/wWNCF9JhCFcMu5wO62nWfo
	zwe0ZKA==
X-Received: by 2002:a05:7301:9c90:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a57804f17mr2534019eec.31.1797420968336;
        Wed, 16 Dec 2026 03:36:08 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:8842:f437:1e12:8a3c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm952961eec.2.2026.12.16.03.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:36:07 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: busanna.reddy@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	bryan.odonoghue@linaro.org,
	deepa.madivalara@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com,
	hverkuil+cisco@kernel.org,
	hverkuil@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	mchehab@kernel.org,
	quic_vnagar@quicinc.com,
	stable@vger.kernel.org,
	stefan.schmidt@linaro.org,
	vikash.garodia@oss.qualcomm.com,
	Shigeaki Asai <asai.6265@gmail.com>
Subject: Re: [PATCH v3 0/3] media: iris: Fix issues exposed during decoder seek
Date: Wed, 16 Dec 2026 20:35:14 +0900
Message-ID: <20261216113514.4095376-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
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

On 11/25/26 11:10, Vishnu Reddy wrote:
> This series fixes the issues observed during decoder seek operations.

Tested on a Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon
Q6A DTS series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version boot firmware.
Video firmware: qcom/vpu/vpu20_p1_gen2_s6.mbn (Gen2),
                QC_IMAGE_VERSION_STRING=vfw-3.4:rel0059-6b205d3781e0dbd192a3ba6fb1ef00733bac58a8

- Without patches:
  Seeking in Kodi (using FFmpeg's h264_v4l2m2m or vp9_v4l2m2m) caused
  playback to stop for both H.264 and VP9.
- With patches:
  The following scenarios all worked correctly for H.264, VP9 and HEVC
  10-bit (hevc_v4l2m2m):
  - Seeking 6 times, followed by playback to the end.
  - Seeking 3 times, followed by stopping midway.
- Note:
  V4L2_EVENT_SOURCE_CHANGE no longer occurs after seeking (checked with
  H.264); there are no errors or warnings related to "iris" in dmesg.

I used Claude (AI) to help check my English.

Tested-by: Shigeaki Asai <asai.6265@gmail.com>

Thanks,
Shigeaki
