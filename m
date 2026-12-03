Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259045;
	b=suaX67lCgaval0tVOj6tnB+AA3hqz/IAOJo9SmTFLWoImnB+zq3xz0iJuhk6yzCzX9mX
	 gMs7nrcpMLyL50SWC225e1uwYfmz0jxA+a8pkYP9MviLiQNd6xTjNPJmc+pjEmg57WjxH
	 IOBCLctgaQjBohef1Vcdv9DdZ8fHdx/Zl0zcKXb1XxZu/FRgLzmS/EU6/iqF7namnmu8h
	 zEWR0SYGmI9EHLCCos4v6e8rOgXJEZBFXoIUt8UKFFH+XFjQ9XKC7NAu714PGIjS7j/2n
	 /kE53BYltjctbnyP8E60napUyit9ySS40YI3jFm2Um/2vaKsBQqWMJAP4JNM5iwqVnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259045;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=NVlCJYNC8qFfpX6PdqdgxGV+GxBTvScjhsZ+qzXyEvF1ZTSWAk2o77WPZo5pAdt3HVCY
	 uyjf/58paZhPxAGvdmb2iRjUrtByqdajGjlRIdD2hF3DN35k9yizkH/RI3/F7T7U5Q3ME
	 rbnHP1PxIA543vXoGj7IMEwTgPh3Nh5P4jOxD7gv+Rxb4ebZTzxozYHuzn3gOu0FdUHjo
	 WYd2duVCDxv64j4fjoNcpqnQOXGNAe0Q77O2sgY31kPkTgSEEEA3woWmZnnJcN73xHW2A
	 PXn5ZJP7SMUN6GWZtgvN3z5RThKFQK/vRL2Cn1cn+TtT/dwNY3fpUoOBPFu1qTQaM6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f1YbFFMt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gUIZ0mb8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E83606A33E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E83606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f1YbFFMt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gUIZ0mb8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796259043;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=f1YbFFMtbfsL75kdp9b+gy4GvnfeIK1rUtsFHHez+bB8WXO6f+YTmvjzRjQhtGkek7rmJw
	wJpfRrgPGbCchY/mvnlun26mhPonbmEXc4PXQMjD6nzL/tVmghrCOmeH/g9ci7Khc4jCvW
	baGUUz0U5wVvG1wCAgBfePH6Ep4pZQc=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-300-1h0bRWgBM_yxArffIgvbFQ-1; Thu, 3 Dec 2026 00:50:41 +0000
X-MC-Unique: 1h0bRWgBM_yxArffIgvbFQ-1
X-Mimecast-MFC-AGG-ID: 1h0bRWgBM_yxArffIgvbFQ_1796259039
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so95570695e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796259039; x=1796863839; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
        b=gUIZ0mb8F0YJcZBkD3jQ8pu7YISsK7FYcq1nYNKzuWnXe3FJw0JOV+P6V4MigxkEyI
         hbSol5YV2LM60pgr1ilbSTOUlQHLAsHS2Nm+TI06lzyqI8Q4qJoURjGmXUakKP927DP9
         26HDnR/xZ0jvrXALlt6UeaBC8n7OUZUlepBSX3nMxaHx+MoBSb8kcWePXQqFjPpufLyF
         lamNlUgDAuS/RMlRSt4FBnESKJfo4Gi9eK+pQeXwm3OWf0U1vV/q3OJNjko+a62i0t4V
         fFaPTqUXylR3yaTDYIK0g+BTrf+Ta3zcpRPrZI+ZVdVFzTQWgF1Sc/Z4mXvyEA+8oGH6
         mIuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259039; x=1796863839;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
        b=lbNTbtTQ+X2L7eM1mvO80akML2hC1mGzRHTRWSTnS/IiNFw6MToe1VcvHzlIT5vLNZ
         EZ2YQgKkM4/geggVk1piiJQFvAbTao+nHQ9L/yT7sQil+8JFWNKigTPNgbPLa6+DiO+r
         QQgowdN/V7tbdsZkWXCCiGt3A7A95F4AG0RnhvqfEGxUcc2306oDPUGRb+kpDdpCeSkZ
         lwsNVwirEoRn1/tQ5hOw/ua2x7JPDIS4T5BWs+FPjGitlj8K9yOBjfl0ps85G50Uql/T
         0d1WHeNLHtz1PVYXetd4d0DV3WRL8fuQUvJ4V1Z8IOwQhgNehjZBSb/Ovawwjq51k2ic
         ELpQ==
X-Forwarded-Encrypted: i=1; AL+hErHYZOtvyfO/Oj31px8FGfhsjPYtJPHn/nE1EFKjzrqAy1KZkZCkw61/kQ4T9ezPgtBRmkMC15zAyJ/WNcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z++tt9zhfqNJPZSSPNSFO7AybFihYMzIp4LsRGxLKkS7AuU29H4
	AGzFdeQ1iSEsgPocXoFwcsgMK+2xujVujdb5lHxNAJt/Fh8JGCEoa8vHZ6jTUk/MlKctJakmWWf
	+VDbgUkkQlWsNQUXrjOTB8obhi5PKGusr2oFDiWXzVbCiCn53sebPOGDQWHAP8mjlcg==
X-Gm-Gg: AZFdTZc/YSK+4+P+pZjiRHAOVx4K9FZxlCedlQmHyhQxUTR4M1XqxO8eg7/wMWJBeE+
	qbKADxhuM4621lpd/lAqZrkO4futKvr/NkOJYfhPqlT3Zttdd9ZK0gXWUInlrh5Q9b41vU6egGb
	0pQbvf3rrrywY5hiuh9YlEXEsURM0070a77GeSIHUwpLfg4JO95QcyICntbUbE5v7bBswgoNtsz
	qPHkc0neVid7j+PDthLFankt97jFJzP9/LJ8s2ccWVeLBRhfs/pyt5g74zsBKqZrkIRWiN6Tmfk
	M0WyE86uvvVDuPM1dClAIHGtCChAQHx9+xd3slMrDXGn45tFTe/IYQG7/ibpatmZHvXBBERDWKn
	/Z9IlR1wLM2gkoQBfFJzoE9xlDXebuY1M9ZbdQgF2Cg==
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265735e9.11.1796259039111;
        Wed, 02 Dec 2026 16:50:39 -0800 (PST)
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265525e9.11.1796259038581;
        Wed, 02 Dec 2026 16:50:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm29315715e9.6.2026.12.02.16.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:50:37 -0800 (PST)
Date: Wed, 2 Dec 2026 19:50:35 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bioloidgp@gmail.com, eperezma@redhat.com, fadouse@pm.me,
	jasowangio@gmail.com, minki@morningstarsec.dev, mst@redhat.com,
	stable@vger.kernel.org
Subject: [GIT PULL] vhost: bugfix
Message-ID: <20261202195035-mutt-send-email-mst@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mutt-Fcc: =sent

The following changes since commit b31ad78b6fc87209556621f615020fc02390f005:

  virtio: Release the OF node when unregistering the device (2026-11-30 10:39:43 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

----------------------------------------------------------------
vhost: bugfix

Another high priority bugfix. Working on more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Michael S. Tsirkin (2):
      Revert "vhost: split out-of-order used ring batches at every wrap"
      vhost: reject used ring batches larger than the ring

 drivers/vhost/vhost.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)
