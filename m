Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844044;
	b=Q+obvk/2aTN2qUZkLMqKF8lrb5KUCn+uNK70bTehMlQ7d/YMi1WJTQ6M5tfwEthZ8jIk
	 IQ6kX+P5zfd6seQRMq4z/8qR53LInxBCoFDQQWq64kQ4U8boqC9Wte74Ps1TgBa4n/51/
	 A/j6HbyDBauJIhiW4I16yKZ8iUnoQtgNRhNUkvl5HUmHQn++koeD88k0Tn52srjbif+Lu
	 FSu8BhLOClMdFx9FCKPBZPw7X4YqH6sd/ZV253zrsfyvS4ajUVjVkwPzNYSkCbAn4iRQt
	 aHLO0ISjlBkV2Q2VecbHWTnKxR0glDDzvx1TTYb8bXZU2jS+yYJcb8XzIGlbRGiFRiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=1IV80BO4okH+oKZ+fR3DkPfAaoNu1EWGhI/oZBhg844=;
	b=OqDugcMZ9mPioj39CzbsvonoL2V5TAeaHUKfMIxdXS78kp+RnWiFTKoQFa7TRaX/VqlB
	 op50UqQ0HIV8qYQZSbJS3VyKGd1//+htPuZeIjJ+0/9RYTks+j7OR4y9lbq4kBGlYMt7O
	 NiknPZb+2XeV7VdE+HK+RYe0gAf7sShX63sd9PZiYqfLe2gf4fpZG9xiTMl/j7MZJCSuA
	 rUSOujV72C4gqdDmXdL5PTzdGzy9DVb5519RTFb4UN4RCT18FeYh/t0Ebu87WCtUG5U9H
	 R2IUeeDlt08FlTwUQOXDoGEIF6zlhOtGjtk+GKnJ8M3695x0vD8lffUMvn/fXeWkE3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kudzu.us;
	spf=pass smtp.mailfrom=kudzu.us;
	dkim=pass header.d=kudzu.us header.i=@kudzu.us header.a=rsa-sha256 header.s=google header.b=eBWl6+fg;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED61606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 22:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kudzu.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kudzu.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kudzu.us header.i=@kudzu.us header.a=rsa-sha256 header.s=google header.b=eBWl6+fg
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55f5dd35dd8so93275821cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 14:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1798844042; x=1799448842; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IV80BO4okH+oKZ+fR3DkPfAaoNu1EWGhI/oZBhg844=;
        b=eBWl6+fgQAlepoeFd1vpv3C86eSRivVxf4vMv8OAyFLmsV+6PWvPiYT2z35G75LRQn
         YACA/Mq9EzV5haZSbwYaKh/Xqfm+lS51qGEnB0bpMpGYIpS928q1gpWD1H0oqkYgnOkJ
         /iYSKV6jasc3gRnKckGVE6xNHC2BUsdI7Ipty7rbK8YSy+meLLLQqrQiUemkiNkMAlv6
         2a2xTmgrtB624P9dTXA+zvf+/fNSlJ4/c98uLU14tnewcp7O7q+uxtwnRpEjZk3+7P9F
         g5G8JQM8xgyEYH1+f4kdIxeevzcZHfGsGGvQYI+3x5gUS32dhZ2Sb3MXia0msZ+NIxfQ
         0TRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844042; x=1799448842;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1IV80BO4okH+oKZ+fR3DkPfAaoNu1EWGhI/oZBhg844=;
        b=wZP+jFxd24wR3cyjx25zhDPv4Tl5nAdCZaJ1vA2j/f+SOKmuG6tq6+lqrBmSBSo2oI
         MXqfLvm0EA77duyUw6wf+Bu3th/mogdzoybSGLL6VhaTV9KXGlsdpbaWMimokFCJTK5o
         jKgAs+dmKhj3N93OfN7vVukGHMBH9sOPyyR8LClZO+IKA9T5Fw6NuseECxS0a26NZDpL
         GCEccfCwtfcj17Q28Gpzs8BbU+NSHofa9EfqDJMr+Ar0boj27w1F9JRkAEiEWu65++xW
         muoUHpKfpeLpjoEzWAeAbhMGfWujJ15z8tZVm6+AxgOTIHi5bopugerpFFYPsRJ0osMk
         Ttlw==
X-Gm-Message-State: AB4q+uH2r6RzQVQrWEgV/DmqK7oqU1TgLx7UecTPGMtCgxY6awJ2Pp/j
	+3tUF51/W/DM5OLTg8kK6h7UryzE2nR1XfLUBuUZuh9SHXgRnHMheDuYWVn39iYKsbzd4K5iNCE
	QfLrMAQ==
X-Gm-Gg: AZFdTZdumoQKqyT8dEWnc8+OXPzrUKZW/amC7UEPzIp1AQ30CWTiRRra/NQvWgqSOz8
	zP6CctzbuQfdNKQQfhF1xls+NocNGIJfIA2sB3YKWuvJNlCKzzAEGZt1BmY4uM8L6LTMNN5D7fP
	RIXQmHJ1P9a5lerEHFxlpqCFsK0xFgdmoowCAQfNaebWaSjrhLVhTNAIqRao4VVGJHTz7IvAMP/
	5YGe7aDXNz5d2vT1y6pMcazF3xX0u1ja14kmR4EsE+PpXcZIE/nRrzUaxnaypnTUsfxZjolAJi3
	6rMZCOLqx0VbRWpdV9FvethqAJyH1DLG71bBAsjbPqMVo/aelcy8FL+KYTi7IL6IRes7XjqjaHC
	Y7ZY+siQCbB4WCflysXL4sZxdTOOtYpix2kJA2SXn8L+2ibRbuMNCjtq1uTtqWnZmtqgTyj/iRJ
	3Z4Q1BtpEvmuNirhq1JVis7gvHtMYogc+RKqA9HEfgm2X1LfLD3TEus0nrtZv8X/s+1VPem8e7T
	vTvcrpjA6wiX9sB4wwd4RPUNi77RL4aSArpYmTo3iIsgatOupu+iVEI7qWauarL0MhxAwNVlEis
	4+hzILjeWbREFakkPtVeKidY9XseSm5OU/JQaGIj
X-Received: by 2002:ac8:5756:0:b0:55d:2e60:886c with SMTP id d75a77b69052e-5608f458d31mr558690951cf.16.1798844041703;
        Fri, 01 Jan 2027 14:54:01 -0800 (PST)
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm238389331cf.16.2027.01.01.14.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:54:01 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jdm@athena.kudzu.us>
Date: Fri, 1 Jan 2027 17:54:00 -0500
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev
Subject: [GIT PULL] NTB bug fixes for 7.5
Message-ID: <azguiP1HLrtJvPri@athena.kudzu.us>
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

Hello Linus,

Please consider pulling this tag for v7.5. It is all bug fixes, mostly
Koichiro's series closing races, use-after-frees and a deadlock in
ntb_transport link setup, cleanup and removal. The rest are smaller fixes
to the EPF driver, the MSI library and the NTB test modules. All of the
patches are in linux-next.

Also, my email should no longer be flagged as spam. Please let me know if
this one was.

Thanks,
Jon


The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://github.com/jonmason/ntb tags/ntb-7.5

for you to fetch changes up to ecdd9b5c6ac7c4d7a36b577c64ca48d3850b3a38:

  ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans again (2026-12-28 15:14:50 +0000)

----------------------------------------------------------------
NTB bug fixes for ntb_transport link setup, link cleanup and device
removal, addressing several use-after-frees, races and a deadlock.
Also, fix MW command handling in the EPF driver, error cleanup in the
MSI library, and a use-after-free on remove in both ntb_tool and
ntb_msi_test. Finally, restore hexadecimal address parsing in
ntb_tool, which had broken the NTB selftest.

----------------------------------------------------------------
Avi Weiss (2):
      NTB: epf: serialize memory window parameter writes
      NTB: epf: propagate MW command errors while status is reliable

Fan Wu (1):
      NTB: ntb_msi_test: Cancel setup work on remove

Koichiro Den (15):
      NTB: ntb_transport: Remove the device debugfs directory
      NTB: ntb_transport: Start TX offload thread after queue setup
      NTB: ntb_transport: Make link setup flags atomic
      NTB: ntb_transport: Avoid deadlock when cancelling link work
      NTB: ntb_transport: Publish link state after QP setup
      NTB: ntb_transport: Avoid losing QP link-up requests
      NTB: ntb_transport: Clear link state before QP cleanup
      NTB: ntb_transport: Stop QP work before freeing a queue
      NTB: ntb_transport: Stop RX tasklet scheduling before freeing a queue
      NTB: ntb_transport: Drain RX tasklets during link cleanup
      NTB: ntb_transport: Wait for RX completions before resetting a QP
      NTB: ntb_transport: Prepare remote RX info accesses for MW teardown
      NTB: ntb_transport: Clear QP pointers when freeing an MW
      NTB: ntb_transport: Abort link setup on QP MW allocation failure
      NTB: ntb_transport: Remove clients before freeing transport resources

Oguzhan KAYNAK (2):
      ntb: ntb_tool: fix use-after-free of memory window debugfs files on remove
      ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans again

zhang jiao (1):
      NTB/msi: fix error cleanup mw index in ntb_msi_setup_mws()

 drivers/ntb/hw/epf/ntb_hw_epf.c |  37 ++++--
 drivers/ntb/msi.c               |   2 +-
 drivers/ntb/ntb_transport.c     | 245 +++++++++++++++++++++++++++-------------
 drivers/ntb/test/ntb_msi_test.c |   4 +-
 drivers/ntb/test/ntb_tool.c     |  35 +++++-
 5 files changed, 233 insertions(+), 90 deletions(-)
