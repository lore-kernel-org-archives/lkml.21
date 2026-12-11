Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982228;
	b=xf9Gwz6WcXQmuMOIbDPzKjF1w3n64UBGRuM7YWvaO/vZ2MUgExCVk7M5TXlPfZREywQf
	 ELHgxLkPBbGKdVPbpl6d7agLD+tjH2ww5ezLIN2O7v/3SOYnPCT4M+5pJuLR14DSf4F7n
	 cjl80s7a0bOtV0BXnj0R8lrwAlF0tBv1mZAk/FW+sV4EDBvkSsWtLBXx4icKZ0amIjOmc
	 d34PYwDh+1pWlPC70Dz8M/fs38lFWXUVH30IzIg9arOfwy2FmoVNo99t5igAHj7bSEwuB
	 HmB+9lbJnJdiFU5X+6ltx+2L2CEhlO3h2uWJcBpDHH0+7KcnaMsI/SDiK2/spQGwUPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982228;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=AWUr7gEi1Nec2js6q1T30IMCpmZ4HCTukwgjJXkCBfg=;
	b=iSU+3yJtEIhCLh16EdnzzXCwUbfyb3tf+isV+/CLO2YF3qoyixscWXClDYGdybvsxHbV
	 LRd4GLtCibWmQZFqoJ2uBlfDSqw//nO0kWot1yelChubpB9LVbBCn8p7CC0CkdahbPUOM
	 Cz/b7l/ktcFg5rFvdYIAlt72GjcixzDi++sZWmkWYFWKWjAE3GOugma0y+XTVy9dHwsGO
	 8fGTvVJ1Vdt5buZsxvDp9hghOhw/06rpl74Oxva5WPcJBIiDYqc3yoHsuxjqvp/Ozcnbj
	 zJB/hymtqjRuHlFD3bDDQsAyvRh5XmrfZU2On7+4WVolpMQWQyqWUXsxXADwEwBUcvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uc+AAODw;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6376E606A6A4
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6376E606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uc+AAODw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796982227;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AWUr7gEi1Nec2js6q1T30IMCpmZ4HCTukwgjJXkCBfg=;
	b=Uc+AAODwZJ9bI+YR2gRfUUAQIxkJxnw8Dxqn1Z5vxeTjrrlXdRqDGS2I8QnxHySAqR297U
	zs3hXRROiL7WELYpbDxy6KWA5Ykt9fdfBlhSc/WdpW97Q+yks6PF4UHlIkqWgS3WWoA3GA
	tAqBeV0xmOgdUwaL7GYN8vEVT53xOB4=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-627--d-Jvev6NcyPK84p6M0wJA-1; Fri,
 11 Dec 2026 09:43:40 +0000
X-MC-Unique: -d-Jvev6NcyPK84p6M0wJA-1
X-Mimecast-MFC-AGG-ID: -d-Jvev6NcyPK84p6M0wJA_1796982218
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 468A31800471;
	Fri, 11 Dec 2026 09:43:37 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B3BD21800286;
	Fri, 11 Dec 2026 09:43:29 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: Petr Oros <poros@redhat.com>,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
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
Date: Fri, 11 Dec 2026 10:43:05 +0100
Message-ID: <20261211094307.2208035-1-poros@redhat.com>
In-Reply-To: <20261202071642.2527605-1-poros@redhat.com>
References: <20261202071642.2527605-1-poros@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

Hi Przemek, Tony,

this series is marked Awaiting Upstream in the netdev patchwork. Could
one of you ack it here with a "pw-bot: under-review" line, so it can go
to net?

Thanks,
Petr

