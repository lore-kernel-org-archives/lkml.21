Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814196;
	b=WszdQ/tAieVk4Q+Y1i025Mch1vT7Zgp/r3H3dMg2sNMtFMmMApADND0gNtRUgCdV1JdP
	 7XuHYXxpXiucviEQIEECM1hOic+1YbWZz0s++ow3USOQLwqKJdvXfOIWM0kH6NAugf6Ev
	 +LPC68xe3ZccjUSEiZngsAdZ5yyD8bfYEu5qTr432EOxFEMDqfDWKB6zLVst439iNTvX/
	 vqjOOE+nZviIA6MV35fHs0vECKQG1YLr3Wc4QDHdHnPkh2AvIO7CfJRERD9cUPQ9A6Drt
	 RkKW8uvkhAtAharqTXkYWZb57hyWKKQUbpq0vI18Adj1vJjiaQGxFxDu9cEK88HZ6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814196;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=rQMzpAQYz9P8yjRYZ8iw2iS19pbil9ZzjresxkvZnJw=;
	b=DTUgZMtmpQKwECqBvJm55ehLIoRptt+HTXjLFqn4yCsY1DhhZ1esZO3WbxBiqnNw5RNg
	 wbU+Eey5bBJufB83oyXvQj4pqKaIlINzkIZzqRpkE0mIFTy/bxaFsp6+4oJuz8inGyRFW
	 um9C5RAIdx5zoJwXUJDZcU4usEqM11DrY2xxFxrxd7UDHPDLc1yFVODSm7AonZeelGynq
	 V+A8qkAic1yRRk5uZbFOXHPWI6ot/ysH5du2zDFpFNHLzO9YCX0CyjQ96nqSvb9Pro0Zy
	 T3cjNOWqrfARI3Gu/a8mKksyY8iwn/6u2AZ+3IQC9ddey9NV3G+IDQ5FjnLYD5m5SwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MB2VasKd;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9462F606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9462F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MB2VasKd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rQMzpAQYz9P8yjRYZ8iw2iS19pbil9ZzjresxkvZnJw=;
	b=MB2VasKdSCGeoafUHYDoDpfY8jLjSoqt7lLJiCEs3vSiPwpI/uA5QOKJ/OVuDyO7WPWbxS
	Sr+2bECVoBsNVoC1fQgFyIlEf+fbwVJm1ABDwcvOmJPGDI5Z0oMQ5aTKquZAby5QEGg+SR
	Du9nY9KUU6RX1oWtonUEbT3SbL0IUJs=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-111-oRwTcmyLOLa2NGQhGZ_nWw-1; Wed,
 9 Dec 2026 11:03:09 +0000
X-MC-Unique: oRwTcmyLOLa2NGQhGZ_nWw-1
X-Mimecast-MFC-AGG-ID: oRwTcmyLOLa2NGQhGZ_nWw_1796814186
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AFF4E1831375;
	Wed,  9 Dec 2026 11:03:05 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B7A1C19560B4;
	Wed,  9 Dec 2026 11:02:56 +0000 (UTC)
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
Subject: Re: [PATCH net v2 03/10] ice: stop the LAN Tx queues when ice_vsi_open() fails
Date: Wed,  9 Dec 2026 12:02:40 +0100
Message-ID: <20261209110246.1130521-2-poros@redhat.com>
In-Reply-To: <179676855916.3148.3638883000079068740@kernel.org>
References: <20261207102028.1027184-4-poros@redhat.com> <179676855916.3148.3638883000079068740@kernel.org>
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

On Tue, 08 Dec 2026 22:22:39 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Does ice_vsi_open_ctrl() need the same fix? It runs the same
> ice_vsi_cfg_lan() -> ice_vsi_req_irq_msix() sequence, and both of its
> failure paths still skip stopping the Tx queue:

Both ice_vsi_open_ctrl() and ice_up() return from a failure after
ice_vsi_cfg_lan() without stopping the Tx queues, and this patch does
not touch either. With a forced failure in ice_up() on E810 the next
open fails with "Failed to set LAN Tx queue context" on the parent
kernel and with the series alike. I will send that as a follow-up.

> [Severity: High]

[...]

> The ice_down() call on this label was already there before this patch, but
> the new unwind now depends on it. Could err_up_complete undo only what was
> actually done (stop the Rx and Tx rings, free the IRQs, free the rings)
> instead of calling ice_down() on NAPIs that were never enabled?

The label called ice_down() before the patch, so a failing
ice_vsi_start_all_rx_rings() ends in the same napi_disable() with and
without it. With that failure forced on E810, ip link set up never
returns on the parent kernel and with the series alike. Unwinding
ice_up_complete() by hand is a fix of its own and I will send it on top
of this one.

