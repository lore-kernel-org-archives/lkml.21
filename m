Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651081;
	b=AC8l1LgbcTNDiwjmeWN6zA74PnJXahvgYA/KbOOxeuELcryOJXzOX1e2moUsfDbLfsnd
	 BbfNmfgZA6iyLBzLo7awqRb+07AwZsOoaHfMgXsa6oZr6oWVVQUbMVYHozsgEXJ/4cxEL
	 9nsHHbRgOLo31991yolOBdRo1qCWxJXaUoiXCPM4Nv5qIG8FIFyRE6ohMpn172HDnT0gP
	 0dAfQsHjjE5fRo8E2iviswQ3TBytlNuXgoesCLfYhhFgkmHmuJqrkULRTFzF0k2QQGxv1
	 X8Uftq69hvFUEOeZxgoaZMvZPAoDYNY0xmDqfcCdj1tK+dkHXIJKg0q8ULJd2ZPRviw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651081;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=a26hOU7wEp8qUFx1kZQD8XJdnIptstjXDOFUSir5lgQ=;
	b=kFf7/hO1t081OlGw9h6mdT30w2GJht7zH2lE40pzz8DcM9tr5dNjXcYO/ob5QsWp75IT
	 HBQXuLAsbpgsFVy3KBU0Pz/63IhehVIe28xHaH1wm6Vzt6OqjChpPJ0FyWyRaGpahS4lN
	 lIBeM21QSP56l8s7eGwoih1TmroppUJL7o3oZpbpAIKuq1w2YKTZqLUCHPwny/JUHG3I5
	 r4bNMfPI6tLLNEYtO1bo4ZKivI69hnUWdDLdRN1VFvhnpxDkkubVRpXuCDNvPH/3AvH1Q
	 gC924I422R1e9AxlQdVyfFaFqJgYV0d5yf2JQP/mU359dJPBnS8Zyazk7IYAzYM/z0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fEGmrVWG;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20F9606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20F9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fEGmrVWG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796651079;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=a26hOU7wEp8qUFx1kZQD8XJdnIptstjXDOFUSir5lgQ=;
	b=fEGmrVWGmMRh7hXMIF4OPeEjiUJIy5PB0WdC741DsIIhX5vX352JnVvsCBf3BZAT06Umn6
	+cbecL8l023yB7swRMU0o/YUFz4W3YqV1U0AHFqUokh8hJ6Ntqg30jTRXN4rHus+neABnY
	M45WlSZVBjsr2fqgdmgDyvbIRR2fvyA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-674-QkBni4eqMPKCodrj-r3Xdg-1; Mon,
 7 Dec 2026 13:44:35 +0000
X-MC-Unique: QkBni4eqMPKCodrj-r3Xdg-1
X-Mimecast-MFC-AGG-ID: QkBni4eqMPKCodrj-r3Xdg_1796651074
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CAE2B1801F36;
	Mon,  7 Dec 2026 13:44:33 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id AB2D9356;
	Mon,  7 Dec 2026 13:44:32 +0000 (UTC)
Date: Mon, 7 Dec 2026 10:44:31 -0300
From: "Luis Claudio R. Goncalves" <lgoncalv@redhat.com>
To: Joseph Salisbury <jsalisbury@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-rt-users <linux-rt-users@vger.kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Carsten Emde <C.Emde@osadl.org>, John Kacur <jkacur@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Daniel Wagner <daniel.wagner@suse.com>,
	Clark Williams <williams@redhat.com>, Pavel Machek <pavel@denx.de>,
	Joseph Salisbury <josephtsalisbury@gmail.com>,
	Luis Goncalves <lgoncalv@redhat.com>
Subject: [ANNOUNCE] 5.15.226-rt108
Message-ID: <axa4P5-SMAtkg-PL@redhat.com>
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

I'm pleased to announce the 5.15.226-rt108 stable release.

This release is just an update to the new stable 5.15.226 version and
no RT-specific changes have been made.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v5.15-rt
  Head SHA1: 9a8e4b0a82ae775f81cce451d1b1d2260aeb623c

Or to build 5.15.226-rt108 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v5.x/linux-5.15.tar.xz

  https://www.kernel.org/pub/linux/kernel/v5.x/patch-5.15.226.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/5.15/older/patch-5.15.226-rt108.patch.xz


This release has been tested under KernelCI as:

  https://dashboard.kernelci.org/tree/stable-rt/v5.15-rt-next/v5.15.226-rt108-rc1

Signing key fingerprint:

  9354 0649 9972 8D31 D464  D140 F394 A423 F8E6 7C26

All keys used for the above files and repositories can be found on the
following git repository:

   git://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Luis

