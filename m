Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385169;
	b=GXJa5D45JTThNGRiNGK0f5CisfDQPyUtdc470Ra/l29Ypz/LZvPekVjOGN0YG8cASgB5
	 1pHGbl53NIdB0eZ/qZkjR22ndzkfbIMhQJvHCWzNR50LPtJCCYggz+0FQXamcuTCbAw5m
	 smWKAJ2kcpATD0Q2gPUiz6H1MosrLss0KBwH68DGY0Hxti5PRRP08Y7xEjYQr74b9hqq3
	 ngsHXND0PSsdgnUMpE+vMxSrhtD0Xz/I8Txpa3HLWJ0moKZm016VuyjuViYUZSotSG0i7
	 Y/miI/B1ho6lva0y/8GqYwUpBH+QtVTgeRWLyfTRBmB1y+7pvsrmAYBrAcAG0CC8phA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385169;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=WSrAPwQVmoQ28mGJyS+Z+VcmxnhnjEZAW2A2Y+cVVWJcYroQ9DYvPb20TEjhdBrJHyRk
	 SBhz/+6fhU7PyYiEO/hjdR0eQsH1uWD/WYxCJAjDjUGNOGGFD00NWUcIW45CuDIXC+Gf1
	 K2WSR+zvLXAQRArsko3h1seoPHSgot2r3AlM4qPcye/Y2I3GUccHqHyWayLU5XYUJ/KNM
	 Q5uLVGW4yQ/+iS71XHKzNOXBKW21TaWdk6CUEXV5WbiaaY+CJ7xOaOHsSQgOaWfRWpEgQ
	 l55zp2YdKdCWl2dhzxKN3z2LN+IL/fBq1qKOva+hugBvcppMGG+wR0URzIEkfuYXXYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661CA606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 661CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4ab90cdf747so1999691fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:39:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385168; x=1797989968;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=SbtJ6ZdQRxmZFzeaXUzb5KAPzZ0rHiPSfwCau2lQkPDkw301tWgKIJkgTQyQ8aMbYq
         YLnrs097ROq0VpX4R7Y+kz3DyG0pBm3PKvfZeYCVAbiC3F/nf2/60yRcy/4tZbe2yn87
         xdI6tJ9d5sUwk68Rms41E02woKCrBxgDbhjLEURcl4+1GH6CrxNzSv3wGrpYw4qDGdI/
         QOn9XSncR6Xy5iQeal5iEW7Fq5o/BXLOVzdWQezVmTmh7Hpy8w0u59yFncDJOHpyZ0pF
         +XV5Ld3lb3zfGY4Zn8EbDAGYKXpgZ2VIQrnweC8pdhndmRLUhmrks1nRQHjnU9x5i9y9
         U/RA==
X-Forwarded-Encrypted: i=1; AL+hErFND6BKJX7aKvuG2skK+zTHr5d1sfVnoJUZPzLLR98rChGbZm72MKvpmkgPq5GGAGLor11O4/aIvAHbtKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk5q1p5bpWxMPn1yGEWPaRkrzy/fvgQbE7BBVXOAPz/GFmEolB
	a0PGuvlJIXmeO7olZvwUsgACkOoXOHYHoimlRTwdNvoj9tGJvulXOORx4yybBSGpkEQD/MLcDfP
	YjDwWOpJc/BbKjTWmYiWYW1knTLLQTBylWSUySuS+h486ZG/j+VRzIi5QSMk=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:188f:b0:71a:f064:8b06 with SMTP id
 006d021491bc7-72005befa6bmr363610eaf.69.1797385168446; Tue, 15 Dec 2026
 17:39:28 -0800 (PST)
Date: Tue, 15 Dec 2026 17:39:28 -0800
In-Reply-To: <6ad817d8.a20cb897.960b0.00ca.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b21ebd0.26e51036.23ad4e.0228.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in pipe_lock / pipe_release (18)
From: syzbot <syzbot+c4a4cf7debda88305d2b@syzkaller.appspotmail.com>
To: brauner@kernel.org, jack@suse.cz, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-upstream-moderation@googlegroups.com, 
	viro@zeniv.linux.org.uk, zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
