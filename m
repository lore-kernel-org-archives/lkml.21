Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764402;
	b=cq7C4P+T6GB+GVZdVqV4y+rgp0fd0HnHWxCM5qAVEuiN31hrio2zIQd1IqMcyCtJbgiY
	 R9l6HWSE70377knApOjogDoCeio1DQdXld/1QPpQZyMqRZeF0D5DbgX6eRN9ks4U2E/77
	 o/6CNYNB8Wfp81paI/XiuGHUib3NkcK+GTAWaE+dXCuY53QB3KRhMWUpAE/lJORgqriSV
	 XXn6KGDy7HItrkUI+wOVj6Hmmh/BUb7KpOvpWERKw2CDlYje6eYSzZB/UYjkZd2ZvITHN
	 4aM2CoSinN59FxDwhodkXjVjoZ2FvEPUgJABPnV4A9FBLblV/EqvslfY+W+78lRBp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764402;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=TNtNwXmbTyEACdhu9UK/gVjJme+xT3mKfPdRyI189kE=;
	b=jIrXqo50Wo30QW9nexsldSueipStwIz/NeVJj3zKLBHNnCf60AU1NUuV03FZz74PQ/CH
	 fogWcc8RNWYBdzCwqwtayFEaVvZtYzMFoVcVR1oggUSLg04RrN3QgVLFYI0z/yLq7F2LY
	 y3cvNkgDKZywouUCkwfRAI7B5W03N1AzIREUqO9qh2Q/spTftdEjMzoSRu9188LlaqoPN
	 LAn1Hq6J/NHtsuTj2aUWjlPPtQpsP8s2U8RlsyQsnlWZM2ZBoXVsmQ0ZxQ1v9B4vhqV94
	 cF/1+0S3cb7yuDOAD5GUuT6Of+eKoFJA+t8XJmZZj4Sw1bud2WWIXLnaUMGtYo4Z5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eLPinyxg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9A7606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eLPinyxg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798764400;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TNtNwXmbTyEACdhu9UK/gVjJme+xT3mKfPdRyI189kE=;
	b=eLPinyxgVIs+FNjvZ0U5WdHmdxLvtmngBxZd1g8KrBIKyEro+I7Ty+7hkoxhFKDTBB8LnL
	kDTJ+xqsRwT/s10c1MDoucO0a5Mn0BR0Rtxd6qJ6v0pnmzcSggt9GVCNPL8drP+duJnarj
	aPJ6+/t8Vioo4sYpL2+Xcx0SqnFykO8=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-186-We5SM3GBPNCvJxD_JI6xRQ-1; Fri,
 1 Jan 2027 00:46:36 +0000
X-MC-Unique: We5SM3GBPNCvJxD_JI6xRQ-1
X-Mimecast-MFC-AGG-ID: We5SM3GBPNCvJxD_JI6xRQ_1798764394
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 209F2195608C;
	Fri,  1 Jan 2027 00:46:34 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A80F3195609D;
	Fri,  1 Jan 2027 00:46:30 +0000 (UTC)
From: David Howells <dhowells@redhat.com>
To: netdev@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Jeffrey Altman <jaltman@auristor.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/7] rxrpc: RACK-TLP fixes
Date: Fri,  1 Jan 2027 00:46:10 +0000
Message-ID: <20270101004623.2197878-1-dhowells@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Here's a set of (mostly) RACK-TLP patches, mostly found by sashiko or
Claude.

 (1) Fix shadowed limit variable in rxrpc_transmit_fresh_data(), thus
     restricting loss probes to the number of (sub)packets specified.

 (2) Handle an ACK with a shorter SACK table that doesn't cover as far as
     the preceding ACK's SACK table did.  This may cause packets to
     incorrectly be considered reneged and may cause problems with loss
     detection and congestion control.

 (3) Fix three cases of integer truncation in time unit conversion.

 (4) Fix the transmission of delay ACKs to add in tx_backoff.

 (5) Mark reneged ACKs (ie. soft ACK->NAK transition) as lost so that they
     get retransmitted more quickly.  The RACK-TLP loss-detection algorithm
     doesn't really apply to them as we know they arrived and they weren't
     lost due to intervening network issues.

 (6) Fix detection of TLP probe responses in a couple of ways: don't detect
     a probe by sequence number if one isn't in flight and check dismissed
     out-of-order ACKs to see if they're TLP probe responses.

 (7) Count in-flight packets directly by tracking them in the rxrpc_txqueue
     structure rather than trying to derive the quantity from values that
     change at different times.  Special handling for TLP probe
     retransmission of an already-ACK'd packet is added (the ACK parser
     ignores re-ACKs of already ACK'd packets) as is TLP probe loss
     handling on RTO expiry.

Tested by running fio doing DIO reads and writes against a local AFS server
through kafs, by checking out and building a kernel again through kafs and
by using Auristor's rxperf client to bounce large send and receive requests
off of the in-kernel test rxperf server.

David

The patches can be found here also:

	http://git.kernel.org/cgit/linux/kernel/git/dhowells/linux-fs.git/log/?h=rxrpc-fixes-3

David Howells (7):
  rxrpc: Fix limit on packets to be transmitted in one go
  rxrpc: Fix the handling of a shorter SACK table in an ACK
  rxrpc: Fix time unit conversion truncation
  rxrpc: Fix missing backoff for delay ACKs
  rxrpc: Fix ack parsing to mark reneged ACKs as lost for RACK-TLP
  rxrpc: Fix detection of TLP probe response
  rxrpc: Fix counting of in-flight transmitted packets

 include/trace/events/rxrpc.h |  11 ++--
 net/rxrpc/ar-internal.h      |  42 +++++++-------
 net/rxrpc/call_event.c       |  34 ++++++-----
 net/rxrpc/input.c            |  84 +++++++++++++++++----------
 net/rxrpc/input_rack.c       | 107 ++++++++++++++++++++++++++---------
 net/rxrpc/output.c           |  23 ++++++--
 6 files changed, 201 insertions(+), 100 deletions(-)

