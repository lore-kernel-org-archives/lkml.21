Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820278;
	b=CmDzami58IPJwn1XsQ0mfwh5ReFb0L9RTyflAj1ac/9PexllxYjlzpAJPBf603SbfaZB
	 820hpuuiokfAKoxXRRvNJDKGlX0WW1HITvCO5rf44aeELgChAOKPDH8ELFbq78d4FvQMG
	 gKvZyxhCYacCdE1F/9MQCMwe7Q1Ks5JNqO7lMU3F1ujijfOTGPTKkUyss46nj5F3vdASy
	 XrxAgI3AejjhJJtJoBzr3XoJpzOv/y/WF0PM8RBP0qXCU2rgngPkIdPQ8rtayCItiIrqi
	 +oYzS+Y47gvPG+5oUQ2NxFOEI13+1e5o5PlHbpKPKb62cMvlfM4r84n+afd9JjmNNUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820278;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=2TBjweeBGxPawPUPQIy8GWSTxw9NtFyR5OwvMCbKZGU=;
	b=itziHgQfHleuw9b4pPpSen5aNJId2hiOu/LJ9g8Kou8BNdMEW1L3C6xKA5RlpTiSlsN0
	 3+x8R/0DGIh2uYTkFZ0P2W73UNTynEXn9HzRqRJ2kbUZH/Rr/voG8HWkmkCPGMJQ0Ozh8
	 85QDkh9V8wJoaqPLmw/RikLuyTCGRJjMhWIH0l3Xb29njrU44mo+pvFBAhK4xTHgHhxgD
	 vF7BUumS9B6c4IhjdaH4lfa9rg3+bukOsdNmVW088TjNVe17hLN5dGSUaRJNm6EOQXrej
	 RSgqrVfZzGQirL8T57W0qVs3ZC7z4f5NBPCKO9MjgCGiaMtKXH0T9i2mDRB8pCgOKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NmZJRUAc;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B1E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NmZJRUAc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796820276;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=2TBjweeBGxPawPUPQIy8GWSTxw9NtFyR5OwvMCbKZGU=;
	b=NmZJRUAci+9/WwAHjRUD8uHqhd6nF/YAZb+f7xAg5O5qrr21tS8sNysBtYnmeFF3SvQdcI
	9IGhRIgxj6DJCTddumh+NxKrtYhVQkBCcY28nP26P0FwHcjhtNoVKXCZHvHlKTQg+RlV5n
	sF6o9Fi8zUKqW3I4DquSRTzWp9BWKlY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-596-jcSe8snxPLauS3jqmjJIug-1; Wed,
 9 Dec 2026 12:44:32 +0000
X-MC-Unique: jcSe8snxPLauS3jqmjJIug-1
X-Mimecast-MFC-AGG-ID: jcSe8snxPLauS3jqmjJIug_1796820270
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A11ED1831ECA;
	Wed,  9 Dec 2026 12:44:29 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9176DBA7;
	Wed,  9 Dec 2026 12:44:28 +0000 (UTC)
Date: Wed, 9 Dec 2026 09:44:27 -0300
From: "Luis Claudio R. Goncalves" <lgoncalv@redhat.com>
To: LKML <linux-kernel@vger.kernel.org>,
	linux-rt-users <linux-rt-users@vger.kernel.org>,
	stable-rt <stable-rt@vger.kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Carsten Emde <C.Emde@osadl.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Daniel Wagner <daniel.wagner@suse.com>,
	Clark Williams <williams@redhat.com>,
	Mark Gross <markgross@kernel.org>, Pavel Machek <pavel@denx.de>,
	Jeff Brady <jeffreyjbrady@gmail.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Luis Goncalves <lgoncalv@redhat.com>
Subject: [ANNOUNCE] 5.10.275-rt171
Message-ID: <axlNK2ztQ2Uz8J5S@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Hello RT-list!

I'm pleased to announce the 5.10.275-rt171 stable release.

This release is just an update to the new stable v5.10.275 version and
no RT-specific changes have been made.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v5.10-rt
  Head SHA1: 7e969ba4cf2e31d3b9651215b29b633c785fdd63

Or to build 5.10.275-rt171 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v5.x/linux-5.10.tar.xz

  https://www.kernel.org/pub/linux/kernel/v5.x/patch-5.10.275.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/5.10/older/patch-5.10.275-rt171.patch.xz

This release has been tested under KernelCI as:

  https://dashboard.kernelci.org/tree/stable-rt/v5.10-rt-next/v5.10.275-rt171-rc1

Signing key fingerprint:

  9354 0649 9972 8D31 D464  D140 F394 A423 F8E6 7C26

All keys used for the above files and repositories can be found on the
following git repository:

   git://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Luis

