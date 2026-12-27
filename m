Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392181;
	b=Qguxxg/GHJDAaNKOTTi2+UXvzx1rbvFmdKl8g0Rwy9V4UtIagdSaprbugG/ocym8Jn8H
	 b6cbD3+g6TIfOkqArR1IVnikqAk3WMhZnTTZPPWz8BKLZPtom6zSu4642RIvRdhN5nVgl
	 7yyMJYICLENv/VAAPZ8YfJka/1pUSjTh4i94kL+un6ML8NvoWOHjOfwsxgqO31x2FJCF4
	 Zm9QsnK8xuV3JXhbQXbcL6czZxRLlt13ccafPohJnhuJ77dohAfxc+gjTXEnxiCJuSKU2
	 svE2eV7nOFYF7BgrGBEyl5z0aFkHOCuSPxbacjEtnRajxhB6LQ56JsM8Vw0MpW/0Osw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
	b=xfUjEO/iTThY/xZD8nnaNDdHE7Yj70PdrpY/r0G9hZ6rFGtrl4yP02PM2shWveK2teKJ
	 zB50Od07tUbfLI9JaOks63gaEsO4fFI4uERTHgaPJQd2N/kNmwmE9ayEIf1M97gx95nIj
	 lhA4dcGLNGdMrB8i1VNkgiR8ZwFndx4UWNhF5H98TzDVTVdeRIStN1YxznX6LXqnc9gOk
	 3jNp5EHxPLZHL9W7q0YF/h8ehj2plkP4cHDchrqFRZlVzXI18wowavvw+qOjxflR+16im
	 aZXSAJ44TrDmFL0ohIlxU+Z7iHQfRt/B1r+Dl5q6pYDlp4dfvl7r3BuZPiKL6MZVIyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci5sCH0;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DEF606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48DEF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci5sCH0
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b271e573adso1992091b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392181; x=1798996981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
        b=sci5sCH08t60W4t1WwDKeXtwk/RH421kZNL0WJrltdf1Q2euNQ5Vua0O2QKrwhVAC/
         pPE47QWrp0i+fM6UzfKnboW/zlSjd7daUdXMJcJ7MKaN+cjXdOJQKwqHjtLimo2E5JON
         0V4lNRcWbJQIR+lfxnZ9ee9PqjyrgI2BmCCG7d4MALobzUrCPeJpuUVY1XQt84uHqvRw
         LVNTT/FCKiM+GEeZGL7J4Sgd0Zj9yxnP2GbTLaxtkyQUF4Ah2k7GoncG604UxlfJ8S5l
         SwDZU4yPwPJUflrhWvhKQ+/h1Wbe7HEk1KZyxz2Yn37enjQHyM5sGlD/1ntLzsA2cB1G
         eAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392181; x=1798996981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
        b=EHC+PvTJhP5qLmVA1FTpArx3L2+2z6Jy7fWvuxAIMFF3Z4X/+MhPHIWjaVG++OD0RB
         6IVQYTF40ddXR0vLlqf9Qt7DcRHezUtGZ+f6gikR0SoOwcH0y11pU4HPgn5b36kS9z5c
         9yOOewcOFjEI47mxN63w8mhmhy14+gTBL3FLFIScTwgAuLArKDPZkIkN0dHyy+CM3t4S
         akuiufXhDrpkOzvRclPcCM576edtG6tODi7hRiSgv84OxnXHCFfShQ47LogFmCbCSLJl
         xIO6VfgmMw+XBd2Im8d7UwE0vWnZlbFGVfKow4RJSlbH6EUP57HDjtcXDxNh585yfjd8
         oPjA==
X-Forwarded-Encrypted: i=1; AL+hErF9gGrOHv41ToTXv4yWBzalRFYvKGieniBVPGwf+xRqWD+Ae3UzrGDeKXspdf85V14aOKHuUG6n27/8xfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyX7bo+y2Da9x/lCpNsX5G3zBck1snc44QsYxltq/VY/WiPiJz
	nT5ph79ZRDDiwzLP0QCZvXDngF3mcaeI5RNX8jdLAm5l/9CuWvaSljvEL625ei9qnWY=
X-Gm-Gg: AZFdTZePMIBSU7DjMrp4YYR+t3dMlJjgoRBgnd+A3EuiRGDzhaRGrHnJjCIeIPOhrlU
	X3T+xMkRZGC/i4OkAiiKnqlOtabxRvvXphmEPH1vheQsn7Ro3h1c9/vMPQxr88plNleMHDWKJi4
	SuRPTOypK9nGtmMO01rsK//ho1Ot7cE6CW0DNlaIODIqZDiFrneU/FvRlGghvPnT9Xp59EXsiAf
	nVBGYH0EVtUZCNYeBRWotAgB2dl7PLeyezZSe+h6jGm+zMbcQgaLzGUeV/CqFOha8OaAyV16PLA
	DkXxzIMJ62Zym0vsj1u4lMD5ZjoNPLTrv8D6RJwO6OoNt/1T93an+AHFPIMftZVGf9JDNcSsnw0
	LHX3O5cjHYyZGIHrUmTlxvzStXSXYnq9Y/7f8Ou2Z4pjrrFYcwOigrrqQ7BJEOCdKqtSCNtJOUy
	XG7Jdvava4SsjoYyKjHwdwKvWmcpyU0Za/9oVFALX1SoZuCkcS1ZKDAi7RLZTHJ25lv+ni1w1HZ
	Rmb/RBQhzbwYphpLmA++Kgf3z/poZ+idlk0NeGCh08bl7Y67gs+UvyzE1TleTjKQ07UEC28QZWV
	EOs5CNC5Elz6g0rQ7+DCw0vM6KSULyjTmLEz5NFrkryVXy0/l1R7
X-Received: by 2002:a17:90b:39a7:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3bbbb7c8e04mr15040040a91.41.1798392180511;
        Sun, 27 Dec 2026 09:23:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm16252027a91.1.2026.12.27.09.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:23:00 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net 0/2] sctp: fix restart on a closed socket in SHUTDOWN-RECEIVED
Date: Sun, 27 Dec 2026 17:22:51 +0000
Message-ID: <20261227172253.4105668-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If a peer restarts an association in SHUTDOWN-RECEIVED state, and the
socket has been closed, the association goes back to ESTABLISHED: the
peer is connected to a socket that nobody can use. This was fixed for
SHUTDOWN-PENDING in 2014, and for SHUTDOWN-SENT in 2020 [1].

I found it from this message, seen once in a long test sending SCTP
traffic between netns:

  IPv4: Attempt to release TCP socket in state 8 000000006c59a49a

It can be reproduced with clients using a few source ports over a link
with some loss, 6 times in 50 seconds here, or with only one connection
in the new test.

Tested with virtme-ng, KASAN and lockdep enabled: the new test fails
without the first patch, and passes with it. sctp_ifwdtsn.sh,
sctp_vrf.sh and the functional tests of lksctp-tools pass as before.

[1] https://lore.kernel.org/netdev/20200520151531.787414-1-jere.leppanen@nokia.com/

Abdul Wasey (2):
  sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
  selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state

 net/sctp/sm_statefuns.c                     |  13 +-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 177 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh |  71 ++++++++
 5 files changed, 259 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

-- 
2.53.0

