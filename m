Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234437;
	b=DXSMlcY5eiiKAm7pzutDz8RAXZOf20NwalmD8r0lV+CyS48wp29u6xTZ8QW7WUQKVzNZ
	 4h/DJn/fddpkFm6b4ZDXJeQDJTdYMsbqThO3wlmmi9DRfZbvtnXH3u4RtU2hdvNQWd4RV
	 Pali/h3y40DS1HyYs4RkQ+cDtxr2/WOpvRteSD5F1fb8LI8v20MDKRqvPTwBWi1NOq9/E
	 pjb8LSEiN3UdjEelT7tttbCwBRvzagLuuvPXAfUW2+1VS0/OmlfHkdSG+DCl4//LyJnFl
	 Qnc7dCk+Xj9ROvGbvA/cLDfZUnNY3LBcLbWXivJ5gGJKp9PdJ1+AODul0k9DjMPoUBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234437;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Organization:From:In-Reply-To:
	 References:To:Cc:Subject:MIME-Version:Content-Type:Content-ID:Date:
	 Message-ID:X-Scanned-By;
	bh=S9+yFzHUCbnGZaxFl9Z07/QBFOUHkW4FZGgpE/OTj5w=;
	b=dXZwxeTE+VuLP01vW4TzBwodeEFZNhIGhC5xv3uuq++rvfiiFasBDxQa1CBd9uuldp60
	 EI5SdY5I6i6lyf0VGkflTCLMJrUwX+2E0rR+AdM8oJthrx9WGnvMiq9aDwSlp9912jYVb
	 lvPGtD00K5eE1C35/OQBH1OGAnn2uijnGdzNwufMFiOgeQR61310K2RlnVlhytTmVwdlS
	 cNN6vetP+1GHfd38CX3HNFrAmbH7UooQIRpnIbejB7g37pkIMXObX56vUdTM2fnfZC/Hr
	 u1x+uJGo4vbjPuRUDG3IM9BGFu189TVAs4ZuzJjbTyPDZ83HqGfPtKFZfemmUlzwXmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UDfXwhrj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9C4606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UDfXwhrj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796234435;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S9+yFzHUCbnGZaxFl9Z07/QBFOUHkW4FZGgpE/OTj5w=;
	b=UDfXwhrje4xqJ/mGW00dCED3g2Q5DDh3YuNBA03yO6prhdCNbup40+l5y/Xtr+PQ6jy2yW
	SLLqtVIskG5qDtvgGQRu38ilTZrPbpj5phagiWoKntrG/3tNr4iooc17efYUyTNZpf1QAl
	2hkZc3T/5kk0P16dP3ODRikoEG9LCII=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-502-SyFsOBrJM0e-cuoSwdqG1g-1; Wed,
 2 Dec 2026 18:00:32 +0000
X-MC-Unique: SyFsOBrJM0e-cuoSwdqG1g-1
X-Mimecast-MFC-AGG-ID: SyFsOBrJM0e-cuoSwdqG1g_1796234431
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7AC81190569E;
	Wed,  2 Dec 2026 18:00:30 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 577C518089BB;
	Wed,  2 Dec 2026 18:00:27 +0000 (UTC)
Organization: Red Hat UK Ltd. Registered Address: Red Hat UK Ltd, Amberley
	Place, 107-111 Peascod Street, Windsor, Berkshire, SI4 1TE, United
	Kingdom.
	Registered in England and Wales under Company Registration No. 3798903
From: David Howells <dhowells@redhat.com>
In-Reply-To: <willemb.28692c2f5394a@google.com>
References: <willemb.28692c2f5394a@google.com> <20261124161302.4044422-1-dhowells@redhat.com>
To: willemb@google.com
Cc: dhowells@redhat.com, netdev@vger.kernel.org,
    Marc Dionne <marc.dionne@auristor.com>,
    Jakub Kicinski <kuba@kernel.org>,
    "David S.
 Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>,
    Simon Horman <horms@kernel.org>, linux-afs@lists.infradead.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 00/10] rxrpc: RACK-TLP fixes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-ID: <1051163.1796234426.1@dhowells-thinkpadp1gen8.rmtgb.csb>
Date: Wed, 02 Dec 2026 18:00:26 +0000
Message-ID: <1051164.1796234426@dhowells-thinkpadp1gen8.rmtgb.csb>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

willemb@google.com wrote:

> Please review the (medium and high) sashiko findings.
> 
> Also appears to have a conflict with pending patches.

I'm working on it.  I'm working with command line Claude to try and work
through the issues.  There will be another version.

David

