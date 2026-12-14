Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271764;
	b=P2ERnHPv8g+IoIJxdDmXrp5RcafOmyizLA/LvjmmiDOk18d9fTI4DxLB/QYYTArKqKA7
	 ZvfrZJm86GYXUzE4iB5KmT0YjZPl7rqI7VATUI1dAYUgcrzdbCXQ7dlCcnoo4t0JyMnk/
	 T/TrpVdNM4VEuXikFsY8Bolbv9H3rxK1OMjxLNIvaHHBA3Pe86ECFVV+yPoiB0ziAmlaW
	 EysGAUf2tYLFM5pYknODGmuE6cvj8Lut5UgDdCPil8KMGGyOG+TVtm1P2k3tRLtScHj1y
	 HNXPRHFMoB3dbVKPEagYmHQpkm3OvPNLLXPiTH93ue7gZJMQUlrxZDdrd781YEUps0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271764;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=Q+xaXgSjKFYh8dWXvXqsfKzPdVmiXME6spVoHn+Pk0Q=;
	b=Tf/RxT5fW3F4gfKuJtBjN3Fk6bjxtQwHpHmEgAr+KERYrcALaBpvJM7Gh73Z7p4fgr0D
	 ALnT0hceezFU5GpUByAkFGVobt9SYO5HzVkY0otxXaW7BRQHE4s+U3LXrY5+0XVuP3KwO
	 a3GP0sKgiKo0W6TR9hpZU18oWZkfDS5LO2I8GFfmQMNrFHS8jtgCIpLLZZHEFaFKsenQs
	 15ZZocgJ9Yy4DMzQ0FKDPXs5gzfHtKhTKWufOTe72k6cNtng4pHqOz5E9tyH5dyH74b7l
	 R9MnMT833dH5m2VCWhj+4GP+LqvKMmdpNB1+CHJgjRh7xWzuy+2lwX0uORphoeakh2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=STaXZWzg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCFF606A682
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCFF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=STaXZWzg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797271760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=Q+xaXgSjKFYh8dWXvXqsfKzPdVmiXME6spVoHn+Pk0Q=;
	b=STaXZWzgKAjKsHmRnndNjCuk+p+KVaJTFUE8fP/+NRQilEa6RVRQoLvIcor5YEvqrugJ6r
	BuBCSKHxIKECnWRTcZ54u9omNOmqHK+2WP+gw6URBFElaero8KNCm3kHwyp3MNWiJFha9r
	yJ1lEsB3+xtD9oyd5/IfFEZ/4LAsJZc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-617-toouxiE0O3qKIGxS2S3EZw-1; Mon,
 14 Dec 2026 18:09:14 +0000
X-MC-Unique: toouxiE0O3qKIGxS2S3EZw-1
X-Mimecast-MFC-AGG-ID: toouxiE0O3qKIGxS2S3EZw_1797271752
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 76F1618004D2;
	Mon, 14 Dec 2026 18:09:11 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 36C7330002D6;
	Mon, 14 Dec 2026 18:09:09 +0000 (UTC)
Date: Mon, 14 Dec 2026 15:09:08 -0300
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
Subject: [ANNOUNCE] 5.10.276-rt172
Message-ID: <ayAwxONcaohrXucM@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Hello RT-list!

I'm pleased to announce the 5.10.276-rt172 stable release.

This release is just an update to the new stable 5.10.276 version and
no RT-specific changes have been made.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v5.10-rt
  Head SHA1: 64d7a2edab0e232661d9941db3f16aa3f49cae63

Or to build 5.10.276-rt172 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v5.x/linux-5.10.tar.xz

  https://www.kernel.org/pub/linux/kernel/v5.x/patch-5.10.276.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/5.10/older/patch-5.10.276-rt172.patch.xz

This release has been tested under KernelCI as:

  https://dashboard.kernelci.org/tree/stable-rt/v5.10-rt-next/v5.10.276-rt172-rc1

Signing key fingerprint:

  9354 0649 9972 8D31 D464  D140 F394 A423 F8E6 7C26

All keys used for the above files and repositories can be found on the
following git repository:

   git://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Luis

