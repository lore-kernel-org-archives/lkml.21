Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375122;
	b=e9K0dTlq1H0B3UepHRl7bHIRyJwB49lcegOa3THvXbUpRgvm+jv/2P9Ztq+GtX2gRux7
	 ++d30Zd8CCyzFJNUIjvNPgB8Hn1nwoLOXWoHWjfel9ZHcPMx/jWwtFoEMe0oTcJHjgt6/
	 raLFeJtAGznUKmLfA/ttM49/8Co5p90ZXcrP3wpC4STDi2e8eCzayaykuDlSq/KWAvI1J
	 uvVBKz+qwOMNETwV7w0K7ZcsYNVOr0kU5H4I7F38zX4oHBMS2//ac0SlhxTMlrgBlc7Fp
	 gSJ11rZ62HDwA5DLsd+hZKcONfGWNYP/gteVlr7jlWu8V60XMRcq9gKgF3Ya7uRp15A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375122;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XdOZo5ld26J9xqwjEiWztjwIwtY6vNRvgFjdHM2j6ig=;
	b=PFLqN/uDshfNKeq8GuttCunzAgA9BAZBTX9ACYufpa7CwNV1TAFPaNNdww6Iib6K17w9
	 3BnaGpCVaFL+Y31JT2WLx4iKPq/RUWUMr/2R49qG0LSwVeM6ra9/s3CKO/nI7piQM4I4O
	 1uzOisK8B69qCnstnqG07QJPrdepUtYClI8OblwhK0PvK/SQ95Ruj1E0Q384+XXQvVeea
	 o9677nZRN2rpMe7529rBRuAbEFK9S2RNb9y3L8axetamN2yjJtScH/sQqkoWhfrV2LB83
	 MFPueCSmFS3MpVoIlhOMlfZcqgQRw9VbaJckWGjbHYsX6ckqVCB0QSEsWwhdE3hLtAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ODV0Gm94;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4D61606A680
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D61606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ODV0Gm94
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=XdOZo5ld26J9xqwjEiWztjwIwtY6vNRvgF
	jdHM2j6ig=; b=ODV0Gm94i9b9kHmsTGC/bh35V6BthqbrzbFUKIEXjzSYGB/JO5
	PaX9vze7SxUpanOhcASh8/5bfQYOetVR0pPE/1488aAUr0Xw93plwr+mB1KiybRe
	b0YXJlQJ3eMth9u7cau7GAeqjbc89PJ6veVDN4ZtcC0/GVDhNd2F3vyD0=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.180.187])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn8kY7ghJrcnAoAQ--.373S2;
	Fri, 04 Dec 2026 17:04:59 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/panel: skip enable after a failed prepare
Date: Fri,  4 Dec 2026 17:04:59 +0800
Message-ID: <20261204090459.1019182-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-249081@kernel.org>
References: <20261204040332.175830-1-xiaqinghuan@mail.ustc.edu.cn> <sashiko-outbox-249081@kernel.org>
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
X-CM-TRANSID:3pYKCgBn8kY7ghJrcnAoAQ--.373S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jr1DurWkurW5uFW5Aw4UXFb_yoWkCFX_u3
	4UW3WUXa18GFWUt3W3Kw1kKrsI9Fs5CF98uay0vFsIyry8AFs7Gwsavas3u39rGwsrCrWq
	vF1kZa4Y9r13ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbIxYjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl
	c2xSY4AK67AK6r4fMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWU
	tVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU8pnmtUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AA7sD

Hi,

disclosure first: I draft these mails with an AI assistant and edit them
myself; the content, the measurements and the decisions are mine.

Thanks for the review.

- [Low] "overly broad locking claim": correct, the claim should be scoped to
  the four drm_panel helpers. Four panel drivers still read the flags without
  follower_lock (panel-anapass-ana38407.c:228, panel-samsung-sofef00.c:179,
  panel-synaptics-tddi.c:59, panel-samsung-s6e8aa5x01-ams561ra01.c:768, all in
  the backlight ->update_status() path). The message should not claim more
  than "the four drm_panel helpers".
- [Low] stale follower_lock doc: correct. include/drm/drm_panel.h still says
  only "Lock for followers list." while prepared/enabled/prepare_failed are
  now documented against that lock.

The [Medium] race reported on v2 is addressed in v3: the four helpers take
follower_lock before looking at the state, so a concurrent prepare can no
longer leave prepared && prepare_failed behind.

Would you prefer the two doc/wording fixes as a v4 respin of the single
patch, or should I keep them for a follow-up? I have not sent a v4.

Regards,
Qianhui

