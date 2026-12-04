Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377419;
	b=sYFoIJvI9dOu9vf2Lrs9c3Gp7PUDNdAvHr2CREAMW45k5QugN2oazglIlbfIA1PiycS7
	 vMXM0+kOSjdJW1niDunECGCAO6v7JeqREGKAoqXA2GcqXlZjNqg1akIoR4v5Gy6iq8VMB
	 pzSPJTDGgHj9SMtKX8jpbKOA7rW4/kRz4l/mIeXiLlZHvLx1jMnpOIr7weemZGjtIKdaj
	 zbDHA167zXeDJsNTPeo41yHkFrxbFWXnqdOdGZFxOD1Pwc8NGXaZDbavh/AWun4GoiN4L
	 8H9NICvO+iDttShVzQSjFq1xZNn4OQLfmCv8DEG/hlBLpj2eQV3542It+scN2S0Y9rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QeAofh/BpQd/QKvt1TWOSnbg3xWGiRpskbRlxSY3NjM=;
	b=j50R2i4W+RGuFIWIoQNRo/QV0HkkWxwEvEfmoK7ebqaivJ6nlAVQ8AzQEbFwH5J3mFj4
	 ZCErPNxY7BN4Lu76e82C+l/T/2ewZ+fFzUMrad2qD6A4swMgJtCwujNYdbGePbfXB7VNy
	 LM0EUsZcaAFjT8Sr77EFh3/tFEtctcRlPJFbGAjnQxgsWwF0sIE5VNNddG+SoLPOwZVHp
	 MOAHBVqF/Z+sVbZ0dN5K08NR6XJ975gp4cmh8Dwp5Xlrab9LFGU0hM+vBGYpTyZN5bjrA
	 e17pJopT2BwWljdF4bztGRGph83NuagIR+YrtS7w0AGo3otYtzTvry0AnxNLvmY51cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBSCjgXx;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6521E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6521E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBSCjgXx
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so2953015e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377418; x=1796982218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeAofh/BpQd/QKvt1TWOSnbg3xWGiRpskbRlxSY3NjM=;
        b=xBSCjgXxjJ9FG0gMHm/sGtRlAU6w9gNaXNf+z2zNQ0pDCNJu9SQWSA4fnGSyvsjg6h
         B0K6BdOYuqEA6c8GuhZ13hz3VdT037C6qtpuY3Vom5V7FeaL98YxWtsRCMj0O+ce/xrZ
         B9nrDuxNGC/yRgRfKM3fmVY4wu5exAQHpy56S8CtA5Sib3/VB6cJobBSacOVkz3kR1Ny
         GWO+tVpChPrDUbjvqBrUATw6GnfjHs7f23A2j/hIdtwyibyYSpvdJiUH2H+OR3ZGQZ3D
         r2a0Z+FrUwITKTUAeoUosy7X409132aUi85V0xy0ynbvm8dCwq4u/Fb6kJVFmVoWdPEz
         NC/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377418; x=1796982218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeAofh/BpQd/QKvt1TWOSnbg3xWGiRpskbRlxSY3NjM=;
        b=a/CNSX9WLzmkJaNRsglP9K+1ViK8oHfdJ5KJzXMc6LmtoOSR4BL7fjF3betSSw/zRx
         YRhfclOgNJ/EMAjLpPaR3EjXqgtmLAnJYRiy+uT1J2u2VEia22TDasTWbp0XvZN+uml/
         TxrctYyko6d5SxAS1UrQkg2p7fb13h/O2AwhXOjTQO6E61286j+BuIo8Nxd9Teia+1l7
         kclQsjVgsvS75D1QTpaeLP7XuVkTOpo1ZPKaoBIzc+yzxdw+YON8z8tFoPOnvxv/EMUa
         CUq4XJN+gz22Ns8ItmPXhrMAiU6rnZRBTROAFz8TBuCAjNk+NvYQoqaLD60pW0TStZip
         CmMg==
X-Forwarded-Encrypted: i=1; AL+hErEE+dqQCDd7wmoWQnMK8v9tQFe1VmJxT9IxQuevqw756jTW3a2HoJa0L7ENbSbcMCdje19V8PeTYMuWXGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hg9uQz4niEFpHNMCmHSytyYfpYDehuuFYuHF/YZnk3Ohv8ME2
	rfi0x2E9yqTEC9ET8xaI17z1ohENf6dMaZsf7bORfRZkSLmpPnHM19wA
X-Gm-Gg: AZFdTZffH7+mHqxWMTcuq5jcQ1EYIkvUrWr/4AQDDptG6b2hjBzQnHBrhK2tmsyxf0p
	PeYFqL4rV2hgx3RNa7Qvh9Dx/bzTPAdQjTPum6kv0a8D5+/CSM8xNyz9zGPyKLCyjFgmPjykE+X
	oDkdghlmsKyT5TIinc6MV28ir1Zv75k8GxitE7rHnVCXa7Y01u0ySmk9KFZvqzehocshhs1b7aj
	B0IwMoefNCAcSwjLvuF2ey0RDGdwkRiJ8DL+ZUrOO2kCAVjcy1sBeuUcL5LBR/xJ0yIdNR8ditn
	QVxzrxKC6TcOY8Y0EErhKlKLq3zFJQhjzXQxl72LWhAuGQxK2oiO+VlDG3z0dEnfEJWGMEHMpne
	C5CM5kAMy7+d+nV+K/rUmMjvVqDvAdtKyFsyjIB7i45UC2Od88H+cc76rNscSbLKBl3lwHnOFQz
	hARgx9vBVlzTk8Pk41Y56PT9emym0oeak5OhsqgKnKdcbeIzIx5bfgV1T4vL1D9HE9NtOIjNHjf
	FPZkS+d/ROtR3z1GH5kEWa8XTyKt8oT4mOG9miZLVA5R9COpkwJR2ftZY8Ml47HflL5XAsCIAAB
	3XG2VmXLjcK3cXC3i3/CMZB/dz0LSQ==
X-Received: by 2002:a05:600c:8719:b0:4bb:abe2:bbce with SMTP id 5b1f17b1804b1-4bbeb8ee94bmr24057925e9.29.1796377417800;
        Fri, 04 Dec 2026 01:43:37 -0800 (PST)
Received: from thinkpad ([2a00:1370:81ac:4181:10b1:754b:3cfe:5139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm40904295e9.3.2026.12.04.01.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:43:37 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Zakharov <dedemorow@gmail.com>
Subject: Re: [PATCH] selftests/x86: Add a test for ia32_emulation=
Date: Fri,  4 Dec 2026 12:43:22 +0300
Message-ID: <20261204094322.92475-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125120226.1120235-1-dedemorow@gmail.com>
References: <20261125120226.1120235-1-dedemorow@gmail.com>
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

Hi,

A gentle question about this patch, sent on 25 November: is there
anything I should change or clarify so that it can be looked at? I am
happy to rebase or resend if that would make it easier.

Thanks,
Andrey
