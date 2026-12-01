Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112015;
	b=VkQ2JR+H20GKuymSJNx+/fmPWn5L2bg1WUvgI5QQaXYRevqqQkZgvvjyB9D93qXGBe0+
	 CO2xP0f+/DyrXUB8HrP2x5xsu0qbvFtiO9GgDWnv3bOqcRN+GD/rDdnavNEAStqMym5VW
	 BOxy/dlqPLZp4aAumIAM8bCsFEeXOj9qeSwvOmKzdvRhXFUjfoU72rslyTL28SMzIShxh
	 6W7EsEAz9IVucbp87D8jSD8jXSwQmg03SX9cw486+pqD7HT8TRRdfDb3cTsoHbBCxvGs1
	 U0mwEKwxJZUSSlTk1A3FbvGA6+xT+gTrF6AklhJ/zHuT21SDbSXAYUHAPQZ66uuYEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112015;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XTD4BDTW2DtzeVICFxwM2jvd37ky4O7ruV58/qKuCtk=;
	b=B4iryotKurC2f2dpnbPTtNUNojMgofWcJc1JrUai3/QbjL5NLNYHj3W0/reX7J5sb316
	 5Qko1w/97L8fkJcG3p8DzNvD8hUG7ikk87A4U3F0fSypSoq+UBes6fqh6Ut6X3My8oLdX
	 orfuyaM5eD5aLXDisRV4zaXFLLKdCuf6VJE0V1zNGM/U05ebht++0OCUlBEwYzHe4T7PM
	 PRyLpn4D6E41Ym+jrfp0b73kISQ2OAa5/VzsUE5HUQRusbgoP5+UaNGKAyk0qj58AC5yr
	 S8IF3e6OVFmszBnlh3pdkY26kaVk/y2JCi7ukLJ8+7tezhuuUBMNJ0ERbaJm2wfNZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fc1frgWi;
	arc=none smtp.remote-ip=95.215.58.160
Received: from mta1.migadu.com (out-160.mta1.migadu.com [95.215.58.160])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339CF606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 339CF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fc1frgWi
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XTD4BDTW2DtzeVICFxwM2jvd37ky4O7ruV58/qKuCtk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796112010; v=1; x=1796716810;
 b=fc1frgWipkuIgumZqNE9ryoZcPC2WEbyA+rCpz+tUhLbROFMW/76A/5RfLyERH7UcgSmm2X7
 8KcdOxFcCBBbR4YNmZ0Nm5YyTde8xY9A8DRSbxkgFHFMHcOMFMeLWqQFSqm0cosqZh6VhUew0XH
 8jXKMAwhsKHt0P2I8BL07Rnw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 70d05477d200617e;
	Tue, 01 Dec 2026 08:00:09 +0000
X-Mizu-Trace-ID: 70d05477d200617e
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] LoongArch: BPF: Add support for arena atomics
Date: Tue,  1 Dec 2026 00:00:01 -0800
Message-ID: <20261201080001.263465-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <12faac41-62be-eeb6-5706-7788e0a923d1@loongson.cn>
References: <12faac41-62be-eeb6-5706-7788e0a923d1@loongson.cn>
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

Hi Tiezhu,

On 2026/11/30 17:50, Tiezhu Yang wrote:
> To make this patch easier to review, please split the refactoring
> of the 5 bstrpick.d zero-extensions on src (using the zext flag)
> into a separate preparatory cleanup patch right before this one.
>
> That way, the preparatory patch is a pure no-op refactoring, and
> this patch will focus solely on the arena atomics additions.

Thanks for the review. Will do in v4: a new patch right before this one
moves the five zero-extensions of src behind the zext flag with no
functional changes, and this patch keeps only the arena parts.

Thanks,
George
