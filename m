Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055705;
	b=EyYsXssqXe9941/lXdASwtBZvF64nJbVgbk6BPVv3IjCGyphfdXQJW04Vz39F9ubYIDU
	 WmUiQtNKakOT2UvYi9ug0tYK6CuqwCcmCPylqlOaM3wbw3etn1RsMixcqv4XtFBH6vqZV
	 MATdXUimNyMReL2AxbyGb+8SfXsH68g+N/jDVS+YKAZTu1DBeatccazifD5OlG/1GTdV+
	 5ESyn6F2P/J1G5Ve/IwS32EnVbn4RMSVLoBHl4pkjHhrZ9bNK4GaSi71dst21gflh0wKm
	 NqNPd24/vSoKYW57fKA8UvS7pnfCwwgg33aoC+VErv8YupTZGNa+bexUOn1TxJl/sJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DU6TL086cGmxFY8X/zRNJzJINI8Vvv0Qx9nQeJ84OVA=;
	b=FFHCOYAzPQXCDQRHY1qNhIOfwEQwH8Cv17AU/w0MZmpid/aRh/WSGbpSGlqflEe5ER8i
	 y3PN++wiihtBc04neXIgd26Mkl8Qz6+sv6NxF+99D//mcY+vByP7c841yBnNeFXcOsNpD
	 idJicgiletxGWQ6/ZkEsWKgzRuqbd9oITl4jvcW4/Ei9foAmSFE7+kTV+HT4FV8RuMoW3
	 56dRyI0RhgpFtRMIpZkS/ILUkY9nsgnAnVlqj1japuagrpnF0wlqE2SJERfrySElFYPVW
	 2gpc9oQS/k0wNUF8xll4f+YnuLmJPSCcZ0FcaiBJUVmz8Bhfme4QPDaRGVKamddtoLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ly+fFu0I;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C836606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C836606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ly+fFu0I
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf36e63so2441062eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055704; x=1797660504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DU6TL086cGmxFY8X/zRNJzJINI8Vvv0Qx9nQeJ84OVA=;
        b=ly+fFu0IGMQ7TxUKKLFba/Miz4A0xVoXpBNaQ9ZLBpcaFnntgiFAqVtcGUq3m/uvjE
         sjSAoaMyZKkZdK35jNEx+CuxRtk08XhOHPVgut+o+Nw8kXQR7k71ywWPx3draI9ntYcG
         8V/gcpJXB+tJj/f0P90/CZGBiJoVRjlGlMCNxbTgBInPafsuVJLFAfjk7YMIf1rn9gGH
         HDJayFuYTwcF7m94RJMpPqj5T5hWflwW4XFcuu5cn8LpVhnY5vC4s7v25+H5W76QcMuj
         wHSKK7Oa1OSjt5EUnIiH7ieTEndZxlaD0fJCx1xteDGEERH8NwTYHt8+7DCJn104mqzf
         LWGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055704; x=1797660504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DU6TL086cGmxFY8X/zRNJzJINI8Vvv0Qx9nQeJ84OVA=;
        b=H+H+ZvU09ftfMCRjckm5PaT6v7y32PZMusI0ZAcyDmJPOPdny8/bpoCwICP/OHc/u8
         D7xr56mu6xFDHT4VPLN/SlZzrrc8Xg8lmSC6nUABU2WP6hjvGy7YwxElJonCHAYyDm0g
         otrfQNgsJDuRmHcJVCuQ/+M3n6slfi78obH7ywP+xJqJw5CrEX/99DY4l03OTj05xt1w
         DDf+/En8XYrDmz7n7ERJPgl6dkatAxWbZOgFz1zZFhRLz32+ARIVE81amVhf2pNoZfEU
         CCKvqXw0RQ0wF2a7ptsdJUItSPuLmLluJeoJtCIsnOx/+Fie/i49EPrnqIL4n5FRn2KB
         0CLQ==
X-Forwarded-Encrypted: i=1; AL+hErHBw6j8zPxN/5zHyIrMcnyYuHh10mv3qBD/UOtEmv3/OES4HRogRkVu94ysVojmDJNRhYknKNp8O5jhkTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA7Qjbie6Y/idjdCenbqUSWvFzhCJHOc20cL7SVB/vQb06diX/
	ISF25Jcjdzrz7LGNIRyeys4BN8i/1WnhL5IdYmwt9ibt0ORd7elF80Qo
X-Gm-Gg: AZFdTZe6slyiFmOu7d8aoKWIf/eR8WQRUGX2kyNG+nGpCuMSmpL6mgRODYPn/jDFqOf
	Amz7jLsQ/PGVvxMa1+tWamEiw4YMA6qcSG/IEx4sko9XEyh0xVmIbjfkvJLux1WOgNEp/81WuUv
	7pwSbCcpZ/+i6+8C0BOQAnb6AoS38rM9a9lxiBYkBF3zrB3mfAUnEsjv7WX6udYuPpHJidNWE4n
	66WMGW0IZQ46rErqZT/JAv3KuHSHxOy/Gh1Jb0B4L45KIOPJRytZl4tRPKZmCDKIsOBSLxTgAsi
	DFJZsAblT3QUwYm+sWEHQGidhc1yGqhRMCvsVkFJDXiW+8OFShdPKx1/5h6D18L3i47/Oe0+9Qm
	rEvvdWqZIWIdWnDYG4ft9w18UWC9qlu582UVKyBKFRomy0vqbbc/R5XN7LwN3u3Jm3wA03SrvT+
	jYzMn+W8G9taPF8q/ZKZjy3xhIxF0J0Cod8KeN7VaAM9zPdQfoqTipDjCWkVLNn6vY3hB5wcUDW
	AEfOvD9RljvQFYUe6KCJxuaTv/WFAB/bdib0BOWW52a8irb5rSbKrTVTFcf34f+EVXEuD8gBES8
	4b5YEp9t9ewSgzLhvi0Q7llWDfUWiymKZGDPfksYaWAlfymefEdgx3D3D8FeMFNpoUp74DTRdv6
	Islmzs142++NmneKuGXzI
X-Received: by 2002:a05:7301:6787:b0:389:b843:d67d with SMTP id 5a478bee46e88-389fc804e23mr38692eec.4.1797055704098;
        Fri, 11 Dec 2026 22:08:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm3057432c88.9.2026.12.11.22.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:08:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	=?utf-8?q?Sven_P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	kernel@collabora.com,
	Lukas Splavec <lukas.splavec@puresig.cz>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/6] media: rkvdec: Enable multi-core support
Date: Sat, 12 Dec 2026 06:08:15 +0000
Message-ID: <20261212060818.1750336-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
References: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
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

Hi Detlev,

I ran the series on an RK3588 laptop (YourLand CodeBook, VDPU381, both
vdec nodes enabled in the DT), decoding H.264 and HEVC with FFmpeg's
v4l2request hwaccel (Jonas's PR #20847 plus three fixes of mine [1]),
and HEVC with GStreamer 1.28.9.

Base: it doesn't apply on media-committers next (fe39b5f05004): 1/6
fails in rkvdec_device_run(), which there calls
rkvdec_job_finish(rkvdec, ...) since 7b9b0b62d7ca ("media: rkvdec:
Handle interrupts without a current context"). That commit's
rkvdec_job_finish() takes the context from v4l2_m2m_get_curr_priv(),
which Sven's 07/17 documents as incompatible with parallel jobs, so the
rebase looks like more than a context fix (from reading the code, not
tested). The base-commit (8d7fe9885c62) and the 007722b8211f in the
changelog aren't in media-committers as far as I can see, so I tested
on plain v7.4-rc6, with 06/17 and 07/17 of Sven's RGA multi-core v2
(the two v4l2-mem2mem patches) underneath; his RGA patches don't apply
there from 04/17 on and weren't included. Built as modules:
v4l2-mem2mem and all its users.

- Both cores probe ("Registered core 0", "Registered core 1", both bound
  to the rkvdec master); userspace sees one video device.
- Conformance: the same counts and the same failing streams as on
  v7.4-rc6 without the series: JCT-VC-HEVC_V1 142/147 and JVT-AVC_V1
  130/135 with FFmpeg, HEVC 146/147 with GStreamer, one stream at a
  time. FFmpeg's HEVC run with four streams in parallel (fluster -j4)
  also gives 142, with 4607 interrupts on core 0 and 4579 on core 1
  (stock: 9186 on core 0, none on core 1). No timeouts, no kernel
  warnings.
- Throughput: N decodes at once of one of Jellyfin's HEVC 8-bit test
  clips ("4K HEVC 8bit 40M", "1080p HEVC 8bit 10M"; 60 fps, 1797 frames
  each), zero copy (-hwaccel_output_format drm_prime -f null). Total
  fps = N x 1797 frames / wall time, startup included:

                         N=1     2     3     4     6
  4K,    v7.4-rc6        200   199   202   204   206
  4K,    with series     196   360   361   362   361
  1080p, v7.4-rc6        770   775   777   781   780
  1080p, with series     765  1408  1429  1425  1421

  Every decode reached 1797 frames with no FFmpeg errors and no kernel
  messages (output not checksummed). A single stream runs on one core
  within 2% of the old speed, as the cover letter says; from two
  streams on it's about 1.8 times stock.

Not tested: RK3576 (VDPU383), RK3399, VP9.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, H.264 + HEVC

[1] https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/20847#issuecomment-106727

Thanks,
Weihong
