Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195746;
	b=USHWFoLXqiPFrcHLi2Os0RRacueHq8wgy/dLMNMlXL9kxl3EKe7soygmX1zTKE74K8Pv
	 yaIoJZqOQTPlfDyXb35f0Lxphu0ueMq+DhfM7OS3osfzZuHxdOw9D5Bv8bDf5eddzWnus
	 4TFp5O07hgvrWiXFj3oI8mujHFzg+c3b5xbwQ6A/N8WN7FJXJPmd9kW5XvZ/jalhOewEU
	 Zmpn9DuNOGLCNDImrk+pkNHcMN12a6b2C6JXhx+K8sqTrbiCyRuHPwHD788NLwNBpHlWZ
	 /nBzF0UHBvxjsN1lpQINhsbHgy5yTrpMsTExQVX2RxzRmb7SlCp8UjofpSa9qLAd4BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195746;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=ap/+//UIskXbdVsPj9r7vQxbsN6utgOrNeWWvNg10fA=;
	b=MG0hLDaxqgDqqFG5RilQT0d2TDn5K9ThrJYu/fnZcaGj09rhgFTKLeT84Kb6XNz8TVSD
	 jPuEl9uCAJ7ptiJu7y+1Ispn7VJjgon+35Q/GmdgY6LIpaslZZoDw1sxtI6kZBpBIjYFG
	 CLXpGSEA8p1XUvLaFoSkWZ9X9dVnXBHMU/VC4SyyJGhBrCBDktgD5oarhYjBp3uyGFJ+x
	 gTpNdVpGzChgz/hddGPRT1so2wkQvHmBj1+MeetLs2W3WQQGEJjGYQ7BwoE/da7xSsXjz
	 NTObc/qNh+7Xk2mA43Kubyk5UBKd7hLrlmTwijDhtQ65JX2DlvUoB/vAGJjwxZ9Oo7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FVImJrbx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531C9606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 531C9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FVImJrbx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796195746;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ap/+//UIskXbdVsPj9r7vQxbsN6utgOrNeWWvNg10fA=;
	b=FVImJrbxETgu1vqTw5nuZzy13EKeiEwQbI0PXUthW3IcapyuPQilxQmdtnUa2+b2/biPHb
	5gsCVOtxV1Dk/+H/Hvxoa/C8bLvsCHfxLEKragf572oK3kDRrPCSyz9S8w1KV70iCUMAsz
	U4Wg9IGAsknpGkRf1vZLILR+F/yUa1k=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-294-fDM314rMOaChFSsk7b1aqA-1; Wed,
 2 Dec 2026 07:15:39 +0000
X-MC-Unique: fDM314rMOaChFSsk7b1aqA-1
X-Mimecast-MFC-AGG-ID: fDM314rMOaChFSsk7b1aqA_1796195736
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 00E7B1865DCE;
	Wed,  2 Dec 2026 07:15:23 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B98DA7DE;
	Wed,  2 Dec 2026 07:15:15 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: Petr Oros <poros@redhat.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Simon Horman <horms@kernel.org>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Grzegorz Nitka <grzegorz.nitka@intel.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Wojciech Drewek <wojciech.drewek@intel.com>,
	Marcin Szycik <marcin.szycik@linux.intel.com>,
	Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
	Ivan Vecera <ivecera@redhat.com>,
	Alice Michael <alice.michael@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	Patryk Holda <patryk.holda@intel.com>,
	Rinitha S <sx.rinitha@intel.com>,
	Aaron Ma <aaron.ma@canonical.com>,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v6 1/4] ice: stop the service task before the PF is unloaded
Date: Wed,  2 Dec 2026 08:15:08 +0100
Message-ID: <20261202071511.2527220-1-poros@redhat.com>
In-Reply-To: <179613138179.3146.62995099966356105@kernel.org>
References: <20261130132107.1177185-2-poros@redhat.com> <179613138179.3146.62995099966356105@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On Tue, 01 Dec 2026 13:23:01 +0000, netdev-bot+sashiko@kernel.org wrote:

> - [High] The new early ice_service_task_stop() in ice_remove() does not
>   keep the service work from being queued again during teardown.

Right, v7 makes that stop final. It now also disables the work and shuts
the timer down, so a caller that passed the ICE_SERVICE_DIS test can no
longer queue the work, and a run in progress can no longer arm the
timer after its delete. ice_devlink_reinit_down() and the error path of
ice_probe() still stop only once, both are older than commit
8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")
and are not changed here.

> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but it is a high-
>   severity sibling of the timer use-after-free the patch fixes, in the…

Right, the recovery mode branch of ice_remove() gets the same final stop
in v7, the shutdown closes the armed timer there too.

pw-bot: cr

