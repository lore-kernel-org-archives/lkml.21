Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749020;
	b=YkfKFE2vmOa21VtUmdClFSLFp9P79qwLkYg+BP/5nkhPY5pI2pnuLZR3NQjuwOcYzoaO
	 HZlQKz2xZEeG7gjq4MFHG5VrIu1nJQk8SoTp6zv4659jzYsKHlPxE/wPv71lD0pXZ48gC
	 Q9WjlulqpkbdYvJCCpxoH8Tva/2hBHVlqLAzfAvf1uHxyhOyNHWcjfPZF2XwL4p/kXjRD
	 i8QdI/jeS2mcOawWcL13IMu5ipSnH5e6NO6KJ2yJHjWJ0tqxutWmNnh7AU4CNqrs2AbUl
	 LFym3BOcedPLFArAbaBhCOxWwSmmN1IqUTZwJRR+EqW52vOVVzlqu5EsorASLIOHWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rhU046csnx33Leyw7K/JGfmkQVIH4nfzKZYrOPt34fE=;
	b=LU+O/+mlX/CpuPqB0gQru0g75UXsnvYd2rYiQADcdH7QaPEXroNOluEuIdxRhy6I/qMk
	 AnCPjWPzX5C1UIVvaUSVo1yRyaQjaNtc6Bk/MQ7MAxtN580ptmmlTJY2vTHrkoi92hUZL
	 SCGEiWMzzPJNu2EbptGAk/qQd4NlkjWg4esRWZsclXTrgAqXhvRnFAEWR9RdjwB8wrGtw
	 4SVlrNwAZVXwjLkUE93JZ8H1gOpikyPKIwEbcVmX3D0NIXS6CmzKh22Be8N8mdZU2fep8
	 g1U4UeihcLveColrLr+HPE8SbCOwEIWtw3ByCNPj8STTYw9iz4qAzptNR4iTyDliX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8CmVehT;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A602B606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A602B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8CmVehT
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce13249fff8so610487a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749019; x=1797353819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhU046csnx33Leyw7K/JGfmkQVIH4nfzKZYrOPt34fE=;
        b=t8CmVehTqkzr+wgOBtbk3ncfE9a/QPXLiJNzfTPlJRv56ukPwgjl/zgNgZ7MQLvHc6
         1TWIRdZHMVvKhKBC2q+SdLYE01Yyzfic3TBjseAkLrt+uEx9nEy26HbUgdxIenteZHE4
         t9Om+kQyBiUgBfc265WQdTLGaqTlMc81KKvApQf6yf4KTaSNLwHicB3nShGbQ29O2pTP
         sGgNUYk8dmFuGJKukDgae4Q9JJRjjZyHdTOsk3r/Wrg+oEI0lIecnPoLSZnuVRPR59HK
         sCnwbB+Ne5LSUMJ2kb252rxvFQb0OPIFvjLmlVpDV4w2rz9v5qWbbrbA9bdKwjqHhUjj
         5Wdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749019; x=1797353819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhU046csnx33Leyw7K/JGfmkQVIH4nfzKZYrOPt34fE=;
        b=1OtEpDXG61s3VY46L32pMg9JOr+YiqivOpNa34/l6DLy1mTUgy1AVjWRfeRwIY0cyU
         14hjwJYsG+5v9HLXoXuo425aCPQT1nixiYOZAaZ1lfcejat4xRECUE38WsttVsZDa0Ro
         Ad9zYiImBnkLaiMIme/A0fXU7IFMLKXS3YP/5N1t4gL2HMjPQZs9bISZhlK61F0XpwTe
         8MOAMZlTMPJ2NBBuU7/t87MiM3c6Yj8CPMdYW/yuTi512ou4+aYPuzjOZ6exJJyagxJK
         l4hzdyQG61REX5aGgl4093Gn1NSZN3e0kwol02jZTGe5fxiwlbepI2ejXroLoTF+H75G
         yoRg==
X-Forwarded-Encrypted: i=1; AL+hErHualLAabqidB4V9xS3+mXZAArCrKl6oxqJgEV9Qh9KMqUGhZZvJu9NeAFuTIRjrq6cHSphaWvM0/BKS1g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SdFxu8HmjCrgh7k9Ljix7KekWgDRPmJv9bqadW7bfwVTfwFKH
	tB2Tpf249poP7R00BcsC8C+gQU1/rUlk9h3sROCAViTHaSWobxiNBOxv
X-Gm-Gg: AZFdTZfsC/HGSL4yZjW/vatuhokEvPOc8Tpoj6Gk9th94M8R00VVj3BXHIsaG1kOLU/
	jjxmN5tKpO8KpxjvmFddt9Cd/VhUQuilaLbBCUJglaMZBz8lCixeACj1+7uiVcFqsfKXCgqXIFY
	7Gm/42i3qSNOnPxRhodrwE3omjreROWNBTUKpQB49CqmfvDSieP3nfq44/4E37+Hn5Cmx+gAwdn
	9hSptMV+u0tnnH5thOlPwpsOiIJy+tN6RMJFCSwzKKutsR0v2qanM0ve90WSAbGd1JnEt6O3hO/
	8X5CNO0oYkIECudr9O/KBeh5Gsa23lMXb4BBnXzovKjGqfqdVMJUK/IPiQHg2ID2i5+3iGfVcsn
	8nc0NeKBah/PDHqIHJ+5UFvPfxkTPgDM72AKmS9TC3YpT91oxLZIENEAOXnkUEKdjeSP25WzvlR
	t/xZUCL/YHBLY0XPFzdZUiZNoZetF2DzKoV8lmTL2cPlsiSIhTnAvftMusKpdBmiwusXqsPPY5z
	nHBs0wPJ8i1+wwxQCufW/eo7a0T//cExPdFhBDS7xV+K+tcY2BdxZdXaSqFaN67sZG747ViLRfx
	7KMqsw3s1bQg9FyTx+8=
X-Received: by 2002:a05:6a21:3287:b0:3e2:28f0:b360 with SMTP id adf61e73a8af0-41abea5ca8amr2769199637.0.1796749018946;
        Tue, 08 Dec 2026 08:56:58 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16644060fsm1734772a12.30.2026.12.08.08.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:56:58 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v3 0/2] USB: sisusbvga: avoid prolonged initialization on failure
Date: Tue,  8 Dec 2026 22:25:48 +0530
Message-ID: <20261208165550.446651-1-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260907074308.109603-1-ayush37735@gmail.com>
References: <20260907074308.109603-1-ayush37735@gmail.com>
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

The USB core holds minor_rwsem while invoking a USB character device's
open callback. When early graphics-device initialization fails on an
unresponsive device, retrying initialization in sisusb_open() and
continuing through every step in sisusb_do_init_gfxdevice() causes
prolonged synchronous USB transfers and timeouts while holding
minor_rwsem.

Split the fix into two patches:
  1. Stop sisusb_do_init_gfxdevice() immediately after the first failed
     USB request.
  2. Fail sisusb_probe() if early graphics-device initialization fails
     and remove the initialization retry from sisusb_open().

Changes in v3:
  - Split the single v2 patch into a 2-patch series per Greg KH's review.
  - Moved version history out of the commit message body and into the
    cover letter.

Changes in v2:
  - Also stop sisusb_do_init_gfxdevice() after the first failed request.
  - Verified with syzbot against the reported reproducer.

Ayush Yaduvanshi (2):
  USB: sisusbvga: stop initialization after first failed request
  USB: sisusbvga: fail probe on early init error and drop open retry

 drivers/usb/misc/sisusbvga/sisusbvga.c | 133 +++++++++++++++++--------
 1 file changed, 89 insertions(+), 44 deletions(-)

-- 
2.53.0

