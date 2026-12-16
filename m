Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434291;
	b=PA9glOHv+3SqPcltrKgX/52hfdJGbum5YG5CYJ82RAuZRaofAm/vaWscZpAb6/MoTEv/
	 xLUhirgS3dKyWJVyJRKNJls1f0oRlUfq2de+kYwXcUnTlQCgg8pFJYcPl/kfRaJokGXKQ
	 eRgzIna9g/+/C2FyTkxfXpMb8Eg8KO7kMWA8nLoYDmaypabthD16lMqm9QC2QYhgePr4t
	 6cam/9K8a/vK2FIUAZWQuAx7rQDiWjkgLovLWeYYiYcfOkw7uCGYHcZHgl5+sTZG9afEF
	 oFw/D1kjysMsl6GvqNxno06BqGzWuxydFZ4LHxS5NKlRUJ/BvcQ6y5jBl3f90C5budA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vP42SdeDHOUq+sCLe4G2joEFFS378BaklTSun6vYeI8=;
	b=bwh2WWkrHG64ProjSa3k8uJiMK8dmU01iptLWg1ZenMneoZF9wI/QWZ9PDU2c7QXMbgZ
	 t1XbsR7ifB5LiNuCyVhZkCtZrjXr04O54izJAxwZmB7nQWueE5+nEP7ayKUlqYfPHQASm
	 x1hRELU78uMJVfNB7LI1fU3z/P9hH11iOfo/XP3KTtrXnp8DSOXi3ktwBcQIRszqMt1fe
	 8/oEjIWsblVfpknr/M71UyN9H9iN3rSctRG2NLhpFfUsAb/+Ht4Jjl8B7G0NxRTsT/Bz3
	 uKLBe6vxNZEGc3wzT/NMaA1uf4YqEecIysc0kjnk6M39P1RoZXacISi4lgL63uwvh1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxg1WnQg;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974DA606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 974DA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxg1WnQg
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so986756a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434290; x=1798039090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vP42SdeDHOUq+sCLe4G2joEFFS378BaklTSun6vYeI8=;
        b=wxg1WnQg46WKdVuT5V7TNne0zWShmFLi1V8b1CwWk+R1OrrdP/lIl2TZvDRGxiYuPb
         Lqz7EOMNOeaBZ73KHFNhcRNSFBD75Ka7q09IAfd05n7ElEpFBkISsgR66tKkDJ45y1xI
         9XLjWK0rAzL2nqVrsbOMW3LhtkmE2wA+Fl/HWHD68Y0fkZtk4FxMZ+7WR61ypzgMACrV
         ys3fnhxeDY8VUPvQ/Qx+9u8TFa51QDLPutl4cvhLAdI3SiSwAVMkMaICIIXmVEkEvxSX
         U8eH+5L2XlG4tO00w9PUbsGCKmmuYaZzjg8vgKd9dKCfRYh0KnA5c6ZZ11m814gXGOCS
         YdQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434290; x=1798039090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vP42SdeDHOUq+sCLe4G2joEFFS378BaklTSun6vYeI8=;
        b=DxfJzSYNzOQ3fUT2LzFKwIiARO/BYmXYhgPxCTpvEThhYwYeIPLWX1qVMXMQwiLjX+
         HZX/rhg/A+vzVGdE20ufhxcWckxcCDfXmRf6xCx2outeBmzAwTosgUb0Tg0zkQxN1S+n
         PeqyehIVR3mMvTCxVTDYNZJykC5v4RO9vv4mo+fq+QJMozFZok6qBHng0C6VkRzWazIZ
         5V0kd1bk+RW7MYVeklKjY0FP8BP88SBAMwoUKK88H3fUS5EHFFRMudhgy87g2kKc1AS0
         EH3iKABSIPMgOK39v+YcgrQBDG2AiotGkvpi5J6DsbdwuYCSKPhKePQgMHKIY53H6IYP
         N4Nw==
X-Forwarded-Encrypted: i=1; AL+hErHJ9jQSYEwS1mJAl1bo2LPKUiNamE0Ow5AFb9fCIbg2o64f/nHKxEH2PZW1fEoqj5KN+iKZQyROM+NkVSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnWdLRplsFrChVhqe1M1MqdCyxQRG4fXRLbX4rFIk504X5WL93
	LvxrgPrzqKlymJILWX0S4nefvNjU51XKO9OnItOf9WJNrPeo/IioafWk
X-Gm-Gg: AZFdTZeun0+BEcM94yL3/tY3YA7sMComDv2NXj392MeoVvmQNexUezEw8+GSXJut4Dv
	NKATSgMT94krT9IkZf9VomfBFeX0INw1sUZdQeLhtcFWMe69TkGW1Zsnz2tpgT8T14NrEExANlt
	6un88qx9RDMev0hGOUJRmkY3YlEPx17dW3FGi07zDAP0jT9h5KKYKP7u4Si+ZYeupWvLQc2Wlsn
	aBunxznNQ8jWGvDqwg+IOhaGN2hLaqOxYRuQ9QLJFqFMw/4ioar1IvsXMph3je4yUuGPPqQL3Cw
	yAB2mDJRsoxllL0iABmuKX2oLPSLdQS+F8gl2NgU9fxtSozHM85KbWBIscWBUjKghX11isIWP7I
	8uqYt+gW4gdo0FANI4funShR2//V9q4UsalK7Tm3hwlQkSma+J8dpaQpRuY+4u6HggVvTkCk86O
	8OtpLULpmq7Ouu/1YNM3WThpojQ7YeqEc07ENkwKvYGzc8atalHmJxoDZ0OZUivl+S4pTq/D8/S
	WNhn8aa+zvG4NHqlQdGKt2Qc3wdHcrDq62tW/+do20XAIUjln42VvP0UtEdfx8Viwtwg96REic0
	LfFVp0vBTW7uypECoH0/QBPmDK1xMjrCPwA4lQFUbo1M/j57GqNTEsaALzGrKBiz0It+ppNMGwY
	rqHZQmEVSKYhIyJ56uIQrFGZmuHP950YBcg==
X-Received: by 2002:a05:6a20:2449:b0:423:116b:9e70 with SMTP id adf61e73a8af0-428307ed81dmr3213099637.33.1797434289872;
        Wed, 16 Dec 2026 07:18:09 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm1609663a12.15.2026.12.16.07.18.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:18:09 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/amdgpu: remove unused doorbell_ida and queue_id_lock
Date: Thu, 17 Dec 2026 00:17:56 +0900
Message-ID: <20261216151801.418652-1-ekffu200098@gmail.com>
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

Hello,

While reading the amdgpu driver code, I found some unused struct members.

Patch 1 removes the unused doorbell_ida and max_doorbell_slices.
Patch 2 removes the unused queue_id_lock.

No funtional change.

Sang-Heon Jeon (2):
  drm/amdgpu: remove unused doorbell_ida
  drm/amdgpu/mes: remove unused queue_id_lock

 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 4 ----
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 5 -----
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
 4 files changed, 14 deletions(-)


base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.53.0

