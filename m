Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477705;
	b=4OA6XK7aG7d2+dqIA68SbdePYlyeq2ECA9SrANoDOxMR4b1CuERbjEok9M0pz1wkEyyI
	 R3bYxOctJMeNRShXRu8VB3/uFFMhs0qdo1sO6GAGurlKHs6ltNMqPtdhzlA681oSPtf6n
	 adk3MHfwDkd0aTykzb/R8JSX65ZesxaA+469JXeaoF/CHw5taly/NAJEshs1iUT1gx9VQ
	 aeTjBcDasCHqtscNakgwN+ECEYr64Bntsnyfw4fxNYxz9wxIoJ5MfItlyfWlg/qp7cgO3
	 HcD/4GwGTdbd1NRM0Jb6WAei9rtKsCcuzRncElZ+O/x9mJCT4JPIUX+ifQ5CDjSybhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477705;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mDerjvGRgB4/L9Vo6fJglBTLtzIcjb10p+jqPOBNcYE=;
	b=BibYSA5yoUDEMBl7OrmSfIzD4knzKlGpqAEjPfsSdft7Zb8wNWffbI4THDqX6dZGCKS5
	 xQrf53w6cF9GQMJEn5jTbYGMlHgCsURl0PafOlcT8zi3ADwROPODTOyUQeUP/PZQO/byF
	 ++29t6Atplz5lhRcsvDmcRu4Z6BlpUfrUnK9ngYtdIfrbfWWcYLp14392U7w2OXVKChyI
	 0HTQga1VpJpVTfy5jYto9hJBPe51RFkGG7Ahb1u4KZsaJ0ip2kSu0IU65b3Y+UTQgoMNM
	 HDPaDuNi2AXc6bWLKUeL3DtXXXDSzLXs8gpF1UAMfrkTvXnXts0Whnl8G2zlHqEstiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WR6sHDXm;
	arc=none smtp.remote-ip=91.218.175.44
Received: from mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28503606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28503606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WR6sHDXm
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xksTlp/Z8nud9TLyDrLAO6xesgJ/R/oXReOobRs201I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797477702; v=1; x=1798082502;
 b=WR6sHDXmOzc2+bgeSwNpNjF2+1bM5cNH0TqoeUp0Kia4TvESpwKClRcj9rnuHLxSphPMQGFG
 gUY8ykqFRv1oFMsOMWiRgCeGTitc1Wnk7UkxPCGzmyY2AKxreRo5I1wOQtRbIic3WydsB3q+rYr
 DEwZACN7V4KibLoulWd81B8A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ef78edceedc71ce1;
	Thu, 17 Dec 2026 03:21:42 +0000
X-Mizu-Trace-ID: ef78edceedc71ce1
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: leon.hwang@linux.dev,
	feng.tang@linux.alibaba.com
Cc: akpm@linux-foundation.org,
	pmladek@suse.com,
	zhujia.zj@bytedance.com,
	lance.yang@linux.dev,
	mhiramat@kernel.org,
	paulmck@kernel.org,
	rostedt@goodmis.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
Date: Thu, 17 Dec 2026 11:21:33 +0800
Message-ID: <20261217032133.37751-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <6d0d73fe-c201-4d8b-94a3-8b57b1372385@linux.dev>
References: <6d0d73fe-c201-4d8b-94a3-8b57b1372385@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


How about a single sys_info_adjust(mask, extra, exclude) helper?

void sys_info_adjust(unsigned long mask, unsigned long extra,
		     unsigned long exclude)
{
	mask = mask ?: READ_ONCE(kernel_si_mask);
	__sys_info((mask | extra) & ~exclude);
}

void sys_info(unsigned long mask)
{
	sys_info_adjust(mask, 0, 0);
}

That way hung_task could use sys_info_adjust(mask, extra, 0) and watchdog
could use sys_info_adjust(mask, 0, exclude).

We could keep the existing semantics of sys_info() and leave __sys_info()
static as well. wdyt?

Cheers, Lance
