Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778551;
	b=O51C5JscgT/siUb72i88sRZfl7C0rzhgCcPD4SIhjVJAVZnY8ziezV+nJa6VP87WeNZr
	 okNb4J9tlQ8qxAwCiwjeTJI1BsJeSmMyLQYHqqROExukEucAQggx0qNcjepGRu/4AM6gl
	 D78RxtbrZLBQ2XlaZxha6bDnqfdhCmjxFVrG9BFj7lrCa+e2Ns1ZvXMMioMaVryryPLK6
	 TuQeMvwKA2xVCLpl82vdBxXFDTrQx3GNHJ1TAfx0Q6zfAtZQfzKGAO08TZkcPUcuxG/IC
	 t4fMwJo9BLwvPGJQWRdSd9ZlDDGbYWdfd3tXGv5r17SGyrq+uLgMLsDDtAiVP04K9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778551;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=RfXy7o09Pmrp2xbOLLLJM/CRzd4tJmv6LvvRuPHNGXY=;
	b=P5SvgwBI25nsEiZmSbwpSFtZWYt8Up+48/mis7h8j4cfyBoVH56SCuJUHuchIshX71+U
	 26ADbyRbEsFOgq81GQKAsoOTHkX3Qw7JaLIYWS1k7MKUBvebqgyEHuLU/rz/zROUs0p0A
	 uyg71448EWf603fo9d6Oquet/iFMoGL8V2zQnwv1Dbl9+br1tCCQQfvX06xT3ZEgqR0YV
	 m5/zsEWsMG5KuOU3z+MxG30YmtMndJUqPPe0WSeMFnjSc29nhraRvBM6ypQgS1C8Q+XFf
	 K4+HW55f5uDJ0A+BnAmAJO/uEA0CBj3kLa26F+wFmbO7OtEAf+yXusIq0YiiIRTGDhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VISIwRFI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1A4606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VISIwRFI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796778549;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=RfXy7o09Pmrp2xbOLLLJM/CRzd4tJmv6LvvRuPHNGXY=;
	b=VISIwRFIf6uPXeyK3SWnNK/8q6rnQehM473Lujl4hAmkuh1IICZS+vGfF6Ap0Ck7L02Tit
	aBSGiZHWNCxjgKOuMEMXZu1yw7mfSqigZ9MIJYGLAoUS5G3e2BnaQ/ezHi01IIGAcEsq65
	n7FrwmgJ42+gK+AnPoa89XCpWGduxLQ=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-378-D25fSWi0OOabhCUYUOnbVg-1; Wed,
 9 Dec 2026 01:09:05 +0000
X-MC-Unique: D25fSWi0OOabhCUYUOnbVg-1
X-Mimecast-MFC-AGG-ID: D25fSWi0OOabhCUYUOnbVg_1796778544
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5B38E195AF59;
	Wed,  9 Dec 2026 01:09:03 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B548C18011FC;
	Wed,  9 Dec 2026 01:09:02 +0000 (UTC)
Date: Tue, 8 Dec 2026 22:09:01 -0300
From: "Luis Claudio R. Goncalves" <lgoncalv@redhat.com>
To: Joseph Salisbury <jsalisbury@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-rt-users <linux-rt-users@vger.kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Carsten Emde <C.Emde@osadl.org>, John Kacur <jkacur@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Daniel Wagner <daniel.wagner@suse.com>,
	Clark Williams <williams@redhat.com>,
	Joseph Salisbury <josephtsalisbury@gmail.com>,
	Luis Goncalves <lgoncalv@redhat.com>
Subject: [ANNOUNCE] 5.15.227-rt109
Message-ID: <axiqLXx9mn25Wd6R@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Hello RT-list!

I'm pleased to announce the 5.15.227-rt109 stable release.

This release is just an update to the new stable 5.15.227 version and
no RT-specific changes have been made.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v5.15-rt
  Head SHA1: de72facd9b71a2293f800f871fa7a0871d315663

Or to build 5.15.227-rt109 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v5.x/linux-5.15.tar.xz

  https://www.kernel.org/pub/linux/kernel/v5.x/patch-5.15.227.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/5.15/older/patch-5.15.227-rt109.patch.xz

This release has been tested under KernelCI as:

  https://dashboard.kernelci.org/tree/stable-rt/v5.15-rt-next/v5.15.227-rt109-rc1

Signing key fingerprint:

  9354 0649 9972 8D31 D464  D140 F394 A423 F8E6 7C26

All keys used for the above files and repositories can be found on the
following git repository:

   git://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Luis

