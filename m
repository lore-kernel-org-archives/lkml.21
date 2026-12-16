Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459825;
	b=sAF2/0ALabhS3LJlN/aoFYNjLqCSPPyKoka0ua3GzwFyJN5ylyJj1rUWPFda/q9xnus9
	 ljyKlo1LXqCXFBGV7MGX90E2WpWKTUe7wUXrrqRx+FZur13If3y27uZFAIShDueRG1sXy
	 scwCGGzONhZ6meAueWp5U2ciu6vyWSreYYN3drhuC3Vk4Qu4DtewMe7RNlo/eZHSRz2oL
	 Ww/TBpWSQTrof6f4L6rqsKAty+319aQy033WsNiI3PuoCcdxV5iKgbvPcdpKtW/TF9J1d
	 4JQke2IuR60GGyYzSXV0RdUdpFu61tqJJ9ao54e+tNLV9tlRJ+pJQD6wyRRDCVPfTzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459825;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=LseI79J0SAEHjjsXy6RtTuZM03KUdLaAWH9pd8ZHfqE=;
	b=ehhi97mh1M1ykS9y/q1yxAutdr2Urxi973kgvset0YIuHGqxTYTBufbwmolq5cGS7z4V
	 h72C96LFJe5P8NOKxTRd6E559MfmErb0IVHzH5L2UA82Md/dFGZy7a4ZTAbaQ50jqNavX
	 vvj1dZgMQIe/gBhXQm9lmuOkligpJl/rGgzAM1mTv7hTVzezQBGW2dwnneg07HSRo2KZG
	 0Lg3utWhiwCktWHleIb/XVTNtG16UDkTnJ+HM7pdAjqXBU/K/JvM5lF31os7YwTAQdaeC
	 vu8IIABOshrgiDAItH0LasSxKmvLn0LhlpMa8z4MCqWhRjE9RAGLPUALbdvlGELeRLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G8GYvGv2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BDA606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BDA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G8GYvGv2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797459824;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LseI79J0SAEHjjsXy6RtTuZM03KUdLaAWH9pd8ZHfqE=;
	b=G8GYvGv2n1oxazhaIaocmJG1apm6RI7f16XuFFR7MuzCtzfVPbaEY8voWQBoucQPmc/rGD
	I+RLlJMcgMufnCWHrbabRfqZjkT8nkXIjHybSEvAGcbv25eQUiP5WgIPtDGnVPCR1fjYXc
	e6X9Qg1S+S48vAQ89Slw1LdmsdENV9w=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-250-NQJf1wGlM4qUCbHxsOBL4w-1; Wed,
 16 Dec 2026 22:23:40 +0000
X-MC-Unique: NQJf1wGlM4qUCbHxsOBL4w-1
X-Mimecast-MFC-AGG-ID: NQJf1wGlM4qUCbHxsOBL4w_1797459818
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6656619560A7;
	Wed, 16 Dec 2026 22:23:38 +0000 (UTC)
Received: from acaringi-thinkpadx1carbongen12.rmtbr.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 63FD8180047A;
	Wed, 16 Dec 2026 22:23:34 +0000 (UTC)
From: Augusto Caringi <acaringi@redhat.com>
To: stf_xl@wp.pl
Cc: linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mcgrof@kernel.org,
	petr.pavlu@suse.com,
	da.gomez@kernel.org,
	samitolvanen@google.com,
	atomlin@atomlin.com,
	hdegoede@redhat.com,
	jforbes@redhat.com
Subject: Re: [PATCH v4 0/3] module/kallsyms: sort function symbols
Date: Wed, 16 Dec 2026 19:23:32 -0300
Message-ID: <20261216222332.4074592-1-acaringi@redhat.com>
In-Reply-To: <20261211071623.20407-1-stf_xl@wp.pl>
References: <20261211071623.20407-1-stf_xl@wp.pl>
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

Hi Stanislaw,

We recently investigated a user report[1] of amdgpu taking ~7 seconds to
load on Fedora 45, which led us independently to the same root cause your
series addresses.

Profiling with perf during `modprobe amdgpu` showed find_kallsyms_symbol()
being called repeatedly from the ftrace_module_enable() ->
test_for_valid_rec() path. amdgpu has ~19,000 ftrace records and a
76,467-entry symbol table, resulting in roughly 1.47 billion linear scan
iterations just during module enable.

We tested a proof-of-concept binary search fix and got the following results:

  - Ryzen 5 5500U VM: 3.1s -> 1.2s (~2.6x)
  - AMD bobcat (slow cores, tested by Hans de Goede): 42s -> 3.5s (~12x)

This confirms your series is addressing a real and significant bottleneck.

One observation: patch 2/3 notes up to 4% load time overhead for small
modules in warm-cache tests. You may want to consider skipping index
construction for modules below a symbol count threshold, since the linear
scan is already fast for small tables and the index building cost is not
recovered. We used 2000 symbols as a threshold in our prototype.

[1] https://bugzilla.redhat.com/show_bug.cgi?id=2597673

