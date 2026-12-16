Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427632;
	b=Y5BssHzxauihCbF4RG0cwWnll+n1fuWng5LYOD2x6gfF+6jkAWUptxtmtRKEOgz76b2D
	 BciO61lLrJWbrpZbSg2+sBJZquW55OoQn6q3f8alL0ljuzIROzqj/KBA1iWYoRk8lBz5D
	 7zWow7F1qJJ/Q6f+1j1qbtA2au/ZKsinwpJ8aL2PDLw5U0VU9aBLTxqP+XDeRxBAY00DV
	 c6IiHCkkOzHfS83lZigdx6XkS7mjghyuUd27FYW4L2sl72VFggxbTbUbx7o2kZ8u6fdDV
	 D8p6iKIpHstPDBc0Zojr/c1vY2/rFx3VpPn/ryEj+SI9IhNZJ9pAxXgIeE5Rheis1Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427632;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=0hMKo/2TTr0iM2gjO8W+jAhHJNTVu1t0o8RVtwoUpZg=;
	b=cvxUzbCkBi9SDIoM7FHIexKz2J053FzU0xJ7FOevIvPujZklTQr3g7tzyD3EDFcpl+++
	 qjaVw+GrWRNDtrFv193csRXirJVw5n4zv7vcF2vGo4AbdLNHZg+FUbTjqxsyr6C7mXgUk
	 xF9vfSrXXrAgS/ajVq6+Q+rAKP4VHyYw3g9KCwzgbxg+JmwlqlAhv8Dy7KUhz4QprghGd
	 ozoRrJU6vL8uSezy1l8AUURD/c7S8DABeNBKjJchTnvqkrYEJQplU/cCbMG7UNgDcE6M7
	 kGP+epCNmJSUg5BKkaA8Efx5vKjXw+CTJDb3Hue83rLy7NqYcxPEgHPjarqUGkOiVYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GGvarmEz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B8D606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B8D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GGvarmEz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797427631;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0hMKo/2TTr0iM2gjO8W+jAhHJNTVu1t0o8RVtwoUpZg=;
	b=GGvarmEzZ2PvGDYl3eEJ9TmT1jBFSswJmKRPeuL+ofKf6QvMCKRXuz1xpXLk/i7n1s7S5t
	LA6EZZ+N03tCNKzKAfhU3bBPqGaUvm3QZjXKkhhpMy6sfP2d/0JjnDSBsp3hriDt+x51P4
	9kkGA/QLBTWKwbTOqb65C6aUr9vF9WE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-226-yS8I-SlCOPCAJFYrFt8tOw-1; Wed,
 16 Dec 2026 13:27:06 +0000
X-MC-Unique: yS8I-SlCOPCAJFYrFt8tOw-1
X-Mimecast-MFC-AGG-ID: yS8I-SlCOPCAJFYrFt8tOw_1797427624
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9219E19560A7;
	Wed, 16 Dec 2026 13:27:03 +0000 (UTC)
Received: from jbenc-thinkpadp1gen4i.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CDCBC1956086;
	Wed, 16 Dec 2026 13:26:59 +0000 (UTC)
Date: Wed, 16 Dec 2026 14:26:57 +0100
From: Jiri Benc <jbenc@redhat.com>
To: Wentao Luo <luowentao077@gmail.com>
Cc: netdev@vger.kernel.org, Fernando Fernandez Mancera <fmancera@suse.de>,
 Wen Gu <guwen@linux.alibaba.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Kuniyuki Iwashima <kuniyu@google.com>, Antonio
 Quartulli <antonio@openvpn.net>, ecree.xilinx@gmail.com,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vxlan: fix NULL deref when joining a group
 without a socket
Message-ID: <20261216142657.633b9f5d@jbenc-thinkpadp1gen4i.rmtcz.csb>
In-Reply-To: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
References: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Wed, 16 Dec 2026 21:23:21 +0900, Wentao Luo wrote:
> Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wentao Luo <luowentao077@gmail.com>

Acked-by: Jiri Benc <jbenc@redhat.com>

