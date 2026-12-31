Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740231;
	b=A4QY9uwEhlqtNvpVThTpC7PdhctLu5xIfMLXbg8jCsOiEg670UKTQ38aUcQeyQsnYAwP
	 A2NpmwkwVBepC/83zV6uq1g+ziQBaQvnK2I30ZjW52oziOGtp0NUXZKmnE5lKghf1fcPS
	 XjpdDJZ8A1J/uR5U6DhMfUTm06Cll0hV8DmB5vyuvFlHKgRnJ8efZLKhR/t+yeH+6u/Yr
	 jDSlYCxpp2LLkwK5CfTQgrNoNAwGQ4IFoyKRcrK2BHB4BRJWktRN/GG1vlSO/MBklSfU4
	 tRqjpAibFUoXNQiwhvfjJbf2YsUT2SelmbN5Vc9Tb+qJQeDyJdt7hYwPh7LfdMCzt4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JpNM4FiZQ8jII6XmuQp/jluaRwYswo3OorGG4X4Im2U=;
	b=m/xcfp0YbEkG9ZzF9QXPCF/thf1/KtUARRs6JnXx+EmEVpgOD5QJvmmSwJxCMQto0wsv
	 4hHk83PZQlMQKFlOryy02oB4P+jfh7DNp1uvbNTSzhWD0hyijCeLWn162GN7YNdFLK4/s
	 ht84UrRSCF5sRON0xkHp1FpyZxh2Y6nF8HDkwcWWC8GsLdNYepl6oWPuoiqYZ1HmUB3tp
	 YNLtTXqWp3gadM5rqEi7qie8KbhrKz+BpsfHRETgXecqIyaQo28EcZXBZjQ4vSVpMXVp0
	 pYIDnUnXfhBX/kh6gdEegSd59ON2soSkSeBMalFe/oyADv2qbG7RZx4Km0QxOb5W9Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUFAGNrS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C455606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C455606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUFAGNrS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so6570224f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798740229; x=1799345029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpNM4FiZQ8jII6XmuQp/jluaRwYswo3OorGG4X4Im2U=;
        b=DUFAGNrSX4VldS7LJj+JbzKCvNldG1h7myFz1HynZmuFCqoAxl16ZX2iRfYGQsLOQS
         9kbnJiTltTcj/EAa3jk0rFMFtCVaryombIYrxBN6SWZvN9k0fHqfybgQzQeWRtxSChql
         tRF6OBWY+EsjIwGtq1OmBKcXWW00GV37Pjb9XjpFFh5JC1auK+1dgDxWqeSQxyjKTkmN
         k96EkXzflBKxSIIOcclJIDt8BNuPSJV1FyhipeDQQPTIoQB3ab7/kA36/7ZBdOY63R50
         QAiroChYPMNI9U41gVMsH8zAx+xLL/NYXsdJyEpW3TTpglpKHkouEoeYbcZMhhXv/46e
         Hiiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798740229; x=1799345029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JpNM4FiZQ8jII6XmuQp/jluaRwYswo3OorGG4X4Im2U=;
        b=g3eg4WfMtgGtfPTi0tV6CNCcmOIAjxM2BJp4L0zDHAFfeIfMiu1WrkNjstG2OrEIxK
         qmC1EC/kdOCp2ub64I6d42CaWGAVI84suCBYPrIq+xU+ehuvY5qLuAkCuTFWUdLFFdha
         Cq1kbY155HoUvcIrBNJZlMW0hJaXGkaUEDW0un6u2da3WnquB/uJ56kQ2HCeELldJMW8
         QdkSNAJ7NMCM5jDu5+Z5FpgOnptLW1Qmp4A5qrwDYRqocqGz6avhZQcdZOn9IJw1kag3
         9nqmmKxNBAAhVE5bOqChkftUDkmjg3505IZeEMkXh9KqxID+g2ee7XYfIuHoWLJV6LnC
         YnAA==
X-Forwarded-Encrypted: i=1; AL+hErGsXS9DM+/6DYrOUHGJouKDVjMbGj6htBnkWmus4BmXH/JlLSlp+XDGgOd7hHFkvFDIIh+eaesId3DepLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuuy9yEjv1dc5VC0N+hE6m/SeLk+3K3//nMLP9Z9opFeWK7Jrs
	W2sTGmRqNYr5NgRE7Ypl5ak7hbYRGFTqLeqedGnNIgbv+JXh0nLi/17w
X-Gm-Gg: AZFdTZdT3Kd7v/r8TM8+hyDS8nkyNk9HhxeWmfIJoEOTn9+gFIsdOmBtiJWAc+iDo7+
	G4iSW7f786A4QQT3cXIZ3kPb3VEFIIW10FrxELDb0reJL6uD3/IzXtzJoWKfNbUjayVwOFu61re
	ZCELoy5fCGDuK/ES3/DyDMQNvWbjMFBvq7A6x8xdfsFDeYdwSbbKL+V4Kcm6xHHHEY3Yd4YPqw7
	AZmPW/1fFIIl7xRXe5a3Wa8V8J029XVveBb+YVduDkzFvWQhLNAsNVPTlBctCTNHiZmpHtSV8y1
	1iWQOutkPsia5EAVU23rtn0bsFd9kKYPwSP/bbvnm9IoF2IsMGzibpYIfQdsewx/h8efdZeb1f7
	F864bZxgegR67Efyj8e3fcs5kOJwzuDnBKn8n9jq/ZzarUca5Su72hNivB9TXHbm6FHwP41e3Mb
	0B/akbTfo3Fln7FjTsthg+9xhn4ARAtPyornByuXXanK73u1VBbGmU2tdGNWhY+74yirKblfkia
	rOEefY8sA9SWM+e3I3qRhHvEQerDbN84+ucOhRf4/m1hSy6Ey8+k35Dgvh99JrcuB2uA1ZIfRzH
	Edquya2O5zGxZEGUm3fWlWyNBLIh28Kx0HH828mavw9gl1pyTo5gbEejRHwQracZeBVg3kebCc+
	a9ztqFsJ2izlt9bSDwQBXaOefFTpcYWe0TXTPselx7ZEskE5YrpXokKSJf3Cmc8f4AnCwU5baCs
	JItgwIHuFyxHCO3E05
X-Received: by 2002:a5d:5d88:0:b0:4ef:e29:3975 with SMTP id ffacd0b85a97d-4effb7a5b69mr49066981f8f.8.1798740229124;
        Thu, 31 Dec 2026 10:03:49 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm71560516f8f.38.2026.12.31.10.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:03:48 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: nicoangelodelacruz@gmail.com
Cc: robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	akhilpo@oss.qualcomm.com,
	konradybcio@kernel.org,
	sean@poorly.run,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	cwabbott0@gmail.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH 2/4] drm/msm: free the crash state asynchronously
Date: Thu, 31 Dec 2026 19:03:36 +0100
Message-ID: <20261231180336.414962-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261101175553.53746-3-nicoangelodelacruz@gmail.com>
References: <20261101175553.53746-1-nicoangelodelacruz@gmail.com> <20261101175553.53746-3-nicoangelodelacruz@gmail.com>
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

On Mon, Nov 02, 2026 at 01:55:51AM +0800, Nico Angelo Dela Cruz wrote:
> msm_gpu_devcoredump_free() then calls msm_gpu_crashstate_put(), which
> does mutex_lock(&gpu->lock) and so recursively takes a mutex the
> caller already holds.

I hit this deadlock in normal use, with devcoredump enabled, on a Surface
Pro 11 (X1E80100, Adreno X1-85) running 7.4. A game had used up the
memory and the GPU was reporting faults. The screen froze until a reboot:

  INFO: task irq/149-arm-smm:1149 blocked for more than 122 seconds.
   mutex_lock+0x50/0x68
   msm_gpu_devcoredump_free+0x24/0x60 [msm]
   devcd_dev_release+0x28/0x80
   device_release+0x44/0xf0
   kobject_put+0xb0/0x2c8
   put_device+0x1c/0x40
   dev_coredumpm_timeout+0x27c/0x2c8
   msm_gpu_crashstate_capture+0x3c0/0x4b8 [msm]
   msm_gpu_fault_crashstate_capture+0x148/0x1e0 [msm]
   adreno_fault_handler+0x218/0x2a0 [msm]
   a6xx_fault_handler+0x2e0/0x528 [msm]
   msm_gpu_fault_handler+0x84/0xf0 [msm]
   report_iommu_fault+0x44/0x130
   arm_smmu_context_fault+0xac/0x1a8
  INFO: task irq/149-arm-smm:1149 is blocked on a mutex likely owned by
  task irq/149-arm-smm:1149.

The trace goes through put_device(), so here it looks like device_add()
failed after devcd had been allocated. The kernel was reporting page
allocation failures at the time.

I saw it once. My kernel has local patches, but msm_gpu.c was unmodified.
I have not tested your patch. From reading the code, it covers this path
too, as the free callback no longer takes gpu->lock directly.

Is a new version of this series planned?

The trace was analysed with an AI assistant (Claude).
