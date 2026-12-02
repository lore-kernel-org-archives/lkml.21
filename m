Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250982;
	b=SMFY9p+fj3TVhfGV4SZpxPPoBhyDsmiUF01f8weBSTL45+2Ij8Qy3M4q+ArTLaRY7ZvB
	 xlmRynn8bGzIXpQicbkcu4+IYR1yo2RNcI5S7OVm/eyCT+XeKYG6Hq6YkFsVAVnVQKPBi
	 oN2Tqz7l9YTs0r57AuvB8GHLi5C31J2QzGQ4TA9zEGIjtDnDnmVLvPbgZNxb0NbhgLSgW
	 vpBR9nlIPlpF2tDPJ/HWtaktj1yOJ7hsofUB40WN96oPE9Vlh67+DOO9SZzfdlMH9u2PF
	 ufeIhgvpOe56uhudy1XHC9lW053f2sEWFI6KUArT00SB4wrjeKp7t/UXJT2kp10Z5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yY/+ZfodAWExZ/sWCVGNtWV8segqNk86fDk+Hgaxs/E=;
	b=Fb5YXq1FoaDyhdyMSGUNfzgvkGfhdp9k/FykA0R5NhvHPNq5KwEkDk2dmcfZiI21RRdH
	 yUfARgJ5HUBMoqdIRhg/idFgm5hRQjr8gy+X5wAh3Xw3tpPKl5GeZdD1qhLz+JMywXb7m
	 YQieNv2fd+/pHpYJRQSjrXhKOmuIJFJazF/Qprf9X4+1ORyDzBMWraCizwnf5qIZMJXlK
	 yqYDeL6hy7G+cd/W0PWLVBglycjLFRPuMRJf/Vddjyu9n0FEp8PMVT0vXtZ6X8TxW3an1
	 hQ7yxsKoITmJQqdaHlaY8zlurbYc2/s2DYHz9FWUKsv0J2dDLpmYDccCElx84H6ph4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjT3VwHM;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF19606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF19606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjT3VwHM
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67be9601f31so11889859d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250982; x=1796855782; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yY/+ZfodAWExZ/sWCVGNtWV8segqNk86fDk+Hgaxs/E=;
        b=CjT3VwHMa8vcCXTwcTBhGbcc/qDx3bdibKJm4S7syL4gdvRJVYN2rC5kRCK9JU73Vh
         1DA46E8bEK86Uya68YYo0VVWQ2dIATzFP9162gx8aXiv3NuNxvcGJ7OxJBwWDgohN3eI
         y/txc79vKc+i2cozPY/K+8OoJpYHuDLIfVRG1Tfey83suB8jS94xyhwsSKnDAMcJftGE
         sqypvH2Md+nQ+aC4O+pZjvj6cDL8/hD6Q0MY2yZYviS3ZgOHdMnXkHFyEFjyJ62nBJCq
         y8Rk8IonZRdRdTsH/+4RjQdTHtqPeY84FFbEOjRE31I8XNYYvh4gsPTYzQGAJO9erQMl
         CPgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250982; x=1796855782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yY/+ZfodAWExZ/sWCVGNtWV8segqNk86fDk+Hgaxs/E=;
        b=ET/5P7GOf07wzqXSc6QklVgddgKX8PDP1QxZPHP50vh2jcp3/lq8uEnRmaFdOmzntq
         yixm0YNzO0nIdfSi8/qOZ3eTD6aej0UM4du54wmP7oOOz2rtzVCNNVZB2+pAhy0JBrWJ
         rISauFvkphI0Ta4XGizrG5IDnmvsmx9Qo9vUfvQh6Kb5LcSL+08ojmkJTjdxS7yANqy5
         jcpAi0RzCTYavKaNXSL3JKqKoI8kTAaqa+A9WrKa/oObDiTaJzfNaYuIq6URi6CqYXkd
         g6lvXCUiHX0ESq4Lk2VZahsyHKhjKjVosIAcVY3GFO6n/Tj8/Zi7wcuYecKM9YF/bwVL
         Ae9w==
X-Forwarded-Encrypted: i=1; AL+hErFsWWppq0S+TAIIHatTWr+IPwq8/gBcmEIbu9zZsXz8BeRye5H38jfwb2IduXYqlXDRmuDVAb3nPh9PVmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RJWsQD30O0HnKOI9OskNH3e7nWV4muzrYUc2BkC6oHKTvDxah
	jAl2Gf0G89rQN0T03qLCfoxfE5fMJvXtTczYAdHUqNkLXlWnSfUZZdb4
X-Gm-Gg: AZFdTZdl19PRQ+O3tGMSmNu/ud8pPdPwvSniUovgPQPXiroM8/d+f3W80kIdeSTm5NK
	YgVuz52EL2JhcbJdy8/V3qGwQrHyvGtY/w7CebaBlJ6O1YqBhHV4Rsnz9TW6QKS5Jch8kWQWoz6
	hCvsCL44yyfD+/23MjtVk6ZFueWvbA1y5cMEQ1jOBSqLh7dRp2AUpFCYpvWqD2Ech/E/zB8bZrP
	YDXdptcYwb9oYN1+zX6uk3jTG4ZBfKdcjFlVuwzQq9rk79/kAA24cMIpOLLeSmBWG8Xsz8jgAS4
	5DiGhSsRTIy2rCKMSKYTryPa5vEmlg876Yb2bRXc6O4WqJJ0Lk7yTW/Mb6N8BckjdiH7jwLFthl
	UewNRuMsRtRy8nLw/GsI/mpkybzOvfFT6b4IJns0g30pdrdhSXjidPRkMFh0UGOxRGbyNUSdJSE
	eQbMpQWQtoMEoniE7rtFebZO/x1MDtn86FBD/fwzTHTYwEsruKJsk6IZMfcVxZ4q/ZpCB9LsAvN
	pdpzPbluqnbgUVGllsAM+feGcgbibYhZYzb2WJW8Heyvl66Xvs0tD1jK2o9aHrkPDXGdE68N6Ll
	kDvpVribFDA0Fc0MlmVJv9ke94WSM8aiE6TH2BiBnEl7R8KeF2GKqDl6ro/Hq5khZ6r6H6IlYZi
	eeSZ/kRYDXZeWQtjbISshqp+LG3jGLcgOKmlBXgHbyj0JrQxEThNS2TaGzI9aDhT3n+4XeWEp4I
	2HF+HwaynvHJnq3NpNKQ==
X-Received: by 2002:a05:690e:1907:b0:67e:8104:6765 with SMTP id 956f58d0204a3-67e8104693fmr6545111d50.89.1796250981449;
        Wed, 02 Dec 2026 14:36:21 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df337bfd7sm19366494d50.15.2026.12.02.14.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:36:19 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:11 -0500
Subject: [PATCH 05/14] drm/amdgpu: copy the VM fault info when the hang is
 detected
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
Message-Id: <20261202-amdgpu-devcoredump-v1-5-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4412; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=M+M9AhLPTcGAO4OhQtSjcIky3xf6wWvAFjmT9jX0jLU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kY86dnWnC68x5ChdRJj/QbeX79ypG24VdfPmRTP8
 0vLxuFXx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzjw8/wP2/xo4Sq5v
 tPdGandGRN/MFdd4nl9f2tDyd0cdgLH2Rn8mb4yXj2JJ8Pw4t6t73Luyz3c0vsjV14k59ZYetql
 8NTNrcUMQIA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The devcoredump prints adev->vm_manager.fault_info from the coredump
worker, which runs concurrently with recovery. A fault taken after the
hang was detected, for example by the next job after a queue reset,
replaces the cached fault, so the dump can report a fault that has
nothing to do with the hang.

Copy it in amdgpu_coredump_dump_ip_state() instead, under the PASID
lock that amdgpu_vm_update_fault_cache() holds while updating it, so
the copy is not torn either, and have amdgpu_coredump() take the copy
into the dump. Every amdgpu_coredump() call is preceded by
amdgpu_coredump_dump_ip_state(), and for a full reset that runs before
the IP blocks are suspended, rather than after the reset and resume
where the coredump is taken.

Fixes: 583681d4a417 ("drm/amdgpu: add vm fault information to devcoredump")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h              |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 13 +++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  3 +++
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 7eff62f4cdda..c8ca96ce5bdc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -932,6 +932,8 @@ struct amdgpu_device {
 	struct work_struct		coredump_work;
 	/* the IP state was dumped for the next coredump */
 	bool				coredump_ip_state_valid;
+	/* the last VM fault when the IP state was dumped */
+	struct amdgpu_vm_fault_info	coredump_fault_info;
 #endif
 
 	struct mutex			benchmark_mutex;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 0e235096977b..4d1b89527545 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -446,7 +446,7 @@ amdgpu_devcoredump_format(char *buffer, size_t count, struct amdgpu_coredump_inf
 	}
 
 	/* Add page fault information */
-	fault_info = &coredump->adev->vm_manager.fault_info;
+	fault_info = &coredump->fault_info;
 	drm_printf(&p, "\n[%s] Page fault observed\n",
 		   fault_info->vmhub ? "mmhub" : "gfxhub");
 	drm_printf(&p, "Faulty page starting at address: 0x%016llx\n", fault_info->addr);
@@ -579,7 +579,9 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
  * @adev: amdgpu device pointer
  *
  * Run each IP block's dump_ip_state() so that the following amdgpu_coredump()
- * can include the register state at the time of the hang.
+ * can include the register state at the time of the hang. Also copy the last
+ * VM fault, which a fault taken during recovery could replace before
+ * amdgpu_coredump() runs after a full reset.
  *
  * The coredump worker reads the saved registers while it formats a dump, so
  * skip this while the worker is busy. Callers run on the reset domain's
@@ -587,8 +589,14 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
  */
 void amdgpu_coredump_dump_ip_state(struct amdgpu_device *adev)
 {
+	unsigned long flags;
 	int i;
 
+	/* amdgpu_vm_update_fault_cache() updates it under the PASID lock. */
+	amdgpu_pasid_lock(&flags);
+	adev->coredump_fault_info = adev->vm_manager.fault_info;
+	amdgpu_pasid_unlock(flags);
+
 	adev->coredump_ip_state_valid = false;
 
 	if (work_busy(&adev->coredump_work))
@@ -634,6 +642,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
 	coredump->ip_state_valid = ip_state_valid;
+	coredump->fault_info = adev->coredump_fault_info;
 
 	if (job && job->pasid) {
 		struct amdgpu_task_info *ti;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 54b323b007db..6836f312b3f8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -54,6 +54,9 @@ struct amdgpu_coredump_info {
 	/* the IP blocks' dump_ip_state() was run for this hang */
 	bool				ip_state_valid;
 
+	/* the last VM fault when the hang was detected */
+	struct amdgpu_vm_fault_info	fault_info;
+
 	struct amdgpu_coredump_ring	*rings;
 	u32				num_rings;
 

-- 
2.56.1

