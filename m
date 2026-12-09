Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811349;
	b=x8QpPvyFJp9a8EfBNk5bZm39ZigSe4bUQmXmod95znRZSwFkEKDW8/OVOs4QsVt3ITnf
	 /qoO0PKGj0M8jSvzHntosJuPNsyg9lPxcHkc82uIwcLeF11fCvvkEcraXyCy/SkAzOezO
	 /9beirKBpsk9E+nOjwYvLXx4gEY/NNjtwKU7DIZYOM5CmFL/2cxPmPKVZALx6B05hGpu+
	 zfsCZCGNegZpkg8xuWus96zDddbHL3wTBGo3Ei1ODrjmQlZ4ST1xIATUkYr4+GOPm2PY+
	 Ewz8mmefpZ5y4TIOu0VPikrev6yNWZE7xQsTlWghL2On60yOO5i0XG07pZDtXcBveRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811349;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aL+oUQ8vL+bDPWySTc9jpMa/jCp9vv3TxIvBy84h7pQ=;
	b=Eb4oADOpt3wRsz6N5ftaGW4+lbTY2W2SLX1VunGEBoE4fKDAMNSr774I/qpmbZ5CMkGQ
	 eughy3zf3OcdV0rWsmJBVjPxk8Q7pn+yd7IqkGa4BIL3dbYWA7vgddBwhdmSF0vT9CAIO
	 jM9RA/ZWJ/Cer4Z4FGkOsTJ13kkwIIZZqqt4kskCm4FMcWYHBwKFJLgpCjWdtUC8vZTrm
	 u4wWzg2BYlKZcpRmRZWA2Fs2HFaqW5H5qVo5xB27FNJ3B5qZS9cJ1IqT6M5XJv+HyhHA3
	 D2peWHeAnu3YY96BtkUFAd2vTV+8hTIZOlNev93r7SkvxM/4dPRrQzqxf1i95jJkxXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RHaWBrA0;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B385606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B385606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RHaWBrA0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=aL
	+oUQ8vL+bDPWySTc9jpMa/jCp9vv3TxIvBy84h7pQ=; b=RHaWBrA0u6B1hV8BYK
	ZsRCqr4zJC+Kd3W4o/pbosL4V9wyGtbj6WQnXfmdEyc6qxCBhpKuaJP5FmtZiI6C
	/nQNlg+E/ujaKnTF937vQyHcRvjKFLcRVBSi8xQDGiguy2OgrxOkXG0iCn4/U+WT
	RqbXbeSZQrNeGbiirSSwtdghw=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDX_0suKhlryhSBOQ--.38084S2;
	Wed, 09 Dec 2026 18:15:10 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/amd/display: Free ILR write buffer on early returns
Date: Wed,  9 Dec 2026 18:15:10 +0800
Message-ID: <20261209101510.402-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDX_0suKhlryhSBOQ--.38084S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr4kCw4ktFyDur4Dur1fXrb_yoW5WF1xp3
	95Kry3Cr9rAr1Iq3yDCa1fWa4jk34kXF4UKrZ8Cw1a93W5JFn5GFWFkay29ayUuFZrKa1a
	qFy5AFW7Zr1qyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jF_M3UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC9A+2pGsZKi9Y2QAA3f

From: Yi Lu <amatri@whu.edu.cn>

edp_ilr_write() allocates a 40-byte heap buffer (wr_buf) solely to parse
userspace input via parse_write_buffer_into_params(). Commit e121ccca8a4a
("drm/amd/display: Fix IGT ILR link training failure on Replay panel")
added two early return paths after parsing (when reading DPCD fails, and
when the sink has a DPCD revision below 1.3 or reports a zero link rate
entry) without freeing wr_buf, leaking 40 bytes per write on those paths.

Since wr_buf is not used after parse_write_buffer_into_params(), free it
immediately after parsing (matching trigger_hotplug() in the same file)
and drop the now-redundant later kfree(wr_buf) calls so all return paths
are covered in one place.

Found by static analysis and compile-tested with CONFIG_DRM_AMDGPU=m,
CONFIG_DRM_AMD_DC=y, and CONFIG_DEBUG_FS=y.

Fixes: e121ccca8a4a ("drm/amd/display: Fix IGT ILR link training failure on Replay panel")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v2:
  - Update Fixes: tag to commit e121ccca8a4a ("drm/amd/display: Fix IGT
    ILR link training failure on Replay panel"), which introduced the
    two leaking early returns.
  - Free wr_buf once immediately after parse_write_buffer_into_params()
    and remove the redundant later kfree(wr_buf) calls.

v1: https://lore.kernel.org/r/20261209032913.424-1-cod2643377464@163.com

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 36f32ed..87cbb56 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -3849,11 +3849,10 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 		kfree(wr_buf);
 		return -EINVAL;
 	}
+	kfree(wr_buf);
 
-	if (param_nums <= 0) {
-		kfree(wr_buf);
+	if (param_nums <= 0)
 		return -EINVAL;
-	}
 
 	switch (param[0]) {
 	case LANE_COUNT_ONE:
@@ -3869,7 +3868,6 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 		valid_input = false;
 
 	if (!valid_input) {
-		kfree(wr_buf);
 		DRM_DEBUG_DRIVER("Invalid Input value. No HW will be programmed\n");
 		prefer_link_settings.use_link_rate_set = false;
 		mutex_lock(&adev->dm.dc_lock);
@@ -3906,7 +3904,6 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 						NULL, link, false);
 	mutex_unlock(&adev->dm.dc_lock);
 
-	kfree(wr_buf);
 	return size;
 }
 
-- 
2.43.0

