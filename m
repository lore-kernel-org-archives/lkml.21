Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630624;
	b=42S8Ll7vxySBG9qi0APSnjONobPgOrmAD7OauTZB3iqCtkT02qE2iQ2UGjaTphE7xTiv
	 tYVtEHmr0ZKyUnwbrhZ5ACDCvQhwp1KEITHkcPItUij8stdE3VVzaWFtCnSvBDZedh9eJ
	 ISXCKB2yJDYuxcyV1QTuZmZYiy14W3Wy0osmaFKDc/ZcU3To50IyA2jiX4DB/wyXf2/85
	 E59VeLDZw2ETeE/sEnmhaDQmg9/7c2vg2EtmFseoOoK+KuDybDPQHAaW9cChCQ4aPbXj5
	 SwN8wY0F+MvPOTcz4igNRF/L9VU26ibLeBIStWLA9dIb/Ps+tievpqV/6Y9vUxC+Oww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nTVvFbxtM/73d6YET8mR1Vu9ugeEMshNkOKrnrRXQTo=;
	b=u+OTVKogHXcQCvjJWIGO8dMM3Y1eLkQBeb8AsiKZA+TVML0MXBiN+DoQuS7aYxzcTCDj
	 rBXZCzpGVOFvLf/9gDz8GDA/PRqYf9F8ZRns9a+dlVjhAKQ9zlCCCGJIVhTySYWmlJbL0
	 oXUboERcn49gE3mE6vMIUjVSACrbONSFqZj1JqbZ3RA4+FtBM8ySlnmcAQIpSUVb7r97u
	 qIPXpcssfgDJQscUBO6OeMvLWLo+sjQ6b3/PfUuNC5XJeC36SaH4OEVapPZzKppaN9wVC
	 GOY425BigjL5uvbxf0yAiqr5ANyAsimOfR2csOOCqygYgyD5dAMv7DERh8M6xBbm59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnXNtm3b;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE1160A2629
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE1160A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnXNtm3b
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so64501525e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630622; x=1799235422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTVvFbxtM/73d6YET8mR1Vu9ugeEMshNkOKrnrRXQTo=;
        b=ZnXNtm3bxfYHiG8Ndp6ZaJHh3s7JovWrL/V4PWfpt11eA1rqrB2xM8KcglZMvGJgZB
         Yhnk7ESo8SoUN0B8FcIUT9qknMVJBCOtlguvEc5M/Jhi9DyrQTK1mHJiRY4c7A/v95v0
         pl6DEXGG4hheohryK0gm00YQ30T1OxYElVm8iCMzTT+P0S5MdQgRMOVLKO4kxv99u80I
         XvwRj2DChvmxIvRWxAGB+CF8+4p8eWnFj6P4AEQPDTC09R4eOTvSv9khiCCyRGf0w/IY
         f01PzUGPzNWscZFPAlRXX1JeRxe/c8QdYKvIXN8EBYQtNeqkIUaZzDp5U2TkDI1w2Zr8
         7+lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630622; x=1799235422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTVvFbxtM/73d6YET8mR1Vu9ugeEMshNkOKrnrRXQTo=;
        b=DgISnlAdQQ56eCzNg1h9UcIr3ToRoEurj4VM8Gg+XF4UALYXib0UvnXaCnhCFDbOG9
         ezdl6Kn/n1mnOPi8SNxZ2gLA0SVI6USZyzjo3YEFrGxtswMxZirN/vT1DauL0WsgKLLG
         tH1VG5vsMbiAxl7Xc60vzgYjyrYLGnlPsZxrld1fFjBmblrpNK2E8OvmFkFzfDFJmGqG
         WvI4JNISNSJSvutGhc2/FcvTw7LHNdZ7fE6a3qE/3EhfCB/aPiTLYcM59QN+DDKkTGs1
         kw00WInvRnlzH1IJDKp2G0HeAqnGLU/DkammYecFpE9FV7CDp9/lsE2TAiDGBIx1okv0
         Y96w==
X-Forwarded-Encrypted: i=1; AL+hErHXW1/eBFhbRRTqSs2TuBKAhk0xIZi3WjejgvGDzg+4h5D3khcp9a5n+/RqF/jRsL7Stp/h/B9yAZGe0L4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1FY6UBYVGWrjwherpGJ84rDaM0wZO/T+n+IHnTwp2ELPz+grR
	CwhO5IC74WEjj6iVsMX+10CHn7qX+DP7DIGBp+OUSVL6wav8dhn5+DxrxalCMYPSdOg=
X-Gm-Gg: AZFdTZcTudxNaP3AQs/3GDnEyPpoXnJMH922ZJKGYJgxF8MnF72lUEMCll80tQf2QX6
	LU0zCpZmUSBKtv7VDI62raFMAYOU6e/Fb+tHYhQ4/ZhkoohenHVTx7+p/gXZ+lcyoH4tkiOCuLY
	0X7qnlzTS37RXNyjhK6GAUTKFDxIVYvAscqjqesYm4GNUyfczbnR3N9wD0kJcybL9lkoMwDxPUs
	n6jRBiyS7PFk20zE0ceC1z0LnHLvWBHr4Er4S/h+a4lOT925C5iZnyEMN2GLDRT39cpaFUTn2HO
	HY2qDj4tszDTNfYY5W0RaAkK7iMCKw0aKIPU2EN2PQzRtY6mQYEnYafaAPL9DPujxddR90GnV+k
	kgieXAxbXCIntHt0X37PB2H7ncTLshDNfblExbN5e4ggvAEUwaA8bHDNduxIz9i8mELp1TCrRlw
	5F1UsEjvvLcc4yhU676af+GDP9Z+bXFvCViFfmW9gQjOwBAN3RR+eDEX/jYDIkgOLRe1agShQcE
	dVMViAWiojMWRKnK+aHjuOW2zWP4YY077Gat7ei8RqPv30ii8KWNLZO+/hjKfMN1eUaGprFlpmY
	q+jeMbJMZPgoqyVxxkJCsO7tPhH7wuyNs07ZN6zPWcRHgCucoUXh8Hn25lP9wqY9KvhTyK68cZ9
	lr+wfkJ4GBnfJJyfY23shOfBXwuLHMT8LJfZ6kKuQbPq1MJ+VYl8=
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr258187585e9.29.1798630622349;
        Wed, 30 Dec 2026 03:37:02 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm998510905e9.3.2026.12.30.03.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:01 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Gerald Loacker <gerald.loacker@wolfvision.net>,
	"Alex A . Mihaylov" <minimumlaw@rambler.ru>,
	Daniel Golle <daniel@makrotopia.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rkcif: Fix packed YUV422 capture on RK3568
Date: Wed, 30 Dec 2026 12:37:00 +0100
Message-ID: <20261230113700.1816990-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
References: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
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

The VICAP of the RK3568 has no mode to write packed YUV422. The data goes
through the RAW8 mode, where the hardware counts horizontal positions in
bytes, but the driver programs them in pixels: only the left half of the
picture is written, and a crop window starts at half the requested offset.

Rockchip's own driver doubles the width of these formats on the SoCs that
come before the RK3588, for the same reason.

Double the width and the left side of the crop window for these formats on
the RK3568. The RK3588 has a dedicated mode and is not affected.

Tested on an RK3566 with a TC358743 HDMI to CSI-2 bridge, in UYVY at
640x480, 1280x720 and 1920x1080, and at 1280x720 with a crop window at
(160,40) and at (100,20). Without this change, the right half of the
buffer is left empty, and the first window starts at column 80.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Cc: stable@vger.kernel.org
Reported-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
Closes: https://lore.kernel.org/linux-media/26f99fad-d71c-4389-bb1d-a46a860d8072@rambler.ru/
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---

Notes:
    Hi Michael, Alex,
    
    I see the same half-empty frames as Alex on an RK3566, with another source.
    This patch goes on top of the RK3588 one, and handles
    RKCIF_MIPI_TYPE_YUV422_PACKET for the RK3568 as Alex asked. It also fixes the
    position of the crop window, which has the same problem.
    
    Michael, feel free to fold it into your v2. Alex, could you test it with your
    ADV7280-M?
    
    - Of the packed YUV422 formats, only UYVY was tested. The driver does
      not reorder the components on the RK3568.
    - RGB888 at 1280x720p60 was tested separately on the same board. The
      last nonzero column was 426 (zero-based), both with unmodified Linux
      7.4 rkcif and with the locally patched driver. The RGB888 truncation
      is a separate issue.
    - The RK3576 programs these formats as RAW8 as well. I left it as is, as I do
      not have the hardware.
    - The TC358743 also needs fixes in its driver and in dw-mipi-csi2rx, which I
      am sending separately. In rkcif, only the RK3588 patch and this one were
      applied.
    - With this bridge, the pictures are also rotated vertically, as the capture
      starts in the middle of a frame. This is a separate problem.
    
    This work was done with AI coding assistants: Claude Opus 5.6 and
    GPT-6.3-Astra.

 .../rockchip/rkcif/rkcif-capture-mipi.c       | 24 ++++++++++++++++++-
 .../platform/rockchip/rkcif/rkcif-common.h    |  2 ++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index e7ca56bc9..7d9e87559 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -431,6 +431,7 @@ rkcif_rk3568_mipi_ctrl0(struct rkcif_stream *stream,
 
 	switch (active_out_fmt->mipi.type) {
 	case RKCIF_MIPI_TYPE_RAW8:
+	case RKCIF_MIPI_TYPE_YUV422_PACKET:
 		break;
 	case RKCIF_MIPI_TYPE_RAW10:
 		ctrl0 |= RK3568_MIPI_CTRL0_WRDDR(0x1);
@@ -459,6 +460,7 @@ rkcif_rk3568_mipi_ctrl0(struct rkcif_stream *stream,
 
 const struct rkcif_mipi_match_data rkcif_rk3568_vicap_mipi_match_data = {
 	.mipi_num = 1,
+	.yuv422_packet_as_raw8 = true,
 	.mipi_ctrl0 = rkcif_rk3568_mipi_ctrl0,
 	.regs = {
 		[RKCIF_MIPI_CTRL] = 0x20,
@@ -902,6 +904,20 @@ static void rkcif_mipi_queue_buffer(struct rkcif_stream *stream,
 				buffer->buff_addr[RKCIF_PLANE_UV]);
 }
 
+/* Convert a horizontal position or size from pixels to hardware units */
+static u16 rkcif_mipi_hw_x(struct rkcif_stream *stream,
+			   const struct rkcif_output_fmt *active_out_fmt, u16 x)
+{
+	const struct rkcif_mipi_match_data *match_data =
+		stream->rkcif->match_data->mipi;
+
+	if (match_data->yuv422_packet_as_raw8 &&
+	    active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_YUV422_PACKET)
+		return x * 2;
+
+	return x;
+}
+
 static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 {
 	struct rkcif_interface *interface = stream->interface;
@@ -920,7 +936,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 		goto out;
 
 	height = stream->pix.height;
-	width = stream->pix.width;
+	width = rkcif_mipi_hw_x(stream, active_out_fmt, stream->pix.width);
 	vlw = stream->pix.plane_fmt[0].bytesperline;
 
 	match_data = stream->rkcif->match_data->mipi;
@@ -995,8 +1011,14 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 
 static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
 {
+	const struct rkcif_output_fmt *active_out_fmt;
 	u32 val;
 
+	active_out_fmt = rkcif_stream_find_output_fmt(stream, false,
+						      stream->pix.pixelformat);
+	if (active_out_fmt)
+		left = rkcif_mipi_hw_x(stream, active_out_fmt, left);
+
 	val = RKCIF_XY_COORD(left, top);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, val);
 }
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index a5156f77f..45d71bf85 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -212,6 +212,8 @@ struct rkcif_interface {
 
 struct rkcif_mipi_match_data {
 	unsigned int mipi_num;
+	/* Packed YUV422 is written in RAW8 mode, with positions in bytes */
+	bool yuv422_packet_as_raw8;
 	unsigned int regs[RKCIF_MIPI_REGISTER_MAX];
 	unsigned int regs_id[RKCIF_ID_MAX][RKCIF_MIPI_ID_REGISTER_MAX];
 	u32 (*mipi_ctrl0)(struct rkcif_stream *stream,

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
prerequisite-patch-id: 581c7998698d82d1767b1c8b13e3c9c1b8dd9180
-- 
2.98.0

