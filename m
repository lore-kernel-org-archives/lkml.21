Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439412;
	b=5RqB0lP5B536EVnNFD+e/s8I4MJKQEi79kp9EKLyvXclaW+X9GYeNjeTdHYaoyd77HBS
	 MDJMeE2savO2mBSHKgWOGmsth2rbOXssgNFr/7ZtmfUyvrSX7WSzzwQg0vjiexFdStRac
	 RdP4UitWhP4WDEzsT8vYA04MdI6uKTqH7VVGCWCzEgy73JjIEm7zNkZwvsTWNaMZh/qmQ
	 7kZMBPl2D2baMLqEofQYLOB6Y1NawZEZmZLFVMObo1jhoZqZo2SRNg5xrbV/Kba0N3RDT
	 KsvcHpgoCEYRYQ/S+GZuqiU68GEoR/vr8Rrm8tLwGd2L2GqS0Oks8t6CeBQjtpzB+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439412;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uzVk/Kw3AMlorMTJusLVQUShBAbecRQOmeEqljOaGOE=;
	b=bcEm8cby6K6POk5ZyZQpRO/TiQRp82+e2a+m7iYH3wdYwlz3CU6xbDRAkystHP7SHURg
	 +mnNDDPDBHPzW/lQaeO9g7nlnVoz3h1y0+7TJWxvblvl0snPb1pTf9nrH9gYq0RXo+vt6
	 p6m9E30NSGuJrMWxpO8VgJhpUFF0u6PnWnA8RCLIOjfm15176QBoyVEeQ43eGrcY01CcN
	 eS0X8HyGsBFnpIlDBhsLIAuh8NDEkt11TeTSGMErnDkZmDiBHqfZDkaNAY187FMyDFi/u
	 7DYXl5hS/K8YTUxkO8qvhn5O+OZ4ud+PZ6wYD7VHEJ//JTM8miYcabyQost3YM62pQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JxGBtBB5;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394DF606A685;
	Mon, 28 Dec 2026 06:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394DF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JxGBtBB5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uz
	Vk/Kw3AMlorMTJusLVQUShBAbecRQOmeEqljOaGOE=; b=JxGBtBB5inU74Db9di
	VtdNotbHikfzFRiqKO/ukfkvEiVybmyYPx7hVihEvi84EZwTBA8DcISxA3s60CAC
	76AoIxVCv6UQnK/PU2iwGX/hmx8LPDpcSxXK56uq3AkCYNyvmD6HLJppg5awD+5A
	SZoyr/Xbw33NSDVddFd6e5JUg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBnbpvOATJrnXVnOQ--.46126S2;
	Mon, 28 Dec 2026 14:29:35 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] drm/panel: novatek-nt36523: match the documented reset sequence
Date: Mon, 28 Dec 2026 14:29:31 +0800
Message-ID: <20261228062931.1704-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <02-drm-panel-cover-20261228@163.com>
References: <02-drm-panel-cover-20261228@163.com>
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
X-CM-TRANSID:QCgvCgBnbpvOATJrnXVnOQ--.46126S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4ftF1kuFW7GF43Xr48Xrb_yoW8tF1rpr
	15GrZ8Ary8XF9IvrWkAFWxAF1rA3Z3tFWFkFnrG395uws8JrWUWr1ktFWavF90vrZ5Jrya
	vF42kw4I9a1jk3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2mhwUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A-a3msyAc8fEwAA38

From: ShioUmiusi <i@seaslug.moe>

nt36523_reset() drives two reset pulses (assert, release, assert, release) and
settles for 12 ms. The vendor DT for the panels this driver binds to specifies
a five-pulse sequence,

    <1 10><0 10><1 10><0 10><1 20>

that is, five level changes at 10/10/10/10/20 ms, ending released. Program
that sequence instead, with the timings taken from the vendor value rather
than from the existing 12 ms constant.

Signed-off-by: ShioUmiusi <i@seaslug.moe>
---
 drivers/gpu/drm/panel/panel-novatek-nt36523.c | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
index 34b9123d3..23a2ae0f1 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
@@ -983,14 +983,22 @@ static const struct panel_desc j606f_boe_desc = {
 
 static void nt36523_reset(struct panel_info *pinfo)
 {
-	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);
-	usleep_range(12000, 13000);
-	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);
-	usleep_range(12000, 13000);
-	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);
-	usleep_range(12000, 13000);
-	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);
-	usleep_range(12000, 13000);
+	/*
+	 * Matches the vendor reset sequence <1 10><0 10><1 10><0 10><1 20>.
+	 * The level there is the physical line state; reset-gpios is
+	 * GPIO_ACTIVE_LOW, so logical 0 drives the line high (out of reset)
+	 * and 1 drives it low.
+	 */
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);	/* high, out of reset */
+	usleep_range(10000, 11000);
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);	/* low, assert */
+	usleep_range(10000, 11000);
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);	/* high */
+	usleep_range(10000, 11000);
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);	/* low, assert */
+	usleep_range(10000, 11000);
+	gpiod_set_value_cansleep(pinfo->reset_gpio, 0);	/* high, settled */
+	usleep_range(20000, 21000);
 }
 
 static int nt36523_prepare(struct drm_panel *panel)
-- 
2.43.0

