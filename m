Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068668;
	b=Wap79WDzxNww44opMahVWxcgtl9agmcDbAN1Z2ezx9vkiFMgcKADuRcr36pHAU8ljoj/
	 22j6swFZUZiMMKAO5YQr3nICak0LWxW+ypATDeJmM7Av7iGPawZEbyWODQRTmiis0Aogf
	 ocGDeFSjaHbcaMegF+6TaQIooww6MByPzefC9DDB7w3e72KxIpDag42tWHxizxmtEkTyA
	 ATtmOw8XWv+7mes6d9VsSQWJdU/ASlZ8mrHnFwMZ07kyq6DWvjXGItOA5v3RmtYbHMEgb
	 U1s2/+l5siy2sdnosQOyqYpe+zZmjA5WFz33360F7smg4VSguMO+PTiV0t9R3BPru8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
	b=LUrsC2WjKcY+KhXYRoopRpQZn2u75/mLr4Hg5FnIg9Nh/2gFy9K5GN6i3NuMcaWxWIrR
	 iss/lnUw71PDk5j077l3URZOxG6LgfzlTMknv19dVnwkk/F8tqiGMmtCyDlAzievBzNa+
	 uWq+6lQ6K9jphpcyUwxHcFRliYhU/m3yPTz8S4gvaic23gz+tejPFHZuC5RUzRKxOyUZp
	 45v9ITioliQZxWvA49FjWAWTYgiHlx29HeyyQjc7Dnr1oWWnAkha3UGGUnXksLrEXyy5S
	 bZA1y353UCk2+jOdHJEzSMzcxwE4wLO1097OUPWCz2UCKA9J9MDs9l282GYmykw270w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=soleen.com;
	spf=pass smtp.mailfrom=soleen.com;
	dkim=pass header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=X4PG164r;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F15606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F15606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=soleen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=soleen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=X4PG164r
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db23d8892so11616312d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796068666; x=1796673466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
        b=X4PG164rqTwtyxjTibdF1tteyELJCUokAhycYIH5AVGwLBQINPAjV/CIPtWDcAiRrx
         wlogcBReQafCq80MhWKC/AWNDhTf44M2KYw95s286M3oXp+S962V8l64dbWc/egP9/1/
         e8yn86v8M+YS3s707wxWjH/CzI800N180nBMNVZWJw1YnPYXDwFTHL2ce5hzEjAUhat4
         fRejZqKu7bWHylkkrgKCuBAfmC5tCfYnF1m/u4KUVxRMS0Ozp1snPSpZBC1JIhJwYC7L
         SnCfyiggYcU3ha3k7w5CgL5BRy4unZ1QRmJE4BWhgNIpLtu8nmatfj0L+ygTmh9JABke
         18Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068666; x=1796673466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
        b=nd0pjTxskcizLKSK+3X6p+jkWVg8S7j8wWEgfI5sed8Kw30ycnpC6dBCMK3Sq0FW3C
         4kok4p1ylI+y49HWEZ2UbVrbE7C4/o6//ZrFQZXFN0tpaxkbdwEW0Ke7V29YaRPUBW6n
         dNchaZQ1KD1ZAVliTlqTyCx3RSXgiPcFjA6ZU4shPClMlRAwGlYEGGiSQCWe6Nreqym6
         yI4m6AVnrNLZbru3Mt6uMTx4BvC4uf4J8T2senHVtLn06RHsZiG+0OVQZT3iLIfgJRTM
         /EsEfxKyQS5zHkNsRMYF9Xv1IHDSywrCGwlB5w6KdCwjci15hEm/uGRJVlqqZoeNtAs4
         wK7A==
X-Forwarded-Encrypted: i=1; AL+hErFFsyNKrvHrElpxx03yLXJDrOHhlqVgh6xdNc+f6BZtXBg2WZClhWRBaot2fF5HeUTXEOSVjvxsdyodBqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+L1OyubRsne3bcnLtb1GPDhtawgEzHmgeF08zTzxtiX2scA/Nx
	yeemimgtJ7zb61ak1KEcu/UxXoP7BECuhY34+9dj4EBKRNYEQWNrjLnuYo/GdMfA6yo=
X-Gm-Gg: AZFdTZevoH2a8G7QEKIa0BYNHFfMQ3jszAvj4y5M4ftgw9E0uGWuf2i4Cv129w17mtX
	Lz+M/jJNZ+ZPUXvrQnw/lJIcNgONtyIE3TFD3bkDQQMosZHbyrIQe53JssUDWh+2WMgtrBVlqn5
	FOejlBywpdY74UCVEYj96fPEX42vqA6lfVCbRKpmdP5Fr8gDi3oC24L2EqIHCU1DZ3bYFDuFtoX
	JWlvIZ+kosk6eOlPTQCq3n69w2z4k4Wo1IK9S3P6RPHlzrLGqLvUZQYvQZixJQXDAa2nuKT2TK5
	hyPKRFRU6FucsR+SELv5+0VfiIgxwqBr7YOTlISwMqLkLKQHRNb5T1cLwwevsAgCoRP5nUyto1Q
	MtrWhWodhoWxtoIXqdMVY9df+aMr5UEOaUIPQPXvTo/bgA8ZSA6pO3HVGyVHSdm+FcVrR2OA3mI
	+HrNZrscLVBa1cSP5kv7NHBqj0XqRt51Sgj2J5cqW8KpB5MrBqFYMd8n/irn+HYCnV+RmojRBAZ
	tZ27sSuKoTLttufyvkalaW6PnzbKTens0iK2XeDwJp/NyooA0DpQNXXwjep+l/YRH//Pq3Cjb0S
	FVibgFi3DU874PPTteC8/EmErKEuVUR3We2fO4uEiPy/mgGU9B9ZBdw0fDvrjI0ENVpN3vbKOf6
	5OkvN7mdGWCJsHZErvnv8ln/kTRGrhw4kZhrrLDMfNgKNfGodDdp2
X-Received: by 2002:a05:690e:134a:b0:67e:64ae:90be with SMTP id 956f58d0204a3-67e64ae970dmr7566059d50.66.1796068666018;
        Mon, 30 Nov 2026 11:57:46 -0800 (PST)
Received: from soleen.c.googlers.com.com (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm15766501d50.2.2026.11.30.11.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:57:45 -0800 (PST)
From: Pasha Tatashin <pasha.tatashin@soleen.com>
To: rppt@kernel.org,
	linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	pasha.tatashin@soleen.com,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org
Subject: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Mon, 30 Nov 2026 14:57:43 -0500
Message-ID: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
UPDATE.

This came out of a discussion at the Live Update upstream meeting to
help sync the Live Update roadmap.

Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>
---
 MAINTAINERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1572f6c905aa..61d85c2a7831 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14418,6 +14418,7 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Dave Young <ruirui.yang@linux.dev>
 L:	kexec@lists.infradead.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/admin-guide/kdump/
 F:	fs/proc/vmcore.c
@@ -14764,6 +14765,7 @@ M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 W:	http://kernel.org/pub/linux/utils/kernel/kexec/
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	include/linux/kexec.h
 F:	include/uapi/linux/kexec.h
@@ -14777,6 +14779,7 @@ R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
@@ -15522,6 +15525,7 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
@@ -21553,6 +21557,7 @@ R:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 L:	linux-pci@vger.kernel.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/PCI/liveupdate.rst
 F:	drivers/pci/liveupdate.c
-- 
2.56.1.839.g22a8290db9-goog

