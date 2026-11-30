Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044853;
	b=XXbdH4ONHYE8FLJm60TFBz9+c0Aa//1nHDieDbTcH5I4iosWkBy9i1r7cc0HjSYN82QC
	 JIl//gJARakg4Ct6komdd1vAhz64Bs/1cGmUMJ9TvnaPdQv6B61DmdrVSzEhE9dKLDiI1
	 RRbaNxUv0tDxJ5yTtepknI3mUnFRyiqy0CWcxi7JMzDBu4myXkRm6zRt6/csPWJH0QOvm
	 OABN13vA+HP/x00lTkE8tAMKGFtDppNC34b2iwiq1cn0ao05Q4d+ddmikE4N0wl3+yZG+
	 mGq28f2CF8VAhHDplm+Hj8vGEQajnO4Kqh5TaL1SrMPXZx9iwwx8x9+aCaeVs27NCjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044853;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=9kyzBrU2XnQAYGfb+jT0Ee4QesyA4rZXD6yQSpc+PeM=;
	b=Mlmx50hvuhP+GM7yQLx5A7bp6eA1OUEnUhv8ej+tjtIOTTBb1riNWcXiLjq8f0pmFWVk
	 xohWouZH2CgMXMERN01BdhlLnbELZlmW/3/d6ewu7N/8I6QssxFqooOgz5TTBqE6V/eW+
	 8ptr6TFp9WQggT/3y396lC+QPR+HzAHYAEeIdrqzJBwnzgKo3QQYD0pbFMDuwCE5mJPzB
	 iQiYx+t8l6Hph/FdY3aj1nAruX8Shp940nasXRHgMcNZMWszM8ErLx9I7IHzDvlelCObI
	 glm/o6UlfGVEUMXhiDAy1HjVAF5h5oXn0zz4sBgtZCMCYE8pHD3tbL9CzONKR/frnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gRZdOxVZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A04606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A04606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gRZdOxVZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796044852;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9kyzBrU2XnQAYGfb+jT0Ee4QesyA4rZXD6yQSpc+PeM=;
	b=gRZdOxVZpdX6j+IaLjpWDexoDqwLQn/+Vgo+9sbAmIYxs9ltxbGW+0gGr53WUINraAd3zS
	nlkZr9Zl3d4lWsjMUwQYvPiH60NLAy/qSfcmWpwzIy+GUgEshVXWrS9NVrgcDsx2e3EU5T
	/NseMS6Tteng4QKHuQxfaYWop00ssxw=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-463-HB5dUyqDNh-Mb4zoK5eyvw-1; Mon,
 30 Nov 2026 13:20:46 +0000
X-MC-Unique: HB5dUyqDNh-Mb4zoK5eyvw-1
X-Mimecast-MFC-AGG-ID: HB5dUyqDNh-Mb4zoK5eyvw_1796044843
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9FEBE195D034;
	Mon, 30 Nov 2026 13:20:42 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 79225195608B;
	Mon, 30 Nov 2026 13:20:35 +0000 (UTC)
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
Subject: Re: [PATCH net v5 4/4] ice: use a VLAN agnostic multicast promisc rule pair for PF VSIs
Date: Mon, 30 Nov 2026 14:20:07 +0100
Message-ID: <20261130132009.1176908-4-poros@redhat.com>
In-Reply-To: <179585821237.3135.7178956472467266393@kernel.org>
References: <20261127085714.1207361-5-poros@redhat.com> <179585821237.3135.7178956472467266393@kernel.org>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On Sat, 28 Nov 2026 09:30:12 +0000, netdev-bot+sashiko@kernel.org wrote:

> - [Medium] In ice_vsi_sync_fltr()
>   (drivers/net/ethernet/intel/ice/ice_main.c), the error paths rewritten…

Right, nothing retries a failed promisc step on its own, with or without
this patch. The service task has skipped a VSI that has only
ICE_VSI_PROMISC_CHANGED set since commit e94d44786693 ("ice: Implement
filter sync, NDO operations and bump version"), so the retry comes with
the next rx mode change. On the E810-C, with the DFLT install made to
fail by a test-only change, an address list change after the failure
installed the rule and unknown unicast arrived again, 20 of 20. The v6
message says this.

