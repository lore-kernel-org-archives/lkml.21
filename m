Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814205;
	b=G2iowH2zDFV80WMcJkgISrmjUDpVXXMxCH02jy98Dth+go5lhL9InDenKvutBc4u9D/f
	 oZXfxpJqkhur8563wGrM4mh4Ri14qUPqMv7EFbXU28GnX0NU5PNL1qQWtxlIikJrb+c/e
	 1JKc83EM9WA83gXc4VHlGKa6U2JOMs+U9PD3wc5THb4yq//YmXkKriAB+zcHftcCzvf1A
	 HAStrFh4p2/Pxbt9FpSH50CrTYR8/51GEIjMHxa2CX8fe9C/pKANJZEr5by7n2UxervLC
	 PXEp9pjesooZwlwL1N03KyKmDqH7iiZOz0Z06FtM6D7Ix68eoyUC9rhh0ZEbkYiskAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814205;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=eihUeYAb/XooLTjNDfaKLPjTdLMk9O+8QltpdfMlMRQ=;
	b=TJyymKKT3x5x22LnzFhqdEuej7RkDqljkMDRPTduM46lpxZxerpajbJg/KOFdhxjWbIo
	 Afn4xVQ5yOlMrZyY9df6RzIoIGsWqTl/mPD4T5rtoV5f+5eJfLOo51NGqDVEeJCaeEgUH
	 /xLRdSHbN8KjbyqhcPaE/6n9TIdxTPThOMe2kACRMrSPoPk9dh+cd5cylmrC4Q5eWq0kz
	 2PjT3UFAdDa66mAjBws3nB9Bw8nktTPZNOH8PCnBuFGqq5q89Q4iEPOaW29HXJXHv0nDX
	 PF1sksUnr3tsCaYEHZ7TSDVtV1gUb/eTkA5K7l+R68/HeCsyi16tGfdCnRWirlmMIJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NxX0u3g4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822FF606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822FF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NxX0u3g4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eihUeYAb/XooLTjNDfaKLPjTdLMk9O+8QltpdfMlMRQ=;
	b=NxX0u3g4PF5s0pNdgJPF5XyeMR6E+7P0UnuORJJzzxwJU3uoDpkvZGXHrtFWQ/efLsxoQ2
	NsDuXXLlWwOjWEpGEDBRhJpCvIjOUNt6DsuxjYDbqu5nCBW3FC4K6oBWxCpEwthorYagcs
	1MccDby6ZsHxGzaqkPF10gdPf24NKao=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-654-bQGRFDKaM5mjO5PNvyw_4Q-1; Wed,
 9 Dec 2026 11:03:16 +0000
X-MC-Unique: bQGRFDKaM5mjO5PNvyw_4Q-1
X-Mimecast-MFC-AGG-ID: bQGRFDKaM5mjO5PNvyw_4Q_1796814193
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D5F271913F23;
	Wed,  9 Dec 2026 11:03:12 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 027B119560B0;
	Wed,  9 Dec 2026 11:03:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2 04/10] ice: restore the default XPS map after a netdev TC change
Date: Wed,  9 Dec 2026 12:02:41 +0100
Message-ID: <20261209110246.1130521-3-poros@redhat.com>
In-Reply-To: <179676856117.3148.11295217091039416316@kernel.org>
References: <20261207102028.1027184-5-poros@redhat.com> <179676856117.3148.11295217091039416316@kernel.org>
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

On Tue, 08 Dec 2026 22:22:41 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Clearing the bit only helps if a Tx queue config runs afterwards. Is there
> still a path where ice_vsi_cfg_tc() resets the netdev TCs on a VSI that is
> already open, so the XPS map ends up empty anyway?

Yes, ice_rebuild_channels() after a PF reset with ADQ active resets the
netdev TCs on an open VSI. On E810 the map is empty after such a reset
with the series and comes back with the next down and up. Without the
patch it is empty after every open, so that path is no worse off than
before. The patch fixes the open path.

> Would it make sense to reprogram XPS after the netdev TC reset when the VSI
> is already open, rather than relying on a later Tx queue config?

That is the fix for the ADQ rebuild. I will send it as a follow-up.

