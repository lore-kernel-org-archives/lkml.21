Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121575;
	b=lbOrryRQmCwJf2eZv3UjgHTzOCgVOBOkvZRt8DakoRd4sxVUUIvNvJ+PyZdEY2xS+qq8
	 E2HA7NPDJDua+Bz93AJiw89JzjB27P+a5R2HAWzDlSh1+XmIYe19Rmnv+fhXKnkU4pBxl
	 hmzvNJ1D3VYwKwUtfkSaoDe/s08KzimZi4PpcsfqcxVprbE94Jyqm4nNKBhn3+slqyc3E
	 i32l9leuaDeybYLBxYhMzndLQx9QCDA6oS/Ak+lSwtKFh6u8926fQZQXy/iciSZ4CQYxH
	 Afeja5apykaI2rnIuFG18oDuS4XaDkYisSKkY6P+k7meLXhS6sTn4fY7QBa0Fv6Y1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121575;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7l6QGy9WtscwhAtUjvzH4PRQWitNJpLhTlQ9cB0rEW0=;
	b=TjQlcq80Omy+QcQj9zEOq17s7mFLDxNSvxxPufrIUioSRrO4RkAHbio92qKfAe+PQ7O2
	 yVz53fqYniCACnAIerfn55q0tknSdakFl4KO+v2G3zKfYxBrut8POvTA4sNb30z5eutYp
	 ZVI46VjPOKC3/sAPUkxcTa4zvYUqa/sxn7U5Qcmotz5+cMgjAHdr49AbeQ1EbZud/X8vT
	 rSJmtCWpMOnsG/PUXwG6L9PNx6t1CNnH9BrKTTyBm2MQNnU8X084yQHei+w2MvjgareTD
	 KUXsNgFKv1N38P6lT6uur7k1Rvh6bG3yQbF77Dq0BW52svEbgWwqOiRKYe8xIWNvmrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=CrfzepRm;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EED0606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EED0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=CrfzepRm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=7l6QGy9Wts
	cwhAtUjvzH4PRQWitNJpLhTlQ9cB0rEW0=; b=CrfzepRmOaJdnjJpn3sL9CpMv5
	kkFGg2S3U43glkb2AU6XEnkA2SLfCOJaf3L9F0KqNhQe0zm+InvejNuIWN7kWuWR
	uq6tQgWSOc0eQ6iMbAZIwEe0pS/zOiqgo567MIk69ygBGcZB3M/eTEpZk8cI1yim
	zigvoLbYW7QcZkSAA=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCXDjPTow5rscMWAQ--.1143S2;
	Tue, 01 Dec 2026 18:39:16 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] drm/panel: novatek-nt36536: mode additions and lifecycle fixes for CSOT PP8807HB1-1
Date: Tue,  1 Dec 2026 18:39:11 +0800
Message-ID: <20261201103915.3503057-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgCXDjPTow5rscMWAQ--.1143S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cr43GF4xAF4xXr4xuF4kWFg_yoW8Zw45pF
	ZaqrWayrWkJ3yjyan7Aws2gFyfAan2yay3JFn0ka4UZ3WUuFy5AFZ3J34UZFy5Grs7Z3WY
	vFs8Ja4kGa4DAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkqb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl
	42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY
	6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IU8IJPtUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAvsw

The CSOT PP8807HB1-1 panel on the Lenovo Legion Y700 Gen4 (SM8750P) is
already supported upstream, but the driver only exposes the 120/60/30Hz
modes and its prepare/enable lifecycle loses state on failure. This
series adds the 40Hz and 24Hz modes and fixes three lifecycle bugs.

Patch 1 adds the two refresh rates. Patch 2 resolves the backlight and
configures every DSI device before the bridges are attached, because
attach can prepare the panel immediately. Patch 3 undoes the power-up on
every prepare() failure path instead of only the initialisation-sequence
one. Patch 4 stops the enable chain from marking a panel enabled after a
failed prepare.

Changes in v2:
 - patches 2-4: add Fixes: and Cc: stable, the ordering and error
   handling bugs are in the driver since it was merged in v7.3
 - patch 4: explain in the commit message why the guard is not moved
   into drm_panel_enable(); that function is void, and "prepare never
   called" is indistinguishable from "prepare failed" there, so
   panels whose bridge ops do not call drm_panel_prepare() would be
   skipped as well
 - no code changes since v1; the patches are identical apart from the
   commit messages

The 40Hz and 24Hz modes were measured on the panel. The lifecycle fixes
are build-tested and boot-tested on the Lenovo Y700 Gen4 only, not on
other boards using this panel.

*** AI-assistance disclosure ***
This series was prepared with the help of an LLM coding assistant. The
author reviewed every line, checked each claim against the source tree,
and ran the gates quoted above; the design decisions and any errors are
the author's.



Qianhui Xu (4):
  drm/panel: novatek-nt36536: add 40Hz and 24Hz modes for CSOT
    PP8807HB1-1
  drm/panel: novatek-nt36536: finish setup before attaching DSI devices
  drm/panel: novatek-nt36536: power off on any prepare failure
  drm/panel: novatek-nt36536: reject enable when prepare failed

 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 74 +++++++++++++++----
 1 file changed, 58 insertions(+), 16 deletions(-)

-- 
2.53.0

