Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524756;
	b=Ilzu+l5fRKkvWB1B86sknrAq46eNmmn6Vj9xsPkbT0WWAcT9D4sNxol/h3YHB6pWqB/C
	 P8K/IbAcxQhPQvxDqu3I1zy0vB+Npa3iQ9swn3NKUBgMnrmngtjXSGfj/84GeaBLI753B
	 hjy/8dHR4yB9c+kbBf4efa/eyf+QtF+NQ40m1X6WMRpHOQ2AAHh09BbFZb54Y38+Ut+IZ
	 ElEZfyKR4bi+94eKlUXNTvxihOStExEGFczDS6n/ZQX82vC5V4v73Y//PLSmGWp7YWdLh
	 LZeoKnYHLOSzhrlnZahDspV4wM2zorgzvxVd+/Hu+jV4SjEEopMKZynWJW882zkaBug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ya0QijS+VWdj8UrCG1JzVV5xhhUSpQzD2M1JfQHm1dw=;
	b=zfkuBLxqMwWuBK47DQdpdjK7ztYJlDfDr9LpYBRj+D3ZFs+orc/sp1oN/sCUp1ajb0y4
	 Abg5N0hOj9gi0zt91YFPwQOQnEbrsrLQkrI0TTLPAB2n7VK+YUNYhvB9vCEvMlQ+BWeC+
	 HCpgbyVFjJ27zZH4MG8m8df3jxGEIxGQbx3TnJQ73iJmebvAfiSkZIZql8emnJKtbNcf5
	 3U6/FCkjbfUQRwvz+5QjPjarYdU/gKUO38g7wUHd9X3UwQ++pC62Q0/3V3PeYX4qstQW7
	 ysqkWXvBsI2JppEiHPcOVwBwROBC4kb5ABaE5i7YV2GHbmy9dKUl9CVIl26c0iLPZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yl9QZ3g8;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5848606A6A4
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5848606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yl9QZ3g8
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4e4a4d77e5bso3491653b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524754; x=1799129554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ya0QijS+VWdj8UrCG1JzVV5xhhUSpQzD2M1JfQHm1dw=;
        b=yl9QZ3g8GfPurQLlCbKiHzyaiBoOS/O7GZK+eefAPgU97l081M0dmDIx8WZx/TCFu6
         J/BwXy+6aJ65w+5XbyN0LkKGnqFMqvH8vWcO4PhT2wjsknGVSC5FcqKKEHmf75FPls8y
         AO/L6g0wfdWRotsor6J7PEkQFdwDRlp8H9Qnjz6OVJ4RBiSVh0uPCOwHMc1jvUp/4Qxq
         SWjpqpwwCif9AOzOumoIESnVCB6iLZxvjggaMB9Fnu7vBQysF89zaKJ4k79cp0zmyR3/
         ZBeW2gSSfvfUHDAw1Rx2z/Sti3CI+ktdfPFdPtK7THWssePSfRAdujqKFUxwXgJ252vT
         +uiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524754; x=1799129554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ya0QijS+VWdj8UrCG1JzVV5xhhUSpQzD2M1JfQHm1dw=;
        b=fsBxaBlK46tKEu+lM7I+CPXETH/+DoDJgrC3zj+uc5rVzNW8a6iOcVAZR5MxAZg+f8
         A6RWUnuD7z23TXJ5oUepeeI8Tt1afe3hZ2BGviQPqIAZa9bMtE11NxSzVLFibdHyGNRS
         qos6kPSWamB30omWdUSZDH3zDWcolWVGPt0Gvg9eHjePEKo1afXCR83Z0QrvE66U25Wo
         bpCCzSy3rmpaVWZ57gWxDwM+CnhDx39ZMCkZL1Lh9z3+sD0pjPQMngDTrPyRmGWndxZZ
         Os3rv1GYM2sG/JSpJ0PnlEXH+4qL0cBKFWPctcEzyr/7GkBXPs7F3rk4owKJj8IYfaFr
         2sNQ==
X-Forwarded-Encrypted: i=1; AL+hErHMRttIlzFGGm6fX1WJf5RXW99ipOn5wds05274rwHEANxO2PV+myOpPD2Jqnv0q++Dxvq13NGbEnc2oB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtonC+xBM58TJJ9zDWisalTcsUP249Fj0g0GW8Gyc+nGk44BgV
	8IblaOWwFfmBXO+ufFfe8NuApgkmfLczIoSHBKtEZFoIHwfHd/RxAFoD
X-Gm-Gg: AZFdTZe71lDZlfaUjUK0tHBTjEs10eR3sig+WKjHF5gJ4NnzGHbfhBGaLv2edNq+mOJ
	SONf52z/gj0Z4sjSIAw/A60NxkzEhUMCyRrJdcc1AEQgMis2hxVdWyq9P348Mm/hpGlklz0a6PZ
	pbjtMMlAfdGXCUDSODtvydAA+YyyTAYfeOSiEqZsSMNEp93KXl8BLQSKgFhU4MPD4gpSg8Kz9me
	Unv02rALNybEwxycVSNdlFQuh1snqSzzZo1ncdvNeFoaZxt7TA0gNTbR3Itj0Tzv9JJlbRKgk9Q
	zgftGRcEgvGzMLPw0c+EZxQi8870vjxrN/wbloc7Qv0diprcziwy6j4xUFA7+5UZVNiYpEmZrDJ
	Itf/JArMAH8e1ElrSngzOpnU5LAns8FqUoZ6M67SCY0mylSoVsN62YCrk7bcwmbd/NL9ZuKcUZ5
	W8mAf1ghXRnSDL+vxK7Mu5E7PA/hY0254p7sew41Eh7PUw1vBbVbtAsMci3QRh/qF+pKpcyyEMI
	iUB+bQWuV34uW3hFSiyzrzJF+sL8fsFoNx+/mcrU/XHXRvF4I8rskI0vYtpLCVf8WfXTHaVcaHf
	ZO8uCuMZG8iaeI2+z+0ZaFbcRjaccufLMlGyJowDAqRunI+x1mGicJw6fjrB/cDDWku2IjCaKrt
	PvedKuGYhUBy/P0a+RoRdQgBPe7xLb6B6hZzly+d6T0I+mTmiCY3DPTxXngY7PQAfIuDTTbwmbu
	ZXOuMdRSqmvRGfqmzvAUERIXRggjCI8VxF7g==
X-Received: by 2002:a05:6808:2381:b0:4d6:9133:cff1 with SMTP id 5614622812f47-589a334bf38mr12891067b6e.24.1798524754682;
        Mon, 28 Dec 2026 22:12:34 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:12:34 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Kenneth Feng <kenneth.feng@amd.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Le Ma <le.ma@amd.com>,
	Tim Huang <tim.huang@amd.com>,
	"Jesse.zhang@amd.com" <Jesse.zhang@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Mangesh Gadre <Mangesh.Gadre@amd.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/4] drm/amd/pm: Remove the device file when tracking it fails
Date: Tue, 29 Dec 2026 06:11:49 +0000
Message-ID: <20261229061219.3917775-9-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229061219.3917775-6-oss.patchbox@gmail.com>
References: <20261229061219.3917775-6-oss.patchbox@gmail.com>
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

amdgpu_device_attr_create() returns -ENOMEM without removing the file it
has just created. The file is not on the list that the cleanup uses, so
it is never removed. Remove it here.

Fixes: ba02fd6b1ce5 ("drm/amdgpu: fix device attribute node create failed with multi gpu")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index bf5d393a95b2..1e3dd3ce87a0 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -2810,8 +2810,10 @@ static int amdgpu_device_attr_create(struct amdgpu_device *adev,
 	}
 
 	attr_entry = kmalloc_obj(*attr_entry);
-	if (!attr_entry)
+	if (!attr_entry) {
+		device_remove_file(adev->dev, dev_attr);
 		return -ENOMEM;
+	}
 
 	attr_entry->attr = attr;
 	INIT_LIST_HEAD(&attr_entry->entry);
-- 
2.56.1

