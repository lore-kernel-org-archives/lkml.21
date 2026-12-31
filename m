Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756004;
	b=ZS8SnE17pHpPc1Sc5ZZ81YYCSSL/1SVgpwrfOehHCVXgKMvsb8ARDdwKl902lzCQ+m2U
	 FQQw4xHj33ih85E4SqqaZT6C2pLbFKFIvcmtj4pIb9mANua2uLL76Tp60hcxChPqqn96I
	 5OLg7ae/HY60ZmRYT+ZXa+bvC/R7rmRtErlgyG0qTTIuofT2Ptvlf2Y2IB50+JJ3HKi38
	 2HNTSIqOH6Yq9vjC82Ji5RRcMpfyngsw5KkBSI/QltvttF6aMh4bu4Oo9RN341H/BeYYs
	 MUgfT0M1RVAzFWCsM1G58fruf1/yOHX40mB+ba2SBbRh9Q1o6DsoJ3XlETxtub8ePGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
	b=J1tGvo1e3Hn/HYhGYTNlIrWPdYgpBd+cqIzYyPz56buHHaD+RWdftDP0QKt33tZP4vxz
	 JTEwsu+k7sFMy+AIv1bBnZCGzt2txJe6xjGTB7CWBrce5pRMloTgUkafTSjdw3mpl8ONc
	 Z02fAPJz4YNLVmzWnaDhZSC9qhgxmg8DJ1mWfsDDyuF7fRCCSxIpKD8z09PymQveja5LO
	 yMOyIUkvLj8xJmhBvqIWvZt4CTTh+uWJWBuix3X+GSJfV5dlfJs6D18NKwLCOT7MpwHIW
	 50CI5GtC7wEO/jMh7SB16ElL7IRkd9NrpcmzjVCDicKNgwT3JFBrd8Y2Q9ARsuQhd/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD7o2Yh4;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E12606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E12606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD7o2Yh4
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ec031ae62so4524854eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798756003; x=1799360803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=aD7o2Yh49FeGy2bSG9znSNAtz7z20pURqmYBBxcoLzFqxaORpCChn/4SNDFAIm/zSM
         /mTFY818xBnJrzL11OHNGtRXcFZ3zPnNBtdHU1tY6pDosxY7HIVeH56FCmev+bpl9DU+
         jmXwHjtFbEYH3SlqDjV+OSxqv0RsSEutBHbF048MfzOdTeHr5ijOC4hv3DfqBHBr1wQx
         PV41flhcWDfIdXSPgGLSGMTAzlJUzLTPaq4G2E/FPlR70ocMvmPuS5PjUySkE/YfCR8s
         F5XuqH3t2FJ0nYXLxDl8igl9/8j5jN6O7AHiNxu+k8dx7KMPySCopzOYuZwdo9UiYvov
         n1Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798756003; x=1799360803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=w80FgcDtoB5u3JF+XxLkDp1AgqSMkqZ7RgRD1VlF5Sf7bL8AsenIs2D0auCWVMvSsM
         hvz9unTnaJSCzALaBG0Dy0A210UaL+bTXN9was2l1I17kgMRhqIiY+kYge/qDFH4qpDq
         IneOJRJ2YAHbE15SwLeUAx4Pk8CK0oZCCvnNLFL7daRtqjEaM5/g74WAuRd2MVxwyUxQ
         AEkLQWXvKVHjj+tUde+j0ltshVUbQKg+i0/jN1DKOVUDabMZVFcBvlQJ/xxaG3rsl7rq
         QSaiHrCto3zdY242V2XDShX4dThae1TJYidPwXs15cNsBleoEgtBzv4ZCyVOZm8gSWcN
         rAdQ==
X-Forwarded-Encrypted: i=1; AL+hErHpRu7ZUxXxFVaMyxi5z40kbBqEmdyY1orz3fcr5hGtd1o9uYsM8iBT5Tf4bEx/0gbgw+8uW4AAVhdh8KA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjsAu2Ybp+RkCSKCXcvwSiMN7w1orbF//PnsB9jfnmu0IChWGC
	LlPY1tDKJlptmKZLQU7m80B+Esb415magzYuA4v00XsNA6vrSH/EPXQI
X-Gm-Gg: AZFdTZem+sNzwCqsMCGNyEQtNHPE0hHfbGgwpdatjPtioD02nJbgkN4SpdO1tRwiE2q
	0n7H1Z0iGYChOLU0ap+MxZ082bt/d0679shJ+WdRI5FSvHVLQGNUAMQY7A2lkCcRMl9rgFUH/Al
	auPC19JLU7zNNeKy9yqr+gKCa3yP50ZnQPGovJGzrT5K4n6TM+bMagkfV6SpTCdrq+nKTqllIZf
	cXCweFJTdLm+0uNcC9aAUfyLpYPijeMrib5ZPpP36URnyEhmzeWCch/1MR3/j2vL82YqkZNBW2g
	SwrK0vhTWmoJU6lQQ8y1AdwSi806CXpQt6kMzaUw9VnKqJrIEQo4Pv56MBUJ3hPN7l9ZgkNPWda
	t9FEN/UtXRMd1zFItbcZYzlQDl7DB7XjSdnifWdn6lLBefJDXymymfQJ+D98nwBc6yen2OsxJ6I
	q32VP1K6K7alU+y6KiLU77iNml1KyeUtPCcme4h16Ol/znnE/8iqfx9KfQfuWCkOBDFOIf6+kQR
	99QyL4g8L4EYukwq9eUXqjkdtfdZC7DAiSB7Kl4D8rP8L+UVJppByMhhqz6FqxyYUE6nnPugMdk
	QOvcFbnrPSepqhP53++5bsNofo+NIUrLFJKtgVlLBMhBbiNqOmapoK53pAEv4Vgw3KJhFbBnsKT
	QHd7ZOvxCQMj2rcOL3A==
X-Received: by 2002:a05:6820:201a:b0:725:897d:d877 with SMTP id 006d021491bc7-73ac7113273mr21671544eaf.71.1798756003538;
        Thu, 31 Dec 2026 14:26:43 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm26027079eaf.8.2026.12.31.14.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:26:42 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 16:26:39 -0600
Message-ID: <20261231222639.161011-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
References: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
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

On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
> Huh?? What does this have to do with the bug??????

Nothing, the fix is 2/2. I only reverted this because nothing uses the flag
after that.

> NAK. This will have a user later

I can drop this patch and keep the flag if preferred.

Thanks,
Danish
