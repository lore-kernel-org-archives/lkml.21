Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814222;
	b=GZsnv9ZWqZCD5MQtr7+Q9S5hEWJASe7yDY55ifT0jwDpCT/0h4hDsBs3yJTgroc6AOMV
	 +MN1RyEQ+XSiB7dXOFdw3TjXmXmN9NM5feCaxBPydg3S2Igc9yc9tOJo0XnHw408XjQwh
	 3qlqyLzYdBz4A9dGsAkxLB5zpcB7KC9DP8Q2fBDYx20fuIW356Cjsi8PGiCOA4en28eX1
	 1ELkRumZffg8hckG6iwspnyTWllK8QJfqjy/FxHcmJlE7NVmws07VXZTeaSWz69dvEekr
	 jRGslMBvqZ4Q1rau9JY5W8I2CMn9BxJAbWtvkVHjsfp994xdVN98WdYoBUg9cSrlotQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814222;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=WvOt7a2a2vGLz+DL5F5Gxm7SQ7PBuWarVAnzeqe/PH4=;
	b=nxFWm7PbJjoYyYwZM4MJTyKDFT4g/Ltbm/w9qzCzqcmKpj6F37KwuzghmV/nnYRkULEx
	 kahSfrGLqIHPcZ/BMXMTeV5nvr5lgVvpj6eM5d2r6VwthUbiuydpq3tSQtp6DUxsoTGj0
	 UXtHtXKFCBydTWZaKbUlvGp6xINuFEjhM2I9FUUA4bXv1KzEKQhi4uVzjYWru9nbt8nmU
	 EgTyHE3/bXmav2LGGDoUkCruJDk+Zq+dlREY5bVjNyBo4GDtGEClma4Ny7cHvJTv/Q4zB
	 MAZIqgwb2OrSJEVPr0jZnPH3VfCliQWkk3477WJhd3YZapKEyyDfNfs1P9ptNWBKznQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cs5JQJt0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5AC606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5AC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cs5JQJt0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WvOt7a2a2vGLz+DL5F5Gxm7SQ7PBuWarVAnzeqe/PH4=;
	b=Cs5JQJt00enfk3YNbFTVZ3FtPELUZGpwigVtooej0AMI9uzJyyuuJTIBXjMcNP0GSgHdhM
	OlycfeHnG9teSobjb9ZDEpgWfKzgf9sDETwCOhhHe/E+UH1g8IcB4PwX0TkKPR2RlbrZUh
	OQA4vUZ6JVrJKzI5gSsYjwOKMup9nAA=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-669-1T78PAyePw2gQudgLDItIA-1; Wed,
 9 Dec 2026 11:03:36 +0000
X-MC-Unique: 1T78PAyePw2gQudgLDItIA-1
X-Mimecast-MFC-AGG-ID: 1T78PAyePw2gQudgLDItIA_1796814214
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B5BBA18009EB;
	Wed,  9 Dec 2026 11:03:33 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id F1F4719560AB;
	Wed,  9 Dec 2026 11:03:27 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org,
	anthony.l.nguyen@intel.com,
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
	michal.swiatkowski@linux.intel.com,
	jbrandeb@kernel.org,
	stephen@networkplumber.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 00/10] ice: port missing i40e fixes
Date: Wed,  9 Dec 2026 12:02:44 +0100
Message-ID: <20261209110246.1130521-6-poros@redhat.com>
In-Reply-To: <fd5a7211-7fe1-4556-b15c-ac310e476a5c@intel.com>
References: <20261207102028.1027184-1-poros@redhat.com> <fd5a7211-7fe1-4556-b15c-ac310e476a5c@intel.com>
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

On Tue, 08 Dec 2026 15:58:06 +0100, Przemek Kitszel wrote:
> thank you very much!
> let us know if sashiko reports are strong enough to pursue next revision
> or not

One of them is. Patch 1 has to take rtnl_lock around
udp_tunnel_nic_reset_ntf(). utn->lock does not cover the lifetime of
utn, and kernels before v6.17 still have the ASSERT_RTNL() in that
function. I will send v3 with that, the Safe Mode check in the same
place and the label rename in patch 3.

The other reports of Medium severity and up describe problems that are
there without the series. I replied to each of them and will send the
fixes separately.

