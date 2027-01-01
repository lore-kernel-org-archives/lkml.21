Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762639;
	b=3LED8NNbSQZQkW5ChcFMkYVDqaoJ99RqD3nxQExGESbLA6rlCUkFBrRkRZlizGkUr1j5
	 /4aW7hto0eLhLqmxhiFgsUKJTZkD2CJhEOth/CXKnfcCUXUzSbxYhz+dNukJX9QOaU/6g
	 RfKL4HF81+MImsqTKDHmg8uBlyAx9A9VtavcnEmuzZVoJdjccy3QXk5ZrTavwYAMRm1or
	 qy7IDv4js7g4a9LylU0fhvTu55DJTJM3/G0Wndt/sny7iyvHGNviCYvHYKloaytItY0WA
	 N656tR4xEUhD/IhD3qvhlyMM4G7DZoLkd6CwGAqqzGvAcfGC13a+KFjNbQKabJEi4nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
	b=MlSPyBFYm3igwKR9p/+BmoucuHzJ6ixa+XR7DQKn1phNR0aCvWzZc5BKejEnZaV72nPw
	 i6kZeQs53Fx4ZC60TmjsGLZi6+uHhVawEChdwJ9Hn16kOgeIyv+hIHgFOzAxCXS5peCUu
	 ZA9oWlejt1U1qM+G+eJE7kXwhuSIoEUgt5ILbqVam81SjhQC9cQgu5/UFWCxV3J3w7jTG
	 6YvnY3hWLrfIV8nlL05vIuV+XE2dt/6ptO/8CZoH/PY/JvCoQG4khQIbZTD9a5hxVGMpo
	 RTQudxkYTaYsZsQy+JS6qBYwPkz8USyeN/fuZIOtah4oZCG58dErd+b1Jt1vUT+iSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpKsNC0w;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E1D606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E1D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpKsNC0w
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so49546575e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762638; x=1799367438; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=jpKsNC0wwKhFPMIr6JoWgZxrdZ3nmoRT7nQs89LeMA4AH0PqFEWI9zkOkv478/oIJ1
         7gB0Bg1deh1/uqhNmCBpnpYYo+yF94upEGX8s1mewE/c4Y8C11BoNwJEFuTvOZnBXH3+
         eXI6eDQ88ud7Tgdus+obbj5mDT2k8bku6SpI0hVcwBLldktH2fULAe13anFjS0UzP1HC
         uGc8pFRxzo01u3KPcHln+miHrLsE2jLJhHOmtDhaZ3JS4UL6eHFH3j1JXMEpIM6rp2Qb
         q7eA/9BpabUt0FY/xY2ZaPgzIwxp/uohB6eRBpuEexI9aUwCFybNpPODa+DJWNulyqbH
         Zuww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762638; x=1799367438;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=DTZSKhaVU7ZoVj7xOPSP5P6788PqV/TVgyCbXFy+mDUN0orJfY2ZpQW7qFRS1x2AI1
         sfaIU0U2Y14hLRH/If5byuihk+hrhJPVpyBaeJ45cq+l6oshdR9cwiDaOPvBklSK5Xme
         QDlnHi62ProY9ae8uk2BIfXOZGk1M5VGDkY/dATP26gtNUMLJjo/Xa0d0uqGOpbkxbsp
         AR8ypwoj7S67eNOLmNQfvohtUOZYRg0yfgmVHqydnG80UZr4SJws7xXhh1mINxxrIAke
         KXWJKVYi3bgc60wEHCMO+hC6gUYmictg5ZxLumnRBzaaQXGSSr/H7bsMuvRANozJYBR5
         BC/A==
X-Forwarded-Encrypted: i=1; AL+hErGGgMSMX7q9dV7VOlWTtSiOp2Qed4iL1eUnA5h1tdWsq0bpCqNP7ajywO0gEzrKDxW5CqIsocFVceryA5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvb/Z13QxIIPJQIdXnMf9PvJAklnFXP8RniMDLUHn4BuU0eU+W
	UoQExxNEVTZ4d8WnJXaIRYlnZTG4fwuVx6at2V2fqKseawR72ntoPFor
X-Gm-Gg: AZFdTZdwd5fbvoaTO7zi5rhDAxrG59ewxK2eHePdQpbUNuQQx72lK1zZ7htoOgpzjaJ
	U124jtz3iryrxxjP0htohbz/KucsSLzQFlYV0LFX9CYEpBvNxpZHu1GyTXKNSTqcw9UaKPIJfyr
	KwSyXD5s1SnG1NeVcIzIwfIoNNQv59JDKqfIqgcp2OpwXkEZNK8+/CMkuA11DN3mBPaEyFu0p8u
	ew3+ZelpeDx+BUuBQ4NbmLqJmsrHSH3aTj7PeZ6uqht76vv9Imfy+Zka4MpxiQI4FVZSSGBuwfs
	nkEQmYl3I7QiE4avs+oFlmB0egThiUy1b48CtAjAnZYUl5d9j0OmMQ2gJhyfedhvhJppGuoidEO
	jnT03t0ovzh+xgD945R796amk2NNz3Wspqw3iJUtne+3zD5JTzm0gWqYjlWCG3jsF1Y8d8Cqt2P
	ZoxwVJ12VkFuQoV84sUaFUY02Xeh7R86Uhsqs4iqqRIStQUwrKN8/HwYaqRazCznZ2P1pttZmWE
	h/nSiokuhF9vKaCJskl2eOZtHcapNgCUAuckVByV7sdAjVVRcB2MnDxPzIzvs6qWMmshwvsxSjF
	aiT2pgureyzvh7eHeL2bq+hYFb4sT6TqjMlrLbd8/L3h96G9vHiKyAA0XA==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr412347675e9.33.1798762637485;
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] media: HEVC: don't index the DPB with a missing
 reference
Date: Fri, 01 Jan 2027 03:17:09 +0300
Message-Id: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw5AQBAFryK91gkjPnEVsaCnh7ZAZhCJuLvGs
 t5L1QWBvXCAOrrA8yFBllkhjSOgsZsHRrHKYBJTpCZLcOSD0LPT/US79mgduYKrvKKuBNVWPeX
 8kk37c9j7iWl7O3DfD4tpJnd0AAAA
X-Change-ID: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=1814;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RygpTVDBrVi4g8YXCKisiDhdL7HS6cpKaLVqC72ped4=;
 b=8cCQnVJCVKq+mJz+XB+sKItL7ms04CFE6LNzq7E+BnmUln7gDxQgy5CpQ/bLdHgYqoim+8rnP
 Etov/X+EsgVB41UHqOZ34cQRnOkX4ewL3IM3AZ5/rEFrlaDtEKKhWnX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Commit afbe4bc252d9 ("media: v4l2-ctrls: validate HEVC active reference
counts") bounded the number of active HEVC references in the core but,
on purpose, left the ref_idx_l0[]/ref_idx_l1[] values alone, because
userspace may use 0xff for a missing reference. cedrus and rkvdec still
use those values directly as an index into the 16-entry dpb[] array of
the decode parameters, so such a value makes them read past the array.

These two patches guard the DPB lookups in the drivers and keep writing
the index itself to the hardware as before, the same way cedrus already
skips out-of-range H.264 reference list entries. Only cedrus and rkvdec
consume the HEVC slice parameters (visl only traces them).

The index part was first raised in Pengpeng Hou's "media: cedrus:
validate HEVC slice reference lists" (23 Mar 2026), which rejected the
values in try_ctrl; review moved it to common code and then limited it
to the counts because of the sentinel, so the DPB lookups themselves
were never guarded.

Based on current mainline (f69035c81d). No reproducer was run and I have
no Allwinner or Rockchip hardware. Build-tested with LLVM=1 W=1:
rkvdec on x86_64 (VIDEO_ROCKCHIP_VDEC=m), cedrus on arm64 defconfig
(VIDEO_SUNXI_CEDRUS=m).

---
Orkun Emin Sarı (2):
      media: cedrus: h265: don't index the DPB with a missing reference
      media: rkvdec: hevc: don't index the DPB with a missing reference

 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c   | 20 +++++++++---
 2 files changed, 38 insertions(+), 20 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

