Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001737;
	b=JZDCit0cARd5ZHsCtq9/RDMzRXVx1hDJCFpDz6uAj/Yg86zR955hV8vbzBIB4u44HDej
	 DN3SdVnAXEhr0ppf+x5rrliL0wqA4UGbiCgbELFX8Pa/n6FT+Z5nD9M7wNWTTCC0sqarr
	 4rQdxqYkOOpohFz3Gu7ROh+nfY2NE8hU9L5KkF+rZq/xGEAzOfF31uKUcSNhEuqOODPp+
	 ywznHlWW5fRV3XmMP+5KkM82C+Spc9FsJbE9JnNcHAyDVcgbxwb5zhk9I4QsXouyP+3uZ
	 Tq4ePiIe2yRdMG+soQI190/qQrpvGzCarbQQrWu2RMvvV3SE6YsNsHFrtkMO+3yrM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w7ScXhhVUJLD5+8kwUWjkN5ehgvCmjdgphNR1DWoGNE=;
	b=4oBuVtimkRSypRAwkpJC8qcAzU5+bZVLKhbK3IaZ4F9Yz+q0BQf5IzmKmgwMG3fba/kM
	 94p5h5WHgabKkY5DRqb/rWfgc6C2MCvHjrO0eNhOI3RCehxTZtGYvcqTzF8HlB8ksEuo/
	 3ZY4LD0COjjUoNtNt/mEXawQ5ROZEUgkX+pWS/L/0IWW12XqeHEhREhpI1qVnJ6ziMbAG
	 cfT8fqvRSGknz+Q5SOKtRg1CC0ySeR61rihCryZNjV0BFfNrqqBtlaa35+QYh4kVZpMjE
	 GCppnB+8wnt9bUkJ/9tsIeh9Hj1DtmYZIbBzYLb97wE5JcqVBj+79i3bbgAdLQaqZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hWEs2Q0+;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28EA606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28EA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hWEs2Q0+
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f05bc71e01so40676725ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796001735; x=1796606535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w7ScXhhVUJLD5+8kwUWjkN5ehgvCmjdgphNR1DWoGNE=;
        b=hWEs2Q0+7LmwpdZGfGA26NVnqiqId4t/IY6/0nTp5mnOtOUBAp3wd219Pme1G5ZON2
         zcyOTLFP6pDoYccwLVFgV0aB3xEwIuUVVfFOcABuI5G9FFyxWRepnHR4XEYue2b0ANCy
         JZluNjjUe2jnX/eGqxOCbRhOCkFTR5j37n3PQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001735; x=1796606535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w7ScXhhVUJLD5+8kwUWjkN5ehgvCmjdgphNR1DWoGNE=;
        b=pbr0701aajOsLE5eHZJKSzwrt0avAxmuLPt8e+rsfYULI8MzfInmnWF9TIwN+rDftn
         Kct1grzMmbzvCR0/OVLX41YleFPo84z0QMjqnWj0x51Qj707GghR4grVYOCrk2Zh5QtZ
         RFE8OYVDGpBRNg8fXRe+jaCPQusMwGCllMi2csdD12cVSzmh2eh6ITKWK8uHNX8t7UpL
         Hzg9SdU9/aKScfRObfQWr4Weopz/6WMe4+mEXJMCLPR7OuVhaEXraVHQvGhVKwKmiGBL
         qSiZNceu99rMT18GpwPfqlklRyJs0KCic2RGTqrIiola9Sg8dMpZ+vCZOr8uAhjP5ehr
         wgSA==
X-Forwarded-Encrypted: i=1; AL+hErGMJdU2SqqbdUOosDMrtb7WluhgyWHO4yn4IjMqt+mxspw/m2g56C66AWg64GluP0nSVMugVV+2+cbIkt4=@vger.kernel.org
X-Gm-Message-State: APuU4Z93SQevHrnWf7q/jJmhVuJZ57kvOndEmt6ikbSr4VRqReXrmjom
	fQ5LjKzyqg5UZX+9RbX/R06wQq6J5JUYEoK9qJeG9Ghq2ScAVRukwhHYxhIHI7Msk2Y=
X-Gm-Gg: AZFdTZfPADIdjbhlFHxmIcrnGJ4IQGD6H6UWyyCNKCBwU/tjjPicd0d8dXJ8zFs6f7j
	Bn4pjRH6pBmg2FkgNOYpru7G2ZYY0XLFEjBbs/2qgWLqWI/y2k78tGAy8aHvbwy5Gtw3ZWL5x1h
	wzrXz4yDwhpZEGiriIMeWb26FjWo1FYCyEbxDS7WpAF3rRABCOYKHhQE0nbUB0op3I12KfCbhOF
	eJ8PoAk9BvdLaNfYj/gi36IOMro65wWTZDAlQ3MbZkw1ZYaTcrPI6I2UJ+byn2c5KZh0hVdmP1f
	/u9PxhhIeTksbFyt/y11Iq4ZzDCj+f2rdUUnLOmiRpae7x2sQccDwEU3ArfTGqm2yMz1MKOdja+
	e2KR7vWNpGvuesZhUmpeIGSfSx3qkVxqSzdN/HPliSbrW9ld2wDzJd0uXENyVHOT1O+GSEv2Rl4
	5pY0lnS6aMH7r4ArCpXl4gbs8ALetpF719kcot+CQp20Vm7Os8IWVO2mv8CFlQPC7aPNuCzkhk/
	7/sEo810/w15SNHbgAC7hkFjkf/74MkvqncpRqFNqFVfHbvH52b3E8etxI8fQjKpp/POJVQHriG
	zJ/ZsWuQjZUaTKK7qIpmFIrSinyfwPhGapcHJVR694JP6qshjuB5c6pkOB3V4bbBG8wfG+YU90y
	jZtyfsypaOxc8XmvQLiDsh8wTDBAmPGlv5NWlipYNTizlxnZlrIWjQB2Gkj/a+xI7
X-Received: by 2002:a17:903:41cc:b0:2ef:ed4d:d69a with SMTP id d9443c01a7336-2f03ef3d432mr337751495ad.6.1796001735016;
        Sun, 29 Nov 2026 17:22:15 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm98858205ad.49.2026.11.29.17.22.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:22:14 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v2 0/3] net/nfc: three peer-reachable skb bugs in LLCP and NCI
Date: Mon, 30 Nov 2026 06:52:05 +0530
Message-Id: <20261130012208.1962491-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Three independent bugs in the NFC receive paths: a 16-bit truncation that
overruns an skb and panics, a use-after-free on a received frame, and a
NULL skb handed to the nfc core.  They touch three different files and have
three different causes, so they can be taken in any order; they are posted
as one series only because v1 went out as three numbered patches in three
threads, which is what the review objected to.

1/3 holds the SNL allocation size in a size_t instead of a u16, so a large
    SDREQ burst cannot wrap it and make skb_put() trip skb_over_panic().
2/3 takes the skb reference before sock_queue_rcv_skb() publishes the frame
    on the receive queue rather than after, and releases it on failure.
3/3 stops nci_add_rx_data_frag() forwarding a NULL skb to the nfc core
    after it has freed it on the reassembly error path.

Each was reproduced on net.git main under KASAN, and the patched kernel is
clean on the same reproducer with ordinary NFC traffic unaffected.  Found
by AI-driven fuzzing built on top of syzkaller; every analysis was then
checked by hand against the code, as each patch records.  The reproducers
are not posted - they go to anyone who asks for them.

Changes in v2, all of them from Willem de Bruijn's review:

 - a Fixes: tag on each patch.  v1 had none because the clone we were
   working from does not reach back that far; from a full one they are
     1/3  e0ae7bac06cc - gave nfc_llcp_allocate_snl() a size_t length to
          add into the u16 that was already there
     2/3  1727cf937401 - put skb_get() after sock_queue_rcv_skb() in both
          handlers
     3/3  122c195872e9 - added the target-mode exit that forwards the skb.
          The NULL itself dates to 2011, but until this commit the shared
          exit path only reached nci_data_exchange_complete(), which
          accepts one.
 - this cover letter, and one series rather than three numbered threads
 - the full get_maintainer.pl recipient list
 - a Link: to each bug report in the commit message, instead of threading
   the patch under the report with In-Reply-To

v1 of the three patches, each threaded under its own bug report:
  https://lore.kernel.org/netdev/20261123023548.3351531-2-piyus@iiitd.ac.in/
  https://lore.kernel.org/netdev/20261123023519.3350997-2-piyus@iiitd.ac.in/
  https://lore.kernel.org/netdev/20261123023446.3350387-2-piyus@iiitd.ac.in/

The review:
  https://lore.kernel.org/netdev/willemb.360aecefa3166@google.com/

Piyus Kedia (3):
  net/nfc: llcp: fix the 16-bit truncation that overruns the SNL
    response skb
  net/nfc: llcp: take the skb reference before queueing it to the socket
  net/nfc: nci: do not hand a NULL skb to the nfc core

 net/nfc/llcp_commands.c |  2 +-
 net/nfc/llcp_core.c     | 33 +++++++++++++++++++--------------
 net/nfc/nci/data.c      | 15 +++++++++++----
 3 files changed, 31 insertions(+), 19 deletions(-)


base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.34.1

