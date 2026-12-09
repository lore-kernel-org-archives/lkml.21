Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814187;
	b=fKppz7fQx+pKpvCgmtAcUZaDFtg/hdRa3uQUcH9IHaK4dTizuRwc682FBlsyEqngzj1F
	 zTbEkX0FieQWOH4HFZ3/Vvbpe45tZ6wYPIN2mrkVUuoYIVL6t1+CRnq8x0CSc10Fl6s0c
	 xG1qkmgebPi2bQxcFwdZ9Exm6FcANE6ISGs8YKorJK3E5SPvz7kTqAoGEQCHCl2W7nA7S
	 Q46H3DQqJhgMLtJxWa1KCzrk8hwUZ88KxKgvHW/s+D0cAw4keijzeW5w4W0tmX6UNpO4o
	 ZwD+MIOVps4JXOiBbHw9Ht4bx8KGK2obLM8PXizlcjAnkr7tOeMf85w5eAfmmJ6rEVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814187;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=yr48t7MYguN5+mB4a1G1sOltXGqooNn/iV4sGx+6PWo=;
	b=yr0NngJaibbC9hr9kj9wRrZdIfteo3UVWw0OiMQ0EbENHsDArvoP8L+aKjFq3D2hCBt4
	 L8BaQrPMibFUOi+k4itCCE3uUAkaf8y45k1GsVsjQe9DfpZy+I7ggzJFHplbCu6QtpK6Z
	 eo6a6NkPRc+pr3f0u7ioaZWP7u5V9YBceFyBzGXpPmoC/s3gShPbP7yRR2iUf5k4BCm1o
	 cx0HvvQ7/F1T/YhMvhFICSfU16VbaMZ4bckViiG0yuzFVFcUOUnRdzRqBXi0kvhPVFtsb
	 PcrOVQtqmqQE7to0C0V6FcCWautZM6Ull+K/ibF4h5dyTNrE5rMhNbOFrIQ7h3/4/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A7JP2fN3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AC4606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AC4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A7JP2fN3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814186;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yr48t7MYguN5+mB4a1G1sOltXGqooNn/iV4sGx+6PWo=;
	b=A7JP2fN3HbpZfcghia1ulzGJjvHkGGg/ny4a0IbLa9Tq4EjUAzLkDWlN1Yk6TAcefXhef8
	T1DpnMKvvpa+89d3sQkhJ+h+EFO2lc2FW/SuswcBZYkLZpE071Qnxl9zBpTiD+lV3mJ7IP
	NjWd3eUR5Lii0pHh5tzTYF3TgNgsV8o=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-518-SANqUpQ6OQK5rJHfBrzG2w-1; Wed,
 9 Dec 2026 11:03:00 +0000
X-MC-Unique: SANqUpQ6OQK5rJHfBrzG2w-1
X-Mimecast-MFC-AGG-ID: SANqUpQ6OQK5rJHfBrzG2w_1796814177
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4A5391800BC3;
	Wed,  9 Dec 2026 11:02:56 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D31DB19560AB;
	Wed,  9 Dec 2026 11:02:48 +0000 (UTC)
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
Subject: Re: [PATCH net v2 01/10] ice: replay UDP tunnel ports after a core or global reset
Date: Wed,  9 Dec 2026 12:02:39 +0100
Message-ID: <20261209110246.1130521-1-poros@redhat.com>
In-Reply-To: <179676855713.3148.7556078167147902437@kernel.org>
References: <20261207102028.1027184-2-poros@redhat.com> <179676855713.3148.7556078167147902437@kernel.org>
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

On Tue, 08 Dec 2026 22:22:37 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does this call come too late in ice_rebuild()?

[...]

> The same thing happened before this patch, because the ports were never
> restored at all. But the patch is meant to make tunnel offloads survive
> these resets. With the call placed here, the configuration that uses
> tunnel rules still breaks.

Agreed that this is not new. On E810 with a tc flower drop rule on a
VXLAN device, a CORER ends in "replay VSI failed, error -5" and "Rebuild
failed" on the parent kernel and with the series alike. The patch does
not touch the filter replay. It restores the ports for the parser, which
is the case from the commit message. Replaying the ports ahead of the
VSI rebuild reorders the rebuild and needs testing with offloaded tunnel
filters, so I will send it as a follow-up.

> [Severity: High]
> Can this race with udp_tunnel_nic_unregister() and access a freed
> struct udp_tunnel_nic?

[...]

> Is that accurate? Commit 1ead7501094c replaced RTNL with utn->lock for
> serializing table operations. It does not seem to protect the lifetime of
> utn when the caller does not hold RTNL.

Correct, and kernels before v6.17 still have the ASSERT_RTNL() in
__udp_tunnel_nic_reset_ntf(). v3 takes rtnl_lock around the call, the
way i40e_rebuild() does, and its commit message no longer has that
sentence.

> [Severity: Low]
> Should this replay be skipped if the PF fell into safe mode earlier in the
> same rebuild?

v3 adds the check.

pw-bot: cr

