Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831192;
	b=otC1ySC2Eia9zZ1qOGIgwZDJt3DsvFCK26BofcyfRf7HptHGCapybPE++BNfPb+fgRTh
	 YraMu1+AJl1SBSycq+53jeVxUIPPKSXQClYVPCYop1PbaH86XRvzzEfoNtI9BzqMWJ6w9
	 kS67FvIvUXb1AmKswKCV7R7nQ6scmRtgJ0n8Tb5ddfxj9bYcDhETmLRdwyvgKMg1/WRhT
	 G4QI2nqZ0kPQwNoKmlwieBm33tkDHVT8MdkpG/PVsql3vZa3OtmQDgMzGi95sOWDc7URe
	 u/pmm0V1U/SfDslnuSSH7/jxNQf2GOvtFTocvUrmzy+SN7j/WRV+t3l92x9M+pysxfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831192;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DIzgPVVkAGkxAjaLqpSd3ull/gcDiRH263nIm+6SsBE=;
	b=kN8RaEiTrl2/TRQbkFvceg7Tl/xfZsDs4Vn4LodrY/uwO0E51ZRQGrY24h6fZesfA+J0
	 ji8KdDAbD6Tbyt/0p3wUmUWhGEj+2WYi8EsK2HXCbvmLkSylHSd3OqN98kA71b/iqLk/g
	 aVN+qNmOHezEJsS+K2AzE537fAbIGQOPjvmQ2nsqZean0XuciGrxBBe1AdwM7lkwzyVYf
	 PeuSnYQVLE+tePagtqKMH005kTXF8f2N6kwOzt/u9JM4aKLBLXR26h83Kh3wgXPhND+RC
	 CaOk3RlxvglXXPlkLCzopGqCNGmDRDK74RzFL8FHUZPGeMxkSr0yixxKHj1yPnmon6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Uy4xOkJ8;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9111A606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9111A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Uy4xOkJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=DIzgPVVkAGkxAjaLqpSd3ull/gcDiRH263nIm+6SsBE=; t=1796831192; x=2112191192; 
	b=Uy4xOkJ8nS9erjH16LOX5IMXVtsfnGTk0HKzjpWXzv5s7Kgwz1sv+eZFclXW5W1R9h4pdU1dVnH
	8FqLtx6ezIIFVppyW01ALDPimxb9kSXro+fVKvSo+DCFu4tqnbSW04mG0jcbHaTAHrAvcRm5n+1Wt
	buFcZ9WtF7YjWNqFUp54DauAppM/vKF3VUy8nGvo0btMZX0lPGvLPSuHcAesZnTHC4MpeRiqYiIwl
	ajwaW3w9Za8Lr4QXKHoOmDogmfr667NxTAWIxi5nrnvfhGxg6Rf07lIDymlrhoGF5obcq3BrITbss
	jgjooflzoyzBVD9u1k61ImI4AZuPA/BxAQbQ==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJsB-00000003zRQ-2uET;
	Wed, 09 Dec 2026 16:46:28 +0100
Message-ID: <b44512c7-4122-4781-bcb5-230f3b6295d0@igalia.com>
Date: Thu, 10 Dec 2026 00:46:22 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/6] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-4-changwoo@igalia.com>
 <71f9b91812cf1ad0ac1aa4068e921c48@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <71f9b91812cf1ad0ac1aa4068e921c48@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 9:59 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Sun, Dec 06, 2026 at 02:37:25PM +0900, Changwoo Min wrote:
>> +BTF_ID_FLAGS(func, scx_bpf_task_set_priv, KF_IMPLICIT_ARGS | KF_RCU)
> 
> One more thing. As sashiko pointed out, can you also add this to
> scx_kfunc_ids_no_sub_caps?
Done in v4.

Thanks,
Changwoo
