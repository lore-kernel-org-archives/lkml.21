Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528283;
	b=yD8SZxWJ7/MY2hguMzxB4b/agme2TEndLBhOY2y/UUrDFbne85o7pvfZmZBG24MD+pWl
	 Vtswt3i3yWRDMWdbgwx1JnVcM18fixQneuiTWhixh4OTnPSKXlDwjjz/25HNPP7KRgNM8
	 Oi1TYprGFnVEi39GuQQCElfsYQZkhB+C7t9hIO2p+Vg6nkTWtWDWFB7eIUUyjaJvDx04w
	 gJ7vrDmJSldtsK9W0f/bR73V5OvG3tJ05G6z0av4oQe7BwfF2rum4tGQJ3wIIIFTXd95w
	 HVcjjY12fSr2Ev4/84fwUFj2jRdccFom+thU7BvzQ2wlK6DEyp9Kr0NCY2o/UsUWxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528283;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=oQZ+56UUxbMQLDytsuGEesV+15WjfsWiGWfWa5CLMC8=;
	b=3giilx8Wuxf7dBubE/a9X3QpNrN8Cuw7fPtrdAZBTnDcXFTrpvqoG1qh8RSQdLRPqT0h
	 O9awHHF8PCmYKTDd4Ppry/8Z4cQ8rp0nQ+t2AwU+UdEdStbQCRLZqzhj+1qxcew1s63OA
	 8tQMACItFhu+tNYHNEU86peXWejZRXm+wnHFZAiRhiPZoHRXI8RHSRqjmZtXUL2HvouBi
	 0FBkOieiXFwa8WQv1qgwbJGbgpfpb7b/PhviaPTxgomzp9qZR9fz+2e9Ow8S6pZaYvMPy
	 v5N6c3R92k1vgR7OKDxr38sEmqmnrAj/VPsOPSkVdfr18bjesqIxiyIsUsckPfJMRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=d6djm+A9;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB297606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB297606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=d6djm+A9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1798528185;
	bh=oQZ+56UUxbMQLDytsuGEesV+15WjfsWiGWfWa5CLMC8=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=d6djm+A9QtOZE2b+v2KwRaXJYZ/mW1Nzjyvdd1B2PPG+9mNJMgQna9kE5RUJMK2c3
	 8ULaGbk3XKifNuhVt/gOUK/fvU0ANZJc1on0MfQgiRgsBCsb777d+vLqufRhEfND2z
	 LqCXscIqpVQ3Qjh+a1zQ25z6HYz27VRrB+aYj4uU=
X-QQ-mid: esmtpsz18t1798528184t42a07829
X-QQ-Originating-IP: HpkGeJ2dFffzL+9Q+xraPltj0JjlpkZlxdbkkXO+SiI=
Received: from [127.0.1.1] ( [58.22.7.114])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 29 Dec 2026 15:09:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15379125311205042982
From: Chaoyi Chen <kernel@airkyi.com>
Date: Tue, 29 Dec 2026 15:09:33 +0800
Subject: [PATCH 1/2] drm/fourcc: Add Rockchip RFBC format modifier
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
Message-Id: <20261229-vop-rfbc-v1-1-ac9acbfbecc5@rock-chips.com>
References: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
In-Reply-To: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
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
X-QQ-XMAILINFO: MjuprvNQPEAVTx6DaX/Dy5/UTnLxTEZCR6wwoplYzUBw7bfXc8q0HUOM
	vKfpe437fFeVt6j8odsKqZ+ifa8gLc2Q4D/YMNtPunPpHevlnyPt4bD69A/IFsnGYNCLQxU
	gXP7IMJhRt2zbUZI12T6ZIvGn7R3lNZQEzRK6aZ7ZIOzWQnZVaRkRXKY4Uxmy0xYVDFlHN9
	10snXqz6QNJrkiWQ/Zz4l2jFsXpExSTkf8NdJniyaSyCeOYfSoofETR9p3+t/Kb6A2ETlbt
	Wu2QrTLBaj6VxRQfNlVOMHISRV4v7bkuro1fFaARIotSZrT8Ww2wMhzFtINGGk9LQA8ne7G
	8G52uHBEOz8SyGcj2Ac2A2jqvrrootVLCgidYUuHxj0KgfUXZ62yJhooH7+ErlX6/Rxs4WT
	TW5RyGV9m3lkhG1xiQuqf5bhX6HlPbrCknnDfanSGi8e7KApGbDHm3jU6IbUPkp87MZ2zVu
	FuD6snDS40JX8Yx7Of28U6sWpJm3vx6L8piVeXMfLqsRAejivZG3/OmYZZ/+uuFyMWZIWwX
	JcPAkLWcDPxwtB6yJAzT9BHCxOR/qUw0q3pg5O0RwDX80jZbIxxUScMQ0Eq3IGG1BPHfu86
	CVEC7VFG/ZAJhLkSJIzUWwNpAHRx3Ej7C5Ve+yFNwFjwQQGbOWocUL7B1dByRVf5MKLrEbg
	L/AHp+FVTvtkN9iMgIBxVEGEetkcDIjvDpEDaN4VwMVC9snae6wU4Er1Bah7Xd5inniXiI5
	nJJIbRWvObLFd+dU0bqaqiNW7NB5tFMAtGTjXzecxDnjGYn+z5iL0thV95tbDJ9Ksaxdutd
	0gBSZPHzHQCOrpwySn4gUi98w9LWcumP2UETtbYpHJqfchgyJ8jNVbsaBHFrG67GSpvPop4
	16g1f6HNf6Hc5uL01VrYpznVj1UR3G9pjn+3iZun9QoSh0dMpYeyFVc+YZYDx+hnMTuI5us
	gRCcDpvOYToupSNuYCUuTwxaNW12QmLi58XFTzK/+KbTuFw==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

Rockchip Framebuffer Compression (RFBC) is a proprietary framebuffer
compression format produced by video decoders and consumed by the
display controller to reduce memory bandwidth.

Add a format modifier for Rockchip RFBC so that so that it can be used
for buffer exchange.

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 include/uapi/drm/drm_fourcc.h | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fourcc.h
index 2c9f56df64c0..2eecb219a5d4 100644
--- a/include/uapi/drm/drm_fourcc.h
+++ b/include/uapi/drm/drm_fourcc.h
@@ -487,6 +487,7 @@ extern "C" {
 #define DRM_FORMAT_MOD_VENDOR_AMLOGIC 0x0a
 #define DRM_FORMAT_MOD_VENDOR_MTK     0x0b
 #define DRM_FORMAT_MOD_VENDOR_APPLE   0x0c
+#define DRM_FORMAT_MOD_VENDOR_ROCKCHIP 0x0d
 
 /* add more to the end as needed */
 
@@ -2028,6 +2029,29 @@ drm_fourcc_canonicalize_nvidia_format_mod(__u64 modifier)
 #define AMD_FMT_MOD_CLEAR(field) \
 	(~((__u64)AMD_FMT_MOD_##field##_MASK << AMD_FMT_MOD_##field##_SHIFT))
 
+/*
+ * Rockchip Framebuffer Compression (RFBC) modifiers
+ *
+ * Rockchip uses a proprietary image compression format for hardware
+ * video decoders and display controllers.
+ *
+ * It reduces memory bandwidth while writing and reading frames in memory.
+ *
+ * The underlying storage is 3 components, 8-bit or 10-bit per component YCbCr
+ * 4:2:0, 4:2:2 or 4:2:4, single plane:
+ * - DRM_FORMAT_YUV420_8BIT
+ * - DRM_FORMAT_YUV420_10BIT
+ * - DRM_FORMAT_YUYV
+ * - DRM_FORMAT_Y210
+ * - DRM_FORMAT_VUY888
+ * - DRM_FORMAT_VUY101010
+ *
+ * Data is compressed in 64x4 pixel superblocks.
+ *
+ */
+#define DRM_FORMAT_MOD_ROCKCHIP_RFBC \
+	fourcc_mod_code(ROCKCHIP, (1ULL << 52) | 0x1)
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.53.0

