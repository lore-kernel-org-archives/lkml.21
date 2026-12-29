Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528283;
	b=Yhp1GS00NXo1aU5SQfoi2r1Wn9+O0oZegSx7pBz1I4wxtUZhQkEirM6WLzjDiDGRtyPi
	 O/rahIPqRM1BrEtTe3FYl+2qrQInMffvBiUiRYoqeF3bO8h0OR/5mc0N5PVq5zJSAaY4K
	 vP1g4G0Z9iz2d9XFppS8VMu8ksETSecZYb3pNVElCL5QspqrU3irxeh6PtHFDJ4QooCmA
	 D8iaS1KQLPCFLwJq/2mM6X7kOlL2o96XvtrNVMEWinhjYkA83dZfdBYgP9MF3Jgg5DNeS
	 jC2KJQNoKbuNIAZgxBN4R0mvAYvGO5ioD66e5Xtutn8jtCyOWD4tf135MKbL2+0BCUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528283;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=w+m27l6FM8zdpJDjW5PakCUGdOCqzDT9i+dGqI//ZSU=;
	b=FquOFBuqWrjH/lhj+ozGkTxmaHvO2vPIICLU2Iuu1n5okfgXoZFoMPZnxK1FZZGZZXT7
	 L4ZqvS8fX7bm+COSnnq2Mbza0Ro6bsTa248jNBH3zokWxDpcIefB+HayPOdlKbdAD0ZVP
	 ZbnTJulBCgbkPmT0PkkWdQSPvsUj0WAqw6B0R5v1gl48WPizrxH8eR1CHOKLGlxFVzVWU
	 qEGm8d+7ZFX/SPYwomZjXnzBA4dzevG+Jk+jNZjd4ebdDOzgHoU59OBnqROpL+eV5U+RD
	 3jlkqLFwTGdAl2upud9uCVIgjvEkbujyieCVw4nwnq1NFFNN7+WB04SdFDHtD6A7GOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=u2BXZ7Tl;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFB1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=u2BXZ7Tl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1798528182;
	bh=w+m27l6FM8zdpJDjW5PakCUGdOCqzDT9i+dGqI//ZSU=;
	h=From:Subject:Date:Message-Id:MIME-Version:To;
	b=u2BXZ7TlPV35gk0jzo/Pr0u/6SrPP/h3uDZOFK39it0ayYmKnwBZn6adTvOIPKoh9
	 EBQ60ve/Zj65I4JSQUxjKftEdYWFtOe3XSN9LzX5lvxl6aMfA5tb4EY6g3I04QY/m4
	 tx3tsW2bNIlNkMIgqjpAveBcK++CocUDQky0AvJU=
X-QQ-mid: esmtpsz18t1798528181t8125ae5b
X-QQ-Originating-IP: ILgAObJ+gYu0QuRruDa0UTnOK1mWcz2o+5zuXXEIXKg=
Received: from [127.0.1.1] ( [58.22.7.114])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 29 Dec 2026 15:09:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4138060889691833174
From: Chaoyi Chen <kernel@airkyi.com>
Subject: [PATCH 0/2] drm/rockchip: Add support for Rockchip Framebuffer
 Compression (RFBC) format
Date: Tue, 29 Dec 2026 15:09:32 +0800
Message-Id: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXR0QiuIhbUYCzapkUk0rsrl
 l/yv3dDIM8UoM1u8HRyYGsSZJ6BXgezkOApGbDASiLW4rRO+HnUQmFTlkqqQRYaUu48zXx9V13
 /OxzjRnp/9xDjA3JMETFsAAAA
X-Change-ID: 20261228-vop-rfbc-42933414a10c
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Andy Yan <andyshrk@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MCVPexZRBk/1PCx5nHxr8HM5gTTA0HCklpACqDxcL31LTGM10sGoYT/O
	Wyv1CvfxIaxlYOsdK7LpJML1byM0Kv1Nd8VFWfkIos0rieiYponELTUfWsw7FsFOvUT7q3q
	Ju6/LOYybzevzD0LsYOm4vqqpTDQI4gydn8p+dzt4Hs+v6De29BVY07G9Y2NLupls+v/HSd
	mLrFt+qeRT+LrGyYdd/bXdfRSW/VoYyyv5Vh357/Emcn3VyuVe4uTi7fEuhXm6K5UZ7+50C
	TvNJ3bnwXjMzX6+r/98kLKWJvvQuBAc2iwILZ9xEYRnYWZPasUVKM26CQb7A3LKF57zD0Hv
	S5PPYWRX3Cyr1DIRVY6tLEuFJxiRXWp6YLTfKJkMiX5nNXEPfGOOjvs0uAhTXnOl6hOnWC7
	YDvQtPnZUSQWuAVadxV32GVbN1hQEieGoXv0swI1mCl11L9doh3l2kKUs6b/a2FbLrsuqp+
	NMEH0l08CAUzkE3EwA8cIy6hfkK0+1OWxx4lqhjQ+0Y1+sbNO+3h5GrcBWdV6OTLBdmh2yx
	MM+N135E29xDj9JUQmPU2Kq2JOrkI29/v7HbXPZfX84GBFZtuWfAsVe2IwXnDmSq2fdzIQ2
	QlJDAnYhBf6rSNOr/0gcWqye2GSKqVJz72AXZ9ARoXkcjSiJyHTRXICT12PhgtN9VFqAFjn
	euymY+HRP71oBgmWW5HLRWM+O7y4uuNRFhhpqpA8pAw4/jgT06LWxDNBT35acZtmEHYasdi
	7wVIC5E7ugoAJ7UbVXtUMq46MjldF2G+/KbMikyJ3r7l2ayyp5g/EfJ6BoZADB1IuAmW9Wk
	Cgo7A8gmaCZ16mj6wqkjfuCJRykcUYxlG6ofN7r6yzIoMQR+no/R8HIotIRdI0d1VY2cQqi
	N1O0US8HiJMnSXdjLRutlRTyvPD+ancYSij9gESF/1fn2ghhNKV6pTgs/nyQstRopieLeSk
	0qb5zKnfYw/d2sERc8ZdxPxCQPfGbl7VuuRI32CoLMydEA/Z5TwyS90Za0rxWzE8H53D+sW
	F04/7Du7sUuTa7wFg1
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

This series adds support for the Rockchip Framebuffer Compression (RFBC)
format.

Rockchip uses a this compression format for hardware video decoders and
display controllers.

It supports 8-bit or 10-bit YCbCr 4:4:4, 4:2:2 and 4:2:0 formats, all stored
in a single plane.

For anyone interested, I tested this using ovltest[0] and its bundled
sample files[1]. An example command is as follows:

/home/user/ovltest -M rockchip \
   -s 74@72:1920x1080 \
   -P 41@72:4096x2160:1920x1080+0+0@VU30@rfbc64x4 \
   -F /home/user/yuv444_10b_4096_2160_VU30_rfbc_64x4.bin \
   -a

[0]: https://github.com/windowsair/libdrm/tree/rockchip_rfbc
[1]: https://github.com/windowsair/drm_format_samples

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
Chaoyi Chen (2):
      drm/fourcc: Add Rockchip RFBC format modifier
      drm/rockchip: vop2: Add support for RFBC on RK3576

 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 96 ++++++++++++++++++++++++----
 drivers/gpu/drm/rockchip/rockchip_vop2_reg.c |  9 ++-
 include/uapi/drm/drm_fourcc.h                | 24 +++++++
 3 files changed, 117 insertions(+), 12 deletions(-)
---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261228-vop-rfbc-42933414a10c

Best regards,
--  
Chaoyi Chen <chaoyi.chen@rock-chips.com>

