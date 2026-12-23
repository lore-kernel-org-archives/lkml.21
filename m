Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013793;
	b=CTUn9Hn6xNQHavArtPt5VN1Mrv+mUqYuKE6/SonMsbdKM6ZIKINXwGHPbUwDWRoyViBh
	 P8H13fDsghhAjkGXOtaQuerngZbw+/9UoFkRiyG9Wjm+mr/GUfhoSLQ8/1KCdCVr/y0Ie
	 quXDGDavSBQAmJEa0rorldbt0US98zmXOkfUckxaw51mvVfFcTewPX2eJY7rvaNOVPcld
	 s9EwmR13kXSRVVhNs+S9/S6Osvfvkyc0B2mFuDiXF3gd4QJ24O5D30rz9ayK8kgkzrkz3
	 PCK9wIMekTq1xFL1tiIcHvDvfueQeOFuIFwoVnDhtNXClhFInY5lMUgoUQ6VEjMFVrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=n7RpT5kWnePXomPaQc/T1N9iLMeu3Hc6q47y2HjqkBQ=;
	b=kCRk2kFlQJjxJji4H4ZeObHT46R1rtC9YD/YIqnSUjDVuwQr1+XNasD7mJWP/mkfpuZO
	 KCBwt+2l0QFcstSZyv5ozJUDGHMCSAONGq/U4uXzBOR4YKWkHtFlAWzSr+3zNSKlZcARB
	 yeZ7ZGN03L8xP7XKy9K0oL9GcH8RHe/dwTsCHAheYONXJVeSFNYUSVTzs68eEx8qm/fsV
	 Ofmia0DtL7VtqfVDZCKyMnw5+TNk3xlwhrKJ+zsOjP3685yY5SasU3wWBEXwoqYq+9I+D
	 Cu6rSwuiNBM+U4PiWqhbqRykykFaMbShoT7v6EbuK1c1Hs/bUec1wAbsPI9T6Hpneug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VI2e0Ey1;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22394606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22394606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VI2e0Ey1
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a456f1491so1366356eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013792; x=1798618592; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7RpT5kWnePXomPaQc/T1N9iLMeu3Hc6q47y2HjqkBQ=;
        b=VI2e0Ey16ttjgyTYvgzzldam/B1KkAfKh4dhQ9cJpImmp5HTs0OMI38MrX73bqqqHr
         rG3mEcZYw7iDick9MQwZeZMeZu2TSB/ue3vSvcaJsxBHBQzRi/gAITIyj+BXg5zlfqIR
         GVWpgaZcXxPz8sWZfD6FXoUsStr6Y0kVuWl93X/9DZJXMSq1j7BXggwUfMHvqrowrDwJ
         09qLtyOzr0az2AW99cjKB/kIndoQ6GtwruH5fKsfjHJO+ldZpbRL/Bi+YMnNTJ3r51iB
         d+PsyqX+aCFuPouE2s6oquIOuWc6oDeGJObJ51dypWR9f8wKN0bNdHcQ8z8UlzLTXhKa
         xMFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013792; x=1798618592;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7RpT5kWnePXomPaQc/T1N9iLMeu3Hc6q47y2HjqkBQ=;
        b=N4LnGD7GxTEeAiMfgOWtMWzlOniI1VGYYl6vIhCCKhcigyiivY7Kj6Z3o+oy7RVh3N
         fuOWRdAgeFLejsHMd8l6yJhR7+2L7SD24zpvn3u+TVeyteC40x8gXt+l6jbfHtcrLXO/
         m9o12pfjlRjKn1uzPP/0xR/5S8iP5Lqia/LCvZ/AhSXMCE5R252u9Us01ImEzJ8xePZM
         YLgglknhYFF4lJi9BAM6zNewOHDAQtpeSEzi/DLRJhnSUOrtdrU7MCxil28sdoZ2qTIk
         ULgpxOMkKY1w4kEay1gKVqmXd2ONk3l4jU5RKuLSAY11n2I1vJq4KRzFjs9V3mfF8ioQ
         p5dQ==
X-Forwarded-Encrypted: i=1; AL+hErFGCnk4HtgU1LU92fVqpRLOEMERysR9HiWXnWDAQM+S+J4JB/vQ/gSHWvXPuLrJ11DjjtnDq2/PyhQ7j10=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3P6cSLeacN3zYmDmBebQJraZK+yLOgpLtmLv8dj7ME0T60yvc
	A2ajWsSEHS2wOSzbHIRWtmpXQAnvNQae/vN0/vNhlL7H8iMz0ecODUFQ
X-Gm-Gg: AZFdTZdSi0o+pcVou8N/ksPZGGd377Ew+fXY5Hrpa6urJI8b+O6ZsdmdrU5xsQIct7r
	dDgZa2Nc7XTDz6HIaDiaHsewIYFpVI0sgTQKtFBRAHOia2dQuVFpiz8R18K+Xn0z5BmETUWdLeq
	RsYnz9QHdt0X9UJAEBwlMkEp/kTFzogVi3jkNv5vWRxYYLEmKfoViVZn6WlmBLi9Hrh3hG3+vca
	SC3B8MYTGch6XQcLo2LYSKJxK269OXHJaX4Df/VZK9/RwrtnhnNXDNcFfjwujoqPMhfdBunaQdI
	C+OYjsvDd0jh/HE2LQ0LzjdNA9y4l2oBZ5QFhSZUbqPH+JglVAT/KTTluBcpR0+HhKnpmabCbwm
	n+CAI5MWsInztnzfhkIkzpq3nx+bvFLl0uPZY4Jk0sLZiNs2Lk9D6Tc4AcD8OMjyA953b4Mai+x
	jdX2a5u0YiUOljhX23YHUOc4AsPr0U61jQlSrRbevhXvvMu2tPC0Iq73qfoNe88PJNLJezIBtrz
	pRnGq2m3pO6CmWbGZhYAtoEORfGt8tgKIQo0RHBH9LHUjjRJj65x1zEQ0ZGzKmq+HELVPIpE/Pv
	84bIq3UrbguSIAQbh5/YaH+F8DTiUcT9HcxBQaoqQXn1FfCsRLz9CBd2jc0rcg==
X-Received: by 2002:a05:7300:6da4:b0:38a:68b2:729 with SMTP id 5a478bee46e88-38b277cf83bmr6279345eec.25.1798013792130;
        Wed, 23 Dec 2026 00:16:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm39488759eec.21.2026.12.23.00.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:31 -0800 (PST)
Subject: [PATCH] scsi: smartpqi: Free OFA host memory in pqi_remove_ctrl()
From: Alex Guo <alexguo1023@gmail.com>
To: Don Brace <don.brace@microchip.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: storagedev@microchip.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:16:27 +0000
Message-ID: <179801378753.3163454.197872259873600351@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

When the firmware requests memory for an Online Firmware Activation
(OFA), pqi_ofa_memory_alloc_worker() allocates it with
pqi_host_setup_buffer() into ctrl_info->ofa_memory: a coherent DMA
descriptor block, a chunk pointer array and the coherent chunks
themselves. The buffer is released only when the OFA completes,
aborts or is cancelled (pqi_process_soft_reset() and the
PQI_EVENT_OFA_CANCELED event).

pqi_remove_ctrl() frees ctrl_log_memory but never ofa_memory, and
pqi_free_ctrl_resources() does not either. If the controller is removed,
or the module unloaded, after the memory allocation event and before the
OFA finishes, ctrl_info is freed while the coherent buffers are still
allocated, and they are leaked.

Free ofa_memory in pqi_remove_ctrl(), next to ctrl_log_memory.
pqi_host_free_buffer() does nothing when no OFA buffer is allocated.

Fixes: 4fd22c13ad44 ("scsi: smartpqi: add ofa support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - 058311b72f54 scsi: smartpqi: Add fw log to kdump (added the same kind of host-buffer free, pqi_host_free_buffer(&ctrl_log_memory), to pqi_remove_ctrl())
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release in the free path)
    
    Not done: no reproducer; not run on hardware.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/smartpqi/smartpqi_init.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/smartpqi/smartpqi_init.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpqi/smartpqi_init.c
index 9401d9347404..2a39b286c3c7 100644
--- a/drivers/scsi/smartpqi/smartpqi_init.c
+++ b/drivers/scsi/smartpqi/smartpqi_init.c
@@ -9131,6 +9131,7 @@ static void pqi_remove_ctrl(struct pqi_ctrl_info *ctrl_info)
 		ctrl_info->pqi_mode_enabled = false;
 	}
 	pqi_host_free_buffer(ctrl_info, &ctrl_info->ctrl_log_memory);
+	pqi_host_free_buffer(ctrl_info, &ctrl_info->ofa_memory);
 	pqi_unregister_scsi(ctrl_info);
 	if (ctrl_info->pqi_mode_enabled)
 		pqi_revert_to_sis_mode(ctrl_info);
-- 
2.43.0

