Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814218;
	b=rDDXP4n8p2miAA1EgtuQyVZ5QGr1n0yV4bh6paI4n+900CkW60Rpm1jep0iXh6WgWpZh
	 HhE6mwvRWKgQfwRZ7lZCweAbmTOmT45yqvFB1l9PYe2GXdtowo9rDk5ZpgXEfMN8cxfUv
	 UCt6vwu3t4iBOcmgPBbSZpuSvnK2N/zrTyoqrQ12mWwKtosJHMVJ8X0U/6ZJIiYI7SKrl
	 yVlndI2QXrKSMIo0m7jMKj9VjmykMDyMuCOXKAX4L4AG9zO5JZ6z2BsXAVnEVAoBhyNxt
	 Qs/64SPo90Rf/mKHas6K22yqDAZ66n6Pn9zz0dlGOoZlerTMxpI0uoJ9PpG2TO+MeDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814218;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=xCcqLrOWU1VHYXwI4EUGpe/6J0idrBoePxpkj89Fw9E=;
	b=PzbdODvqO39ftKTiGWHGx+KNzcLori1T/vl+rF9LUDtEO+//kcb23fINn3ZqZ7SCI0xw
	 7gxgEx3TzCsXh6FBHnorFuwQudXVsc0c1zVy0lFcUMnEPcNKF+Zjn6HMFmwOq7Z3jdQ7S
	 SXC141Ew0S8Sp2KvUHGq0PA7deUenquQb/oUL1OyqqhkjJagWKZ76z4Uew0InHKTUZwsA
	 axLzWUhE5Y+Tytd14tCBGPTkgSG+CqiBeYxywkMgJBkQGXM1wwyZGqdLiJ44TJYOeXaTz
	 pqCALLDp3gN9o/QJdPYY8ydfvuVdCqg2Svv5eYBKe8FBQ8yainhNfarRMgpggoOyFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpLuZTtz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3551F606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3551F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpLuZTtz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814218;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xCcqLrOWU1VHYXwI4EUGpe/6J0idrBoePxpkj89Fw9E=;
	b=HpLuZTtzEgJ/lAfHA1NAh8/nOCIDWyR1hyjO7XhclkXFyzi1uGjZTlRtpQfGjgrjTaVWE3
	w2vSfr7krul9CMAhP/ymKs0/rzHqauB8fWczeRxXYZEYSQzywMzwb1ESzD3S5gB3retm1+
	bDlH85e2qEHlbM0VFwJrsnV24wiWNQE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-368-_BcLBrloMeuY3aO5Lk8scQ-1; Wed,
 9 Dec 2026 11:03:30 +0000
X-MC-Unique: _BcLBrloMeuY3aO5Lk8scQ-1
X-Mimecast-MFC-AGG-ID: _BcLBrloMeuY3aO5Lk8scQ_1796814207
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4E9C31967C41;
	Wed,  9 Dec 2026 11:03:27 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7C08819560AB;
	Wed,  9 Dec 2026 11:03:20 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	aleksander.lobakin@intel.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	henry.w.tieman@intel.com,
	anirudh.venkataramanan@intel.com,
	michal.swiatkowski@linux.intel.com,
	jbrandeb@kernel.org,
	preethi.banala@intel.com,
	kiran.patil@intel.com,
	dan.nowlin@intel.com,
	stephen@networkplumber.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	alexander.nowlin@intel.com,
	aleksandr.loktionov@intel.com,
	ivecera@redhat.com
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before tearing down the main VSI
Date: Wed,  9 Dec 2026 12:02:43 +0100
Message-ID: <20261209110246.1130521-5-poros@redhat.com>
In-Reply-To: <179676856564.3148.17705932843715031405@kernel.org>
References: <20261207102028.1027184-10-poros@redhat.com> <179676856564.3148.17705932843715031405@kernel.org>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Tue, 08 Dec 2026 22:22:45 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> In its new position, ice_setup_mc_magic_wake() runs while the netdev is
> still registered and before ice_deinit() sets ICE_DOWN. Can a later
> ndo_set_mac_address call undo the WoL setup that was just sent?

[...]

> The commit message says the call is placed "as it was done before that
> commit". Since ICE_DOWN is no longer set at this point, does something
> else need to block MAC and WoL changes between here and ice_deinit()?

Correct, the old code had ICE_DOWN set by then and the patch does not
bring that back. I see the sequence on E810 with WoL forced on, for a
bonding slave the write from ice_setup_mc_magic_wake() is followed by
the one from the address restore. Without the patch nothing is
programmed at all, so a bonding slave that gets its address restored on
unregistration ends up no worse than today, and every other port gets
the wake setup back. Blocking address changes for the rest of
ice_remove() is a separate change, I will send it as a follow-up.

