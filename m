Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582949;
	b=IlxhHNTzF0gHDGRu6x82Jj3ziO02qoM/LYPSpvEBgCHwOiD1r/UcjXKnOU6DjkfhN0tP
	 v3mcgLy4uFgFotKj1B8059FVX4jf2iO8ZKbr1hsoiNvrmbfDgaDrY0g45kUVUO82sw+ni
	 M8Vn52faeWjlVB9L1nrOZMK3XqpsZv1rJVOW+Qbp3XL8t6n2e4Li8kyWA5rXFzwuPKoFl
	 lpYGZIvewj3kkie6E/6Jmum06UWQPWfV/N/3lieuwPhpadVcisHbM3a3GayXI5VtxKuLK
	 P6OmfIc9XwIc6QCR2Knqme984bP8GS1w9tpQRgiu6jfivuYP4s07vR/SKI7P10tzFZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582949;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=VFPtRxZHmE6BUk+wahZ3ybQQzenpoXDO3/F1uYVSQFM=;
	b=El2BxyGmVGuCJLAJea5tQIwFWPSqaXQLVc/pcVfRRD+901aKVm6cJgXLPa2mzZhGLctD
	 4a+JT+suKeakTTxSuHU3pWF0b0HJBPNjmAgT+F7UEr4TGLgPdrrQqOClseumrkejzYIGZ
	 RoYT/jfjw6NCwAG+u2h9qKl9R3hFRMV1bdzYOeUAAjukFkyHz1FJOBFmfnevuHWRooVZw
	 OKFEIXrOUHS/6vXL9xJVvPVjXPQPx67o4m1HfdlYRk2j8yI715crBDCRbOas/d30NMpD9
	 E65/uT61u+k5PKQsU6cjKnYKoRjrmc17947UGpjj7/GVWZ6SEspmaXjrtYlV0nBHVlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uzd7YZ84;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7374606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7374606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uzd7YZ84
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797582947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VFPtRxZHmE6BUk+wahZ3ybQQzenpoXDO3/F1uYVSQFM=;
	b=Uzd7YZ84BULtPmF8PVTEKPfR1eo5rHK1icSIuC9MhJtZxY3t2C+CBTM8Ctq7E/9BbJyk1O
	/TTXNnvhB8W/6qTk4VXtGqngD7Wf9mcgywgSPrUJ1tEs/ZxPDLkWjA29NGU4bqqcPOWs6t
	9F8/uhuSDcolvLii7kUq19YPCsZADbw=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-78-R8y5aSEoONa4_9UH0Mo7aw-1; Fri,
 18 Dec 2026 08:35:44 +0000
X-MC-Unique: R8y5aSEoONa4_9UH0Mo7aw-1
X-Mimecast-MFC-AGG-ID: R8y5aSEoONa4_9UH0Mo7aw_1797582941
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E513C19560B4;
	Fri, 18 Dec 2026 08:35:39 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4D2931956086;
	Fri, 18 Dec 2026 08:35:32 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Petr Oros <poros@redhat.com>,
	netdev@vger.kernel.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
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
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 0/4] ice: fix DFLT Rx rule handling for promisc and switchdev
Date: Fri, 18 Dec 2026 09:35:21 +0100
Message-ID: <20261218083524.94320-1-poros@redhat.com>
In-Reply-To: <4b925f1c-484c-434e-aaeb-dce328f3a21b@intel.com>
References: <20261202071642.2527605-1-poros@redhat.com> <3891eada-4970-4494-a1c5-9097559e6f86@intel.com> <4b925f1c-484c-434e-aaeb-dce328f3a21b@intel.com>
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

Hi net maintainers,

Jacob and Tony acked this series on Dec 11 and it has been Under Review
in patchwork since Dec 13. All four patches also have Reviewed-by from
Ivan and Jacob, and the Sashiko findings are all answered in the thread.
It still applies to net as of today. Is anything else blocking it?

Thanks,
Petr

