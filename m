Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598365;
	b=OZLM/z0/KP6/09OEa1bOYZQlCNsi0eAVCErBlrxer40p3f4lsX3DKUUSHPdcdD9W9noE
	 bzkYzUuTEsiIrtr+kqT6aN4fG7T0iNNS7EA3K8Dzi2oh0v0+pL7xYwUkLQQRM1hWGfL+Z
	 8I9l2MCasdxxcYFBGZeuk9gS6wY5IlGVdp2sNbvCj84Qt5DUBvFUjsy/DewA5zzkUbvdv
	 lLzgw/eV+iXhMgefIDQjWS6Mt2ntihU3iKsI9LNorhqbSmfvgkFcEoJtyDYN7nq56FYC+
	 jWRLRRAAio7R4ydZ2fmeG5tJX7t1FhnG6pL4nGyBCuogxZFgqZCMleXLotzRlz/sraQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598365;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=opjV9UIHpGIuBSQ1wfgizxpZjWrZ7q5zhKudsLA/4QU=;
	b=pnc+UiBgKkTi3bQ/158fZB+fVJP5uf58db3pcFA0w9ZmKRLKgdmvdLnuRowI2A7IsUMw
	 oB6+BSL8Y6wyonKyy42XVcsDHCbxcYq23wDq0DUN4i9Opc4BFypcu9UmoueNxIGGXagde
	 At6vMSlb6Vq80/akm95w/mu1ZJ0zVSU7Tq0Q+nypnIUg0srshf/JGSHP+X1KW/HHFlGwk
	 g0PxDPmJ5dXZ1TrSZpQT9lPG7ovE41IPbJY4kFFM5wLQ/fF6C2uDEwO/9PdMUJkvCtyVG
	 3xOrGzrNuADuRmD/sthD+X4MnEIvAnylPWXnSsIroJec0ouPWkxh91POQ0cAS9R28Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=MXN6feLx;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EB3606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EB3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=MXN6feLx
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0CADA1780A7;
	Wed, 30 Dec 2026 03:39:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798598361; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=opjV9UIHpGIuBSQ1wfgizxpZjWrZ7q5zhKudsLA/4QU=;
	b=MXN6feLxsTIZha3WzUmjRt5kvp29sP75AfOO7LBOig2jiIxmntluwLkzLQg5Tqpvi6Y/KX
	jX8w7+/fig9ueh9pSTrFrCDPROHLDFSaNPkcNjKdopJYBp8QIjiH16FTfeCfEfKbw7i/Z8
	uzkCP5nDihrC52R5NAOFadskQVGCYObP8DNT3VAacfUTb3p0VVOC/hLVQROGCPzOuiViV3
	ZTSV4qBDnaLnlaNCcXfYPi5beWmsjo5sH6FTNCJVU2DHriOHRCTxAdKWAyKp1rPk2nkarm
	Qo6zzmc7sanbZlhZ5SxfIWl9LiU5BGFAINUFUaHV8iU1ftoiSnQnz87akBhnYw==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>,
	Luigi Santivetti <luigi.santivetti@imgtec.com>,
	Frank Binns <frank.binns@imgtec.com>,
	Matt Coster <opensource@mtcoster.net>,
	Brendan King <brendan.king@imgtec.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	imagination@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/imagination: Let running jobs finish before unmapping on file close
Date: Wed, 30 Dec 2026 03:39:18 +0100
Message-ID: <20261230023918.2133489-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Ryan,

I see the same bug on a TrimUI Smart Pro (Allwinner A133, GE8300), and
your patch fixes it there. I killed each client 20 times while it was
rendering, on 7.4 plus my patches for the A133:

                    without        with your patch
  vkmark            34 resets      0
  glmark2          183 resets      0
  vkcube             0             0

Without the patch, every vkmark and glmark2 run caused at least one reset.

Tested-by: Leonard Widler <leow149@lucidmail.xyz>

About the polling and the 500 ms limit: I've been using a different fix
since November. It adds the finished fence of each job to the reservation
object of the VM, and pvr_vm_unmap_all() waits for those fences. It also
had no resets in the same test.

There is one catch: a finished fence keeps its context alive, so the
fences have to be removed again. Before I did that, every run leaked a
context. A hung job can also block the close for up to 60 seconds.

I don't plan to send it, since yours is already on the list, but feel free
to use any of it:
https://github.com/leow149/trimui-a133-mainline-port/blob/57ec92b/patches/linux/0010-drm-imagination-Let-in-flight-jobs-finish-before-a-c.patch

My patch was written with Claude.

Leonard
