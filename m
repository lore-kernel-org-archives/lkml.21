Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010150;
	b=01YYSpHBiqjQI+LCvdQiwDVwLSCuaEIMs1THcHm0gCNmu4yWJJikUcHf1gkaJCSUdIhn
	 NDxOdAzBvdPEtYi4I6ZAKIc7CQc5XwiOtNk9c/e0XgwL8kkaj/SEbaj+TvXIAQ/e/nhIg
	 UPDSUbCBWK2WiLHTDYJEnvs12zdcLwDoXD+HJlZoJ3mE+xBzMr8GPFj8JFjMNzIx+Lqvv
	 Vv9hO1BcqVHURIGFX6ynVAO9aWjmy6iMfZz3khryKej1htdRqzw2MDuwE3rX9WVHdziBq
	 M0IBs+BJzBNv/d4VIpxngQdQ3NnISnBGv62MIe4wM5fNZvgSLXNGw8wCyIDrSlkMFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xNOEraC+3xkSL8XQtP7316J/FHQomDxSN4JBCdLuGMM=;
	b=3hJhji2i/mgrCsp2AAH5MQKMRSyEzaBK3nOf+kd6wvDdUtZZGSXz7iHQ/f32wqv55CVI
	 IL3ShnNPP//6Cx3GQctf3gb45j6dArpNBCB4+oh8EjftQM5jG0kPfhcdS3aiSXy7kfoE6
	 VwO0l8HBLnsMxSxhuK85TJD/QtRJq8pK+FXEbIj3wy1nc5+uQ9A/s4hqli14AoDIcNsej
	 eaO61JUSLmUEkXvTBGzhKF1wqGfDOhv5indN7eUOY+hriDoY0o9OPgKPY1JZnJ7Dy0/Au
	 wT+Ak/44PXhtb7fqTo78d5c8iGmU5TZgwsLAMa1Qp2k7S0DHY3EOUvaMWuWsOYfdUKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRgDabrQ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BDA606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRgDabrQ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so2597540c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010149; x=1797614949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNOEraC+3xkSL8XQtP7316J/FHQomDxSN4JBCdLuGMM=;
        b=yRgDabrQwYM5xF1tUwqYb+HfSPErKGFwotnrH/aadwr13U48eUyIfu4LchvLifQ/LM
         JgKJLBe4tYFcbNHCfYoliM5YQIHpZfjcaRWePZfANmzLmNgCCQEN2QB3KpYsKPYWLdYY
         6/BTeHVpVntfMnfiByu9C10Z1qu8oWyjqnCkWDFIaJPerj1mbnfrkX7ZukmZHOvQdAdi
         DXYoReoUlRtF2HWK6GRm6QZlgo+OQIwpRKf/N16NxJxt9osRrNi9q6xrF8em8/OI/K+Q
         FYUldQDLdlVpgpVT3GxC1HejwGAEwkMcxZb3wnt74fLNXR8SqhRJmLu5GiFdCtSMErOS
         89PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010149; x=1797614949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xNOEraC+3xkSL8XQtP7316J/FHQomDxSN4JBCdLuGMM=;
        b=E0QbP6kpSAsPqAhcbbF30e0ApPNujITXQIxTDOD1lyBgqgM15yqH56fc0rA8tknogk
         0KFENdH64BkrgKQrVVWD+2jFzeqCgfcO3ZlGcCyspnkch5N/ZMnlpdpck2b3UW5DzYAd
         g080z20FeT72O5IuoNrBfx2gmoynhyvoLlYtOM/Gwpup/D3mFfr3WcI3XQOzwOFlG85M
         heH6/13gnn7zsvqzSk2ShlhRnlV+lwujW7oKKBBRP2hxnp1ZRPJrF3Mx9z0OXzqA+V3h
         IybYwaXOwXqA8T55XfOUJUf9ODy/+5qR5xX/7PR5m0rHvXn+7TErcP3+kwgVmnONb2/2
         ezGQ==
X-Forwarded-Encrypted: i=1; AL+hErE0xTvR85FVr6vUn3ebR46/gKQh1FdMp6ZA35w9LqD3fOjUi8kfpo3ETJqxTrw5Eb9C+hziMCD1b7FeUk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3msj8Om6LTAWNnANAxyNLth8Fw9W0WikJfcKltpVfNmHxbmdv
	qkaDgJEZ3scdBqpBtGbrRdKQ5a+N0oXd75w0N7cUXu8yPFwIhuavpzSo
X-Gm-Gg: AZFdTZfR0R7UDdnlXroA9VxGJ94noHkQxoRyJuGnq/+htaBO8We27mC5Zp9zJFAWUam
	n1vlsSN3NG3sedvDN0D4G+v5R5qhTogEaOPDLaMBr9mRxFvflqw0SX9TLWEPaXldM5/8TJXWOWn
	woKg9gXuMVo4ScXE2fbd7pmzoj1LVs1IoU9IhUSCAUY2wBev8kE1qKHVyArD0ZAlKg31YNL9C/F
	hOOhy2uJsss9qBlRf1I1myN8nRsvPpiQqN4lDZtK++vrZK/GqWa3rMv8tHY4M4D4PSScsmx2qB4
	ogL6NmnvLBm9SdYx818EzpUTcrzcTPWJ8ErLMCPrQ+t4j5jDHaaZjwiXRsXATrxvpMEt2YlBLT7
	32vSIP3Po/+leftrj/UDTVYtvI8bP0QPZ15u7tcj19bRbqcVmPUpD8N5zS7csA0BZ8nZfPScA5H
	Tig9jpnjYr19TWWGDOw1FQLC5/GZ604x/NYX2BurmAwaOySuImqoqepCT2id1P6Npu1M/ONCATK
	TQfriQLZfj7BJGUHL7JnagahhtKnoR3xF0KG18KFuMF8qjAQ7QS3GRa1n4sioq6fJtyHvSzmNzC
	P/m7177eUY7X/vfwi2gLoNjLzGhMMuw5L3VRpB+u8h72b9MKpuIwuUd+fXuxCFEu7K2ZGftGxvY
	E
X-Received: by 2002:a05:7022:6ba8:b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1b614f1b96amr4428770c88.31.1797010148900;
        Fri, 11 Dec 2026 09:29:08 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef63dsm7970631c88.3.2026.12.11.09.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:29:08 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Alex Bee <knaerzche@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] media: rkvdec: vdpu381: refuse HEVC jobs without RPS sets
Date: Fri, 11 Dec 2026 17:28:37 +0000
Message-ID: <20261211172839.1695733-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <114caf6a80ded7185458027c729bbb4b4a4ba17b.1795217229.git.daniel@makrotopia.org>
References: <cover.1795217229.git.daniel@makrotopia.org> <114caf6a80ded7185458027c729bbb4b4a4ba17b.1795217229.git.daniel@makrotopia.org>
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

Hi Daniel,

I ran the series on an RK3588 laptop (YourLand CodeBook, VDPU381) with
FFmpeg's v4l2request hwaccel: Jonas's PR #20847 plus a patch of mine
that sets the EXT_SPS RPS controls [1]. Kernel 7.4-rc6, with the rkvdec
directory from media-committers next (fe39b5f05004) built as a module.
Fluster, one stream at a time:

                        JCT-VC-HEVC_V1   JVT-AVC_V1
  next                  142/147          130/135
  next + this series    134/147          130/135

DELTAQP_A_BRCM_4 now passes (the 6/7 case, as you saw on the RK3568),
but nine streams that passed before now fail: ipcm_A_NEC_3 to
ipcm_E_NEC_2, IPRED_A_docomo_2, IPRED_B_Nokia_3, IPRED_C_Mitsubishi_3
and MAXBINS_A_TI_5.

They all have one short term set with no pictures in it
(num_short_term_ref_pic_sets = 1, num_negative_pics = num_positive_pics
= 0). FFmpeg sets EXT_SPS_ST_RPS to that one set, but that equals the
control's initial value (one zeroed element), so cluster_changed() sees
no change, rkvdec_s_ctrl() isn't called, has_sps_st_rps stays false,
run.ext_sps_st_rps stays NULL, and the job is refused. With
ipcm_A_NEC_3, FFmpeg sends the control and the kernel logs "Long and
short term RPS not set" for the frame. Before the series these streams
decoded correctly, presumably because an empty set needs nothing
programmed.

So the driver can't tell a control set to its default from one never
set: has_changed only sees a difference from the current value. The
VDPU383 back end already refuses on the same flag, so by reading the
code this should already happen on RK3576 (not tested, I have none).

That would explain your 146/147 on the ROCK 5B: with GStreamer 1.28.9
(v4l2slh265dec) all nine pass here too, with and without the series,
and so does DELTAQP_A_BRCM_4 even without it. So GStreamer's empty set
differs somewhere from the all-zero one FFmpeg sends; I haven't looked
at which field.

Series-wide, the rest works here:

- Without the RPS controls (the FFmpeg PR alone), the HEVC suite is at
  3/147: the other jobs are refused, and there is no "Frame processing
  timed out!". On plain 7.4-rc6, that run stopped at DBLK_E_VIXS_2 with
  that timeout, both times I did it.

- RPS_A_docomo_5, one process per run, frames differing from the
  software decoder, with / without / with / with the controls:
  0, 40, 32, 0 of 44 on next; 0, 44 (refused), 0, 0 with the series.
  So a decode without the controls no longer breaks the next one.

I'll send a Tested-by once those nine streams pass again, and I'm happy
to test a v3.

[1] https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/20847#issuecomment-106727

Thanks,
Weihong
