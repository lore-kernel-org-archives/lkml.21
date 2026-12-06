Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545902;
	b=g8DOOJFnQH8JR+2Zcf0fRnsGRMLdYJWmp+dWh3z5eSmvLdfhASknaFPYTwuaBKrMJMSp
	 w0ZkhtkGuepmUEu05d6Ur0cw6+hfW4NMpBTRylZSXY3JRrzOM5m8SZbA0hLkylKVvaUry
	 YWmzGEItnLtDDbL5bkJBZNGyEOcZi4oMN6ATTURNStg33uJ/ndzLujIvH+ZR8mZo+qmw9
	 jYQ7/rGZCl5d/+BTSFxRNDbcTqbDvapDCLKA/6gg+owNPGVm0MCyuZMc4343rb4COWdOT
	 oOj5WvKzaM6Og61dhlUP2OqFv7U1lEF3Zz1EX0dYGuiWaGo/KwaxdYxT44diFI4lQeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jcz01ibZ4/PPxBgIgynbDMQZlpbrDPnsP6Cez7K3Gec=;
	b=zlndzd5nOMqTLAoH6+oFt/LFPm75WMEWusjRQqyfs+9iE9YXjpiylQ7y70FduZvuotir
	 LvqGPf4wnYJx9fBKeXbU1mKL73XyPgypPGZ/cDwiS5HibVDw28j7EwFe8rnv8fg/Y1ovX
	 IIHSD5IZRWxcABeVKUTB7xBjBVlTjo94yGAZw9sXEEA2E3MJWCy/hBNSnZjqkb5eTuIl+
	 559hqkiMJIixh7DyFL1qzpPjV86KFtQPOF/Hu5fCpVDBQsfAwjtmJaRpW2Gfdoc4N5van
	 nvYYebfluvB7pXREOAiVKvTXyuYccsSa74ezIVFdPjvl9k4xBk28ij3J9wDhvHOQ5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2CaExFP;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720EB606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2CaExFP
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so3291605eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545902; x=1797150702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jcz01ibZ4/PPxBgIgynbDMQZlpbrDPnsP6Cez7K3Gec=;
        b=e2CaExFPItKqqiLcnYMzZsv/32M6m8NjQWCT8uWp3GrriCgMNAK3/Rxmpu0Ez5S9/q
         F3m0E+7KjBD1SjUAI2ag40ncmThv/6Ozr/B/WkGXQUsrUl5wfrGTTFTih8p8zXjo3Oxe
         Njx/lc8GgH3jO6m/jjO3sFyERfLRG6By70UblLSSuyJe9bcZE1F9qHjTd+0+uqIPuWPt
         9Hqe0eyi4YSPELwkbyvvdyViMwpwF0JXFVdDjfBKjz6LPRn+e8XniYgQ9rGMJCrE8sNl
         udqqU3eRN2yntSN4xjGm7CWRrIatRE0K0MawIxFGzz3pTeKTP9KqtlneQRMfVWz5Qzwg
         aX3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545902; x=1797150702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jcz01ibZ4/PPxBgIgynbDMQZlpbrDPnsP6Cez7K3Gec=;
        b=Dnn8OBaGz+PtURE2C85cf7JAoXWCWHO2zADbC3Y1wgk7T9CnbJ9cQpyl29rzA/4bpE
         JNRshKWwEp0Z+w+OGXvgUVnt/bnZT3KI+7LHSW20KgQNzwMEd9XWswFhB5Uu0G+YrlEL
         YOhAEpgjxBmCF2x89VqKB5aBjaQ7allgsKwzX0JqvFJZeohd549OFrMHJxxEWgAZ9slC
         kwHlbRw3tCcwNY+CDY2YDrIe6I+szQwKMS6H+5qxFlkIN6jcaVdt48z1BJTAfTlqNKcs
         plg8P6a7U47OZbRdhNXggGBRm+zHs+7wEt1GOBeasyUGPXDRfGYaRSql9imva33Ghd71
         t1MA==
X-Forwarded-Encrypted: i=1; AL+hErHmOelgYIn4k4fJt7j4ffYOWDnnIPyvLJ0dq3l39VJzBbdqwh+wOrTlDDYVraBULNh+KJFWv1UdcIFHV1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvZR4TZ5KEqN06yAXMl1z1362q/cMn0Lj8tzQHHI64VNdRinxI
	DNaltp7+Z25L5ELXQW1ZkzzhdBEFnMEX9HP5WmR6x9qDR8C9SwDxmn8f
X-Gm-Gg: AZFdTZdkCjx84m49y0UcotvSxLLf6zOJFMNjijeIKOJRmb1KwEFh4RFQ2dehhFivzHb
	hxn6aesLmT9Plc7YsRUlwVELaC1PNWzYR5V9nRiwLNae8LjZvJ3SzuTkt8DDetG2v0nkt78+CCW
	KUK0L1zNyfLIPQyNyb8OrvbyevULWej0PZi4Gt3P2smw3EY6JDtng4jskGWVJCfkWEE6oKarw5o
	MjaJtKlJ97DlgBuCL/V86Jl01c5EXZVvm07H57K9103p4LijvCVJ7jtpAAnd1JE90XZu219oyHn
	z74K5w1i6I2X78mAQ6uucSNDDlEi2bplZpCZt89LDSGIhGvCvyAr2sHGLBlGrqeeLW8dd3AaR/1
	uApeLKTY6tt+8kZQ0RN5acnk7Hf0/1Fe7h+DutkUL073u7eGl07Yyeo3dqVUKUBisFASGNwd7zj
	fXzlub9o/Uv6orOq8Z9XVy+zYqAayvPObGu3eCdgQj4fkpZYsUF47oV90wXh3xHPOpeFTmhGVb/
	a1oVxnB7CPtbCXX35WbuZK6LefMHMFDcmffzLaW3TI7d1/I2SSYMCuL0TbpmNLNdLsH1qdLV/IS
	P2FQ/28CDDnMxNVd17MMQgwUum8e4g/hFGdbUMW8S2SPN2NRQk6DQXcsjC4=
X-Received: by 2002:a05:7300:ce8f:b0:384:df31:6a07 with SMTP id 5a478bee46e88-387521d41a6mr7175685eec.30.1796545901514;
        Sun, 06 Dec 2026 00:31:41 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm26304932eec.29.2026.12.06.00.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:41 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v2 0/2] drm/nouveau/dispnv50: read back inherited firmware head mode timings
Date: Sun,  6 Dec 2026 05:31:32 -0300
Message-ID: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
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

Instead of guarding against crtc_clock == 0 in
nv50_disp_atomic_commit_tail() (v1), v2 reads back the actual hardware
head timings and pixel clock via a new NVIF_HEAD_V0_STATE method during
probe so inherited firmware heads start with valid mode and vblank
state (tested on GF108).

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 45 +++++++++++++++++++
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 ++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++++++
 5 files changed, 124 insertions(+)

-- 
2.56.1

