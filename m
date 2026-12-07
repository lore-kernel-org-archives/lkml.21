Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648601;
	b=odqx4YLiLmlGHJNuyCtncZPIRub1jfunzE34T5j4mbrIlYbJHBLgNBhg5LRz1HZmM8h1
	 DKUI2OobyyU09ZiB+8ZwJgVtWTF+3TMt5C04A5lf6VmlIVEv4+tcmMvJzf3OQH21gt2vG
	 d8mtLFQNmKVSyVTNDGefbtiGknO6B4dS+AX/f1onWAOgZZcpDSRycz7hJM361BrQ8b9/A
	 Ye5hQSirGBzgQoIic85UU0J0Kq0pGodLOJhpljhgmDJekF4quYsmpOeBMsg0OK614nPXs
	 nxjL0Pu/bkKDxO1/GHblUmtO2vVal8XAqxOSlEqx6aP0bPAHqvYCWQLKwTZgfB+IHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vkWDdhsM/rjjF8oEYusrtOo7yRRV20koQ07QW5Jqtyk=;
	b=0O6zLsPsrp6hbvXybJXJr8i4eY9X44Bx111+lsJPN99PjiNQv7bjPt8G5yLLRqlQBEK0
	 HMu2HO3J78fFCtmoOBD2VkygWEURnsmj9pvPwtrAooi8/TkFg+8jG9tZrUYlHq/ojCc2u
	 bLHFp/h2Ke6/X9Iekb/NeC2u5TJfudHgRDfZRTD73FWbHn87t8dazmMfQdppnD3XNwbeE
	 FkLqBPuViwxuMLUzRR/ONwLkJvmcMTzA3g94gGQ+04lrNDOVv8hez/zFQEmLVz6N8/VaY
	 oTaS3ZF48dYRDP40h+3CtQ/ZwXn4yAvD8SX6U4lusm+E+2UXFjd3ZIEqOz02lcMLTWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="APn/TBlW";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB9B606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB9B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APn/TBlW
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9495d543c42so299350685a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648600; x=1797253400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkWDdhsM/rjjF8oEYusrtOo7yRRV20koQ07QW5Jqtyk=;
        b=APn/TBlW9/OB7Y8dlKmqHHsFwo9JyXyhvFn59WqcPLmw0+KqwE/R8No3octH4vMvhg
         olErcmLo4797JWnZeoB5QCiADGd1vtRwLFiuMrLBaEDwMkA5maFFbOJeUuG011bsiAwi
         0QOtR2nOYer766n3ZVsUG0Aybd57nANDoVNUINYSV30/Dx9g/u585ybC8WzsTMk0NE0H
         7iIBZgbDKlp2wwbqMp/wW1EOp8msaXK8qDe5VVugsntGqc1Z6l10348QGNA+9FlyTdEz
         tcZVATbYhJte0/1tZNTf07QCw0xSN+aNGTIjLFWsNgHTIR2vNKWRF270+axeyI46tKmy
         uzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648600; x=1797253400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vkWDdhsM/rjjF8oEYusrtOo7yRRV20koQ07QW5Jqtyk=;
        b=u/G0iV8EgQGVpp/IduDaJ9+6KUTASv+XTzk4S+tHmq61qcd//7CdMMW1wZFizPR6F+
         j0gTLSV5MRnNS9ZVO+t78Y58D/urL8oxFJlljZ8FjH00rRNknbQx1EyDX8VfkW1w+oe9
         uxTNOkHRs8NWjDvt7K70eY5U189sKcactSjWXQAKSLPJY1QVUD/CiViBn/zEkeTanPbA
         m9YRrbBoMgZrPrkGQzLXeCPMD81rM17jEC5VIN9zvAA48I7WE/awcZrLyTM/uXDBEbNG
         2H26KfFbJLdk2cwzyjA4pcmCMVMdx0cD+SDUvJfkKz1GrGxqAyDHpZEoevTG5BX+Cjq8
         aKdw==
X-Forwarded-Encrypted: i=1; AL+hErGYkeO0mOxhfgdSQODkxR6s2HHfG/d09ftI3yd5Kcs8BbiEMsAO/en6qO+24ykarLBjZeAJ1J4gjN8cYQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TTL4EV/yZJ8FeoYffPwTV+EZpOu0pqZEVKuk+Dm+soUWwPy9j
	GYXrXZAPE1BYDLOQScK+kK2UsVL+EOYzGokcZMrcKYdDAqbc/4abEsvqwgv2JQoQ8/OWrw==
X-Gm-Gg: AZFdTZdZjrufnxfQXFRO1VGrlv+onNh8WRK0y2wH0SsGa424mU0x15CTfr6XXmXQZg+
	ptvbYLoALhaopC0RqlsK6zw2DJ/4LufFuMpHvZCEDsBKkI14RGNWp0a3UM91QZZzZD/JdKm2N6l
	8dylomH/V6SUQTspXqCu6lY71g9ygHVlbuffBAuNntC2vV/Y7M3CYwEVWGy6TirLiTyDfv16+um
	Dot48izAzoVZAPT9BRVmWAObFoZNrvUy/WdR//Q+BvjQmid/uySWmodLXTmnv/Qfxv+ynkBhPHY
	itojkY/CBPJhmfjZEOQ5I0ZPyC/efP6Aox3djyZz1atM4R7zVa6/HZr3lMK0dLZRE2hPbSqyy9G
	FWlaJVimuEz2Y1NUlh2N7dI0TudctVDqmB0bCvRQ0SJDOqViTxSiWMqrz88xDnPjzc4+4/iuZJd
	oecaBXr+3XiEGSChuSsLnKP8P3FlofJxCJSFNjVqwDW2ny/2LGy+uoYEqPNrDldEnKp2zM6osgD
	3s5JINaAX3uKZzYLqhsyxRB+asgxJ/q+oWHRYXIZxD2wopgz10iOQ2gsx+rbP6nAhsGFmsc21al
	x08X0n+zIfzDUZPRxUNWI+6EC37tOr7gNqqnOL1X6FsZ+RQ=
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id af79cd13be357-94a827dd6admr1454378385a.46.1796648600437;
        Mon, 07 Dec 2026 05:03:20 -0800 (PST)
Received: from Gentoo ([145.63.172.185])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4eba7asm926861685a.28.2026.12.07.05.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:03:19 -0800 (PST)
From: Bhaskar Chowdhury <unixbhaskar@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Cc: Bhaskar Chowdhury <unixbhaskar@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] Added BUFFER_HEAD help section
Date: Mon,  7 Dec 2026 18:26:32 +0530
Message-ID: <4d1bedd54351412c1d766958ef491b6ca491ab42.1796648184.git.unixbhaskar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796648184.git.unixbhaskar@gmail.com>
References: <cover.1796648184.git.unixbhaskar@gmail.com>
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

Rudimentary verbiage of the purpose of this variable.

Signed-off-by: Bhaskar Chowdhury <unixbhaskar@gmail.com>
---
 fs/Kconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/Kconfig b/fs/Kconfig
index 7a29ad91dd27..c57e2eef47c5 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -31,6 +31,9 @@ config FS_STACK

 config BUFFER_HEAD
 	bool
+	help
+	  Linux uses buffer heads to maintain state about individual filesystem blocks.
+	  HEADS UP Buffer heads are deprecated and new filesystems should use iomap instead.

 # old blockdev_direct_IO implementation.  Use iomap for new code instead
 config LEGACY_DIRECT_IO
--
2.56.1

