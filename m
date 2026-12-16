Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404338;
	b=ZxzIemCcHfte4RZSpVsgO62TUzst9XoB1YANix4GU7e8CqfpOYUyn5C0aiT0ib2R77Oc
	 fJFEvwJ3QvgAH1u+v2/xei7RioGVlmEB86e90m6P17TRw12WFhGwt7fmeockaVnzTA3FL
	 ucdcdFefXtxXf+PxwmIrW14KY10dm4VbGIvcRpJJqx/pIwn/Eg7h0plaeZQTPOIfV0ouC
	 m1nM7kb6oQqDECSkWlAH0TZQSVtOYDUJ6ibSAQ5+RMJ4B5luM4+38Cvua1kcVpzMWmiVD
	 XXRrBfdZSXA3rpY6rkH1Yfoc5YMs6VeFpLLnnEW/EGpY+gsCDITbfByedZqFdbrINoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404338;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=TSfQ723/Av1zTmMbG/nO5HLkmR9+MMTjrhOQPPeQ7+4=;
	b=vBp2RNWsDFOPF3Z1vj3x2CZQFRELKIA6tFmRfxejpL8wQvfNgqTqdY62+fQU1X2MEKTP
	 mDHT3r4sp89AuHlWjD07+VN2oGmibu+hiSDzZ0a1mxOTu4ErC+PlH4FttsLye+KzR7KO9
	 3hJ6prI4Fpfs21b4btoZ/8MX1r+rupZnnOlDG9NQrCMPPT+ykW0mIqQCLrM1WYdnffbQn
	 +uEITkvvsxmVSbH+rOoq7fGf1OcNkY0vRHLCVEIVdx5z/LHrp08z4TMiLD5qDQ2gahiC5
	 Is7wDxOW8DMXFDYfcZSyZ7/UaUNhIOEK+dyZfdFiDohcx01T9j7jSKJ0rl8eIEtyYRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPHw80dH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A36A606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A36A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPHw80dH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797404337;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TSfQ723/Av1zTmMbG/nO5HLkmR9+MMTjrhOQPPeQ7+4=;
	b=SPHw80dHqceC3K+xLAPrRfwAOxKmcOQtrBOE3INBLmdW6pLOMSn8XZNGm5PuvkTTo49TuQ
	+HkXgZ9X5UmZgFS0mEebrkkGe/pRX4RLBdahUIZzsPl4JoG0ISazYCVWXBZlVI7W34nZ5M
	I/f928YieELKat1l5ZiDknCrqQOUyAQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-592-rKocikYJPFiEGWZSs8GhKQ-1; Wed,
 16 Dec 2026 06:58:53 +0000
X-MC-Unique: rKocikYJPFiEGWZSs8GhKQ-1
X-Mimecast-MFC-AGG-ID: rKocikYJPFiEGWZSs8GhKQ_1797404332
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DCEE21800488;
	Wed, 16 Dec 2026 06:58:51 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0991F420;
	Wed, 16 Dec 2026 06:58:49 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] tests/rtla: Fix unit tests build on Debian derivatives
Date: Wed, 16 Dec 2026 07:58:10 +0100
Message-ID: <20261216065809.74085-4-gmonaco@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Steve reported that rtla unit tests don't build on Debian although check
is installed, this is because the build system assumes -lcheck is enough
to build, which oddly isn't on Debian.

Changes since V1 [1]:
* Add the ldflags/cflags target-local to avoid them in the rtla build

[1] - https://lore.kernel.org/lkml/20261215153748.520313-1-gmonaco@redhat.com

To: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-trace-kernel@vger.kernel.org

Gabriele Monaco (2):
  tools/build: Fix ldflags check for libcheck
  rtla/tests: Fix ldflags for unit tests

 tools/build/Makefile.feature                | 2 --
 tools/build/feature/Makefile                | 2 +-
 tools/tracing/rtla/tests/unit/Makefile.unit | 5 ++++-
 3 files changed, 5 insertions(+), 4 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.56.1

