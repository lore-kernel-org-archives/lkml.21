Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831204;
	b=JHM+MsuDKn/Pe+C7gHjxw+J4KgtvACNdNqI8FbCj+uDbVIX/oPa7N6EHVuV92+Qj6l+T
	 CLg5OKTONtzLDh7PZTJL3Cd3HXQa4O3dgNhLAV0L91MsdIPLB+V0SaltE/Q6iWjt0Uzpw
	 5UHJuX/93ka6j99TLX+ySFzvArYDckys+esBzhkzVfgrZ8QHjOTFg6B+8T/RrfEBYwib6
	 zb7YwQeW7e01odS6o9R+N9GodkRXdBVfjrt01bfjvafVxpDNL5Jdm9DXXolfh5dqrLOj/
	 LUElNISZ0DrHsO6mBEa3Ypw4s3+KRPcp/pVtfP8yJWj6T0MhpQ+/+jQXiRVh5zoNjyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831204;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WZkFtJGABMQmitg04ewkkuFRbz6FSrfR/0h/Ao5L8a0=;
	b=DNP94W516McUWVmcJmjKmtSI2AHTp3DeGbtwuivDzhAgEdLEQ3MlOGudA6O9k/DFtjhP
	 19vmnSmRnsdLcdINIOvS0jVZ4Z8SPiAL3xE0ZADznhBXT7G4TTzBrmUuWRLSZYZixTxif
	 QzV60WdTpPg2riZqypblfFkTLRGEauWX3dqJJzbOZjgEAevZuzFWJLUfuxEEoYvughuQm
	 k2Ev+es/JOTKTXFpKwYKto24NTd28ZTQM22vknd1YwUD2f7Po3evVXHTQn/ujNW/8Ib58
	 28xQlWuymVr5h32B0o79mimn/DBR1D1Ocavq/fiFFTjjnWwkSz60O9ZVlqNAbxRNMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EbY90qpR;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C8A606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C8A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EbY90qpR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=WZkFtJGABMQmitg04ewkkuFRbz6FSrfR/0h/Ao5L8a0=; t=1796831204; x=2112191204; 
	b=EbY90qpRYW3XcblDIH76gJHWPS3nVAS46B1gRy6ek2acxXsL3O0tj2mQqroOcD0Y8UE4+gvMUNT
	sJSxSoiPgnBE/m6c39fPKkNevs676c03JpdNeK/MTVVb4rqwgOUuyrcgNcrXACU27VYM3gykFclJp
	pffZc1BIyhuIjWXW50usMtSBEEyt9EvoQeSbqGq4tcllIJW9sT6l58f6goTWw4VY68Ew9nrsa36/Z
	uRvwEFriaIQBbnYpmEtAJRnQAv5Iyvaz1oqdZkMYQmsxsTX6lIwzWhlLGgUUlmGlRTZtRRqm5RCcc
	VJEs+9ldB3oyijxiE0GlnxgEvAJAEo5+5U3g==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJsP-00000003zSQ-0Har;
	Wed, 09 Dec 2026 16:46:41 +0100
Message-ID: <879d2cb4-42f4-4324-9302-994dbaf1f9f1@igalia.com>
Date: Thu, 10 Dec 2026 00:46:33 +0900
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
Subject: Re: [PATCH v3 0/6] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Andrea Righi <arighi@nvidia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <axU_jN4f4Ob8NVOt@gpd4>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <axU_jN4f4Ob8NVOt@gpd4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Andrea,

On 12/6/26 7:57 PM, Andrea Righi wrote:
> I left a couple of comments, but none of them are blockers (same for the
> issues reported by sashiko I think), so for the whole series feel free
> to add my:
> 
> Reviewed-by: Andrea Righi<arighi@nvidia.com>
Thank you! v4 reworks scx_task_sched_id() and scx_bpf_task_set_priv()
following Tejun's review, so please take another look at patches 1 and
4 there. I kept your Reviewed-by on the patches you reviewed, but not on
the new patch 2. Let me know if you'd rather I drop it from the reworked
ones until you've had a look.

Thanks,
Changwoo
