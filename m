Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814209;
	b=dR4lshDwUoBrcjuHCbN+X67sBIierFKTU2ypu7xY1K5SEAL3mtsB2YFvAHUTyfnQfzkA
	 hsoCp2NWyUxzU6ENDeyp2rGAVrNSX9U+QRwPp7Nsn67mP/qy2t/b9z7c6GqDRsx8T7Qxz
	 FxReZrGgxX0KCDZe66KJj3Rq+Wc8pDMI3Xtt2vDI+sIaukOc/QfRuCh+31lk6QQIndLez
	 hA9noovQBxY3itKUVye/ovspXbh71j9Mpoz0dt1tO5fk5UjyDBAwn4mB/nyecqxTNO8RJ
	 +jQUUJYBk97lDX4EROsaUw8bKr8uKo8HcMO2IEop9ODwzSDRzhZv5389EtnwV8I9Uwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814209;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=QsZmiLmqbKZv/7J8o9J+qnsE9c0xaIC0xoALyJ2gsNE=;
	b=3n6gqzUNXek/FhWdn2mPHU1bBTgVrdDu7Pc7koobyfymPpxRI7aUZJLLCzVNLpje1RgO
	 DILSw0uRUHVCrPrkc5DN+kYYF3sA23WwFIOqmKdqoUb0CIimmDRuYIfYAjWQ3eLvkKcyF
	 LRDpRrPdtMfn9NN6XyhREDO0uGSmbXbfzq/rMMhS6voT4cyRAgBAXkAQb7BiYxa8f4mZx
	 aAVRGLtMO+jNrJNGUxvhgs8DEFciar1XxLmqgSjcUgMJlKFxbFekTF26OaWMGroSZr1Ks
	 3NqZguxeyeoVZ1kpBrBH2YUN5ttgjgFSgwC27kwhA1eDdCDxSvlQ1fjIMKaCe28bwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MYBT9bKM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F2A606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F2A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MYBT9bKM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QsZmiLmqbKZv/7J8o9J+qnsE9c0xaIC0xoALyJ2gsNE=;
	b=MYBT9bKMFLmplaMzhcYTmQJfpRvOKURhSRDfKerZkkBimXHhjGBr1RSUcxaSq5C5/s8SOU
	el9LkuuLCRlP1St5ToX2cNA5mnodvJN+zyGkBOAs2wfD9Ke3Dxzrbg7bkumsHk7oUAlGNS
	lySmQYOcZnAxT2CBNa2C1O9wcKCqHO4=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-96-vofIqwlfPNuVSgAjj7Vl6A-1; Wed,
 9 Dec 2026 11:03:23 +0000
X-MC-Unique: vofIqwlfPNuVSgAjj7Vl6A-1
X-Mimecast-MFC-AGG-ID: vofIqwlfPNuVSgAjj7Vl6A_1796814200
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1F7DD1831375;
	Wed,  9 Dec 2026 11:03:20 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4253019560AB;
	Wed,  9 Dec 2026 11:03:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2 07/10] ice: take the switch rule AQ error from the response descriptor
Date: Wed,  9 Dec 2026 12:02:42 +0100
Message-ID: <20261209110246.1130521-4-poros@redhat.com>
In-Reply-To: <179676856339.3148.1381572734609643423@kernel.org>
References: <20261207102028.1027184-8-poros@redhat.com> <179676856339.3148.1381572734609643423@kernel.org>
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

On Tue, 08 Dec 2026 22:22:43 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> With this change, a firmware ENOSPC now reliably reaches the overflow
> branch in ice_vsi_sync_fltr(). Does that branch actually put the VSI into
> promiscuous mode?

No. It did not when the branch was added in e94d44786693 either,
promisc_forced_on leads into a block that only looks at IFF_PROMISC.
With the table full on E810 the netdev stays without IFF_PROMISC and a
frame to an address that was never added is not received, on the parent
kernel and with the series alike. This patch only stops
ice_aq_sw_rules() and the overflow check from reading sq_last_status
after the fact. The i40e overflow handling is left out of the series on
purpose. As the cover letter says, a full switch table on E810 leaves no
room for the promiscuous rule either.

> [Severity: High]
> This isn't a bug introduced by this patch, but it is on the MAC add path
> whose return code ice_vsi_sync_fltr() now depends on.

Agreed that it predates the patch. I will look at the locking in
ice_add_rule_internal() separately.

