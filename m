Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349078;
	b=H5A8ZJpHPBDLapyMQ9FBVshPBm3PN7AewkL6dTB3Y9CJXwiwDs0ZJdmXWQqnBhG3DRa5
	 Hxi3U/m+KxgXAv5gBIC9i2k+4b7CGpyV71xwTsDXJ2SOQkfekTwCK0HpHaPACul7gQJMB
	 iMozP/HAfDYZ1tXVQJO3wFreieSIekl1G6pCe+PmwbQh/B0A52afAt7rQI5+F1nxXukDD
	 H97XTwF42xQlMW/QjeVF1MOkq3xkFv77LgQQ5ubsMLMFbclkpXgizPyTuAE4AnX941jeq
	 0+z+Q6X9U08srpKU+CwA5XLHok9VgeotnFUT2ydBj5qkcmv+QvF0SPesBnOY8Wuw+lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349078;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=rr452V8aI0P7uRpgno85ptmiQpj/k6IadJ5SqaunxYA=;
	b=FXGLTsnsF+qZSsUS6HV98dRADBa8uJwr3JKBa3IRV4AkAMCdN2yWnRq9fo8IcMdofbRQ
	 fMp5nUXvkbos4ZfNXfURV4uSjDfLkM/u3fAQYVZhgUkiKnBvkr6h4WV1f1aYikOT8fSG3
	 sJUW20/Dx/uPOSEbq92OCrOWLYcqgkURoLiwskLICknQKW+tw1CX0EAfvodKkeztRS02b
	 NkFQRy5GWZaJUQrXudS8BTW7NHrJIJEtpiwF4f9mc4KcaMDCMa2b4pNL+IQ+TZvNwyweG
	 DvkaDwaH2LDeiGR1ZbynCilhej32nQvLXN18aGCY9j0+l9OhDlJper3sdI5tUwaasZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dx74mjMb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59154606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59154606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dx74mjMb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797349077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=rr452V8aI0P7uRpgno85ptmiQpj/k6IadJ5SqaunxYA=;
	b=dx74mjMbLbu5mLkaSXaKNM5vulgIkOx3+TjzRdLRz2lRCBog8+kPt+GAG5XrvuC7BA3PJW
	BO6WSh2MjF8CMzCoHGOIKdq8MyMsZMxkAlqRF/Wb4Dq6lzWGIH+IGySXIjidFWIBghHyKZ
	dDL7YZIX73UcTqTgo3t/QhV61g6UQLE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-383-2sITFzpkN-OvxY1diklF0g-1; Tue,
 15 Dec 2026 15:37:53 +0000
X-MC-Unique: 2sITFzpkN-OvxY1diklF0g-1
X-Mimecast-MFC-AGG-ID: 2sITFzpkN-OvxY1diklF0g_1797349072
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7630019560B6;
	Tue, 15 Dec 2026 15:37:52 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A9B1018004F5;
	Tue, 15 Dec 2026 15:37:50 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH 0/2] tests/rtla: Fix unit tests build on Debian derivatives
Date: Tue, 15 Dec 2026 16:37:46 +0100
Message-ID: <20261215153748.520313-1-gmonaco@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Steve reported that rtla unit tests don't build on Debian although check
is installed, this is because the build system assumes -lcheck is enough
to build, which oddly isn't on Debian.

To: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-trace-kernel@vger.kernel.org

Gabriele Monaco (2):
  tools/build: Fix ldflags check for libcheck
  rtla/tests: Fix ldflags for unit tests

 tools/build/Makefile.feature                |  2 --
 tools/build/feature/Makefile                |  2 +-
 tools/tracing/rtla/Makefile.config          | 11 ++++++++---
 tools/tracing/rtla/tests/unit/Makefile.unit |  2 +-
 4 files changed, 10 insertions(+), 7 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.56.1

